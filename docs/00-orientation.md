# 00 - Orientation progressive

Cette page est le routeur des docs. L'agent doit la lire après `README.md`, puis charger seulement la page utile au prochain checkpoint.

```text
AGENTS.md -> docs/00-orientation.md -> skill pertinente -> référence profonde si nécessaire
```

## Choisir le chemin

| Situation | Lire | Skill principale |
|---|---|---|
| Premier démarrage, reprise, doute sur le chemin | [02-contexte-cleanup.md](02-contexte-cleanup.md) | `$setup-projet-automatisation` |
| Installer ou vérifier une machine Linux | [01-installer-tester-environnement.md](01-installer-tester-environnement.md) | `$installer-serveur-automatisation` |
| Rester local sans serveur | [01-installer-tester-environnement.md](01-installer-tester-environnement.md) | `$setup-projet-automatisation` |
| Comprendre Codex, Claude, secrets, OAuth | [03-agents-et-secrets.md](03-agents-et-secrets.md) | `$setup-projet-automatisation` |
| Installer, verifier ou revoquer des credentials | [09-credentials-authentification.md](09-credentials-authentification.md) | `$setup-projet-automatisation` |
| Créer ou améliorer une automatisation | [04-creer-ameliorer-automatisations.md](04-creer-ameliorer-automatisations.md) | `$grill-with-docs`, puis `$using-n8n-mcp-skills` |
| Choisir déclencheur, pattern n8n ou template | [05-n8n-patterns-templates.md](05-n8n-patterns-templates.md) | `$using-n8n-mcp-skills` |
| Lancer Codex/Claude/OpenCode la nuit ou depuis n8n | [08-appels-programmatiques-agents.md](08-appels-programmatiques-agents.md) | `$setup-projet-automatisation` |
| Site ou logiciel sans intégration propre | [06-cas-limites-sans-integration.md](06-cas-limites-sans-integration.md) | `$find-skills` si une skill dédiée manque |
| Ressources externes CLI-Anything ou Graphify | [10-ressources-agentiques-externes.md](10-ressources-agentiques-externes.md) | `$cli-anything` ou `$graphify` |

## Deux axes

### Installer et tester un environnement

But : savoir où tourne quoi, vérifier l'accès, garder les secrets hors chat, et prouver que l'environnement est utilisable.

Sortie minimale :

```text
Chemin:
Machine:
Accès:
n8n:
Agent:
Preuve:
Prochain checkpoint:
```

### Créer et améliorer des automatisations

But : passer d'une idée à un workflow testable, puis à une activation prudente.

Sortie minimale :

```text
Objectif:
Entrée:
Déclencheur:
Transformation déterministe:
Rôle IA:
Sortie:
Validation humaine:
Mode test/mock:
Actions interdites:
```

## Règles de découverte

- Ne pas ouvrir toutes les docs au début.
- Ne pas recopier les docs dans `USER.md`.
- Garder `AGENTS.md` court : il route vers cette page et vers les skills.
- Mettre les procédures détaillées dans les skills ou leurs références.
- Mettre le contexte personnel dans `USER.md`, jamais dans les docs publiques.
- Mettre les supports privés et cas spécifiques aux apprenants hors du dépôt public. Les exemples publics doivent rester génériques et anonymisés.
