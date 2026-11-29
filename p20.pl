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
 "            val n5 = if (pendKind == 2) 5 else 4 // m18s",
 "            val n5 = if (pendKind == 2) 4 else 3 // m20a", 'm20a');
rep('MenuView.kt',
 "        val n5 = if (pendKind == 2) 5 else 4\n",
 "        val n5 = if (pendKind == 2) 4 else 3 // m20b\n", 'm20b');
rep('Model.kt',
 "    var wy = 0f\n",
 "    var wy = 0f\n    var vx = 0f // m20c\n    var vy = 0f\n    var ta = 0f\n", 'm20c');
rep('Net.kt',
 "    private var lastChat = -2\n",
 "    private var lastChat = -2\n    private var snapDt = 0.04f // m20d\n    private var lastSnapT = 0f\n", 'm20d');
rep('Net.kt',
 "        if (!own) {\n            e.angle = ang\n            e.walk = wk\n            e.moving = (f and 2) != 0\n        }\n        e.wx = x\n        e.wy = y\n        if (init) { e.x = x; e.y = y }\n",
 "        if (!own) {\n            e.ta = ang\n            e.walk = wk\n            e.moving = (f and 2) != 0\n            if (init) e.angle = ang\n            if (init || e.dead) { e.vx = 0f; e.vy = 0f }\n            else {\n                val ddx = x - e.wx\n                val ddy = y - e.wy\n                if (ddx * ddx + ddy * ddy > 14400f) { e.vx = 0f; e.vy = 0f; e.x = x; e.y = y }\n                else { e.vx = e.vx * 0.4f + ddx / snapDt * 0.6f; e.vy = e.vy * 0.4f + ddy / snapDt * 0.6f }\n            }\n        }\n        e.wx = x // m20e\n        e.wy = y\n        if (init) { e.x = x; e.y = y }\n", 'm20e');
rep('Net.kt',
 "        myId = i.readByte().toInt()\n        val seq = i.readByte().toInt()\n",
 "        myId = i.readByte().toInt()\n        snapDt = (ctime - lastSnapT).coerceIn(0.02f, 0.25f); lastSnapT = ctime // m20f\n        val seq = i.readByte().toInt()\n", 'm20f');
rep('Net.kt',
 "            val k = min(1f, dt * 14f)\n            for (z in g.zombies) { z.x += (z.wx - z.x) * k; z.y += (z.wy - z.y) * k }\n            for (z in g.dogs) { z.x += (z.wx - z.x) * k; z.y += (z.wy - z.y) * k }\n            for (z in g.bots) { z.x += (z.wx - z.x) * k; z.y += (z.wy - z.y) * k }\n",
 "            val k = min(1f, dt * 22f) // m20g\n            val age = min(0.15f, ctime - lastSnapT)\n            for (z in g.zombies) smoothEnt(z, k, dt, age)\n            for (z in g.dogs) smoothEnt(z, k, dt, age)\n            for (z in g.bots) smoothEnt(z, k, dt, age)\n", 'm20g');
rep('Net.kt',
 "            else if (!p.moving) kk = min(1f, dt * 4f)\n",
 "            else if (!p.moving) kk = min(1f, dt * 4f)\n            else if (dist > 40f) kk = min(1f, dt * 3f) // m20h\n", 'm20h');
rep('Net.kt',
 "    fun clientStep(dt: Float,",
 "    private fun smoothEnt(z: Ent, k: Float, dt: Float, age: Float) { // m20i\n        val tx = z.wx + z.vx * age\n        val ty = z.wy + z.vy * age\n        z.x += (tx - z.x) * k\n        z.y += (ty - z.y) * k\n        z.angle += normAng(z.ta - z.angle) * min(1f, dt * 16f)\n    }\n\n    fun clientStep(dt: Float,", 'm20i');
rep('Net.kt',
 "            sendT = 0f\n            broadcast()\n",
 "            sendT -= 0.04f; if (sendT > 0.04f) sendT = 0f // m20j\n            broadcast()\n", 'm20j');
rep('Net.kt',
 "            sendT = 0f\n            sendInput(pr, jx, jy, atk, ax, ay)\n",
 "            sendT -= 0.04f; if (sendT > 0.04f) sendT = 0f // m20k\n            sendInput(pr, jx, jy, atk, ax, ay)\n", 'm20k');
