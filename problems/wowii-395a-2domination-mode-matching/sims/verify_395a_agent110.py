#!/usr/bin/env python3
"""Independent exact bitmask verification of the 33-vertex WOWII 395a witness."""
from collections import Counter
from functools import lru_cache


def graph(t):
    n = 16*t+1
    a = [0]*n
    h = 7*t
    def edge(u, v):
        assert u != v and not (a[u] >> v & 1)
        a[u] |= 1 << v
        a[v] |= 1 << u
    for i in range(h):
        edge(i, h)
    for i in range(t):
        p, pp, q, qq, u, v, x, y, z = range(h+1+9*i, h+10+9*i)
        for b in (p, pp):
            for c in (q, qq, u):
                edge(b, c)
        for b in (q, qq):
            edge(b, v)
        for b, c in ((u,x),(x,z),(z,y),(y,v),(z,h)):
            edge(b, c)
    return a


def bits(mask):
    while mask:
        l = mask & -mask
        yield l.bit_length()-1
        mask ^= l


def exact_matching(adj, vertices):
    @lru_cache(None)
    def mu(mask):
        if not mask:
            return 0
        u = (mask & -mask).bit_length()-1
        rest = mask ^ (1 << u)
        return max([mu(rest)] + [1+mu(rest ^ (1 << v)) for v in bits(rest & adj[u])])
    return mu(vertices)


def verify():
    adj = graph(2)
    n = len(adj)
    full = (1 << n)-1
    assert n == 33
    assert all(not (a >> i & 1) and a & ~full == 0 for i,a in enumerate(adj))
    assert all((adj[u] >> v & 1) == (adj[v] >> u & 1) for u in range(n) for v in range(n))
    seen = 1
    while True:
        nxt = seen
        for i in bits(seen):
            nxt |= adj[i]
        if seen == nxt:
            break
        seen = nxt
    assert seen == full
    deg = [a.bit_count() for a in adj]
    hist = Counter(deg)
    delta = min(deg)
    mode = min(d for d,m in hist.items() if m == max(hist.values()))
    M = sum(1 << v for v,d in enumerate(deg) if d == mode)
    A_delta = sum(1 << v for v,d in enumerate(deg) if d == delta)
    B = 0
    for v,d in enumerate(deg):
        if d == 2:
            B |= adj[v]
    H = full ^ A_delta
    assert hist == {1:14,2:4,3:14,16:1}
    assert delta == mode == 1 and M == A_delta == (1 << 14)-1
    assert B.bit_count() == 6 and all(not (adj[v] & B) for v in bits(B))
    mu_h = exact_matching(adj, H)
    mu_b = exact_matching(adj, B)
    assert (mu_h,mu_b) == (9,0)
    # Every leaf is forced, so enumerate all 2^19 choices on the other vertices.
    # This enumeration uses only the actual graph, not the analytic gadget lemma.
    best = n+1
    witness = None
    remaining = list(bits(H))
    assert remaining == list(range(14,33))
    for mask in range(1 << len(remaining)):
        S = A_delta | (mask << 14)
        size = S.bit_count()
        if size >= best:
            continue
        if all((adj[v] & S).bit_count() >= 2 for v in bits(full ^ S)):
            best, witness = size, S
    assert best == 24 and witness is not None
    explicit = A_delta | sum(1 << v for v in [15,16,17,21,22,24,25,26,30,31])
    assert explicit.bit_count() == best
    assert all((adj[v] & explicit).bit_count() >= 2 for v in bits(full ^ explicit))
    rhs = M.bit_count()+mu_h+mu_b
    assert rhs == 23 < best
    print(f"n={n} degrees={dict(sorted(hist.items()))} delta={delta} smallest_mode={mode}")
    print(f"exact: gamma2={best}, |M|={M.bit_count()}, mu(H)={mu_h}, mu(B)={mu_b}, RHS={rhs}")
    print("enumerated all 2^19 possible sets containing the forced leaves (size-pruned)")
    print("WOWII 395a COUNTEREXAMPLE VERIFIED")


if __name__ == "__main__":
    verify()
