BPM bpm;
Player p;
p.setPort(1);
bpm.tempo(65);

dur hn, ten;
bpm.hn => hn;
bpm.ten => ten;

[
    ["00","A3","A3","A3","A3","A3","00","A3","A3","A3","A3","A3"],
    ["00","A3","A3","A3","A3","A3","00","A3","A3","A3","A3","A3"],
    ["00","A3","A3","A3","A3","A3","00","A3","A3","A3","A3","A3"],
    ["00","E3","E3","E3","E3","E3","00","E3","E3","E3","E3","E3"],
    ["00","E3","E3","E3","E3","E3","00","E3","E3","E3","E3","E3"],
    ["00","E3","E3","E3","E3","E3","00","E3","E3","E3","E3","E3"],
    ["00","A3","A3","A3","A3","A3","00","A3","A3","A3","A3","A3"],
    // ["00","C2","C2","C2","C2","C2","00","C2","C2","C2","C2","C2"], // 8
    ["00","A3","A3","A3","A3","A3","00","A3","A3","A3","A3","A3"], // 8
    ["00","D4","D4","D4","D4","D4","00","D4","D4","D4","D4","D4"], // 9
    ["00","D4","D4","D4","D4","D4","00","D4","D4","D4","D4","D4"],// 10
    ["00","F4","F4","F4","F4","F4","00","F4","F4","F4","F4","F4"], // 11
    ["00","G4","G4","G4","G4","G4","00","G4","G4","G4","G4","G4"], // 12
    ["F4"]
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