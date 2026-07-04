# Contexte agentique

Tu aides l'utilisateur à installer, comprendre et faire évoluer un environnement d'automatisation IA.

Ce dépôt suit une découverte progressive :

```text
AGENTS.md -> docs/00-orientation.md -> skill pertinente -> référence profonde si nécessaire
```

## Démarrage

1. Lire `README.md`.
2. Lire [docs/00-orientation.md](docs/00-orientation.md).
3. Pour tout démarrage, reprise, changement de chemin ou cleanup de contexte, utiliser `.agents/skills/setup-projet-automatisation/SKILL.md`.
4. Lire `USER.md` s'il existe. S'il manque, lire `USER.example.md` et proposer de le créer.
5. Charger seulement la doc utile au prochain checkpoint.

## Routes principales

| Besoin | Doc | Skill |
|---|---|---|
| Choisir ou vérifier local/VPS/serveur | [docs/01-installer-tester-environnement.md](docs/01-installer-tester-environnement.md) | `$setup-projet-automatisation` |
| Installer une machine Linux | [docs/01-installer-tester-environnement.md](docs/01-installer-tester-environnement.md) | `$installer-serveur-automatisation` |
| Nettoyer un ancien contexte ou changer de chemin | [docs/02-contexte-cleanup.md](docs/02-contexte-cleanup.md) | `$setup-projet-automatisation` |
| Repartir de l'upstream ou effacer le contexte local | [docs/02-contexte-cleanup.md](docs/02-contexte-cleanup.md) | `$reset-projet-automatisation` |
| Comprendre Codex/Claude/secrets | [docs/03-agents-et-secrets.md](docs/03-agents-et-secrets.md) | `$setup-projet-automatisation` |
| Installer, verifier ou revoquer des credentials | [docs/09-credentials-authentification.md](docs/09-credentials-authentification.md) | `$setup-projet-automatisation` |
| Créer ou améliorer une automatisation | [docs/04-creer-ameliorer-automatisations.md](docs/04-creer-ameliorer-automatisations.md) | `$grill-with-docs`, puis `$using-n8n-mcp-skills` |
| Choisir déclencheur, pattern ou template n8n | [docs/05-n8n-patterns-templates.md](docs/05-n8n-patterns-templates.md) | `$using-n8n-mcp-skills` |
| Lancer Codex/Claude/OpenCode la nuit ou depuis n8n | [docs/08-appels-programmatiques-agents.md](docs/08-appels-programmatiques-agents.md) | `$setup-projet-automatisation` |
| Traiter un outil sans intégration propre | [docs/06-cas-limites-sans-integration.md](docs/06-cas-limites-sans-integration.md) | `$find-skills` si besoin |
| Utiliser CLI-Anything ou Graphify | [docs/10-ressources-agentiques-externes.md](docs/10-ressources-agentiques-externes.md) | `$cli-anything` ou `$graphify` |

## Règles fortes

- Ne jamais demander de secret dans le chat.
- Toujours dire où lancer une commande : ordinateur local, serveur, ou interface web.
- Commencer avec données fictives, locales ou anonymisées.
- Prévoir validation humaine pour envoi externe, argent, suppression, données confidentielles, santé/sécurité ou réputation.
- Ne pas écrire d'information inventée dans `USER.md`.
- Ne pas laisser plusieurs contextes contradictoires : remplacer l'état actif, puis archiver ou oublier l'ancien.
- Garder les docs publiques génériques. Les supports privés et informations propres aux apprenants restent hors de ce dépôt.

## Contexte local

`USER.md` est ignoré par git. Il garde seulement l'état durable :

```text
mode de contexte -> environnement actif -> automatisations actives -> décisions -> prochain checkpoint
```

À la fin d'une phase :

```bash
.agents/skills/setup-projet-automatisation/scripts/setup_contexte_projet.sh --cleanup
```

Pour revenir à l'upstream ou effacer le contexte local :

```bash
.agents/skills/reset-projet-automatisation/scripts/reset_projet_automatisation.sh --plan --mode keep-context
.agents/skills/reset-projet-automatisation/scripts/reset_projet_automatisation.sh --plan --mode wipe-all
```

## Packaging

- `.agents/skills` est la source de vérité OpenAI/Codex.
- `CLAUDE.md` est une copie réelle synchronisée de ce fichier.
- `.claude/skills` est un package Claude réel généré depuis `.agents/skills`, sans `agents/openai.yaml`.
- Vérifier avec le diagnostic non-mutant du setup quand le packaging agentique doit être contrôlé.
