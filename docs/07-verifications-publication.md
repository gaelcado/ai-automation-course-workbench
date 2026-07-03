# 07 - Vérifications avant publication

Utiliser cette page avant livraison, commit ou publication.

## Skills

```bash
for d in .agents/skills/*; do
  [ -d "$d" ] || continue
  python3 /home/gaelcado/.codex/skills/.system/skill-creator/scripts/quick_validate.py "$d" >/dev/null || exit 1
done
```

## Scripts

```bash
for f in $(find .agents/skills -path '*/scripts/*.sh' -type f | sort); do
  bash -n "$f" || exit 1
done
```

## Packaging Claude

```bash
test ! -L CLAUDE.md
test ! -L .claude/skills
cmp -s AGENTS.md CLAUDE.md
test "$(find .claude/skills -path '*/agents/openai.yaml' | wc -l)" = "0"
test "$(find .agents/skills -path '*/agents/openai.yaml' | wc -l)" = "23"
test "$(find .claude/skills -mindepth 2 -maxdepth 2 -name SKILL.md | wc -l)" = "23"
```

## Docs

Rechercher les noms propres, outils métier propres à une personne, intitulés de fiches apprenants et notes formateur. Le scan doit rester vide dans `README.md`, `AGENTS.md`, `CLAUDE.md` et `docs/`.

Les livrables personnalisés et notes formateur restent hors du dépôt public.

## Git et contexte local

```bash
git diff --check
git status --short --ignored
git check-ignore USER.md .context-local .sessions-local .env 2>/dev/null
```

Vérifier :

- `USER.md` n'est pas suivi ;
- `.context-local/`, `.sessions-local/` et `.env*` restent ignorés ;
- les docs publiques restent génériques ;
- les livrables apprenants restent hors du dépôt public.
