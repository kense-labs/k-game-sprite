import std;
import game_sprite from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let scs:  i64[4] = [-1, 0, 5, 8];
    let lims: i64[2] = [0, 4];
    for si in 0..4 {
        for li in 0..2 {
            let sc = scs[si];
            let lm = lims[li];
            var s = game_sprite::SpriteBatchSpec { sprite_count: sc, max_per_batch: lm };
            let res = game_sprite::draw_sprites(s);
            let exp = (sc >= 0) && (lm > 0);
            let exp_b = if sc == 0 { 0 } else { (sc + 3) / 4 };
            let post = if exp {
                res.rc == 0 && res.batch_count == exp_b && res.vertex_count == sc * 4
            } else {
                res.rc > 0 && res.batch_count == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
