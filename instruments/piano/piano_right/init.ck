// MidiOut mout;
BPM bpm;
Player p;
p.setPort(0);
bpm.tempo(120);
dur qn, dqn, en, sn, hn, dhn, fn, ten;
bpm.qn => qn;
bpm.dqn => dqn;
bpm.en => en;
bpm.sn => sn;
bpm.hn => hn;
bpm.dhn => dhn;
bpm.fn => fn;
bpm.ten => ten;

// 0 => int port;
// if (!mout.open(port)) {
//     <<< "ERROR" >>>;
//     me.exit();
// }

// play(string notes[][], dur durs[][], int legato[][], int staccato[][])
[
    ["D6","D6","A5","A5","D6","D6","A5","A5"]
] @=> string notes[][];

[
    [qn,ten,ten,ten,qn,ten,ten,ten]
] @=> dur durs[][];

[
    [1,3,0,0,1,3,0,0]
] @=> int legato[][];

[
    [0,0,0,0,0,0,0,0]
] @=> int staccato[][];

p.play(notes,durs,legato,staccato);