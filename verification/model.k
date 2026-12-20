import std;
import event_signal from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mask in 0..8 {
        for pend in 0..8 {
            var s = event_signal::SignalFd { mask: mask, pending: pend };
            let deliv = mask & pend;
            let exp = deliv > 0;
            var want_bit: i64 = -1;
            if (deliv & 1) != 0 { want_bit = 0; }
            else if (deliv & 2) != 0 { want_bit = 1; }
            else if (deliv & 4) != 0 { want_bit = 2; }
            let r = event_signal::read_signal(s);
            let post = if exp {
                r.rc == 0 && r.signo == want_bit + 1 && s.pending == (pend ^ (1 << want_bit))
            } else {
                r.rc == 1 && s.pending == pend
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
