# Video Düzenleme Bilgi Tabanı (Gemini Gem için)

Bu dosya Claude Code'daki `video-editor` skill'inin tek parça kopyasıdır. Üç bölüm: 1) İş akışı ve ipuçları, 2) 34 açık kaynak repo, 3) 6 hazır video skill'i.


---

<!-- BÖLÜM 1: SKILL.md -->
# Claude Video Editör Haritası

Kaynak: @shwetacreates "The Ultimate Claude Video Editor Map" (34 ücretsiz GitHub reposu + profesyonel editör hileleri).
Repoların doğrulanmış adresleri, yıldızları ve lisansları: repos.md (bu dosyada aşağıda).
Açıklayıcı video, müzik klibi, hareketli grafik ve "AI slop görünümünü" düzelten 6 hazır Claude skill'i: ai-slop-skills.md (bu dosyada aşağıda).

## Claude nasıl düzenler
**PROMPT** (tek cümle) → **PLAN** (senaryo + çekim listesi) → **BUILD** (ffmpeg + HTML/Remotion) → **CHECK** (önce kareler/stills, sonra render).

## Örnek iş akışı: ham kayıt → reel
Kayıt → Transkript → Metinle kes → Altyazı → Render

## 10 aşama, ipuçları ve hedef
| # | Aşama | Araçlar | İpuçları | Hedef |
|---|---|---|---|---|
| 1 | Kayıt | OBS | Mikrofon ayrı kanalda; 3 tekrar çek; senkron için bir kez el çırp; pozlama + odağı kilitle; 1080×1920 tuval; ekranı 2× kaydet (zoom için); `raw/` salt okunur; dosyaları tarihle adlandır; düzenlemeden önce yedekle | Temiz ham dosyalar |
| 2 | Transkript | Whisper, faster-whisper, whisperX | Kelime düzeyinde zaman damgası; Claude'a "en iyi tekrar hangisi?" diye sor; zaman çizelgesiyle değil metinle kes; her "eee"yi sil; isimler için sözlük ver; `.srt` + `.vtt` çıkar; transkript = kesim haritası | Metinle düzenle |
| 3 | Kesim | ffmpeg, LosslessCut, auto-editor, PySceneDetect | `-c copy` = yeniden kodlama yok; kelimeden 0.1 s önce kes; J-cut: ses önce gelir; 2–3 sn'de bir jump cut; 540p proxy ile çalış; en yüksek sesli tekrarı tut | Ölü boşluk yok |
| 4 | Ses | Demucs, resemble-enhance, Piper, Kokoro | Sesi müzikten ayır; önce gürültü sil, sonra seviyele; **-14 LUFS**; **-1 dB true peak**; müziği konuşmanın altında 20 dB kıs (duck); nefesleri kes, duraklamaları koru | Profesyonel ses |
| 5 | Altyazı | whisperX + ffmpeg | Kart başına 2–3 kelime; anahtar kelime renkli; stil için ASS dosyası; ffmpeg ile göm (burn-in); kenarlardan 90 px pay; alt yarı boş kalsın; marka adlarını kontrol et; YouTube için ayrı `.srt`; yüzü asla kapatma | Her kelime zamanlı |
| 6 | Hareket | HyperFrames, Remotion, Remotion skills, Manim, Motion Canvas | Önce durağan kareleri render et; kapak karesi 0. saniyede; pop'larda yaylı (spring) yumuşatma; her karede filigran; seri başına tek şablon | Tasarlanmış görünüm |
| 7 | Görsel efekt | Real-ESRGAN, rembg, RobustVideoMatting, LivePortrait, Blender MCP | Eski klipleri büyüt; kendini arka plandan kes; her tıklamada zoom; tek renk düzenlemesi (color grade) | Pahalı görünüm |
| 8 | Yeniden kullanım | video-use, openshorts, AI Shorts Generator, FavStash | Yayından klip çıkar; en iyi anlar önce; yüzü takip ederek 9:16 kırp; altyazıyı kırpmadan sonra ekle; kanca = en iyi cümle; 16:9 + 9:16 ikisini de üret; en iyi 3'ünü paylaş | 1 video → 5 short |
| 9 | Tam editörler | OpenCut, OpenMontage, Shotcut, moviepy, Kdenlive, editly, agent-video-toolkit, yt-dlp | Sadece kendi videoların (yt-dlp); her lisansı kontrol et | Abonelik yok |
| 10 | Yayın | — | Kapak 9:16 + 16:9; ilk kare = kanca; telefonda izle; ses yüksekliğini kontrol et; altyazılar açık; deneme reel'i önce; YouTube: 2 hashtag; ilk 1 saat yorumlara cevap ver; sonuçları 48 saat sonra kaydet; işe yarayanı kaydet | Paylaş + öğren |

