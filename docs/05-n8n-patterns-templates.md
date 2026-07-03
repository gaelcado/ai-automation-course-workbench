# 05 - n8n : déclencheurs, patterns et templates

Cette page sert à choisir un déclencheur, un pattern de fiabilité ou un template générique. Les cas apprenants spécifiques vivent hors du dépôt public.

## Déclencheurs rapides

| Situation | Déclencheur conseillé | Garde-fou |
|---|---|---|
| Découverte ou prototype | Manual Trigger | données fictives |
| Tâche à heure fixe | Schedule Trigger | timezone, idempotence |
| Script serveur simple | timer systemd | logs visibles |
| Événement externe | Webhook | validation payload, URL protégée |
| Saisie humaine | Form Trigger | champs requis, auth si nécessaire |
| Message conversationnel | Chat Trigger | accès privé, coût surveillé |
| App connectée | App trigger | compte test, filtre strict |
| Nouveau mail | IMAP/Gmail trigger | éviter les boucles |
| Fichier arrivé | Local File Trigger | hash, dossier test |
| Réutilisation | Execute Sub-workflow Trigger | contrat entrée/sortie |
| Erreur | Error Trigger | notifier et journaliser |
| Outils pour agent | MCP Server Trigger | auth et outils limités |

Commencer par le déclencheur le plus contrôlable :

```text
manuel -> mock/local -> compte de test -> déclencheur réel -> activation validée
```

## Patterns fiables

| Pattern | Forme |
|---|---|
| Brouillon contrôlé | Manual Trigger -> données fictives -> transformation -> sortie lisible -> validation |
| Formulaire | Form Trigger -> validation champs -> enrichissement -> brouillon -> revue |
| Événement externe | Webhook/App Trigger -> vérifier payload -> déduplication -> traitement -> log |
| Tâche planifiée | Schedule Trigger -> lire source -> filtrer nouveautés -> traiter -> journaliser |
| IA contrôlée | entrée vérifiée -> contexte utile -> IA -> score/confiance -> validation humaine |
| Sous-workflow | workflow principal -> sous-workflow réutilisable -> sortie structurée |
| Erreur | Error Trigger -> lien execution -> notification -> tri humain |

## Fiabilité pratique

- Définir une clé de déduplication : ID email, ID webhook, hash de fichier, URL + date, ID métier.
- Éviter les actions "ajouter sans vérifier".
- Prévoir retries et timeouts.
- Ne pas réessayer une action qui facture, publie ou envoie sans clé idempotente.
- Garder des logs utiles : déclencheur, décision, action faite ou bloquée, où regarder.
- Ne pas loguer de secrets.

## Templates n8n

Un template sert à comprendre un pattern, pas à copier une automatisation complète.

```text
problème proche -> déclencheur comparable -> retirer credentials/actions réelles -> mock/local -> adaptation
```

Familles utiles pour tous :

| Famille | Pourquoi regarder |
|---|---|
| Formulaire vers traitement | intake, demande interne, ticket |
| Email vers brouillon | classification, résumé, réponse à valider |
| CSV/Sheet vers synthèse | excellent mock/local |
| Rapport planifié | timezone, logs, idempotence |
| Webhook vers validation | payload, réponse, action contrôlée |
| Notification d'erreur | observabilité |
| Déduplication | mails, annonces, fichiers, webhooks |
| Sous-workflow | contrats réutilisables |
| AI Agent limité | outils autorisés, contrôle humain |

Sources :

- Templates n8n : https://n8n.io/workflows/
- Utiliser des templates : https://docs.n8n.io/build/ways-of-building-workflows/use-templates/
- Export/import JSON : https://docs.n8n.io/build/manage-workflows/export-and-import/

## Prompt pour l'agent

```text
Utilise docs/05-n8n-patterns-templates.md.
Choisis le déclencheur le moins risqué.
Si un template est utile, adapte son pattern en mock/local et retire toute action réelle.
Avant n8n, utilise $using-n8n-mcp-skills.
```
