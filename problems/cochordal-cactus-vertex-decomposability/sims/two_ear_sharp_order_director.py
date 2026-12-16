"""Exact two-ear construction certificate; Python 3, stdlib only.

Run: python3 two_ear_sharp_order_director.py 13
Small certificates are literal; larger cases execute the analytic construction.
"""
from itertools import combinations
import sys

SMALL = {
    5: (
        "01256 01456 03456 02356 01236 01235 01345 01346 01356 02346 01234 01245 01246 02345 02456",
        "0125 0145 0156 0345 0456 0346 1256 3456 2356 1236 2346"),
    6: (
        "01256 01267 01456 01567 01257 01457 02567 03456 03457 04567 01467 03467 02367 01237 01236 01346 01345 01235 01347 01356 01357 01367 02347 01234 01245 01246 01247 02345 02346 02356 02357 02456 02457 02467 03567",
        "0126 0156 0167 0456 0345 0567 0457 1267 3456 3457 4567 3467 2367 1237 2347"),
}

def subsets(seq, k):
    return map(frozenset, combinations(sorted(seq), k))

def build(m):
    p, q = m, m+1
    V = frozenset(range(m+2))
    E = {frozenset((i,(i+1)%m)) for i in range(m)}
    E |= {frozenset((p,0)), frozenset((p,1)),
          frozenset((q,2)), frozenset((q,3))}
    adj = {v: {next(iter(e-{v})) for e in E if v in e} for v in V}
    def connected(S):
        reach = {next(iter(S))}
        while True:
            new = reach | set().union(*(adj[v]&S for v in reach))
            if new == reach:
                return reach == S
            reach = new
    good = {F for F in subsets(V,4) if connected(V-F)}
    assert len(good) >= 2
    assert all(any(connected(S) for S in subsets(V-{v}-adj[v],m-2))
               for v in V)
    return V, good, p, q

def check(m):
    V, good, p, q = build(m)
    initial = set(good)
    all4 = set(subsets(V,4))
    order = []
    def step(U, required=False):
        U = frozenset(U)
        assert len(U) == 5 and U <= V
        bad = set(subsets(U,4))-good
        if not bad:
            assert not required
            return
        A = frozenset.intersection(*bad)
        # Exact simplicial-neighborhood criterion, not a heuristic.
        assert all(not A <= F for F in good), (m,U,A)
        good.update(bad)
        order.append(U)
    if m in SMALL:
        for U in SMALL[m][0].split():
            step(map(int,U), required=True)
        facets = [frozenset(map(int,F)) for F in SMALL[m][1].split()]
    else:
        dist = lambda a,b:min((a-b)%m,(b-a)%m)
        for k in range(2,m//2+1):
            for a,b in combinations(range(m),2):
                if dist(a,b) != k:
                    continue
                d = 1 if (b-a)%m == k else -1
                c = (a+d)%m
                if k == 3:
                    F = frozenset((a,c,(a+2*d)%m,b))
                    if F in initial:
                        step(F|{p}); step(F|{q})
                step({p,q,a,b,c})
        for T in subsets(range(m),3):
            step(T|{p,q})
        for F in subsets(range(m),4):
            step(F|{p})
        facets = [frozenset({p,q,i,(i+1)%m}) for i in range(m)]
        facets += sorted((F for F in initial if len(F&{p,q})<2),
                         key=lambda F:(-len(F&{p,q}),tuple(sorted(F))))
    assert good == all4
    assert len(facets) == len(initial) and set(facets) == initial
    prev = []
    for F in facets:
        if prev:
            ridges = {F&H for H in prev if len(F&H)==3}
            assert ridges and all(any(F&H <= R for R in ridges) for H in prev)
        prev.append(F)
    print(f"m={m} r={m-2} n={m+2} good={len(initial)} "
          f"bad={len(all4)-len(initial)} steps={len(order)} shelling={len(prev)}")

if __name__ == "__main__":
    for m in range(5, int(sys.argv[1]) + 1 if len(sys.argv)>1 else 14):
        check(m)
