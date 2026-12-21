namespace cache_request;

import std;
import .internal.cache_request_core;

struct RequestCache {
    active_req: i64    = 0,
    len:        i64    = 0,
    keys:       i64[8] = [0; 8],
    vals:       i64[8] = [0; 8],
}

struct ReqCacheReply {
    ok:             bool = false,
    rc:             i64  = 0,
    reset_occurred: bool = false,
    hit:            bool = false,
    value:          i64  = 0,
}

inline fn request_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid request id or cache key";
}

inline fn cache_request(c: RequestCache&, req_id: i64, key: i64, write_val: i64) -> ReqCacheReply {
    if req_id <= 0 || key <= 0 {
        return ReqCacheReply { ok: false, rc: 1, .. };
    }
    var reset = false;
    if c.active_req != req_id {
        c.active_req = req_id;
        c.len = 0;
        reset = true;
    }
    for i in 0..c.len {
        if c.keys[(i) & 7] == key {
            return ReqCacheReply { ok: true, rc: 0, reset_occurred: reset, hit: true, value: c.vals[(i) & 7] };
        }
    }
    if c.len < 8 {
        c.keys[(c.len) & 7] = key;
        c.vals[(c.len) & 7] = write_val;
        c.len += 1;
    }
    let _same = cache_request_core::same_scope(c.active_req, req_id);
    return ReqCacheReply { ok: true, rc: 0, reset_occurred: reset, hit: false, value: write_val };
}
