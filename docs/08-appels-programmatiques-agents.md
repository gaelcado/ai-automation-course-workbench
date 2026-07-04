# 08 - Appels programmatiques d'agents

Cette fiche sert a lancer un harnais agentique sans interface interactive, par exemple la nuit sur le serveur d'un apprenant.

Objectif raisonnable au depart :

```text
Schedule -> script controle -> Codex/Claude/OpenCode -> sortie fichier/log -> notification ou revue humaine
```

Ne pas commencer par une automatisation qui modifie, publie, supprime ou envoie sans validation humaine.

## Choix rapide

| Besoin | Voie conseillee | Pourquoi |
|---|---|---|
| Rapport nocturne simple sur un repo | timer `systemd` + CLI | robuste, lisible, logs systeme |
| Orchestration avec notification n8n | n8n Schedule Trigger -> script | n8n gere le planning et les suites |
| Sortie machine stable | Codex `--output-schema` ou Claude `--json-schema` | JSON valide pour les etapes suivantes |
| Client applicatif plus riche | SDK Codex ou Claude Agent SDK | sessions, streaming, schema, controle fin |
| Serveur HTTP agentique | OpenCode `serve` | API HTTP locale, utile si plusieurs clients |
| Tache qui edite du code | branche dediee + patch/PR | jamais directement sur la branche principale |

## Preconditions serveur

- Un serveur Linux controle par l'apprenant.
- Un dossier de projet sous git, par exemple `/srv/atelier/projet`.
- Un utilisateur systeme dedie, par exemple `agent-runner`, avec droits limites.
- Le CLI choisi installe et authentifie pour cet utilisateur.
- Un dossier de logs et resultats, par exemple `/var/log/agent-runs` ou `var/agent-runs` dans le projet.
- Des secrets stockes hors repo : fichier env protege, gestionnaire de secrets, credentials n8n ou secret manager.

Verification minimale :

```bash
cd /srv/atelier/projet
git status --short
codex --version || true
claude --version || true
opencode --version || true
```

## Option A - Linux avec systemd

C'est la voie par defaut pour un lancement nocturne. Elle evite de faire porter a n8n la responsabilite d'executer un shell privilegie.

Script wrapper :

```bash
#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${PROJECT_DIR:-/srv/atelier/projet}"
OUT_DIR="${OUT_DIR:-$PROJECT_DIR/var/agent-runs}"
HARNESS="${AGENT_HARNESS:-codex}"
RUN_ID="$(date -u +%Y%m%dT%H%M%SZ)"

mkdir -p "$OUT_DIR"
cd "$PROJECT_DIR"

PROMPT="${PROMPT:-"Analyse ce depot en lecture seule. Retourne les risques, les tests manquants et les prochaines actions. Ne modifie aucun fichier."}"

case "$HARNESS" in
  codex)
    codex exec \
      --sandbox read-only \
      --json \
      "$PROMPT" \
      > "$OUT_DIR/$RUN_ID.codex.jsonl"
    ;;
  claude)
    claude -p \
      --output-format stream-json \
      --permission-mode plan \
      --max-turns 6 \
      "$PROMPT" \
      > "$OUT_DIR/$RUN_ID.claude.jsonl"
    ;;
  opencode)
    opencode run \
      --format json \
      --dir "$PROJECT_DIR" \
      "$PROMPT" \
      > "$OUT_DIR/$RUN_ID.opencode.jsonl"
    ;;
  *)
    echo "AGENT_HARNESS doit valoir codex, claude ou opencode" >&2
    exit 2
    ;;
esac
```

Service `systemd` :

```ini
[Unit]
Description=Agent nightly report

[Service]
Type=oneshot
User=agent-runner
WorkingDirectory=/srv/atelier/projet
EnvironmentFile=/etc/agent-nightly.env
ExecStart=/usr/local/bin/agent-nightly
```

Timer `systemd` :

```ini
[Unit]
Description=Run agent nightly

[Timer]
OnCalendar=*-*-* 02:30:00
Persistent=true

[Install]
WantedBy=timers.target
```

