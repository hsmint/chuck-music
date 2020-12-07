// Setting up tempo
BPM bpm;
bpm.tempo(65);

Machine.add(me.dir() + "/instruments/violin/violin_one.ck");
Machine.add(me.dir() + "/instruments/violin/violin_two.ck");
Machine.add(me.dir() + "/instruments/viola/viola_one.ck");
Machine.add(me.dir() + "/instruments/viola/viola_two.ck");
Machine.add(me.dir() + "/instruments/cello/cello.ck");
Machine.add(me.dir() + "/instruments/bassoon/bassoon_one.ck");
Machine.add(me.dir() + "/instruments/bassoon/bassoon_two.ck");
Machine.add(me.dir() + "/instruments/horn/horn_one_in_F.ck");
Machine.add(me.dir() + "/instruments/horn/horn_two_in_F.ck");
Machine.add(me.dir() + "/instruments/contrabass/contrabass.ck");
Machine.add(me.dir() + "/instruments/oboe/oboe_one.ck");
Machine.add(me.dir() + "/instruments/oboe/oboe_two.ck");
Machine.add(me.dir() + "/instruments/flute/flute.ck");
bpm.fn * 22 => now;
Machine.add(me.dir() + "/instruments/piano/piano_left/piano_left_high.ck");
Machine.add(me.dir() + "/instruments/piano/piano_left/piano_left_low_one.ck");
Machine.add(me.dir() + "/instruments/piano/piano_left/piano_left_low_two.ck");
Machine.add(me.dir() + "/instruments/piano/piano_left/piano_left_mid.ck");
Machine.add(me.dir() + "/instruments/piano/piano_right/piano_right.ck");
