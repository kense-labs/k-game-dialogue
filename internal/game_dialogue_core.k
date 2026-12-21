namespace game_dialogue_core;

import std;

inline fn choice_req_mask(choice: i64) -> i64 {
    if choice == 0 { return 0; }
    if choice == 1 { return 1; }
    return 3;
}

inline fn choice_next_node(choice: i64) -> i64 {
    return 10 + choice;
}
