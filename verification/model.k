import std;
import game_dialogue from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ch in 0..4 {
        for flg in 0..4 {
            var d = game_dialogue::DialogueChoice { choice_idx: ch, choice_count: 3, player_flags: flg };
            let res = game_dialogue::choose_reply(d);
            let need = if ch == 0 { 0 } else if ch == 1 { 1 } else { 3 };
            let exp = (ch < 3) && ((flg & need) == need);
            let post = if exp {
                res.rc == 0 && res.next_node == 10 + ch
            } else {
                res.rc > 0 && res.next_node == -1
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
