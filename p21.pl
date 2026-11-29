use strict;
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
 "            txt(c, label, r.centerX(), r.centerY() - 2f * d, 22f * d, 0xFFFFFFFF.toInt(), Paint.Align.CENTER)\n            txt(c, sub, r.centerX(), r.centerY() + 17f * d, 12f * d, 0xFFB0BEC5.toInt(), Paint.Align.CENTER)\n",
 "            val th = r.height()\n            txt(c, label, r.centerX(), r.top + th * 0.52f, min(22f * d, th * 0.34f), 0xFFFFFFFF.toInt(), Paint.Align.CENTER) // m21a\n            txt(c, sub, r.centerX(), r.top + th * 0.84f, min(12f * d, th * 0.19f), 0xFFB0BEC5.toInt(), Paint.Align.CENTER)\n", 'm21a');
rep('MenuView.kt',
 "        val bh = min(66f * d, h * 0.095f) // m18t",
 "        val bh = min(66f * d, h * 0.12f) // m21b", 'm21b');
