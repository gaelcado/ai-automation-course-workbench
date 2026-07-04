# 02 - Contexte, cleanup et transitions

`USER.md` est le carnet local du projet. Il est ignoré par git et ne doit jamais contenir de secret.

Cette page sert quand le contexte devient contradictoire, quand l'utilisateur change de chemin, ou quand le dépôt a gardé des traces d'une ancienne hypothèse.

## Les modes de contexte

| Mode | Quand l'utiliser | À garder |
|---|---|---|
| `decouverte` | objectif ou chemin encore flou | questions ouvertes, contraintes connues |
| `setup-environnement` | local/VPS/serveur en préparation | machine, accès, diagnostics, blocages |
| `serveur-valide` | la machine ou l'accès est prouvé | preuve, URL/tunnel, services, prochain pas |
| `automation-design` | automatisation en cadrage | mini brief, règles, interdits |
| `automation-test` | mock/local ou compte de test | données de test, résultats, logs |
| `activation-prudente` | vraie connexion envisagée | validations humaines, rollback, preuves |
| `archive` | piste obsolète | résumé court, raison d'abandon |

## Transition de contexte

Quand une hypothèse devient fausse, ne l'empiler pas. Remplacer l'état actif et archiver l'ancien.

Exemple : l'utilisateur a commencé en "setup serveur générique", puis utilise finalement son vrai VPS.

```text
Ancien contexte:
Nouveau contexte actif:
Preuve:
Ce qui reste utile:
Ce qui doit être oublié:
Fichier local d'archive si nécessaire:
```

## Cleanup guidé

Demander à l'agent :

```text
Utilise $setup-projet-automatisation pour nettoyer le contexte.
Lis USER.md, garde seulement l'état actif, déplace les anciennes pistes vers "Contexte à oublier ou archiver", et ne garde aucun secret.
```

Puis vérifier :

```bash
.agents/skills/setup-projet-automatisation/scripts/setup_contexte_projet.sh --cleanup
```

## Remodeler le dépôt local

Pour un dépôt public propre :

- `USER.md` reste ignoré.
- `.context-local/` et `.sessions-local/` restent ignorés.
- Les exports temporaires, logs et `.env*` restent hors git.
- Les docs publiques décrivent des chemins génériques, pas des cas propres à un apprenant.
- Les supports privés et cas spécifiques aux apprenants restent hors du dépôt public.

Pour un utilisateur qui veut repartir de zéro :

```bash
.agents/skills/reset-projet-automatisation/scripts/reset_projet_automatisation.sh --plan --mode keep-context
.agents/skills/reset-projet-automatisation/scripts/reset_projet_automatisation.sh --plan --mode wipe-all
```

`keep-context` garde les fichiers ignorés locaux. `wipe-all` efface aussi le contexte local ignoré courant.

## Avant de quitter une phase

```text
État courant:
Preuve:
Décision durable:
Ancien contexte supprimé ou archivé:
Prochain checkpoint:
```
