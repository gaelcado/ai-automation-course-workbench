#!/usr/bin/env bash
set -Eeuo pipefail

MODE=""

usage() {
  cat <<'USAGE'
Usage :
  setup_contexte_projet.sh --plan
  setup_contexte_projet.sh --apply
  setup_contexte_projet.sh --cleanup

--plan    Affiche l'etat et les actions possibles sans rien modifier.
--apply   Cree le contexte local manquant et synchronise les fichiers Claude.
--cleanup Verifie la fin de setup et imprime les points a condenser.
USAGE
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --plan) MODE="plan"; shift ;;
    --apply) MODE="apply"; shift ;;
    --cleanup) MODE="cleanup"; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Argument inconnu : $1" >&2; usage >&2; exit 2 ;;
  esac
done

[ -n "$MODE" ] || { usage >&2; exit 2; }

root="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
cd "$root"

say() {
  printf '==> %s\n' "$*"
}

status_file() {
  local path="$1"
  if [ -e "$path" ] || [ -L "$path" ]; then
    printf 'ok: %s\n' "$path"
  else
    printf 'manquant: %s\n' "$path"
  fi
}

ensure_user_md() {
  if [ -e USER.md ]; then
    say "USER.md existe deja"
    return
  fi

  if [ "$MODE" = "plan" ]; then
    printf '[plan] cp USER.example.md USER.md\n'
    return
  fi

  cp USER.example.md USER.md
  say "USER.md cree depuis USER.example.md"
}

ensure_claude_md() {
  if [ -L CLAUDE.md ]; then
    if [ "$MODE" = "plan" ]; then
      printf '[plan] remplacer le lien CLAUDE.md par une copie reelle de AGENTS.md\n'
      return
    fi
    rm CLAUDE.md
    cp AGENTS.md CLAUDE.md
    say "CLAUDE.md remplace par une copie reelle de AGENTS.md"
    return
  fi

  if [ ! -e CLAUDE.md ]; then
    if [ "$MODE" = "plan" ]; then
      printf '[plan] cp AGENTS.md CLAUDE.md\n'
      return
    fi
    cp AGENTS.md CLAUDE.md
    say "CLAUDE.md cree depuis AGENTS.md"
    return
  fi

  if cmp -s AGENTS.md CLAUDE.md; then
    say "CLAUDE.md est une copie synchronisee de AGENTS.md"
  elif [ "$MODE" = "plan" ]; then
    printf '[plan] resynchroniser CLAUDE.md depuis AGENTS.md\n'
  else
    cp AGENTS.md CLAUDE.md
    say "CLAUDE.md resynchronise depuis AGENTS.md"
  fi
}

sync_claude_skills() {
  local src=".agents/skills"
  local dest=".claude/skills"

  if [ -L "$dest" ]; then
    if [ "$MODE" = "plan" ]; then
      printf '[plan] remplacer le lien .claude/skills par une copie reelle des skills\n'
      return
    fi
    rm "$dest"
  elif [ -e "$dest" ] && [ ! -d "$dest" ]; then
    printf 'attention: .claude/skills existe mais ce n est pas un dossier\n' >&2
    return
  fi

  if [ "$MODE" = "plan" ]; then
    if [ ! -d "$dest" ]; then
      printf '[plan] mkdir -p .claude/skills && generer le package Claude depuis .agents/skills\n'
    elif claude_skills_package_matches "$src" "$dest"; then
      say ".claude/skills est synchronise comme package Claude"
    else
      printf '[plan] regenerer .claude/skills depuis .agents/skills\n'
    fi
    return
  fi

  build_claude_skills_package "$src" "$dest"
  say ".claude/skills regenere comme package Claude depuis .agents/skills"
}

build_claude_skills_package() {
  local src="$1"
  local dest="$2"

  mkdir -p "$(dirname "$dest")"
  rm -rf "$dest"
  mkdir -p "$dest"
  find "$src" -mindepth 1 -maxdepth 1 -type d -exec cp -a {} "$dest"/ \;
  find "$dest" -type d -name agents -prune -exec rm -rf {} +

  if [ -f "$dest/grill-with-docs/SKILL.md" ] && ! grep -q '^disable-model-invocation:' "$dest/grill-with-docs/SKILL.md"; then
    sed -i '/^description:/a disable-model-invocation: true' "$dest/grill-with-docs/SKILL.md"
  fi
}

