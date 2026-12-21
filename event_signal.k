namespace event_signal;

import std;
import .internal.event_signal_core;

struct SignalFd {
    mask:    i64 = 0,
    pending: i64 = 0,
}

struct SignalRead {
    ok:    bool = false,
    rc:    i64  = 0,
    signo: i64  = 0,
}

inline fn signal_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "no subscribed pending signal";
}

inline fn read_signal(s: SignalFd&) -> SignalRead {
    let deliverable = s.mask & s.pending;
    if deliverable <= 0 {
        return SignalRead { ok: false, rc: 1, signo: 0 };
    }
    let bit = event_signal_core::lowest_bit_index(deliverable);
    if bit < 0 {
        return SignalRead { ok: false, rc: 1, signo: 0 };
    }
    s.pending = s.pending ^ (1 << bit);
    return SignalRead { ok: true, rc: 0, signo: bit + 1 };
}
