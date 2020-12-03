BPM bpm;
Player p;
p.setPort(13);
bpm.tempo(65);

dur qn, den, dqn, en, sn, hn, dhn, fn, ten, tn;
bpm.qn => qn;
bpm.den => den;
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
    ["C6"], // 1
    ["Bb5"], // 2
    ["D6"], // 3
    ["C6"], // 4
    ["00","Db5","Db6"], // 5
    ["00","C5","C6"], // 6
    ["00","Bb4","Bb5"], // 7
    ["00","Ab4","Ab5"], // 8
    ["00","G4","G5"], // 9
    ["00"], // 10
    ["00","00","C6","C#6","D6","Eb6","E6"], // 11
    ["F6","E6","D6","C6","Bb5"], // 12
    ["A5","G5","G5","A5","G5","F#5","G5","C6"], // 13
    ["F5","C5","C5","C5","A4","A4","A4","F4","F4","F4","F4","F4"],
    ["F4","00","00"],
    ["00"],
    ["C6"],
    ["Bb5"],
    ["D6"],
    ["C6"]
    ["E6"],
    ["F6"]
] @=> string notes[][];

[
    [fn*7],
    [fn],
    [fn],
    [fn],
    [fn],
    [qn, qn, hn],
    [qn, qn, hn],
    [qn, qn, hn],
    [qn, qn, hn],
    [qn, qn, hn],
    [fn*2],
    [hn,ten,ten,ten,ten,ten,ten],
    [hn,en,en,en,en],
    [tn,hn-tn,en,tn,tn,tn,tn,qn],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [qn,qn,hn],
    [fn*6],
    [fn],
    [fn],
    [fn],
    [fn],
    [fn],
    [qn]
] @=> dur durs[][];

[
    [0],
    [0],
    [0],
    [0],
    [0],
    [0,4,4],
    [0,4,4],
    [0,4,4],
    [0,4,4],
    [0,4,4],
    [0],
    [0,0,4,4,4,4,4],
    [0,4,0,4,0],
    [4,1,3,4,4,4,4,4],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0],
    [0],
    [0],
    [0],
    [0],
    [0],
    [0],
    [0]
] @=> int legato[][];

[
    [0],
    [0],
    [0],
    [0],
    [0],
    [0,0,0],
    [0,0,0],
    [0,0,0],
    [0,0,0],
    [0,0,0],
    [0],
    [0,0,0,0,0,0,0],
    [0,0,0,0,0],
    [0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0],
    [0],
    [0],
    [0],
    [0],
    [0],
    [0],
    [0]
] @=> int staccato[][];

p.play(notes,durs,legato,staccato);