namespace terminal_list;

import std;
import .internal.terminal_list_core;

struct ListModel {
    count:  i64 = 10,
    view_h: i64 = 4,
    cursor: i64 = 0,
    scroll: i64 = 0,
}

struct RowResult {
    ok:     bool = false,
    rc:     i64  = 0,
    cursor: i64  = 0,
    scroll: i64  = 0,
}

inline fn list_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_list_bounds"; }
    return "unknown_error";
}

inline fn choose_row(list: ListModel&, delta: i64) -> RowResult {
    if list.count <= 0 || list.view_h <= 0 || list.cursor < 0 || list.cursor >= list.count || list.scroll < 0 {
        return RowResult { ok: false, rc: 1, .. };
    }
    let next = terminal_list_core::clamp_i64(list.cursor + delta, 0, list.count - 1);
    var sc = list.scroll;
    if next < sc {
        sc = next;
    }
    if next >= list.scroll + list.view_h {
        sc = next - list.view_h + 1;
    }
    list.cursor = next;
    list.scroll = sc;
    return RowResult { ok: true, rc: 0, cursor: next, scroll: sc };
}
