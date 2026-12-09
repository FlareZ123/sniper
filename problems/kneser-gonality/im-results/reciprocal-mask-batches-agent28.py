"""Exact local batch-identity checks (not the asymptotic proof)."""
from itertools import product

for m in range(2, 13):
    Q = m + 1
    star = Q
    def missing(u, v, c):
        b = (c-v) % Q
        return frozenset((u, star if b == u else b))
    for c in range(Q):
        for u in range(Q):
            ms = [missing(u,v,c) for v in range(Q)]
            assert len(set(ms)) == Q
            assert set.intersection(*map(set,ms)) == {u}
            for v in range(Q):
                actual = {a for a in range(Q)
                          if u == a or v == (c-a) % Q}
                if (u+v) % Q == c:
                    actual.add(star)
                assert actual == missing(u,v,c)
        for v in range(Q):
            ms = [missing(u,v,c) for u in range(Q)]
            assert len(set(ms)) == Q
            assert set.intersection(*map(set,ms)) == {(c-v)%Q}
    for u,v,up,vp in product(range(Q),repeat=4):
        if u != up and v != vp:
            assert sum(bool(missing(u,v,c)&missing(up,vp,c))
                       for c in range(Q)) <= 3
    print("m",m,"batch identities and cross-collision bound verified")