## FFmpeg tek satırlıkları
```bash
# 0:10–0:40 arasını yeniden kodlamadan kes
ffmpeg -ss 0:10 -to 0:40 -i in.mp4 -c copy clip.mp4
# Ses yüksekliğini sosyal medya standardına (-14 LUFS, -1 dB tepe) getir
ffmpeg -i in.mp4 -af loudnorm=I=-14:TP=-1:LRA=11 -c:v copy out.mp4
# 16:9 → 9:16 dikey (ortadan kırp) ve 1080×1920'ye ölçekle
ffmpeg -i in.mp4 -vf "crop=ih*9/16:ih,scale=1080:1920" out.mp4
# Altyazıyı videoya göm
ffmpeg -i in.mp4 -vf "subtitles=cap.srt:force_style='FontSize=16,Outline=2,MarginV=90'" -c:a copy out.mp4
# Yüksek kaliteli final render
ffmpeg -i in.mp4 -c:v libx264 -crf 18 -preset slow -c:a aac -b:a 192k final.mp4
# Müziği konuşma altında kıs (ducking)
ffmpeg -i voice.wav -i music.mp3 -filter_complex "[0:a]asplit=2[v1][v2];[1:a][v1]sidechaincompress=threshold=0.05:ratio=8[m];[v2][m]amix=inputs=2:duration=first" mix.wav
# Kapak karesi (0. saniye)
ffmpeg -ss 0 -i in.mp4 -frames:v 1 cover.jpg
# Sessizlikleri otomatik kes
auto-editor in.mp4 --margin 0.2sec
# Kelime düzeyinde Türkçe altyazı
whisperx in.mp4 --language tr --output_format srt --max_line_width 20
```

## Claude'a verilecek düzenleme prompt'ları
- "0.3 saniyeden uzun sessizlikleri kes"
- "Her satırın en iyi tekrarını tut"
- "Kelime kelime altyazı ekle"
- "Müziği konuşmanın altında kıs"
- "Bundan 5 klip çıkar"
- "Kapak karesini 0. saniyeye koy"

## Profesyonel hileler (Pro hacks)
- Transkriptle düzenle
- Render'dan önce durağan kareler (stills)
- J-cut'lar profesyonel hissettirir
- Önce gürültü sil, sonra seviyele
- Seri başına tek görünüm
- Düzeltmeleri `CLAUDE.md`'ye kaydet

## Hızlı ipuçları
- Tek bir 15 saniyelik reel ile başla
- Ham dosyaları asla düzenleme (kopyasıyla çalış)
- Önce proxy render et
- Her altyazıyı oku
- Telefonda izle
- Bir stil şablonu tut

## 4 satırda kurulum
```bash
brew install ffmpeg            # Linux: apt install ffmpeg
pip install faster-whisper
pip install auto-editor
npx hyperframes init reel      # görseldeki komut; çalıştırmadan önce hyperframes README'sini kontrol et
```

## Ücretsiz vs ücretli
- 34 reponun hepsi ücretsiz; Claude Code ücretli plan ister
- Piper, Kokoro: ücretsiz seslendirme
- GPL/AGPL (OBS, Shotcut, Kdenlive, Piper1, RobustVideoMatting, OpenMontage...): şartları oku
- Remotion: şirketler için ücretli lisans
- LivePortrait: özel lisans, ticari kullanımdan önce kontrol et
- yt-dlp: yalnızca kendi videoların

## İş akışı fikirleri
- Podcast → 5 short
- Ekran demosu → zoom'larla
- Veri → animasyonlu grafikler
- Açıklayıcı video → sinematik görünüm
- Canlı yayın → en iyi anlar

## Seviye atlama yolu
1. FFmpeg + Whisper kur
2. Transkriptle kes
3. Kelime altyazıları ekle
4. Hareketli grafik ekle
5. Şablonunu kaydet

