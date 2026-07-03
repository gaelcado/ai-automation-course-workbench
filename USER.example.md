# USER - contexte vivant local

Ce fichier est un modèle. Copiez-le en `USER.md` ou demandez à votre agent de le faire.

`USER.md` est ignoré par git : il sert de carnet de bord local et personnel. Il aide l'agent à personnaliser l'accompagnement sans redemander les mêmes informations.

Gardez-le factuel, court et utile. Ne mettez jamais de secret dedans.

## État courant

Cette section doit rester courte. Elle remplace les anciens états quand le projet avance.

```text
Dernière mise à jour:
Mode de contexte:
Prochain checkpoint:
Blocage principal:
```

Modes possibles : `decouverte`, `setup-environnement`, `serveur-valide`, `automation-design`, `automation-test`, `activation-prudente`, `archive`.

## Profil

- Niveau actuel : à confirmer
- Style d'explication préféré : à confirmer
- Système local : à confirmer
- Agent utilisé : à confirmer

Options possibles pour le niveau : débutant, curieux technique, dev.
Options possibles pour l'agent : Codex, Claude, autre.

## Objectif principal

```text
À compléter : quel résultat concret voulez-vous obtenir ?
```

## Chemin choisi

- Chemin : à confirmer
- Fournisseur ou machine : à confirmer
- OS serveur : à confirmer
- Accès SSH validé : non
- Alias SSH : aucun

Options possibles pour le chemin : local seulement, VPS, serveur maison, serveur existant.

## Environnement actif

Ne garder ici que l'environnement réellement utilisé maintenant. Si une hypothèse change, déplacer l'ancienne dans `Contexte à oublier ou archiver`.

```text
Machine active:
Mode d'accès:
n8n:
URL locale ou tunnel:
Preuve de fonctionnement:
Dernier diagnostic:
```

## Décisions actives

Ne garder ici que les décisions encore vraies.

```text
Décision:
Raison:
Preuve:
Date:
```

## Services et outils

```text
GitHub CLI:
Node/nvm:
n8n:
n8n-mcp:
Codex CLI:
Claude Code:
systemd utilisateur:
tunnel SSH:
Pack skills n8n:
```

## Authentifications

Noter uniquement les statuts, jamais les secrets.

```text
GitHub:
Codex/OpenAI:
Claude:
n8n owner:
Google/Microsoft/Airtable/Twilio/autre:
```

## Automatisations

Pour chaque automatisation, garder une fiche courte.

À remplir dès le départ :

```text
Nom:
Objectif:
Entrée:
Sortie:
Validation humaine:
Déclencheur:
Mode test/mock:
Actions interdites:
Statut:
```

À compléter quand le workflow se précise :

```text
Rôle script:
Rôle IA:
Fréquence:
Secrets nécessaires:
Cas limites:
Workflow n8n:
Validation n8n:
Activation:
```

Si `$grill-with-docs` a été utilisé, noter seulement l'état durable :

```text
CONTEXT.md:
ADR créées:
Termes métier stabilisés:
```

## Contexte à oublier ou archiver

Utilisez cette section quand une ancienne piste est abandonnée. L'agent doit ensuite enlever ou condenser ce contexte dans les sections actives.

Exemples : ancien serveur de test remplacé par le vrai VPS, chemin local remplacé par serveur, automatisation abandonnée, faux credential de test, hypothèse de fournisseur qui n'est plus vraie.

```text
Élément obsolète:
Pourquoi:
Action: supprimer / condenser / garder en archive locale
```

## Transitions importantes

Garder seulement les transitions qui expliquent l'état actuel. Quand cette section devient longue, condenser.

```text
Date:
Ancien contexte:
Nouveau contexte actif:
Preuve:
Ce qui a été supprimé de l'état actif:
```

## Règles personnelles

```text
Actions interdites:
Comptes à ne pas connecter:
Données sensibles:
Niveau d'autonomie autorisé à l'agent:
```

## Journal de décisions

Ce journal doit rester condensé. Quand il devient long, demander à l'agent de le résumer en décisions actives et d'archiver le détail dans un fichier local ignoré.

```text
AAAA-MM-JJ - Décision - Preuve ou raison
```
