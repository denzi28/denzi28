# Gemini için proje bağlamı

Bu repoda Claude için hazırlanmış bir video düzenleme bilgi tabanı var. Aynı bilgiyi Gemini CLI ve Antigravity de kullanır.
Antigravity'de bu bilgi ayrıca `video-editor` skill'i olarak durur: `.agents/skills/video-editor/` (kaynak: `.claude/skills/video-editor/`, eşitlemek için `bash gemini/sync.sh`).
Kullanıcıya Türkçe cevap ver. Video kesme, altyazı, reel/short, ses temizleme, transkript, dikey video,
ffmpeg, Whisper, Remotion ya da hazır video skill'leri sorulduğunda aşağıdaki dosyalardaki bilgiye dayan.

Kurallar:
- Ham dosyayı değiştirme; kopyada çalış.
- Önce plan (çekim listesi) göster, onay al, sonra render et.
- Uzun render'dan önce birkaç kareyi çıkarıp kontrol et.
- Bir aracı önermeden önce lisansına ve "arşivlendi" notuna bak.

@./.claude/skills/video-editor/SKILL.md
@./.claude/skills/video-editor/repos.md
@./.claude/skills/video-editor/ai-slop-skills.md
