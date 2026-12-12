#!/usr/bin/env python3
"""Explicit linear-deficiency ordered 2-matching construction (A45).
No search or external dependencies. A distance rule (a,b) peels the two
unsigned classes of a+b and a-b using the translates of a parallelogram.
"""
from itertools import combinations
import argparse

def norm(n, d):
    r = d % n
    return min(r, n-r)

def distance_schedule(n):
    """Return the ordered side-distance pairs used in K4 peeling."""
    if n < 1:
        raise ValueError('positive n required')
    m = (n-1)//2
    if m <= 3:
        return []
    small = {
        4: [(1,3)],
        5: [(1,3)],
        6: [(1,5),(2,3)],
        7: [(1,3),(1,6)],
    }
    if m in small:
        return small[m]
    if m == 8:
        return [(1,4),(6,7),(8,2)] if n == 17 else [(1,4),(6,8),(1,7)]
    rules = [(m-2,2)]
    L = m-1
    while L >= 12:
        rules.extend([(L-1,1),(L-4,3)])
        L -= 4
    tail = {
        8: [(1,3),(1,7)],
        9: [(1,8),(3,5),(1,4)],
        10: [(1,5),(1,9),(2,3)],
        11: [(1,10),(2,5),(4,6),(1,5)],
    }
    rules.extend(tail[L])
    return rules

def certify(n, graph=True):
    """Verify arithmetic rule schedule and optionally every actual K4 step."""
    m = (n-1)//2
    live = set(range(1,m+1))
    E = set(combinations(range(n),2)) if graph else None
    edge = lambda x,y: tuple(sorted((x%n,y%n)))
    steps = 0
    for a,b in distance_schedule(n):
        c,d = norm(n,a+b),norm(n,a-b)
        assert len({a,b,c,d}) == 4 and {a,b,c,d} <= live
        if graph:
            for x in range(n):
                V = {x,(x+a)%n,(x+b)%n,(x+a+b)%n}
                assert len(V) == 4
                assert set(combinations(sorted(V),2)) <= E
                P,Q = edge(x,x+a+b),edge(x+a,x+b)
                assert len(set(P+Q)) == 4
                E.remove(P)
                E.remove(Q)
        live -= {c,d}
        steps += n
    residual = n*len(live)+(n//2 if n%2==0 else 0)
    assert n*(n-1)//2-2*steps == residual
    if graph:
        assert len(E) == residual
        assert all(norm(n,v-u) in live or (n%2==0 and norm(n,v-u)==n//2) for u,v in E)
    assert len(live) <= (2 if m%2==0 else 3)
    assert 2*residual <= 7*n
    return residual, sorted(live), steps

if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--max-n',type=int,default=300)
    p.add_argument('--arithmetic-only',action='store_true')
    a = p.parse_args()
    for n in range(1,a.max_n+1):
        certify(n,not a.arithmetic_only)
    print(f'PASS all n=1..{a.max_n}; graph={not a.arithmetic_only}')
