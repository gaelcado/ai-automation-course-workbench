---
name: cli-anything
description: Utiliser quand un logiciel, une webapp, un dépôt source ou un outil local n'est pas agent-friendly et qu'il faut évaluer, installer ou utiliser CLI-Anything pour créer, raffiner, tester ou valider un harness CLI. Cette skill locale est un pointeur vers le skill amont, pas une copie vendue dans ce dépôt.
---

# CLI-Anything

Cette skill package CLI-Anything comme ressource externe du projet. Elle ne vendore pas le dépôt amont et ne remplace pas sa méthodologie complète.

## Procédure

1. Lire `references/upstream.md` pour récupérer les pointeurs vérifiés.
2. Vérifier si le besoin justifie CLI-Anything : pas d'API propre, pas de node n8n, CLI officielle insuffisante, logiciel local ou source à rendre pilotable par agent.
3. Préférer les intégrations stables avant CLI-Anything : export/import, API, webhook, script simple, CLI officielle.
4. Si CLI-Anything est choisi, installer ou consulter le skill amont depuis ses URLs officielles avant de construire un harness.
5. Exiger des sorties machine lisibles, idéalement JSON, des commandes en dry-run pour les actions sensibles, et des tests E2E contre le vrai backend quand c'est possible.

## Limites

- Ne pas copier les fichiers du dépôt CLI-Anything dans ce dépôt sans décision explicite.
- Ne pas mettre de credentials, cookies ou tokens dans les commandes, logs, docs ou prompts.
- Ne pas utiliser un navigateur automatisé ou un harness CLI pour contourner des règles d'usage, des protections ou une validation humaine nécessaire.
