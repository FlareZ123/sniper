#!/usr/bin/env python3
"""Exact finite diagnostics for isolated exceptional sites, not a full W7 solver."""
from itertools import combinations, product
from random import Random

N = 6
ALL = (1 << N) - 1
ID = tuple(1 << x for x in range(N))
rng = Random(891215)

def bits(x):
    return [i for i in range(N) if x >> i & 1]

def comp(a, b):
    out = []
    for row in a:
        v = 0
        for x in bits(row):
            v |= b[x]
        out.append(v)
    return tuple(out)

def prod(ms):
    out = ID
    for m in ms:
        out = comp(out, m)
    return out

def closed(ms):
    return any(row >> i & 1 for i, row in enumerate(prod(ms)))

def within(s):
    return tuple(s if s >> x & 1 else ALL ^ s for x in range(N))

def cross(s):
    return tuple(ALL ^ r for r in within(s))

PARTS = [sum(1 << x for x in c) for c in combinations(range(N), 3) if 0 in c]
assert len(PARTS) == 10

def cols(r):
    return tuple(sum(1 << x for x in range(N) if r[x] >> a & 1) for a in range(N))

def ordinary(g, h):
    # Guess 6 or 7, or the observed colour, can be ineffective.
    return tuple(ALL & ~((1 << a) | (1 << g[a]) | (1 << h[a])) for a in range(N))

def compress(rs, exceptional):
    X = cols(rs[0])
    B = tuple(sum(1 << a for a in range(N)
                  if (X[a] & ~(1 << b)).bit_count() >= 3) for b in range(N))
    T = prod(rs[1:])
    P = comp(B, T)
    g, h = exceptional
    # Exact feasible exceptional-to-first-ordinary relation, then same T.
    C = tuple(sum(1 << a for a in range(N)
                  if X[a] & ~((1 << b) | (1 << g[b][a]) | (1 << h[b][a])))
              for b in range(N))
    F = comp(C, T)
    assert all(p & ~f == 0 for p, f in zip(P, F))
    assert all(P)
    if max(map(int.bit_count, X)) >= 4:
        assert ALL in cols(P)
    return P, F

def gaps(m, E):
    E = sorted(E)
    return [[(e+j) % m for j in range(1, (E[(i+1)%len(E)]-e-1)%m+1)]
            for i, e in enumerate(E)]

def independent_sets(m):
    return [tuple(i for i in range(m) if mask >> i & 1)
            for mask in range(1, 1 << m)
            if all(not(mask >> i & 1 and mask >> ((i+1)%m) & 1) for i in range(m))]

def local_census():
    # Exhaust every loop-containing row-three B, retaining column regularity.
    options = [[(1 << a) | sum(1 << x for x in c)
                for c in combinations([x for x in range(N) if x != a], 2)]
               for a in range(N)]
    regular = 0
    feasible = []
    for B in product(*options):
        counts = [0]*N
        for row in B:
            for a in bits(row):
                counts[a] += 1
        if counts != [3]*N:
            continue
        regular += 1
        # A loopless R of minimum row three can map every B row to three
        # iff every source a has the same B row among all rows containing a.
        possible = True
        for a in range(N):
            v = ALL
            for row in B:
                if row >> a & 1:
                    v &= ALL ^ row
            if v.bit_count() != 3:
                possible = False
                break
        if possible:
            feasible.append(B)
    assert set(feasible) == {within(s) for s in PARTS}
    print("loop-containing row-three B: 1000000; regular:", regular,
          "; locally rigid:", len(feasible))

def check_large_no_shrink():
    for s in range(1 << N):
        for t in range(1 << N):
            if s.bit_count() >= 4 and t.bit_count() <= 3:
                # A row from every a in s needs >=3 distinct nonloop targets.
                assert any((t & ~(1 << a)).bit_count() < 3 for a in bits(s))

def make_directional(s):
    g, h = [], []
    for a in range(N):
        opts = bits(within(s)[a] & ~(1 << a))
        if rng.randrange(2): opts.reverse()
        g.append(opts[0]); h.append(opts[1])
    assert ordinary(g, h) == cross(s)
    return g, h

def special_from_directional(g,h):
    return ([[g[b] for _ in range(N)] for b in range(N)],
            [[h[b] for _ in range(N)] for b in range(N)])

