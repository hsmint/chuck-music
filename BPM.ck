public class BPM {
    // qn - 4분음표 (1박)
    // en - 8분음표 (0.5박)
    // sn - 16분음표 (0.25박)
    // tn - 32분음표 (0.125박)
    // hn - 2분음표 (2박)
    // dhn - 점2분음표 (3박)
    // fn - 온음표 (4박)
    // dqn - 점4분음표(1.5박)
    // ten(triple eighth note)- 셋잇단음표(1/3 박)
    static dur qn, den, dqn, en, sn, hn, dhn, fn, tn, ten;
    
    fun void tempo(float beat) {
        (60.0 / beat) :: second => qn;
        qn / 2 => en;
        qn / 3 => ten;
        qn * 2 => hn;
        qn * 4 => fn;
        qn / 4 => sn;
        qn / 8 => tn;
        sn + en => den;
        qn + en => dqn;
        qn + hn => dhn;
    } 
}