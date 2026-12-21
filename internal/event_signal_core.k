namespace event_signal_core;

import std;

inline fn lowest_bit_index(bits: i64) -> i64 {
    for i in 0..16 {
        if ((bits >> i) & 1) != 0 { return i; }
    }
    return -1;
}