## Bu skill'i kullanırken
- Ham dosyayı değiştirme; `raw/` dışındaki bir kopyada çalış.
- Önce plan (çekim listesi) göster, onay al, sonra render et.
- Uzun render'dan önce birkaç kareyi `-frames:v 1` ile çıkarıp kontrol et.
- Bir aracı kurmadan önce repos.md (bu dosyada aşağıda)'deki lisans ve arşiv notuna bak.


---

<!-- BÖLÜM 2: repos.md -->
# 34 açık kaynak video reposu — doğrulanmış liste

Kaynak: @shwetacreates "The Ultimate Claude Video Editor Map" görseli.
Adresler, yıldızlar ve lisanslar GitHub'dan 2026-12-03'te doğrulandı.
Yıldızlar yaklaşık; görseldeki sayıdan farklı olanlar not edildi.

## 1. Kayıt (Record)
| Repo | ★ | Lisans | Ne işe yarar |
|---|---|---|---|
| [obsproject/obs-studio](https://github.com/obsproject/obs-studio) | 80K | GPL-2.0 | Ekran + kamera kaydı, sahneler, ayrı ses kanalları |

## 2. Transkript (Transcribe)
| Repo | ★ | Lisans | Ne işe yarar |
|---|---|---|---|
| [openai/whisper](https://github.com/openai/whisper) | 114K | MIT | Konuşmayı yazıya döker (Türkçe dahil) |
| [SYSTRAN/faster-whisper](https://github.com/SYSTRAN/faster-whisper) | 27K | MIT | Whisper'ın ~4 kat hızlı CTranslate2 sürümü |
| [m-bain/whisperX](https://github.com/m-bain/whisperX) | 26K | BSD-2 | Kelime düzeyinde zaman damgası + konuşmacı ayırma → altyazı için |

## 3. Kesim (Cut)
| Repo | ★ | Lisans | Ne işe yarar |
|---|---|---|---|
| [FFmpeg/FFmpeg](https://github.com/FFmpeg/FFmpeg) | 69K | LGPL/GPL | Her şeyin motoru: kes, birleştir, kodla, filtrele |
| [mifi/lossless-cut](https://github.com/mifi/lossless-cut) | 47K | GPL-2.0 | Yeniden kodlamadan (kayıpsız) hızlı kesim arayüzü |
| [WyattBlue/auto-editor](https://github.com/WyattBlue/auto-editor) | 6K | Unlicense | Sessiz/ölü kısımları otomatik keser |
| [Breakthrough/PySceneDetect](https://github.com/Breakthrough/PySceneDetect) | 6K | BSD-3 | Sahne geçişlerini bulur, klibi sahnelere böler |

## 4. Ses (Audio)
| Repo | ★ | Lisans | Ne işe yarar |
|---|---|---|---|
| [facebookresearch/demucs](https://github.com/facebookresearch/demucs) | 10K | MIT | Sesi vokal/müzik/davul olarak ayırır. **Arşivlendi** (çalışır ama güncellenmiyor) |
| [resemble-ai/resemble-enhance](https://github.com/resemble-ai/resemble-enhance) | 2.5K | MIT | Konuşma sesini temizler ve iyileştirir |
| [OHF-Voice/piper1-gpl](https://github.com/OHF-Voice/piper1-gpl) | 6.5K | GPL-3.0 | Yerel, hızlı seslendirme (TTS). Eski `rhasspy/piper` (11K) **arşivlendi**, yeni adres bu |
| [hexgrad/kokoro](https://github.com/hexgrad/kokoro) | 10.5K | Apache-2.0 | Yüksek kaliteli, ücretsiz, yerel TTS |

## 5. Altyazı (Captions)
Ayrı repo yok: whisperX zaman damgaları + ffmpeg `subtitles` / ASS stil dosyası kullanılır (bkz. SKILL.md).

## 6. Hareketli grafik (Motion)
| Repo | ★ | Lisans | Ne işe yarar |
|---|---|---|---|
| [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) | 95K | Apache-2.0 | HTML ile video kompozisyonu; Claude ile görüntü düzenleme/oluşturma |
| [remotion-dev/remotion](https://github.com/remotion-dev/remotion) | 77K | Özel (şirketler için ücretli lisans) | React ile programatik video |
| [remotion-dev/skills](https://github.com/remotion-dev/skills) | 8.7K | — | Remotion için resmi Claude/agent skill'leri |
| [3b1b/manim](https://github.com/3b1b/manim) | 97K | MIT | Matematik/açıklayıcı animasyonlar (3Blue1Brown). Topluluk sürümü: [ManimCommunity/manim](https://github.com/ManimCommunity/manim) 43K |
| [motion-canvas/motion-canvas](https://github.com/motion-canvas/motion-canvas) | 21K | MIT | TypeScript ile kodla animasyon + görsel editör |

## 7. Görsel efekt (Visual FX)
| Repo | ★ | Lisans | Ne işe yarar |
|---|---|---|---|
| [xinntao/Real-ESRGAN](https://github.com/xinntao/Real-ESRGAN) | 38K | BSD-3 | Eski/düşük çözünürlüklü görüntüyü büyütür (upscale) |
| [danielgatis/rembg](https://github.com/danielgatis/rembg) | 26K | MIT | Arka plan silme (görsel) |
| [PeterL1n/RobustVideoMatting](https://github.com/PeterL1n/RobustVideoMatting) | 9.7K | GPL-3.0 | Videoda yeşil perdesiz arka plan ayırma ("kendini kes") |
| [KlingAIResearch/LivePortrait](https://github.com/KlingAIResearch/LivePortrait) | 20K | Özel — ticari kullanım öncesi lisansı oku | Fotoğraftaki yüzü canlandırır |
| [ahujasid/mcp-for-blender](https://github.com/ahujasid/mcp-for-blender) | 37K | GPL-3.0 | Blender'ı Claude ile kontrol eden MCP. Eski adı `blender-mcp` |

## 8. Yeniden kullanım (Repurpose: 1 video → 5 short)
| Repo | ★ | Lisans | Ne işe yarar |
|---|---|---|---|
| [browser-use/video-use](https://github.com/browser-use/video-use) | 32K | MIT | Kodlama ajanıyla (Claude Code) video düzenleme |
| [mutonby/openshorts](https://github.com/mutonby/openshorts) | 10K | MIT | Uzun videodan en iyi anları bulup 9:16 short üretir. Claude eklentisi: [mutonby/openshorts-plugin](https://github.com/mutonby/openshorts-plugin) |
| [Anil-matcha/AI-Youtube-Shorts-Generator](https://github.com/Anil-matcha/AI-Youtube-Shorts-Generator) | 6.7K | MIT | Opus Clip alternatifi: uzun video → short |
| [alisadiq-ai/favstash-ai-video-editing-skills](https://github.com/alisadiq-ai/favstash-ai-video-editing-skills) | 128 | Apache-2.0 | Reels/TikTok/Shorts için Claude skill'leri. Görselde "6K / 99 looks" yazıyor; gerçek yıldız 128 |

## 9. Tam editörler (Full editors)
| Repo | ★ | Lisans | Ne işe yarar |
|---|---|---|---|
| [OpenCut-app/OpenCut](https://github.com/OpenCut-app/OpenCut) | 100K | MIT | Açık kaynak CapCut alternatifi |
| [OpenMontageInc/OpenMontage](https://github.com/OpenMontageInc/OpenMontage) | 85K | AGPL-3.0 | Ajan tabanlı video prodüksiyon sistemi (12 pipeline) |
| [mltframework/shotcut](https://github.com/mltframework/shotcut) | 16K | GPL-3.0 | Klasik masaüstü video editörü |
| [Zulko/moviepy](https://github.com/Zulko/moviepy) | 15K | MIT | Python ile video düzenleme |
| [KDE/kdenlive](https://github.com/KDE/kdenlive) | 6K | GPL-3.0 | Profesyonel masaüstü editör |
| [mifi/editly](https://github.com/mifi/editly) | 5.7K | MIT | JSON/JS ile bildirimsel video düzenleme |
| [digitalsamba/agent-video-toolkit](https://github.com/digitalsamba/agent-video-toolkit) | 2.9K | MIT | Ajanla video: senaryo, AI seslendirme, müzik, render |
| [yt-dlp/yt-dlp](https://github.com/yt-dlp/yt-dlp) | 213K | Unlicense | Video indirme. **Sadece kendi videoların / izin verilen içerik** |

Ek (görselde yok, aramada çıktı): [zhuyansen/awesome-claude-video-skills](https://github.com/zhuyansen/awesome-claude-video-skills) — Claude Code video skill'lerinin derlemesi.


---

<!-- BÖLÜM 3: ai-slop-skills.md -->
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
