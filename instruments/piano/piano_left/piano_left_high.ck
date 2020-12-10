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
    ["00"],
    ["00"],
    ["00"],
    ["00","Bb3","Bb3","Bb3","Bb3","Bb3","00","Bb3","Bb3","Bb3","Bb3","Bb3"],
    ["00","Bb3","Bb3","Bb3","Bb3","Bb3","00","Bb3","Bb3","Bb3","Bb3","Bb3"],
    ["00","Bb3","Bb3","Bb3","Bb3","Bb3","00","Bb3","Bb3","Bb3","Bb3","Bb3"],
    ["00"], // 7
    ["00","F4","F4","F4","F4","F4","00","F4","F4","F4","F4","F4"], // 8
    ["00"], // 9
    ["00","Ab4","Ab4","Ab4","Ab4","Ab4","00","Ab4","Ab4","Ab4","Ab4","Ab4"],// 10
    ["00"], // 11
    ["00"] // 12
] @=> string notes[][];

[
    [fn],
    [fn],
    [fn],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [fn],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [fn],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [fn],
    [fn]
] @=> dur durs[][];

[
    [0],
    [0],
    [0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0],
    [0]
] @=> int legato[][];

[
    [0],
    [0],
    [0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0],
    [0]
] @=> int staccato[][];

[
    [0],
    [40],
    [40],
    [40,40,40,40,40,40,40,40,40,40,40,40],
    [40,40,40,40,40,40,40,40,40,40,40,40],
    [40,40,40,40,40,40,40,40,40,40,40,40],
    [40],
    [40,40,40,40,40,40,40,40,40,40,40,40],
    [40],
    [40,40,40,40,40,40,40,40,40,40,40,40],
    [40],
    [40]
] @=> int velocity[][];

p.play(notes,durs,legato,staccato,velocity);