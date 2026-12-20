import std;
import terminal_list from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cnt_i in 0..2 {
        for cur in 0..4 {
            for del_i in 0..6 {
                let cnt = if cnt_i == 0 { 0 } else { 8 };
                let del = if del_i == 0 { -5 } else if del_i == 1 { -1 } else if del_i == 2 { 0 } else if del_i == 3 { 2 } else if del_i == 4 { 4 } else { 10 };
                var l = terminal_list::ListModel { count: cnt, view_h: 3, cursor: cur, scroll: 0 };
                let exp = cnt > 0 && cur < cnt;
                let r = terminal_list::choose_row(l, del);
                let post = if exp {
                    r.rc == 0 && r.cursor >= 0 && r.cursor < cnt && r.cursor >= r.scroll && r.cursor < r.scroll + 3
                } else {
                    r.rc == 1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
