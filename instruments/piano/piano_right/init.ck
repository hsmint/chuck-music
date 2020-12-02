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
    ["F5","C5","A5","F5"],
    ["C6","Bb5","A5","G5","F5"],
    ["F#5","G5","00"],
    ["C5","E5","G5"], // 5
    ["Bb5","Bb5","D6","C6","Bb5"],
    ["G#5","A5","A5","00"],
    ["C6","A2","A2"], // 8
    ["C3","Bb2","Bb2","00"], // 9
    ["D6","B2","B2"], // 10
    ["C3","C6","Bb5","A5","G5","F5"],
    ["E5","F5","E5","F5","E5","F5","E5","F5","E5","F5","E5","F5","E5","F5","E5","F5","E5","F5","E5","F5","E5","F5","E5","F5","E5","F5","E5","F5","E5","F5","E5","D5","E5"],
    ["F5"]
] @=> string notes[][];

[
    [fn],
    [dqn+sn,sn,dqn+sn,sn],
    [dhn,sn,sn,sn,sn],
    [qn,qn,hn],
    [hn,qn,qn], // 5
    [hn,en,en,en,en],
    [en,en,qn,hn],
    [hn,dqn,en], // 8
    [en,en,qn,hn], // 9
    [hn,dqn,en],
    [qn,hn,sn,sn,sn,sn],  //11
    [tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn,tn/2,tn/2,tn,tn,tn],
    [tn]
] @=> dur durs[][];

[
    [0],
    [4,0,4,0],
    [4,4,4,4,4],
    [4,4,4],
    [4,4,4], // 5
    [1,3,4,4,4],
    [4,4,0,0],
    [0,0,0,0],
    [0,0,0,0],
    [0,0,0],
    [0,4,4,4,4,4],
    [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
    [0]
] @=> int legato[][];

[
    [0],
    [0,0,0,0],
    [0,0,0,0,0],
    [0,0,0],
    [0,0,0], // 5
    [0,0,0,0,0],
    [0,0,0,0],
    [0,0,0,0],
    [0,0,0,0],
    [0,0,0],
    [0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
    [0]
] @=> int staccato[][];

p.play(notes,durs,legato,staccato);