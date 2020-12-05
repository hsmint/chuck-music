// Setting up tempo
BPM bpm;
bpm.tempo(65);

Machine.add(me.dir() + "/instruments/violin/violin_one.ck");
Machine.add(me.dir() + "/instruments/violin/violin_two.ck");
Machine.add(me.dir() + "/instruments/viola/viola_one.ck");
Machine.add(me.dir() + "/instruments/viola/viola_two.ck");
Machine.add(me.dir() + "/instruments/cello/init.ck");
// Machine.add(me.dir() + "/instruments/bassoon/bassoon_one.ck");
// Machine.add(me.dir() + "/instruments/bassoon/bassoon_two.ck");
// Machine.add(me.dir() + "/instruments/horn/horn_one.ck");
// Machine.add(me.dir() + "/instruments/horn/horn_two.ck");
// Machine.add(me.dir() + "/instruments/horn/horn_one_in_F.ck");
// Machine.add(me.dir() + "/instruments/horn/horn_two_in_F.ck");
Machine.add(me.dir() + "/instruments/contrabass/init.ck");
// Machine.add(me.dir() + "/instruments/oboe/oboe_one.ck");
// Machine.add(me.dir() + "/instruments/oboe/oboe_two.ck");
// Machine.add(me.dir() + "/instruments/flute/init.ck");
bpm.fn * 22 => now;
Machine.add(me.dir() + "/instruments/piano/piano_left/high.ck");
Machine.add(me.dir() + "/instruments/piano/piano_left/low_one.ck");
Machine.add(me.dir() + "/instruments/piano/piano_left/low_two.ck");
Machine.add(me.dir() + "/instruments/piano/piano_left/mid.ck");
Machine.add(me.dir() + "/instruments/piano/piano_right/init.ck");
