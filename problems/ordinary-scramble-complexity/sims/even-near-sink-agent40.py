#!/usr/bin/env python3
"""Exact small-multigraph diagnostics for arbitrary even near-minimum cuts.

No third-party packages. Edges have positive integral multiplicities. Tests
crossing identities, vertex-sink contraction, and refined-cycle classification.
This does not implement the finite-state MSO decision algorithm.
"""
from collections import Counter
from itertools import combinations
from random import Random

RNG = Random(40061202)
COUNTS = Counter()


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


class Graph:
    def __init__(self, n):
        self.n = n
        self.full = (1 << n) - 1
        self.a = [[0] * n for _ in range(n)]

    def add(self, u, v, w=1):
        assert u != v and w > 0
        self.a[u][v] += w
        self.a[v][u] += w

    def cut_table(self):
        d = [sum(row) for row in self.a]
        f = [0] * (1 << self.n)
        for s in range(1, len(f)):
            bit = s & -s
            u = bit.bit_length() - 1
            r = s ^ bit
            f[s] = f[r] + d[u] - 2 * sum(self.a[u][v] for v in bits(r))
        return f

    def edges(self, a, b):
        return sum(self.a[u][v] for u in bits(a) for v in bits(b))

    def connected(self, s):
        if not s:
            return False
        seen = s & -s
        while True:
            nxt = seen
            for u in bits(seen):
                for v in bits(s ^ seen):
                    if self.a[u][v]:
                        nxt |= 1 << v
            if nxt == seen:
                return seen == s
            seen = nxt


def mask(vs):
    return sum(1 << v for v in vs)


def submasks(s):
    x = (s - 1) & s
    while x:
        yield x
        x = (x - 1) & s


def ordered_cuts(g, region, cap, f, left=None, right=None):
    """Oriented internal cuts of given cost, splitting t external ports each.
    If left/right supplied, require exact port-group alignment. Otherwise orient
    all equal-capacity balanced cuts by a single fixed external port endpoint.
    """
    outside = g.full ^ region
    if left is None:
        root = next(u for u in bits(region) if g.edges(1 << u, outside))
    cuts = []
    for x in submasks(region):
        if left is None:
            if not (x >> root & 1):
                continue
        elif g.edges(region ^ x, left) or g.edges(x, right):
            continue
        if g.edges(x, region ^ x) != cap:
            continue
        if left is None and 2 * g.edges(x, outside) != f[region]:
            continue
        cuts.append(x)
    cuts.sort(key=int.bit_count)
    assert all(a & b == a and a != b for a, b in zip(cuts, cuts[1:])), cuts
    return cuts


def layers(region, cuts):
    prev = 0
    result = []
    for x in cuts + [region]:
        assert prev & x == prev and prev != x
        result.append(x ^ prev)
        prev = x
    return result


def verify_crossing(g, f, t):
    mins = [x for x in range(1, g.full) if f[x] == 2*t]
    near = [x for x in range(1, g.full) if f[x] == 2*t+1]
    for m in mins:
        for s in near:
            a = m & s
            b = m & (g.full ^ s)
            c = s & (g.full ^ m)
            d = g.full ^ (a | b | c)
            if not all((a,b,c,d)):
                continue
            assert not g.edges(a,d) and not g.edges(b,c)
            assert g.edges(a,c) == g.edges(b,d) == t
            assert sorted((g.edges(a,b),g.edges(c,d))) == [t,t+1]
            assert sorted((f[a],f[b],f[c],f[d])) == [2*t,2*t,2*t+1,2*t+1]
            COUNTS['crossing pairs'] += 1
    return mins, near


def is_away(x, branches):
    return any(x & b == x for b in branches)


