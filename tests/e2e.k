import std;
import event_signal from "..";

fn main() {
    var s = event_signal::SignalFd { mask: 5, pending: 6 }; // mask bits 0,2; pending bits 1,2 -> bit 2 (signo 3)
    let r = event_signal::read_signal(s);
    assert(r.ok && r.signo == 3 && s.pending == 2);

    let none = event_signal::read_signal(s);
    assert(!none.ok && none.rc == 1);
    assert(event_signal::signal_diagnostic(none.rc) == "no subscribed pending signal");
    var hi = event_signal::SignalFd { mask: 1 << 20, pending: 1 << 20 };
    let e_hi = event_signal::read_signal(hi);
    assert(!e_hi.ok && e_hi.rc == 1);
    print("E2E OK");
}
