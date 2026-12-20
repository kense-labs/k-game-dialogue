import std;
import game_dialogue from "..";

fn main() {
    var d = game_dialogue::DialogueChoice { choice_idx: 1, choice_count: 3, player_flags: 1 };
    let r = game_dialogue::choose_reply(d);
    assert(r.ok && r.next_node == 11);

    var locked = game_dialogue::DialogueChoice { choice_idx: 2, choice_count: 3, player_flags: 1 };
    let e = game_dialogue::choose_reply(locked);
    assert(!e.ok && e.rc == 2);
    assert(game_dialogue::dialogue_diagnostic(e.rc) == "dialogue_condition_not_met");
    print("E2E OK");
}