claude_skills_package_matches() {
  local src="$1"
  local dest="$2"
  local tmp
  tmp="$(mktemp -d)"
  build_claude_skills_package "$src" "$tmp/skills"
  diff -qr "$tmp/skills" "$dest" >/dev/null 2>&1
  local result=$?
  rm -rf "$tmp"
  return "$result"
}

print_state() {
  say "Etat du depot"
  printf 'racine: %s\n' "$root"
  status_file README.md
  status_file AGENTS.md
  status_file CLAUDE.md
  status_file USER.example.md
  status_file USER.md
  status_file docs/00-orientation.md
  status_file docs/01-installer-tester-environnement.md
  status_file docs/02-contexte-cleanup.md
  status_file docs/04-creer-ameliorer-automatisations.md
  status_file .agents/skills/setup-projet-automatisation/SKILL.md
  status_file .agents/skills/installer-serveur-automatisation/SKILL.md
  status_file .agents/skills/reset-projet-automatisation/SKILL.md

  say "Packaging agentique"
  if [ -L CLAUDE.md ]; then
    printf 'CLAUDE.md -> %s\n' "$(readlink CLAUDE.md)"
  elif [ -e CLAUDE.md ]; then
    printf 'CLAUDE.md: fichier reel\n'
  else
    printf 'CLAUDE.md: manquant\n'
  fi
  if [ -L .claude/skills ]; then
    printf '.claude/skills -> %s\n' "$(readlink .claude/skills)"
  elif [ -d .claude/skills ]; then
    printf '.claude/skills: dossier reel (%s skills)\n' "$(find .claude/skills -mindepth 2 -maxdepth 2 -name SKILL.md | wc -l)"
  else
    printf '.claude/skills: manquant\n'
  fi

  say "Git"
  git status --short || true
}

print_next_steps() {
  cat <<'EOF'

== Prochain checkpoint humain/agent ==
1. Poser les questions manquantes avant de personnaliser USER.md.
2. Noter dans USER.md seulement les informations confirmees : niveau, objectif, chemin choisi, prochain checkpoint.
3. Choisir la suite :
   - installer ou tester un environnement : docs/01-installer-tester-environnement.md
   - nettoyer une transition de contexte : docs/02-contexte-cleanup.md
   - creer ou ameliorer une automatisation : docs/04-creer-ameliorer-automatisations.md, puis docs/05-n8n-patterns-templates.md au moment utile
   - machine Linux prete : $installer-serveur-automatisation
4. En fin de phase, relancer :
   .agents/skills/setup-projet-automatisation/scripts/setup_contexte_projet.sh --cleanup
EOF
}

cleanup_report() {
  print_state
  cat <<'EOF'

== Cleanup de fin de setup ==
Verifier USER.md :
- Etat courant rempli et court.
- Mode de contexte actif clair : decouverte / setup-environnement / serveur-valide / automation-design / automation-test / activation-prudente / archive.
- Chemin choisi unique : local / VPS / serveur maison / serveur existant.
- Prochain checkpoint explicite.
- Transition nettoyee : l'ancien chemin ou ancienne hypothese ne reste pas dans l'etat actif.
- Aucune information inventee : les champs non confirmes restent "a confirmer".
- Anciennes pistes supprimees, condensees, ou notees dans "Contexte a oublier ou archiver".
- Aucun secret, token, mot de passe, cle privee, cookie ou credential.

Verifier git :
- USER.md doit rester ignore.
- .context-local/ et .sessions-local/ doivent rester ignores.
- Les changements publics doivent concerner seulement docs, skills, scripts ou contexte partageable.
EOF
}

case "$MODE" in
  plan)
    print_state
    ensure_user_md
    ensure_claude_md
    sync_claude_skills
    print_next_steps
    ;;
  apply)
    ensure_user_md
    ensure_claude_md
    sync_claude_skills
    print_state
    print_next_steps
    ;;
  cleanup)
    cleanup_report
    ;;
esac