def check_vertex(g, branches, core, t):
    f = g.cut_table()
    if min(f[1:-1]) != 2*t or any(f[b] != 2*t for b in branches):
        return
    mins, near = verify_crossing(g, f, t)
    if any(not (is_away(x, branches) or is_away(g.full ^ x, branches)) for x in mins):
        return
    if not core and len(branches) <= 2:
        return
    assert core == g.full ^ sum(branches)
    if not core and len(branches) == 3:
        COUNTS['virtual triangles'] += 1
        check_cycle(g, branches, t)
        return
    COUNTS['vertex sinks'] += 1
    blocks = [1 << x for x in bits(core)]
    for b in branches:
        bs = layers(b, ordered_cuts(g,b,t,f))
        assert all(f[z] == 2*t and g.connected(z) for z in bs)
        blocks.extend(bs)
        COUNTS['balanced vertex beads'] += len(bs)
    q = Graph(len(blocks))
    for i,j in combinations(range(len(blocks)),2):
        w = g.edges(blocks[i],blocks[j])
        if w:
            q.add(i,j,w)
    qf = q.cut_table()
    assert min(qf[1:-1]) == 2*t
    terminals = mask(i for i,row in enumerate(q.a) if sum(row)%2)
    assert not any(terminals >> i & 1 for i in range(len(blocks)) if blocks[i] & core == 0)
    for x in range(1,q.full):
        lift = sum(blocks[i] for i in bits(x))
        assert qf[x] == f[lift]
        if qf[x] == 2*t:
            assert x & terminals in (0, terminals)
    chosen = [x for x in mins if is_away(g.full ^ x,branches)]
    for s in near:
        if any(c & s == c or c & (g.full ^ s) == c for c in chosen):
            COUNTS['forced vertex near shores'] += 1
            continue
        assert all(s & b in (0,b) for b in blocks), (g.a,branches,core,s,blocks)
        COUNTS['quotient vertex near shores'] += 1
    COUNTS['contracted vertex graphs'] += 1


def check_cycle(g, beads, t):
    f = g.cut_table()
    if min(f[1:-1]) != 2*t or any(f[b] != 2*t for b in beads):
        return
    m = len(beads)
    assert m >= 3
    assert all(g.edges(beads[i],beads[(i+1)%m]) == t for i in range(m))
    assert all(g.edges(beads[i],beads[j]) == 0 for i,j in combinations(range(m),2) if (j-i) not in (1,m-1))
    mins, near = verify_crossing(g,f,t)
    COUNTS['cycle graphs'] += 1
    refined = []
    for i,b in enumerate(beads):
        refined.extend(layers(b,ordered_cuts(g,b,t,f,beads[i-1],beads[(i+1)%m])))
    assert all(f[b]==2*t and g.connected(b) for b in refined)
    COUNTS['refined beads'] += len(refined)
    COUNTS['new balanced beads'] += len(refined)-len(beads)
    m = len(refined)
    micros, ordinary = [], []
    for i,b in enumerate(refined):
        assert g.edges(b,refined[i-1]) == t == g.edges(b,refined[(i+1)%m])
        assert not ordered_cuts(g,b,t,f,refined[i-1],refined[(i+1)%m])
        cs = ordered_cuts(g,b,t+1,f,refined[i-1],refined[(i+1)%m])
        ls = layers(b,cs)
        ordinary.extend([False]*(len(ls)-1)+[True]) # boundary after micro-layer
        micros.extend(ls)
        COUNTS['special boundaries'] += len(cs)
    all_shores = {}
    for i,j in combinations(range(len(micros)),2):
        if not (ordinary[i] or ordinary[j]):
            continue
        s = sum(micros[i+1:j+1])
        expected = 2*t if ordinary[i] and ordinary[j] else 2*t+1
        assert f[s] == expected, (g.a,micros,ordinary,i,j,f[s],expected)
        all_shores[s] = all_shores[g.full ^ s] = expected
        COUNTS['encoded interval pairs'] += 1
    for s in mins+near:
        if s in all_shores:
            COUNTS['represented cheap shores'] += 1
            continue
        assert is_away(s,refined) or is_away(g.full ^ s,refined), (g.a,refined,micros,s,f[s])
        COUNTS['confined cheap shores'] += 1
    # The edge frontier of any linear micro-layer interval is bounded by the
    # sum of its two boundary capacities, including skipped-layer edges.
    for i,j in combinations(range(len(micros)),2):
        s = sum(micros[i+1:j+1])
        assert f[s] <= (t if ordinary[i] else t+1)+(t if ordinary[j] else t+1)
        COUNTS['frontier checks'] += 1