def direct_miss_exists(m, E, rules, special):
    # Independent literal proper word oracle; no compressed relation used.
    for w in product(range(N), repeat=m):
        if any(w[i] == w[(i+1)%m] for i in range(m)):
            continue
        for i in range(m):
            a,x,b = w[i-1],w[i],w[(i+1)%m]
            if i in E:
                g,h = special[i]
                if g[a][b] == x or h[a][b] == x:
                    break
            else:
                g,h = rules[i]
                if g[a] == x or h[a] == x:
                    break
        else:
            return True
    return False

def verify_family(m, E, rules, special, literal=False):
    G = gaps(m,E)
    assert sum(map(len,G))+len(E)==m and all(G)
    Ps,Fs,allrs = [],[],[]
    for i,sites in enumerate(G):
        rs = [ordinary(*rules[j]) for j in sites]
        allrs.extend(rs)
        P,F = compress(rs,special[E[i]])
        Ps.append(P); Fs.append(F)
    pclosed, fclosed = closed(Ps), closed(Fs)
    assert not pclosed or fclosed
    if not pclosed:
        assert m % 2
        assert any(all(r == cross(s) for r in allrs) for s in PARTS)
    if literal:
        assert direct_miss_exists(m,E,rules,special) == fclosed
    return pclosed,fclosed

def pattern_transport():
    checked = 0
    for m in range(4,8):
        for E in independent_sets(m):
            G = gaps(m,E)
            if len(E) < 2:
                continue
            # Exhaust all choices of the 10 locally rigid partitions per gap.
            for ss in product(PARTS, repeat=len(E)):
                Ps = [within(s) if len(g)%2 else cross(s) for s,g in zip(ss,G)]
                assert closed(Ps) == (m%2==0 or len(set(ss))!=1)
                checked += 1
    print("all balanced-gap partition assignments, m=4..7:", checked)

def concrete():
    count = 0
    for m in range(4,11):
        for E in independent_sets(m):
            s = rng.choice(PARTS)
            rules = {i:make_directional(s) for i in range(m) if i not in E}
            special = {i:special_from_directional(*make_directional(s)) for i in E}
            p,f = verify_family(m,E,rules,special)
            assert p==f==(m%2==0)
            count += 1
    print("concrete common-partition positive/negative patterns:", count)
    trials = 0
    for m in range(4,8):
        EE = independent_sets(m)
        for t in range(20):
            E = rng.choice(EE)
            rules = {i:([rng.randrange(8) for _ in range(N)],
                        [rng.randrange(8) for _ in range(N)])
                     for i in range(m) if i not in E}
            special = {i:tuple([[rng.randrange(8) for _ in range(N)]
                                 for _ in range(N)] for _ in range(2))
                       for i in E}
            verify_family(m,E,rules,special,literal=t<4)
            trials += 1
    # Include separated literal examples, for which the oracle must exhaust
    # every proper word rather than find a miss immediately.
    for m,E in [(5,(0,)),(5,(0,2)),(7,(0,2,4)),(7,(0,3))]:
        s = PARTS[3]
        rules = {i:make_directional(s) for i in range(m) if i not in E}
        special = {i:special_from_directional(*make_directional(s)) for i in E}
        assert verify_family(m,E,rules,special,literal=True)==(False,False)
    print("random bridge diagnostics:", trials, "; exhaustive literal oracle cases:",20)

def incidence():
    I = [set(e) for e in independent_sets(7) if len(e)==3]
    assert len(I)==7 and [sum(x in e for e in I) for x in range(7)]==[3]*7
    assert all(any(set(e)<=i for i in I) for e in independent_sets(7))
    rows = []
    for n0 in range(9):
        for n1 in range(9-n0):
            if 7*n0+3*n1 <= 14:
                cost = n1+2*(8-n0-n1)
                assert cost>=12
                rows.append(cost)
    assert min(rows)==12
    sharp = [set(),set()]+[{0,1} for _ in range(6)]
    assert sum(map(len,sharp))==12
    assert all(sum(e<=i for e in sharp)<=2 for i in I)
    print("W7 independent-triple capacity: 7 triples, sharp abstract lower bound 12")

if __name__ == "__main__":
    check_large_no_shrink()
    local_census()
    pattern_transport()
    concrete()
    incidence()
    print("PASS: exact isolated-exception diagnostics; unrestricted W7 remains open")
