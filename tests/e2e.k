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
    assert(game_dialogue::dialogue_diagnostic(0) == "ok");
    assert(game_dialogue::dialogue_diagnostic(1) == "choice_index_out_of_bounds");
    assert(game_dialogue::dialogue_diagnostic(2) == "dialogue_condition_not_met");
    assert(game_dialogue::dialogue_diagnostic(99) == "unknown_error");
    var cov_s_1 = game_dialogue::DialogueChoice { choice_idx: 1, choice_count: 0, player_flags: 1 };
    let cov_r_1 = game_dialogue::choose_reply(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