Commandes :

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now agent-nightly.timer
sudo systemctl list-timers agent-nightly.timer
sudo journalctl -u agent-nightly.service -n 100 --no-pager
```

## Option B - n8n

n8n est utile si l'apprenant veut une interface visuelle, une notification, un webhook, un email ou un tableau de bord.

Pattern :

```text
Schedule Trigger -> Execute Command ou SSH -> lire sortie -> notifier -> garder lien logs
```

Points importants :

- Le Schedule Trigger lance un workflow publie a heure fixe et depend de la timezone du workflow ou de l'instance.
- Le node Execute Command n'existe pas sur n8n Cloud.
- En Docker, Execute Command s'execute dans le conteneur n8n, pas sur l'hote Docker.
- Si les CLI agents ne sont pas installes dans le conteneur n8n, preferer un node SSH vers le serveur, ou un petit endpoint local qui lance le script cote hote.
- Ne pas mettre de cle API dans un node Set ou dans un prompt. Utiliser les credentials n8n, un fichier env protege ou un secret manager.

Commande typique dans n8n self-hosted hors Docker :

```bash
/usr/local/bin/agent-nightly
```

Commande typique via SSH :

```bash
sudo -u agent-runner /usr/local/bin/agent-nightly
```

Templates JSON fournis :

- [../templates/n8n/agent-nightly-execute-command.json](../templates/n8n/agent-nightly-execute-command.json) : n8n self-hosted qui peut executer le script dans son environnement.
- [../templates/n8n/agent-nightly-http-bridge.json](../templates/n8n/agent-nightly-http-bridge.json) : n8n appelle un endpoint prive qui execute le script cote serveur.

Ces templates sont inactifs par defaut. Les tester manuellement avant activation, puis ajouter seulement ensuite une notification ou une validation humaine.

## Codex

Voie simple : `codex exec`.

Exemples :

```bash
codex exec --sandbox read-only "Resume les risques du depot"
codex exec --json "Analyse les logs fournis et propose 3 actions" > run.jsonl
codex exec --output-schema ./schema.json -o ./result.json "Retourne un rapport structure"
```

Authentification :

- Pour un serveur controle, utiliser `CODEX_API_KEY` seulement pour l'invocation qui en a besoin, ou `CODEX_ACCESS_TOKEN` pour une automatisation de confiance liee a un workspace ChatGPT/Codex.
- Ne pas exposer une cle comme variable globale d'un job qui lance du code du repo.
- `CODEX_API_KEY` est propre a `codex exec`.

Permissions :

- Defaut pour un rapport : `--sandbox read-only`.
- Pour produire un patch : branche dediee, `--sandbox workspace-write`, verification humaine.
- Eviter `danger-full-access` sauf runner isole et jetable.

## Claude Code

Voie simple : `claude -p`, souvent appelee "print mode" ou "Claude -p".

Exemples :

```bash
claude -p "Explique la structure du projet"
cat app.log | claude -p "Resume les erreurs importantes"
claude -p --output-format json "Retourne un rapport court"
claude -p --output-format stream-json --verbose "Analyse ce depot"
claude -p --json-schema "$(cat schema.json)" "Retourne le rapport au schema"
```

Pour un programme plus riche, utiliser le Claude Agent SDK en Python ou TypeScript. Il expose les outils de Claude Code, les sessions, les permissions, les sorties structurees et le streaming.

Authentification :

- Claude Code peut utiliser un login Claude.ai, Claude Team/Enterprise, Console ou cloud providers selon l'organisation.
- `claude setup-token` genere un token long terme pour CI/scripts et exige un abonnement Claude.
- Le Claude Agent SDK documente surtout l'usage de `ANTHROPIC_API_KEY` ou de providers cloud.

### Caveat Claude Pro/Max, `claude -p` et Agent SDK

Point a verifier avant atelier, car Anthropic a change puis mis en pause certains choix en juin 2026 :

- Actuellement, la page d'aide Claude Agent SDK indique que le changement annonce pour le 15 juin 2026 est en pause. Pour l'instant, `claude -p`, Claude Agent SDK et les apps tierces basees sur l'Agent SDK continuent de consommer les limites d'usage de l'abonnement Claude.
- Le credit mensuel separe annonce pour l'Agent SDK n'est donc pas a presenter comme actif. La page conserve l'ancien tableau pour reference : Pro 20 USD, Max 5x 100 USD, Max 20x 200 USD, mais precise que ce plan ne prend pas effet pour l'instant.
- Pour utiliser l'abonnement, il faut que Claude Code soit authentifie avec le compte Claude Pro/Max. Si `ANTHROPIC_API_KEY` est present, Claude Code peut utiliser l'API key et facturer l'usage API au lieu de l'allocation d'abonnement.
- En mode non interactif, la precedence officielle donne priorite a `ANTHROPIC_API_KEY` avant `CLAUDE_CODE_OAUTH_TOKEN`, puis avant les credentials OAuth d'abonnement. Pour un atelier "utiliser son abonnement", verifier et retirer `ANTHROPIC_API_KEY` de l'environnement du job.
- Les usage credits Claude sont separes de l'abonnement. S'ils sont actives, ils permettent de continuer apres la limite incluse, mais a des tarifs API standards et avec paiement additionnel.
- Pour rester strictement dans l'abonnement, refuser l'option API credits quand elle apparait, surveiller `/status`, et attendre le reset des limites.

Permissions :

- Pour un audit : limiter les outils et rester en plan/lecture.
- Pour une execution non surveillee, ne pas utiliser `--dangerously-skip-permissions` par defaut.
- Fixer `--max-turns` ou `--max-budget-usd` pour borner une tache.

## OpenCode

Voie simple : `opencode run`.

Exemples :

```bash
opencode run --format json --dir /srv/atelier/projet "Analyse le depot en lecture seule"
opencode run --model anthropic/claude-sonnet-4-5 "Propose un plan de correction"
```

Pour un vrai run nocturne, creer un agent OpenCode limite en permissions, puis utiliser `--auto` seulement si les permissions non souhaitees sont explicitement refusees :

```bash
opencode run --agent nightly-audit --auto --format json "Analyse le depot"
```

Voie serveur :

```bash
OPENCODE_SERVER_PASSWORD="$OPENCODE_SERVER_PASSWORD" opencode serve --hostname 127.0.0.1 --port 4096
opencode run --attach http://localhost:4096 "Analyse le depot"
```

OpenCode peut aussi exposer une API HTTP via `opencode serve`. Garder le serveur sur `127.0.0.1` ou derriere un tunnel/proxy authentifie. Definir `OPENCODE_SERVER_PASSWORD` si un client HTTP doit s'y connecter.

## Garde-fous atelier

- Premier niveau : rapport en lecture seule.
- Deuxieme niveau : patch local sur branche jetable.
- Troisieme niveau : PR ou notification apres validation humaine.
- Jamais de run nocturne avec suppression, publication, paiement, email externe ou credential complet dans le contexte.
- Toujours journaliser : date, repo, branche, commande, sortie, exit code, chemin du log.
- Toujours borner : timeout systemd, limite de cout/tours quand disponible, taille de logs.
- Toujours rendre visible : notification n8n, mail local, Slack/Discord test ou fichier de synthese.

## Sources

- Codex non-interactif : https://developers.openai.com/codex/noninteractive
- Codex SDK : https://developers.openai.com/codex/sdk
- Variables d'environnement Codex : https://developers.openai.com/codex/environment-variables
- Reference CLI Claude Code : https://code.claude.com/docs/en/cli-reference
- Authentification Claude Code : https://code.claude.com/docs/en/authentication
- Claude Agent SDK : https://code.claude.com/docs/en/agent-sdk/overview
- Sorties structurees Claude Agent SDK : https://code.claude.com/docs/en/agent-sdk/structured-outputs
- Claude Code avec Pro/Max : https://support.claude.com/en/articles/11145838-use-claude-code-with-your-pro-or-max-plan
- Claude Agent SDK avec plan Claude : https://support.claude.com/en/articles/15036540-use-the-claude-agent-sdk-with-your-claude-plan
- Usage credits Claude : https://support.claude.com/en/articles/12429409-manage-usage-credits-for-paid-claude-plans
- OpenCode CLI : https://opencode.ai/docs/cli/
- OpenCode serveur : https://opencode.ai/docs/server/
- n8n Schedule Trigger : https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.scheduletrigger
- n8n Execute Command : https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.executecommand
- Export/import JSON n8n : https://docs.n8n.io/build/manage-workflows/export-and-import

## Prompt pour l'agent

```text
Utilise docs/08-appels-programmatiques-agents.md.
Choisis systemd timer par defaut, sauf si n8n doit orchestrer des notifications ou des validations.
Commence en lecture seule.
Ne demande jamais de secret dans le chat.
Si une commande doit modifier des fichiers, cree une branche dediee et demande une validation humaine avant activation nocturne.
```
