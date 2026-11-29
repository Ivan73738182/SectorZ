use strict;
use utf8;
binmode(STDOUT, ":utf8");
my $D = "app/src/main/java/com/ivangames/sectorz/";
sub rd { my $f = shift; open(my $h, '<:encoding(UTF-8)', $f) or die "нет файла $f"; local $/; my $s = <$h>; close $h; return $s; }
sub wr { my ($f, $s) = @_; open(my $h, '>:encoding(UTF-8)', $f) or die; print $h $s; close $h; }
sub rep {
    my ($f, $old, $new, $mark) = @_;
    my $s = rd($D . $f);
    if (index($s, $mark) >= 0) { print "$mark: уже есть\n"; return; }
    my $i = index($s, $old);
    die "$mark: не найден кусок в $f\n" if $i < 0;
    substr($s, $i, length($old)) = $new;
    wr($D . $f, $s);
    print "$mark: ок\n";
}
rep('MenuView.kt',
 "r.top + th * 0.52f, min(22f * d, th * 0.34f), 0xFFFFFFFF.toInt(), Paint.Align.CENTER) // m21a",
 "r.top + th * 0.5f, min(22f * d, th * 0.42f), 0xFFFFFFFF.toInt(), Paint.Align.CENTER) // m22a", 'm22a');
rep('MenuView.kt',
 "r.top + th * 0.84f, min(12f * d, th * 0.19f), 0xFFB0BEC5.toInt(), Paint.Align.CENTER)\n",
 "r.top + th * 0.86f, min(12f * d, th * 0.22f), 0xFFB0BEC5.toInt(), Paint.Align.CENTER) // m22b\n", 'm22b');
rep('MenuView.kt',
 "        val bw = min(w * 0.55f, 460f * d)\n        val bh = min(66f * d, h * 0.12f) // m21b",
 "        val bw = min(w * 0.7f, 600f * d)\n        val bh = min(66f * d, h * 0.135f) // m22c", 'm22c');
rep('Model.kt',
 "\"Лёва\", \"Кира\")",
 "\"Лёва\", \"Кира\", \"Ниндзя\", \"Панк\", \"Ковбой\", \"Пилот\")", 'Ниндзя');
rep('Model.kt',
 "0xFF4A2F1B.toInt(), 1, 0xFF27AE60.toInt()) // m13s\n",
 "0xFF4A2F1B.toInt(), 1, 0xFF27AE60.toInt()), // m13s\n        Look(0xFFE0AC69.toInt(), 0xFF212121.toInt(), 0xFF141414.toInt(), 0xFF111111.toInt(), 5, 0xFF1B1B1B.toInt()), // m22d\n        Look(0xFFF1C27D.toInt(), 0xFFB71C1C.toInt(), 0xFF212121.toInt(), 0xFF111111.toInt(), 6, 0xFF00E5FF.toInt()),\n        Look(0xFFC68642.toInt(), 0xFF8D6E63.toInt(), 0xFF3E5B8C.toInt(), 0xFF4A2F1B.toInt(), 7, 0xFF8D6E3F.toInt()),\n        Look(0xFFFFDBAC.toInt(), 0xFFECEFF1.toInt(), 0xFF90A4AE.toInt(), 0xFF9E9E9E.toInt(), 8, 0xFFECEFF1.toInt())\n", 'm22d');
rep('Sprites.kt',
 "            4 -> box(c, 3f, -7f, 6f, 7f, look.hatColor)\n",
 "            4 -> box(c, 3f, -7f, 6f, 7f, look.hatColor)\n            5 -> { // m22i\n                oval(c, 0f, 0f, 7.8f, 7.8f, look.hatColor)\n                box(c, 3f, -7f, 5.5f, 7f, 0xFFD32F2F.toInt())\n                box(c, 5.5f, -3f, 7.4f, 3f, look.skin)\n            }\n            6 -> {\n                box(c, -5f, -2f, 7f, 2f, look.hatColor)\n                oval(c, 7f, 0f, 2.2f, 2.2f, look.hatColor)\n                box(c, -3f, -0.8f, 5f, 0.8f, 0x88FFFFFF.toInt())\n            }\n            7 -> {\n                oval(c, 0f, 0f, 11.5f, 11.5f, look.hatColor)\n                oval(c, 0f, 0f, 6.6f, 6.6f, 0xFF5D4037.toInt())\n                oval(c, 4.5f, 0f, 2f, 2f, 0xFFFFD54F.toInt())\n            }\n            8 -> {\n                oval(c, 0f, 0f, 8.8f, 8.8f, look.hatColor)\n                box(c, 3f, -5.5f, 7.8f, 5.5f, 0xFF1565C0.toInt())\n                oval(c, 5.2f, -2.5f, 1.6f, 1f, 0x99FFFFFF.toInt())\n            }\n", 'm22i');
rep('MenuView.kt',
 "    private var skin = prefs.getInt(\"skin\", 0).coerceIn(0, 7)\n",
 "    private var skin = prefs.getInt(\"skin\", 0).coerceIn(0, 11) // m22e\n", 'm22e');
rep('MenuView.kt',
 "    private var skinPage = if (skin >= 4) 1 else 0 // m13s1",
 "    private var skinPage = skin / 4 // m22f", 'm22f');
rep('MenuView.kt',
 "(skinPage + 1).toString() + \"/2\", pgBtn.centerX(), pgBtn.centerY() + 14f * d, 12f * d, 0xFFFFCA28.toInt(), Paint.Align.CENTER)\n",
 "(skinPage + 1).toString() + \"/3\", pgBtn.centerX(), pgBtn.centerY() + 14f * d, 12f * d, 0xFFFFCA28.toInt(), Paint.Align.CENTER) // m22g\n", 'm22g');
rep('MenuView.kt',
 "        else if (id == 50) skinPage = 1 - skinPage",
 "        else if (id == 50) skinPage = (skinPage + 1) % 3 // m22h", 'm22h');
rep('Net.kt',
 "pr.skin = bi.readByte().toInt().coerceIn(0, 7)\n",
 "pr.skin = bi.readByte().toInt().coerceIn(0, 11) // m22j\n", 'm22j');
rep('Net.kt',
 "val sk = i.readByte().toInt().coerceIn(0, 7) // m13sk",
 "val sk = i.readByte().toInt().coerceIn(0, 11) // m22k", 'm22k');
