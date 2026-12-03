#!/usr/bin/env bash
# Claude skill'ini (tek kaynak) Gemini/Antigravity kopyalarına aktarır.
# Kullanım: repo kökünde  bash gemini/sync.sh
set -euo pipefail
cd "$(dirname "$0")/.."
SRC=.claude/skills/video-editor

# 1) Antigravity çalışma alanı skill'i
mkdir -p .agents/skills
rm -rf .agents/skills/video-editor
cp -r "$SRC" .agents/skills/video-editor

# 2) Gemini uygulaması (Gem) için tek parça bilgi dosyası
python3 - "$SRC" <<'PY'
import re, sys, pathlib
base = pathlib.Path(sys.argv[1])
parts = ["# Video Düzenleme Bilgi Tabanı (Gemini Gem için)\n\nBu dosya Claude Code'daki `video-editor` skill'inin tek parça kopyasıdır. Üç bölüm: 1) İş akışı ve ipuçları, 2) 34 açık kaynak repo, 3) 6 hazır video skill'i.\n"]
for i, name in enumerate(["SKILL.md", "repos.md", "ai-slop-skills.md"], 1):
    t = (base / name).read_text()
    t = re.sub(r"\A---\n.*?\n---\n", "", t, flags=re.S)
    t = re.sub(r"\[([^\]]+)\]\((repos|ai-slop-skills)\.md\)", r"\1 (bu dosyada aşağıda)", t)
    parts.append(f"\n\n---\n\n<!-- BÖLÜM {i}: {name} -->\n" + t.strip() + "\n")
pathlib.Path("gemini/gem-bilgi-dosyasi.md").write_text("".join(parts))
PY
echo "Tamam: .agents/skills/video-editor ve gemini/gem-bilgi-dosyasi.md güncellendi."
