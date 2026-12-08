#!/usr/bin/env python3
"""Exact local tables and a literal reduced/expanded ten-hub witness.
Python 3 standard library only. Global theorem uses Lovasz parity factors.
"""
from itertools import product, combinations

BITS = list(product(range(2), repeat=3))
TYPES = (0, 1, 3)  # 0 = free; 1,3 = constant relay type
NBS = list(product(range(4), range(2)))


def safe(t, b, r):
    return t == 0 or r not in ((t + 2*b) % 4, (t + 1 + 2*b) % 4)


def opposite(r, p):
    pair = (0, 3) if r in (1, 2) else (1, 2)
    return next(s for s in pair if s % 2 == (r + p + 1) % 2)


def succeeds(a, ts, ns):
    for bs in BITS:
        r = (a + sum(bs)) % 4
        bad = [j for j in range(3) if not safe(ts[j], bs[j], r)]
        if not bad:
            return True
        if len(bad) == 1:
            j = bad[0]
            aw, p = ns[j]
            if (opposite(r, p) - aw - bs[j]) % 4 <= 2:
                return True
    return False


def predicted(a, ts, ns):
    majors = [j for j in range(3) if ts[j] == a]
    return a in (1, 3) and (len(majors) == 3 or (
        len(majors) == 2 and all(ns[j] == (a, 1) for j in majors)))


def checks():
    ct = failures = 0
    for a, ts, ns in product(range(4), product(TYPES, repeat=3), product(NBS, repeat=3)):
        bad = not succeeds(a, ts, ns)
        assert bad == predicted(a, ts, ns), (a, ts, ns)
        ct += 1
        failures += bad
    print('one-mark profiles', ct, 'failures', failures)
    for a, aw, p in product((1, 3), (1, 3), (0, 1)):
        t = (opposite((a+1) % 4, p)-aw) % 4
        assert t == (3 if p and a == aw else 1 if p else 2 if a == aw else 0)
    for t, u in product(range(3), repeat=2):
        assert any(z <= t <= z+1 and z <= u <= z+1 for z in range(2)) == ({t,u} != {0,2})
    for a, t, bs in product((1, 3), (1, 3), BITS):
        b, x, y = bs
        minority = b != x and b != y
        assert safe(t,b,(a+sum(bs))%4) == (minority if a == t else not minority)
    for bs in BITS:
        y = sum(bs)%2
        z = [b^y for b in bs]
        assert ((1-z[0])+z[1]+z[2] == 1) == (not (bs[0] != bs[1] and bs[0] != bs[2]))
    for a, y in product((1,3), range(2)):
        b = 1-y
        re, rm = (a+y+2*b)%4, (a+3*b)%4
        assert safe(a,y,re) and safe(4-a,b,re) and safe(4-a,b,rm)
        assert re%2 != rm%2
    print('two-mark, minority, factor and triple local checks PASS')


def example():
    # Two K_{2,3} shores joined by a perfect matching of degree-two rows.
    # Both shores have odd order. All cross edges have type 1, so marks
    # are on the type-3 shore. Physical bipartition bits sum to five.
    E = [(u,v) for u in (0,1) for v in (2,3,4)]
    E += [(u,v) for u in (5,6) for v in (7,8,9)]
    E += [(2,7),(3,8),(4,9)]
    a = [1]*5+[3]*5
    c = [1,1,0,0,0,0,0,1,1,1]
    ty = [1]*6+[3]*6+[1]*3
    D = set(range(12,15))
    P = {7,8,9}
    inc = [[i for i,(u,v) in enumerate(E) if j in (u,v)] for j in range(10)]
    def other(i,v):
        u,w = E[i]
        return w if u == v else u
    def connected(rem):
        seen = {next(iter(rem))}
        while True:
            nxt = seen | {v for u,w in E for x,v in ((u,w),(w,u)) if x in seen and v in rem}
            if nxt == seen:
                return seen == rem
            seen = nxt
    for k in range(3):
        for deleted in combinations(range(10),k):
            assert connected(set(range(10))-set(deleted))
    assert sum(c)%2 == 1 and sum((x+1)%4//2 for x in a)%2 == 1
    for v in range(10):
        ts = [ty[i] for i in inc[v]]
        ns = [(a[other(i,v)],c[v]^c[other(i,v)]) for i in inc[v]]
        assert not succeeds(a[v],ts,ns)
        assert sum(t == a[v] and nb == (a[v],1) for t,nb in zip(ts,ns)) >= 2
    assert all(not (u in P and v in P) for u,v in E)
    nsol = 0
    witness = None
    for h in product(range(2), repeat=len(E)):
        deg = [sum(h[i] for i in inc[v]) for v in range(10)]
        if not all(deg[v] == 1+c[v] if v in P else deg[v]%2 == c[v] for v in range(10)):
            continue
        nsol += 1
        # Invert the incidence transformation, with U = first shore.
        b = []
        for i,(u,v) in enumerate(E):
            z = []
            for w in (u,v):
                y = c[w] ^ (w < 5) ^ 1
                z.append(h[i] ^ c[w] ^ (i in D and w in P) ^ y)
            assert z[0] == z[1]
            b.append(z[0])
        r = [(a[v]+sum(b[i] for i in inc[v]))%4 for v in range(10)]
        assert all(r[v]%2 == c[v]^(v<5) for v in range(10))
        # Expand each edge into a constant relay chain of length 2 or 3,
        # with a leaf at each internal root. Root offset t, leaf offset t+1
        # gives a genuine bad decoration. Check every expanded edge.
        for i,(u,v) in enumerate(E):
            n = 2 if c[u]^c[v] else 1
            t = ty[i]
            L = ((t+2*b[i])%4,(t+1+2*b[i])%4)
            rr = next((p for p in product(L,repeat=n) if all(x!=y for x,y in zip((r[u],)+p,p+(r[v],)))),None)
            assert rr is not None
            for R in rr:
                leaf_bit = (R-t-2*b[i])%4
                assert leaf_bit in (0,1) and R != (t+1+leaf_bit)%4
        if witness is None:
            witness = b
    assert nsol > 0
    print('ten-hub example: 3-connectivity, all local failures, factor witnesses', nsol, 'first bits', witness)


if __name__ == '__main__':
    checks()
    example()
