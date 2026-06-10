#!/bin/bash
# Publish the teach kit to journeykits.ai
# Usage: JOURNEY_API_KEY=<key> ./publish-teach.sh
set -euo pipefail

if [ -z "${JOURNEY_API_KEY:-}" ]; then
  echo "Set JOURNEY_API_KEY first (find it on your laptop or create one at journeykits.ai/console)"
  exit 1
fi

DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DIR="$DIR/../skills/teach"

python3 - "$DIR" "$SKILLS_DIR" << 'EOF'
import json, os, sys, urllib.request

kit_dir, skills_dir = sys.argv[1], sys.argv[2]
kit_doc = open(os.path.join(kit_dir, "teach", "kit.md")).read()

skill_files = {}
for f in ["SKILL.md", "MISSION-FORMAT.md", "RESOURCES-FORMAT.md",
          "LEARNING-RECORD-FORMAT.md", "GLOSSARY-FORMAT.md", "LICENSE"]:
    p = os.path.join(skills_dir, f)
    if os.path.exists(p):
        skill_files[f"skills/teach/{f}"] = open(p).read()

# manifest mirrors the kit.md frontmatter (registry parses frontmatter as source of truth)
body = {
    "bundle": {"manifest": {}, "kitDoc": kit_doc, "skillFiles": skill_files},
    "author": "Samin Yasar",
    "visibility": "public",
    "releaseNotes": "Initial release: Matt Pocock's teach skill (MIT) packaged as a Journey kit.",
}

req = urllib.request.Request(
    "https://www.journeykits.ai/api/kits/import",
    data=json.dumps(body).encode(),
    headers={"Content-Type": "application/json",
             "Authorization": f"Bearer {os.environ['JOURNEY_API_KEY']}"},
    method="POST")
try:
    with urllib.request.urlopen(req) as r:
        print(json.dumps(json.load(r), indent=1))
except urllib.error.HTTPError as e:
    print(f"HTTP {e.code}:", e.read().decode())
    sys.exit(1)
EOF
