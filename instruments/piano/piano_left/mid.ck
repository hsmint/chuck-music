BPM bpm;
Player p;
p.setPort(1);
bpm.tempo(65);

dur qn, dqn, en, sn, hn, dhn, fn, ten, tn;
bpm.qn => qn;
bpm.dqn => dqn;
bpm.en => en;
bpm.sn => sn;
bpm.hn => hn;
bpm.dhn => dhn;
bpm.fn => fn;
bpm.ten => ten;
bpm.tn => tn;

[
    ["00","C4","C4","C4","C4","C4","00","C4","C4","C4","C4","C4"],
    ["00","C4","C4","C4","C4","C4","00","C4","C4","C4","C4","C4"],
    ["00","C4","C4","C4","C4","C4","00","C4","C4","C4","C4","C4"],
    ["00","G3","G3","G3","G3","G3","00","G3","G3","G3","G3","G3"],
    ["00","G3","G3","G3","G3","G3","00","G3","G3","G3","G3","G3"],
    ["00","G3","G3","G3","G3","G3","00","G3","G3","G3","G3","G3"], // 6
    ["00","C4","C4","C4","C4","C4","00","C4","C4","C4","C4","C4"], // 7
    ["00","Eb4","Eb4","Eb4","Eb4","Eb4","00","Eb4","Eb4","Eb4","Eb4","Eb4"], // 8
    ["00","F4","F4","F4","F4","F4","00","F4","F4","F4","F4","F4"], // 9
    ["00","F4","F4","F4","F4","F4","00","F4","F4","F4","F4","F4"],// 10
    ["00","A4","A4","A4","A4","A4","00","A4","A4","A4","A4","A4"], // 11
    ["00","Bb4","Bb4","Bb4","Bb4","Bb4","00","Bb4","Bb4","Bb4","Bb4","Bb4"], // 12
    ["A4"]
] @=> string notes[][];

[
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten]
] @=> dur durs[][];

[
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0]
] @=> int legato[][];

[
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0]
] @=> int staccato[][];

p.play(notes,durs,legato,staccato);