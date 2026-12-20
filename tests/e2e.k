import std;
import terminal_list from "..";

fn main() {
    var l = terminal_list::ListModel { count: 10, view_h: 4, cursor: 1, scroll: 0 };
    let r = terminal_list::choose_row(l, 5);
    assert(r.ok && r.cursor == 6 && r.scroll == 3);

    var empty = terminal_list::ListModel { count: 0, view_h: 4, cursor: 0, scroll: 0 };
    let e = terminal_list::choose_row(empty, 1);
    assert(!e.ok && e.rc == 1);
    assert(terminal_list::list_diagnostic(e.rc) == "invalid_list_bounds");

    let up = terminal_list::choose_row(l, -10);
    assert(up.ok && up.cursor == 0 && up.scroll == 0);
    assert(terminal_list::list_diagnostic(0) == "ok");
    assert(terminal_list::list_diagnostic(1) == "invalid_list_bounds");
    assert(terminal_list::list_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
