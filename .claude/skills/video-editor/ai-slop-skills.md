# "AI slop'u bitiren" 6 Claude skill'i

Kaynak: @phanik.ig Instagram gönderisi "GitHub repos that kill AI slop" (14 Kasım, 8 slayt).
Repolar GitHub'da 2026-12-03'te arandı; yıldızlar yaklaşık. "Kesin" = slayttaki ad/ekran görüntüsüyle birebir eşleşiyor; "muhtemel" = slayt repo adresini göstermiyor, en yakın aday seçildi.

| # | Skill | Repo | ★ | Lisans | Eşleşme |
|---|---|---|---|---|---|
| 1 | Vox Explainer | [CK42BB/vox-explainer-skill](https://github.com/CK42BB/vox-explainer-skill) | 383 | MIT | muhtemel |
| 2 | Paint MV Skills | [lintsinghua/paint-mv-skills](https://github.com/lintsinghua/paint-mv-skills) | 103 | belirtilmemiş | kesin |
| 3 | Hand-Drawn Explainer | [hi-nikola/hand-drawn-explainer-video-nikola](https://github.com/hi-nikola/hand-drawn-explainer-video-nikola) | 528 | Apache-2.0 | muhtemel |
| 4 | Anything2Explainer | [Vincentwei1021/anything2explainer](https://github.com/Vincentwei1021/anything2explainer) | 3.8K | belirtilmemiş | kesin |
| 5 | Bang Motion | [bangtutorial/bang-motion](https://github.com/bangtutorial/bang-motion) | 3.5K | MIT | kesin |
| 6 | Claude Remotion Skill | [haidrrrry/claude-remotion-skill](https://github.com/haidrrrry/claude-remotion-skill) | 1.5K | MIT | kesin |

## 1. Vox Explainer — belgesel tarzı açıklayıcı video
Herhangi bir konudan Vox tarzı (kâğıt kolaj, animasyonlu görseller) açıklayıcı video: senaryo, ana kareler, seslendirme, müzik, altyazı.
- **Ücretli API ister:** `ATLASCLOUD_API_KEY` (Atlas Cloud; kayıtta ücretsiz kredi). Görsel/ses üretimi bulutta, birleştirme yerelde ffmpeg ile.
- Gereksinim: ffmpeg + ffprobe (libass ile), Python 3.10+ `requests`.
- Kurulum: `git clone https://github.com/CK42BB/vox-explainer-skill ~/.claude/skills/vox-explainer`
- Alternatifler (aynı tarz): [Alisa0808/vox-director](https://github.com/Alisa0808/vox-director) ★3.4K (o da Atlas Cloud), [Anil-matcha/vox-ai-motion-graphics-generator](https://github.com/Anil-matcha/vox-ai-motion-graphics-generator) ★400.

## 2. Paint MV Skills — elle boyanmış suluboya müzik videosu
Şarkı + sözlerden suluboya müzik klibi. p5.brush ile kare kare boyar, headless Chrome ile render eder, ffmpeg ile şarkıyla birleştirir. README Çince.
- Gereksinim: Node.js ≥ 18, ffmpeg, Google Chrome, git, patch; düz metin sözleri hizalamak için `uv` (faster-whisper kullanır).
- Kullanım:
  ```bash
  git clone https://github.com/lintsinghua/paint-mv-skills.git
  node skills/paint-mv/scripts/fetch_upstream.mjs          # orijinal motor kaynağını çeker
  node skills/paint-mv/scripts/new_project.mjs my-mv --audio=song.mp3 --lyrics=lyrics.srt --title="Şarkı"
  cd my-mv && node render.mjs --frames=0:<süre> --workers=4 && node render.mjs --encode --out=out/mv.mp4
  ```
- Lisans dosyası net değil ve dışarıdan "upstream" kod indiriyor; ticari kullanımdan önce kontrol et.
- Benzeri: [Joker-chichi/claude-mv-skill](https://github.com/Joker-chichi/claude-mv-skill) ★281.

## 3. Hand-Drawn Explainer — çizgi çizgi elle çizim
Çizimler gerçek zamanlı biri çiziyormuş gibi tek tek çizgiyle belirir (whiteboard/beyaz tahta tarzı).
- Seçilen aday Çince ve Codex için yazılmış (`~/.codex/skills/`'e klonlanıyor); Claude Code'da `~/.claude/skills/` altına koyup `SKILL.md`'yi okutarak da kullanılabilir. Python 3.10+, FFmpeg; program animasyonu için Node + HyperFrames. Çizgi çizgi render GPU/model indirme gerektirmez; yeni çizim/seslendirme üretmek için dış servisler (ücretli olabilir) gerekir.
- Slayttaki demo İngilizce ("Why we put things off"); İngilizce alternatifler: [reedodev/explainer-studio](https://github.com/reedodev/explainer-studio) (8 elle çizim stili, "stroke by stroke"), [Matteoikarieth96/whiteboard-video-skill](https://github.com/Matteoikarieth96/whiteboard-video-skill), [Azure12355/weilanx-claude-videos](https://github.com/Azure12355/weilanx-claude-videos) ★294 (Remotion + SVG).

## 4. Anything2Explainer — her konudan animasyonlu açıklayıcı
Konu ya da makaleden siyah tuval üzerinde hareketli diyagramlar, TTS seslendirme, altyazı ve bölüm ilerleme çubuğu. Her kare Remotion (React + TS) ile kodla çizilir; stok görüntü ya da üretken video modeli yok. Çince/İngilizce.
- **Ücretsiz çalışır:** TTS için edge-tts veya Kokoro (yerel).
  ```bash
  git clone https://github.com/Vincentwei1021/anything2explainer.git
  # Node ≥ 18, ffmpeg zorunlu
  python3 -m venv ~/.venvs/a2e && source ~/.venvs/a2e/bin/activate
  pip install 'edge-tts==7.2.8' numpy pillow scipy        # edge-tts sürümünü sabitle
  pip install kokoro soundfile && sudo apt install espeak-ng   # isteğe bağlı yerel TTS
  ```
- Linux'ta Chromium gerekir (`apt install chromium`). Remotion şirketler için ücretli lisans ister.
- Ucuz sürüm: [Roybill203/anything2explainer-lite](https://github.com/Roybill203/anything2explainer-lite).

## 5. Bang Motion — sinematik hareketli grafik
Ajanı hareket tasarımcısına çevirir: açılışlar, tanıtımlar, ürün demoları, kinetik tipografi, kamera hareketleri, 5 açıklayıcı stil. Çıktı slayt gibi değil video gibi oynayan tek bir `index.html`. Claude Code, Codex, Gemini CLI, Cursor ile çalışır.
- Kurulum (birini seç, ikisini birden değil, çakışır):
  - Claude Code eklentisi: `/plugin install bang-motion@bang-motion`
  - Elle: `git clone https://github.com/bangtutorial/bang-motion`
- MP4 dışa aktarma isteğe bağlı: Node + puppeteer + ffmpeg (`scripts/export-frames.mjs`). İzlemek için `npm install` gerekmez.

## 6. Claude Remotion Skill — ucuz görünen AI animasyonunu düzeltir
Daha yumuşak geçişler, film greni, animasyonlu altyazılar, daha iyi zamanlama, B-roll, ses tasarımı. Render'dan sonra ffmpeg ile kare çıkarıp kontrol eder, sorunları düzeltir, sonra teslim eder.
- Kurulum: `git clone https://github.com/haidrrrry/claude-remotion-skill.git` → klasörü `~/.claude/skills/` altına koy → `npm install`.
- Remotion lisansı: şirketler için ücretli.

## Hangisini ne zaman
- Konu anlatımı, ücretsiz → **Anything2Explainer**
- Ürün tanıtımı / açılış / kinetik yazı → **Bang Motion**
- Mevcut Remotion videosu "ucuz" duruyor → **Claude Remotion Skill**
- Vox gibi kolaj belgesel, bütçe var → **Vox Explainer**
- Şarkı klibi → **Paint MV**
- Beyaz tahta / elle çizim anlatımı → **Hand-Drawn Explainer** (veya İngilizce alternatifleri)
