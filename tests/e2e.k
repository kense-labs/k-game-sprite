import std;
import game_sprite from "..";

fn main() {
    var s = game_sprite::SpriteBatchSpec { sprite_count: 5, max_per_batch: 4 };
    let r = game_sprite::draw_sprites(s);
    assert(r.ok && r.batch_count == 2 && r.vertex_count == 20 && r.index_count == 30);

    var bad = game_sprite::SpriteBatchSpec { sprite_count: 5, max_per_batch: 0 };
    let e = game_sprite::draw_sprites(bad);
    assert(!e.ok && e.rc == 2);
    assert(game_sprite::sprite_diagnostic(e.rc) == "invalid_batch_limit");
    print("E2E OK");
}
