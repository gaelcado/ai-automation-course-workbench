# 03 - Agents et secrets

Cette page regroupe les choix Codex/Claude et les règles d'authentification. Les détails d'installation sont dans les skills.

## Surfaces agentiques

| Surface | Utile pour | Attention |
|---|---|---|
| Codex app | travailler dans le repo, inspecter, modifier, valider | garder les secrets hors chat |
| Codex CLI | lancer des tâches depuis terminal ou serveur | vérifier le dossier courant |
| Claude Code | travailler dans le repo avec package `.claude/skills` | `.claude/skills` est un dossier réel généré |
| Remote Control / app | suivre une session distante | ne remplace pas SSH, permissions et logs |
| n8n | orchestrer triggers, credentials, connecteurs, notifications | ne pas porter seul la logique critique |
| scripts | valider, transformer, calculer, journaliser | tests et logs nécessaires |

## Secrets

Ne jamais mettre dans un prompt :

- token ;
- clé API ;
- mot de passe ;
- clé SSH privée ;
- cookie ;
- secret OAuth ;
- contenu complet d'un credential.

Bons chemins :

- navigateur local habituel ;
- device-code officiel ;
- CLI officiel ;
- credentials n8n ;
- gestionnaire de secrets ;
- fichier `.env` ignoré par git avec permissions limitées.

## n8n et OAuth

- Ouvrir n8n par tunnel SSH ou localement.
- Créer les credentials dans l'interface n8n.
- Tester avec compte de test quand c'est possible.
- Ne jamais recopier le secret OAuth dans `USER.md`, un prompt, ou un node Set.

## Packaging Claude / OpenAI

- `.agents/skills` est la source de vérité pour OpenAI/Codex.
- `agents/openai.yaml` reste dans `.agents/skills`.
- `.claude/skills` est un package réel généré depuis `.agents/skills`.
- `.claude/skills` ne contient pas `agents/openai.yaml`.
- `CLAUDE.md` est une copie réelle synchronisée de `AGENTS.md`, pas un lien symbolique.

Vérifier :

```bash
.agents/skills/setup-projet-automatisation/scripts/setup_contexte_projet.sh --plan
```
