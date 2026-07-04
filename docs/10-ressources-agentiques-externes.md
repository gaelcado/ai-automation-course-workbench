# 10 - Ressources agentiques externes

Cette fiche référence les ressources externes utiles quand une automatisation dépasse les intégrations n8n classiques.

Principe de packaging : le dépôt garde seulement des pointeurs vers les projets et skills amont. Il ne copie pas leur code, leurs prompts complets ni leurs ressources internes.

## Ressources packagées

| Ressource | Skill locale | Usage |
|---|---|---|
| CLI-Anything | `$cli-anything` | Créer ou améliorer un harness CLI pour un logiciel, site ou dépôt non agent-friendly. |
| Graphify | `$graphify` | Cartographier un corpus de code, docs, PDFs, schémas ou médias avant analyse ou modification. |

## CLI-Anything

À utiliser quand les options plus stables ne suffisent pas :

```text
export/import -> API/webhook -> script simple -> CLI officielle -> CLI-Anything -> navigateur automatisé -> humain assisté
```

Pointeurs locaux :

- `.agents/skills/cli-anything/SKILL.md`
- `.agents/skills/cli-anything/references/upstream.md`

Pointeurs amont :

- Dépôt : https://github.com/HKUDS/CLI-Anything
- Skill Codex : https://github.com/HKUDS/CLI-Anything/tree/main/codex-skill
- Skills générés : https://github.com/HKUDS/CLI-Anything/tree/main/skills

Garde-fous :

- dry-run avant action sensible ;
- sortie JSON ou structurée vers n8n ;
- tests E2E contre le vrai backend quand c'est possible ;
- aucun secret dans les commandes, logs ou prompts.

## Graphify

À utiliser quand la difficulté vient de la taille ou des relations du corpus : dépendances entre modules, documentation longue, schémas, PDFs, images ou médias.

Pointeurs locaux :

- `.agents/skills/graphify/SKILL.md`
- `.agents/skills/graphify/references/upstream.md`

Pointeurs amont :

- Dépôt : https://github.com/Graphify-Labs/graphify
- Skill Codex : https://github.com/Graphify-Labs/graphify/blob/v8/graphify/skill-codex.md
- Ressources Codex : https://github.com/Graphify-Labs/graphify/tree/v8/graphify/skills/codex

Garde-fous :

- limiter le périmètre du graphe au besoin réel ;
- utiliser un graphe existant avant de relire massivement les fichiers ;
- mettre à jour le graphe après modification significative ;
- vérifier les conclusions critiques dans les fichiers sources.

## Quand ne pas les utiliser

- Si une API officielle simple existe et couvre le besoin.
- Si un export/import manuel suffit pour une première version.
- Si le workflow manipule des secrets ou données sensibles sans espace de test.
- Si l'action finale doit rester humaine : l'agent peut préparer, pas décider seul.
