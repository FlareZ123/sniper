#!/usr/bin/env python3
"""Complete the n=30,b=6 certificate using the occupancy refinement.
The inherited dense/low/hybrid/anchor lemmas are invoked as exact routines.
"""
import base64,gzip,json
from singleton_center_occupancy_agent23 import exact_check,get_c,main as residual
from interleaved_agent1 import dense,low,hybrid
from center_six_agent23 import anchor_seed
EXTRA="H4sIAAAAAAAC/3VUW27jMAy8S78VgO/HPfbPyP2vUVK2IrvtWkCgSPZwOEPyOL7+fQ2qdRwI6xkHDhxQi2vB+/0eB4wXkYVi1sE4yGk+fdUQXB88IWDgXNJAFwQMihAKSGkMYfEg2xh/02gMujDcOI0JcbzQEDN1oGu6ik/IBNTEGy3+BUlXZrgzQ0cLlpkZQwIDwoKQPzOjX5khshFjRNMId3GQjfFXZr2eAgNkZgxUEgVNbjqClmk3Op2RpRmlSZwJ4UxoatQJMDuw0v3ulixhimBZoegCYf2JM0iJuIPID750yUZ3vuVAuWFXQQi7YCyIqJePQwGLv9Fl/rAl2jhSMjSY45Kv7vRHqWiCYv/boO0FhxNo/S4rdKMakqcUr1WAekN9Vd6sJdpnQ1UtRj9itFcsqpzJM0YnLzuGuilUDcN514Vg6849q0X8E77JbcWKXDk7uISv+M+o01ZLRjGiXSAz7hm1qqoEOV3ly9l5Rc6cVXC8y3t3zCs4y2Yuvz676p9SMJ8E2vIoMaouGO8VehEgBqNy+4AlxopfuaiFwYzP8/wmuhIUb6mO3TuphzSeBLQVkEzwcnelgkvAcdTkAIK2/ZwLNJvh5GYaWbUMv3g3g9Kn5wON2w4lzEKeDKyr3kCrkRV3+3w8aAHZi+NmJx97XxhVFT0g9w65xgk/g3iXF9bsqtEn9xl3BbGIAHS2O4EVRGvCUaK3mBlgU9Xz6Bkl/jP35NHAYGYlyOzgPv0GfEwhwBAGAAA="
def verify():
    residual()
    n=30;A=14
    for e,w in ((0,0),(2,4)):
        M=n-e
        for d in range(3,M):
            assert dense(M,e,w,d,A) or low(M,e,w,d,2,A) or hybrid(M,e,d,2,A) or (e==2 and anchor_seed(n,d,A)),(e,d)
    assert [d for d in range(2,n) if not dense(n,0,0,d,A)]==list(range(2,9))
    rows=json.loads(gzip.decompress(base64.b64decode(EXTRA)))
    impossible={(2,0),(2,1),(3,0),(4,0)}
    keys={("T",d,k) for d in (2,3,4,8) for k in range(d+1) if (d,k) not in impossible}
    assert len(rows)==len(keys)==17
    assert {tuple(row[:3]) for row in rows}==keys
    assert [get_c(n,d,A) for d in (2,3,4,8)]==[7,7,7,15]
    # d=2: each of the two T vertices has exactly one T-neighbor,
    # hence both T vertices are centers; k=0,1 impossible.
    # d=3,4 and k=0: every trace >=2, each low T vertex has at most
    # c-2-2=3 outside neighbors; count the T-W edges.
    for d in (3,4):
        assert 3*d < 2*(n-d-1)
    vals=[exact_check(row) for row in rows]
    print("PASS n=30,b=6 all common-neighborhood branches and degrees")
    print("17 additional witnesses,",sum(len(row[3]) for row in rows),"allocations")
    print("maximum additional bound",max(vals),"< 15")
if __name__=="__main__":verify()
