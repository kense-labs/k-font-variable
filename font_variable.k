namespace font_variable;

import std;
import .internal.font_variable_core;

struct AxisCoords {
    ok:        bool = false,
    rc:        i64  = 0,
    norm_wght: i64  = 0,
    norm_wdth: i64  = 0,
}

inline fn variable_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "axis_value_out_of_range"; }
    return "unknown_error";
}

// wght: [100, 400, 900], wdth: [50, 100, 200]
inline fn set_axes(wght: i64, wdth: i64) -> AxisCoords {
    if wght < 100 || wght > 900 || wdth < 50 || wdth > 200 {
        return AxisCoords { ok: false, rc: 1, .. };
    }
    let nw = font_variable_core::normalize_axis(wght, 400, 100, 900);
    let nd = font_variable_core::normalize_axis(wdth, 100, 50, 200);
    return AxisCoords { ok: true, rc: 0, norm_wght: nw, norm_wdth: nd };
}
