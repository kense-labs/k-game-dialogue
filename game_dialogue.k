namespace game_dialogue;

import std;
import .internal.game_dialogue_core;

struct DialogueChoice {
    choice_idx:   i64 = 0,
    choice_count: i64 = 3,
    player_flags: i64 = 1,
}

struct DialogueResult {
    ok:        bool = false,
    rc:        i64  = 0,
    next_node: i64  = -1,
}

inline fn dialogue_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "choice_index_out_of_bounds"; }
    if rc == 2 { return "dialogue_condition_not_met"; }
    return "unknown_error";
}

inline fn choose_reply(req: DialogueChoice&) -> DialogueResult {
    if req.choice_count <= 0 || req.choice_idx < 0 || req.choice_idx >= req.choice_count {
        return DialogueResult { ok: false, rc: 1, .. };
    }
    let need_mask = game_dialogue_core::choice_req_mask(req.choice_idx);
    if (req.player_flags & need_mask) != need_mask {
        return DialogueResult { ok: false, rc: 2, .. };
    }
    return DialogueResult { ok: true, rc: 0, next_node: game_dialogue_core::choice_next_node(req.choice_idx) };
}
