#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: bash install-pack.sh /absolute/path/to/existing-project" >&2
  exit 2
fi

source_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
target_arg="$1"

if [[ ! -d "$target_arg" ]]; then
  echo "Target project folder does not exist: $target_arg" >&2
  exit 1
fi

target_root="$(cd -- "$target_arg" && pwd)"

case "$target_root/" in
  "$source_root/"*)
    echo "Target must not be inside the pack repository." >&2
    exit 1
    ;;
esac

case "$source_root/" in
  "$target_root/"*)
    echo "Target must not contain the pack repository." >&2
    exit 1
    ;;
esac

copied=0
skipped=0
copy_folders=(
  ".agents/agents"
  ".agents/skills"
  "motion-graphics-intelligence"
)
excluded_skills=(
  "remotion-best-practices"
  "remotion-markup"
  "remotion-maps"
  "remotion-render"
  "remotion-interactivity"
)

for folder in "${copy_folders[@]}"; do
  source_folder="$source_root/$folder"
  if [[ ! -d "$source_folder" ]]; then
    echo "Required pack folder is missing: $source_folder" >&2
    exit 1
  fi

  while IFS= read -r -d '' source_file; do
    relative_path="${source_file#"$source_root/"}"
    excluded=false
    if [[ "$folder" == ".agents/skills" ]]; then
      skill_relative="${relative_path#".agents/skills/"}"
      skill_name="${skill_relative%%/*}"
      for excluded_skill in "${excluded_skills[@]}"; do
        if [[ "$skill_name" == "$excluded_skill" ]]; then
          excluded=true
          break
        fi
      done
    fi
    if [[ "$excluded" == true ]]; then
      continue
    fi

    destination="$target_root/$relative_path"
    if [[ -e "$destination" ]]; then
      ((skipped += 1))
      continue
    fi

    mkdir -p "$(dirname "$destination")"
    cp -p "$source_file" "$destination"
    ((copied += 1))
  done < <(find "$source_folder" -type f -print0)
done

source_rules="$source_root/AGENTS.md"
target_rules="$target_root/AGENTS.md"
if [[ -e "$target_rules" ]]; then
  echo "Warning: target already has AGENTS.md; it was not overwritten. Merge pack rules manually if needed." >&2
  ((skipped += 1))
else
  cp -p "$source_rules" "$target_rules"
  ((copied += 1))
fi

echo "Pack installation complete. Files copied: $copied. Existing files skipped: $skipped."
echo "Maintenance documentation and GitHub reports were not copied."
echo "Remotion upstream skill folders were skipped pending licence confirmation."
