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
    assert(game_sprite::sprite_diagnostic(0) == "ok");
    assert(game_sprite::sprite_diagnostic(1) == "negative_sprite_count");
    assert(game_sprite::sprite_diagnostic(2) == "invalid_batch_limit");
    assert(game_sprite::sprite_diagnostic(99) == "unknown_error");
    var cov_s_1 = game_sprite::SpriteBatchSpec { sprite_count: -1, max_per_batch: 4 };
    let cov_r_1 = game_sprite::draw_sprites(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_z = game_sprite::SpriteBatchSpec { sprite_count: 0, max_per_batch: 4 };
    let cov_rz = game_sprite::draw_sprites(cov_z);
    assert(cov_rz.ok && cov_rz.batch_count == 0 && cov_rz.vertex_count == 0);
    print("E2E OK");
}
