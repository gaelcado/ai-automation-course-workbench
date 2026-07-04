---
name: graphify
description: Utiliser quand il faut cartographier ou interroger un dépôt, dossier de code, documentation, schémas, PDFs, images ou médias avant analyse ou modification, en s'appuyant sur Graphify et son skill Codex amont. Cette skill locale est un pointeur vers Graphify, pas une copie du projet.
---

# Graphify

Cette skill package Graphify comme ressource externe du projet. Elle sert à orienter l'agent vers le skill amont et à rappeler quand Graphify est le bon outil.

## Procédure

1. Lire `references/upstream.md` pour récupérer les pointeurs vérifiés.
2. Utiliser Graphify quand la question dépend de relations entre fichiers, modules, docs ou artefacts, ou quand un dossier est trop large pour être compris fichier par fichier.
3. Si `graphify-out/graph.json` existe déjà dans le projet cible, privilégier les requêtes `graphify query`, `graphify path` ou `graphify explain` avant de relire beaucoup de fichiers.
4. Si aucun graphe n'existe, installer ou consulter le skill amont, puis générer le graphe sur le périmètre utile, pas nécessairement sur tout le dépôt.
5. Après modification significative du code ou des docs, proposer une mise à jour du graphe.

## Limites

- Ne pas vendor le dépôt Graphify dans ce repo.
- Ne pas envoyer de secrets ou données confidentielles à des services externes sans accord explicite.
- Ne pas considérer le graphe comme vérité absolue : l'utiliser comme carte de navigation, puis vérifier dans les fichiers sources critiques.
