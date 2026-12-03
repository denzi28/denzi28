---
name: video-editor
description: Claude Code ile açık kaynak video düzenleme ve hazır video skill'leri (Vox tarzı açıklayıcı, elle çizim, suluboya klip, Bang Motion, Remotion) (kayıt → transkript → kesim → ses → altyazı → hareketli grafik → efekt → short'lara bölme → yayın). Kullanıcı video kesmek, altyazı eklemek, reel/short/TikTok yapmak, ses temizlemek, transkript çıkarmak, dikey video (9:16) hazırlamak, ffmpeg, Whisper, Remotion, auto-editor veya bu skill'deki 34 repodan birini istediğinde kullan.
---

# Claude Video Editör Haritası

Kaynak: @shwetacreates "The Ultimate Claude Video Editor Map" (34 ücretsiz GitHub reposu + profesyonel editör hileleri).
Repoların doğrulanmış adresleri, yıldızları ve lisansları: [repos.md](repos.md).
Açıklayıcı video, müzik klibi, hareketli grafik ve "AI slop görünümünü" düzelten 6 hazır Claude skill'i: [ai-slop-skills.md](ai-slop-skills.md).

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
- Bir aracı kurmadan önce [repos.md](repos.md)'deki lisans ve arşiv notuna bak.
