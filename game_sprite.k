namespace game_sprite;

import std;
import .internal.game_sprite_core;

struct SpriteBatchSpec {
    sprite_count:  i64 = 5,
    max_per_batch: i64 = 4,
}

struct SpriteBatchResult {
    ok:           bool = false,
    rc:           i64  = 0,
    batch_count:  i64  = 0,
    vertex_count: i64  = 0,
    index_count:  i64  = 0,
}

inline fn sprite_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative_sprite_count"; }
    if rc == 2 { return "invalid_batch_limit"; }
    return "unknown_error";
}

inline fn draw_sprites(req: SpriteBatchSpec&) -> SpriteBatchResult {
    if req.sprite_count < 0 || req.sprite_count > 10000 {
        return SpriteBatchResult { ok: false, rc: 1, .. };
    }
    if req.max_per_batch <= 0 || req.max_per_batch > 1024 {
        return SpriteBatchResult { ok: false, rc: 2, .. };
    }
    if req.sprite_count == 0 {
        return SpriteBatchResult { ok: true, rc: 0, batch_count: 0, vertex_count: 0, index_count: 0 };
    }
    let batches = (req.sprite_count + req.max_per_batch - 1) / req.max_per_batch;
    return SpriteBatchResult {
        ok:           true,
        rc:           0,
        batch_count:  batches,
        vertex_count: game_sprite_core::quad_vertices(req.sprite_count),
        index_count:  game_sprite_core::quad_indices(req.sprite_count),
    };
}
