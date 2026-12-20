import std;
import font_variable from "..";

fn main() {
    let r = font_variable::set_axes(650, 150);
    assert(r.ok && r.norm_wght == 500 && r.norm_wdth == 500);

    let bad = font_variable::set_axes(50, 100);
    assert(!bad.ok && bad.rc == 1);
    assert(font_variable::variable_diagnostic(bad.rc) == "axis_value_out_of_range");

    let def = font_variable::set_axes(400, 100);
    assert(def.ok && def.norm_wght == 0 && def.norm_wdth == 0);
    assert(font_variable::variable_diagnostic(0) == "ok");
    assert(font_variable::variable_diagnostic(1) == "axis_value_out_of_range");
    assert(font_variable::variable_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
