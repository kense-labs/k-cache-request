import std;
import cache_request from "..";

fn main() {
    var c = cache_request::RequestCache { .. };
    let r1 = cache_request::cache_request(c, 100, 1, 55);
    assert(r1.ok && r1.reset_occurred && !r1.hit && r1.value == 55);
    let r2 = cache_request::cache_request(c, 100, 1, 99);
    assert(r2.ok && !r2.reset_occurred && r2.hit && r2.value == 55);
    let r3 = cache_request::cache_request(c, 101, 1, 88);
    assert(r3.ok && r3.reset_occurred && !r3.hit && r3.value == 88);

    let bad = cache_request::cache_request(c, 0, 1, 1);
    assert(!bad.ok && bad.rc == 1);
    assert(cache_request::request_diagnostic(bad.rc) == "invalid request id or cache key");
    print("E2E OK");
}
