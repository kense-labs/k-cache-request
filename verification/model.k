import std;
import cache_request from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for prev_req in 1..3 {
        for req in 0..3 {
            for key in 0..3 {
                var c = cache_request::RequestCache { active_req: prev_req, len: 1, .. };
                c.keys[0] = 1; c.vals[0] = 42;
                let exp = req > 0 && key > 0;
                let wreset = exp && req != prev_req;
                let whit = exp && !wreset && key == 1;
                let wval = if whit { 42 } else { 77 };
                let r = cache_request::cache_request(c, req, key, 77);
                let post = if exp {
                    r.rc == 0 && r.reset_occurred == wreset && r.hit == whit && r.value == wval && c.active_req == req
                } else {
                    r.rc > 0 && c.active_req == prev_req && c.len == 1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
