# 04 - Créer et améliorer des automatisations

Utiliser cette page quand l'environnement est utilisable ou quand l'automatisation peut être prototypée en local.

## Point de départ

```text
Objectif:
Utilisateur final:
Entrée:
Sortie:
Déclencheur envisagé:
Transformation déterministe:
Rôle IA:
Validation humaine:
Mode test/mock:
Actions interdites:
```

Si le besoin est flou, utiliser `$grill-with-docs` pour clarifier le vocabulaire dans `CONTEXT.md` et créer des ADR seulement pour les décisions durables.

## Pattern par défaut

```text
données fictives/locales -> déclencheur contrôlé -> validation -> transformation -> IA si utile -> revue humaine -> action/log
```

Règles :

- construire mock/local avant les vrais comptes ;
- choisir un déclencheur contrôlable ;
- séparer règles déterministes et génération IA ;
- ajouter validation humaine avant tout effet sensible ;
- journaliser ce qui permet de reprendre ou corriger ;
- activer seulement après test contrôlé et accord humain.

## Où mettre quoi

| Élément | Rôle |
|---|---|
| n8n | déclencheurs, orchestration, credentials, connecteurs, notifications |
| scripts | parsing, validation, calcul, déduplication, logs |
| agent | cadrage, génération de code, explication, revue, rédaction |
| Git | versionner contexte public, scripts, exports nettoyés |
| `USER.md` | état local durable, sans secret |
| `CONTEXT.md` | vocabulaire métier stabilisé si `$grill-with-docs` est utilisé |

## Travailler avec n8n

Avant de construire, modifier, valider ou déboguer un workflow n8n :

```text
$using-n8n-mcp-skills
```

Cette skill route vers les skills spécialisées : expressions, nodes, validation, Code node, subworkflows, erreurs, agents, fichiers binaires, self-hosting avancé.

`n8n-mcp` est optionnel mais utile pour lire, créer, valider et tester les workflows directement depuis l'agent. Sans MCP, les skills restent utiles comme guides de conception et de revue.

## Clôture d'une automatisation

```text
Automatisation:
Statut:
Déclencheur:
Mode test/mock:
Workflow n8n:
Validation humaine:
Secrets nécessaires:
Cas limites:
Actions interdites:
Logs/preuves:
Prochain checkpoint:
Ancien contexte à oublier:
```
