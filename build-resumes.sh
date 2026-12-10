#!/usr/bin/env bash
set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
output_dir="$root_dir/output"
tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

cp "$root_dir/resume.typ" "$root_dir/projects.typ" "$tmp_dir/"
cp -R "$root_dir/template" "$tmp_dir/template"
mkdir -p "$output_dir"

typst compile "$tmp_dir/resume.typ" "$output_dir/Jinay_Patel_Resume.pdf"
sed '/^== Education$/,/^== Experience$/{ /^== Experience$/!d }' "$tmp_dir/resume.typ" | sed '${s/$/\n\n== Education\n\n#edu(\n  institution: "University of Waterloo",\n  degree: "Bachelor of Computer Engineering",\n)/}' > "$tmp_dir/resume-ww.typ"
typst compile "$tmp_dir/resume-ww.typ" "$output_dir/Jinay_Patel_Resume_Waterlooworks.pdf"
