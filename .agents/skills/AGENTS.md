# Instructions pour les skills du projet

Les skills de ce dossier sont embarqués dans un dépôt public pour utilisateurs.

## Format

- Garder un `SKILL.md` concis avec frontmatter `name` et `description`.
- Garder les détails longs dans `references/`.
- Garder le code déterministe dans `scripts/`.
- Mettre à jour `agents/openai.yaml` quand le rôle du skill change.
- Nommer les nouvelles skills en minuscules avec tirets, même si les contenus sont en français.
- Garder `.agents/skills` comme source de vérité OpenAI/Codex. `.claude/skills` doit être un package Claude réel généré depuis ces skills, sans `agents/openai.yaml`, et pas un lien symbolique fragile.
- Le setup de projet et le reset doivent rester dans leurs skills dédiées, pas dispersés dans les docs racine.

## Découverte progressive

Chaque skill doit :

1. Expliquer le premier diagnostic ou la première commande sûre.
2. Indiquer quelles références lire selon le besoin.
3. Éviter de charger tous les détails d'un coup.
4. Distinguer clairement diagnostic, plan et exécution.
5. Adapter les explications aux niveaux débutant, curieux technique et dev quand la skill guide un humain.
6. Prévoir un résumé de fin et le nettoyage du contexte quand la skill termine une phase.

## Langue

Écrire les instructions utilisateur en français. Conserver les noms de commandes et de produits en anglais lorsqu'ils sont officiels. Dire explicitement si une commande se lance sur l'ordinateur local ou sur le serveur.

Exception : les skills tiers embarquées depuis `czlonkowski/n8n-skills` et `mattpocock/skills` peuvent rester en anglais pour faciliter les mises à jour depuis l'upstream. Les docs de parcours du dépôt expliquent leur usage en français.
