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