def random_ring(t, orders, pattern):
    n = sum(orders)
    g = Graph(n)
    bead_vs = []
    start = 0
    for b in orders:
        vs = list(range(start,start+b))
        start += b
        bead_vs.append(vs)
        if pattern == 0:
            for u,v in combinations(vs,2):
                w = RNG.randrange(0,2*t+2)
                if w:
                    g.add(u,v,w)
        else:
            for u,v in zip(vs,vs[1:]):
                g.add(u,v,RNG.choice((t,t+1,2*t)))
            if b >= 3 and RNG.randrange(2):
                g.add(vs[0],vs[-1],1)
    for vs,ws in zip(bead_vs,bead_vs[1:]+bead_vs[:1]):
        if pattern:
            g.add(vs[-1],ws[0],t)
        else:
            for _ in range(t):
                g.add(RNG.choice(vs),RNG.choice(ws))
    return g, [mask(vs) for vs in bead_vs]


def random_vertex(t, ncore, orders, pattern):
    g = Graph(ncore+sum(orders))
    for u,v in combinations(range(ncore),2):
        g.add(u,v,2*t+2)
    bs=[]
    start=ncore
    for b in orders:
        vs=list(range(start,start+b))
        start+=b
        bs.append(mask(vs))
        for u,v in zip(vs,vs[1:]):
            g.add(u,v,RNG.choice((t,t+1,2*t,2*t+1)))
        if b>=3 and RNG.randrange(2):
            g.add(vs[0],vs[-1],1)
        if pattern==0:
            for _ in range(2*t):
                g.add(RNG.choice(vs),RNG.randrange(ncore))
        else:
            for _ in range(t):
                g.add(vs[0],RNG.randrange(ncore))
                g.add(vs[-1],RNG.randrange(ncore))
    return g,bs,(1<<ncore)-1


def empty_core(t, m, orders):
    # Complete branch quotient with integer regular weights (degree 2t).
    # For m=3 this is exactly the virtual triangle. For m=5, t>=2,
    # positive cycle weight t-1 and chord weight 1 gives degree 2t.
    g=Graph(sum(orders)); bs=[]; vv=[]; start=0
    for b in orders:
        vs=list(range(start,start+b)); start+=b; vv.append(vs); bs.append(mask(vs))
        for u,v in zip(vs,vs[1:]):
            g.add(u,v,RNG.choice((t,t+1,2*t)))
    for i,j in combinations(range(m),2):
        w=t if m==3 else (t-1 if (j-i) in (1,m-1) else 1)
        for _ in range(w):
            g.add(RNG.choice(vv[i]),RNG.choice(vv[j]))
    return g,bs,0


def main():
    for t in range(2,7):
        # Two core vertices share a near-capacity route; a balanced branch
        # provides the remaining t edge-disjoint routes. Its bead positions
        # give unforced quotient near cuts, including true branch splits.
        for length in range(1,6):
            g=Graph(length+2)
            g.add(0,1,t+1)
            path=[0]+list(range(2,length+2))+[1]
            for u,v in zip(path,path[1:]):
                g.add(u,v,t)
            check_vertex(g,[g.full^3],3,t)
        for _ in range(30):
            m=RNG.choice((3,4,5))
            orders=[RNG.randint(1,3) for _ in range(m)]
            for pattern in (0,1):
                g,bs=random_ring(t,orders,pattern)
                check_cycle(g,bs,t)
        for _ in range(24):
            nc=RNG.choice((1,2,3))
            orders=[RNG.randint(1,3) for _ in range(RNG.randint(1,4))]
            for pattern in (0,1):
                g,bs,core=random_vertex(t,nc,orders,pattern)
                check_vertex(g,bs,core,t)
        for m in (3,5):
            for _ in range(12):
                orders=[RNG.randint(1,2) for _ in range(m)]
                g,bs,core=empty_core(t,m,orders)
                check_vertex(g,bs,core,t)
    for key in sorted(COUNTS):
        print(f'{key}: {COUNTS[key]}')
    assert COUNTS['vertex sinks'] and COUNTS['cycle graphs'] and COUNTS['new balanced beads']
    assert COUNTS['special boundaries'] and COUNTS['quotient vertex near shores']
    print('PASS: all exact structural diagnostics')


if __name__ == '__main__':
    main()
