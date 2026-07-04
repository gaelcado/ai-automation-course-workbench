# Serveur d'automatisation IA

Ce dépôt est un contexte de travail pour construire un environnement d'automatisation avec un agent local comme Codex ou Claude.

Il guide deux axes :

```text
installer et tester un environnement -> créer, améliorer et activer des automatisations
```

L'objectif est de rendre chaque étape lisible : ce qui tourne sur votre ordinateur, ce qui tourne sur un serveur, ce qui doit rester privé, et ce que l'IA peut réellement faire à votre place.

## Démarrage rapide

Ouvrez ce dossier avec Codex, Claude ou un autre agent, puis donnez-lui :

```text
Utilise ce dépôt comme contexte.
Commence par README.md, AGENTS.md et docs/00-orientation.md.
Puis utilise $setup-projet-automatisation pour comprendre mon objectif, mon niveau, mon point de départ et créer ou nettoyer USER.md sans secret.
```

Le dépôt est organisé pour que l'agent découvre progressivement :

```text
AGENTS.md -> docs/00-orientation.md -> skills -> références profondes
```

## Les deux axes

### Installer et tester un environnement

Utilisez cet axe pour choisir local/VPS/serveur maison/serveur existant, établir SSH, installer n8n, ouvrir un tunnel, vérifier les services et authentifier sans fuite de secrets.

Point d'entrée : [docs/01-installer-tester-environnement.md](docs/01-installer-tester-environnement.md).

Skills : `$setup-projet-automatisation`, puis `$installer-serveur-automatisation` si une machine Linux doit être préparée.

### Créer et améliorer des automatisations

Utilisez cet axe quand l'instance n8n est accessible, ou quand l'automatisation peut être prototypée localement. Le but : brief court, déclencheur choisi, mock/local, test, garde-fous, activation seulement après accord humain.

Point d'entrée : [docs/04-creer-ameliorer-automatisations.md](docs/04-creer-ameliorer-automatisations.md).

Docs utiles au moment voulu :

- [docs/05-n8n-patterns-templates.md](docs/05-n8n-patterns-templates.md) pour déclencheurs, patterns et templates génériques.
- [docs/06-cas-limites-sans-integration.md](docs/06-cas-limites-sans-integration.md) pour webapps, sites ou logiciels sans intégration propre.

Skills : `$grill-me`, `$grill-with-docs`, `$using-n8n-mcp-skills`.

## Contexte local

`USER.md` est le carnet de bord local du projet. Il est créé depuis [USER.example.md](USER.example.md) et ignoré par git.

Il peut noter :

- votre niveau et vos préférences d'explication ;
- le mode de contexte actuel ;
- le chemin choisi : local, VPS, serveur maison ou serveur existant ;
- les preuves d'accès et commandes validées ;
- les services installés ;
- les automatisations en cours ;
- les décisions encore vraies ;
- ce qui doit être oublié ou archivé.

N'y mettez jamais de clé API, token, mot de passe, clé SSH privée, secret OAuth ou cookie de session.

Quand une piste devient obsolète, l'agent doit la supprimer de l'état actif, la condenser ou l'archiver localement. Voir [docs/02-contexte-cleanup.md](docs/02-contexte-cleanup.md).

Pour repartir de zéro, invoquez `$reset-projet-automatisation`.

## Règles de sécurité

- Les secrets se saisissent dans un navigateur habituel, un flux device-code officiel, un CLI officiel, un gestionnaire de secrets ou l'interface n8n.
- n8n reste en `127.0.0.1` par défaut. On y accède via un tunnel, pas en l'exposant publiquement pour aller plus vite.
- Les premières automatisations utilisent des données fictives, locales ou anonymisées.
- Toute action sensible doit prévoir une validation humaine : envoi externe, argent, suppression, données confidentielles, réputation.

## Documentation

- [Orientation progressive](docs/00-orientation.md)
- [Installer et tester un environnement](docs/01-installer-tester-environnement.md)
- [Contexte, cleanup et transitions](docs/02-contexte-cleanup.md)
- [Agents et secrets](docs/03-agents-et-secrets.md)
- [Créer et améliorer des automatisations](docs/04-creer-ameliorer-automatisations.md)
- [n8n : déclencheurs, patterns et templates](docs/05-n8n-patterns-templates.md)
- [Cas limites sans intégration propre](docs/06-cas-limites-sans-integration.md)
- [Appels programmatiques d'agents](docs/08-appels-programmatiques-agents.md)
- [Credentials et authentification](docs/09-credentials-authentification.md)
- [Ressources agentiques externes](docs/10-ressources-agentiques-externes.md)
- [Glossaire](docs/glossaire.md)

## Templates importables

- [templates/n8n](templates/n8n) contient des workflows n8n JSON originaux, inactifs par défaut, sans credentials.
- [templates/n8n/exemples-generiques](templates/n8n/exemples-generiques) contient les templates mock/local anonymisés par famille de besoin.

## Skills principales

- `$setup-projet-automatisation` : entrée du dépôt, choix du chemin, contexte local, cleanup.
- `$installer-serveur-automatisation` : diagnostic et installation d'une machine Linux d'automatisation.
- `$reset-projet-automatisation` : retour à l'upstream avec garde-fous.
- `$grill-me` : challenge rapide d'un brief.
- `$grill-with-docs` : challenge avec `CONTEXT.md` et ADR optionnelles.
- `$find-skills` : découverte de skills complémentaires.
- `$cli-anything` : pointeur vers CLI-Anything pour créer ou améliorer un harness CLI.
- `$graphify` : pointeur vers Graphify pour cartographier un corpus avant analyse.
- `$using-n8n-mcp-skills` : routeur du pack de skills n8n.
- `$n8n-self-hosting` : déploiement production Docker/Caddy avancé, pas le chemin local par défaut.
