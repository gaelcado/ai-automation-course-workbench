# 01 - Installer et tester un environnement

Utiliser cette page quand l'utilisateur doit choisir, préparer ou vérifier son environnement : local seulement, VPS, serveur maison ou serveur existant.

La procédure détaillée vit dans les skills :

- `$setup-projet-automatisation` pour choisir le chemin, créer `USER.md`, nettoyer le contexte et décider du prochain checkpoint.
- `$installer-serveur-automatisation` pour diagnostiquer et installer une machine Linux.
- `$reset-projet-automatisation` pour revenir à l'upstream ou effacer le contexte local.

## Choix rapide

| Chemin | Choisir si | Attention |
|---|---|---|
| Local seulement | l'ordinateur reste allumé pendant les tests, aucun webhook public nécessaire | pas idéal pour tâches longues ou serveur public |
| VPS | besoin d'une machine accessible et stable | secrets, SSH, coûts, pare-feu |
| Serveur maison | besoin de garder les données chez soi | NAT, IP dynamique, électricité, sauvegardes |
| Serveur existant | une machine est déjà disponible | ne pas casser un service existant |

## Fil de travail

1. Ouvrir le dépôt avec l'agent.
2. Lancer le plan non mutant :

   ```bash
   .agents/skills/setup-projet-automatisation/scripts/setup_contexte_projet.sh --plan
   ```

3. Choisir ou confirmer le chemin.
4. Si une machine Linux est concernée, lancer sur cette machine, depuis le dépôt :

   ```bash
   .agents/skills/installer-serveur-automatisation/scripts/diagnostic_serveur.sh
   .agents/skills/installer-serveur-automatisation/scripts/installer_serveur_automatisation.sh --plan --target auto
   ```

5. N'utiliser `--apply` qu'après lecture du plan.
6. Vérifier l'accès à n8n par tunnel ou localement.
7. Mettre à jour `USER.md` avec les preuves, sans secret.
8. Lancer le cleanup de fin de phase :

   ```bash
   .agents/skills/setup-projet-automatisation/scripts/setup_contexte_projet.sh --cleanup
   ```

## Checkpoint environnement

```text
Chemin choisi:
Machine utilisée:
Commande vérifiée:
Preuve:
n8n accessible:
Mode d'accès n8n:
Agent principal:
Prochain pas:
Ancien contexte à oublier:
```

## n8n local ou serveur

- Local suffit pour apprendre, prototyper, lire un fichier, tester un workflow manuel ou préparer des données fictives.
- Un serveur devient utile pour un schedule qui tourne sans vous, un webhook, un formulaire public, un listener durable, ou un workflow qui doit survivre à votre ordinateur éteint.
- Le mode par défaut reste prudent : n8n sur `127.0.0.1`, accès par tunnel SSH, pas d'exposition publique improvisée.

## Quand passer au reset

Utiliser `$reset-projet-automatisation` si l'utilisateur veut :

- revenir à l'upstream ;
- jeter des essais locaux ;
- effacer `USER.md`, `.context-local/`, `.sessions-local/` et `.env*` ;
- repartir d'un clone comme neuf.
