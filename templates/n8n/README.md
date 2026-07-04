# Templates n8n

Ces fichiers sont des workflows n8n JSON originaux, sans credentials et inactifs par defaut.

Import :

```text
n8n -> Workflows -> New -> menu ... -> Import from File
```

Ou en self-hosted :

```bash
n8n import:workflow --input=templates/n8n/agent-nightly-execute-command.json
n8n import:workflow --input=templates/n8n/agent-nightly-http-bridge.json
```

## Fichiers

- `agent-nightly-execute-command.json` : `Schedule Trigger -> Execute Command -> Code`. A utiliser seulement sur n8n self-hosted quand le CLI agent est disponible dans l'environnement qui execute n8n.
- `agent-nightly-http-bridge.json` : `Schedule Trigger -> HTTP Request -> Code`. A utiliser quand n8n appelle un petit service local ou prive qui lance le script cote serveur.
- `exemples-generiques/` : templates mock/local anonymises par famille de besoin.

Les deux templates journalisent une synthese exploitable dans l'execution n8n. Ils ne doivent pas etre actives avant adaptation du chemin de script, du endpoint, des limites et du canal de notification.

## Import du sous-dossier cas

```bash
n8n import:workflow --separate --input=templates/n8n/exemples-generiques/
```
