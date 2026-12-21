namespace font_variable_core;

inline fn normalize_axis(v: i64, def_v: i64, min_v: i64, max_v: i64) -> i64 {
    if v == def_v { return 0; }
    if v < def_v { return -((def_v - v) * 1000) / (def_v - min_v); }
    return ((v - def_v) * 1000) / (max_v - def_v);
}
