#!/usr/bin/env python3
"""Replay A137's support relaxation with the one-support-clean triangle bonus."""
from w5_incidence137 import (
    patterns, canonical, lows, options, rectangle, bit, TRI, TRIMASK
)

def solve_one_support(signs, bound):
    low = lows(signs)
    r = sum(bool(x) for x in signs)
    L = len(low)
    budget = bound - 18 - 2*r
    slack = bound - 18 - 4*r - 3*L
    if slack < 0:
        return None, 0
    supports = [(tuple(3*i+j for j in range(3)), 0) for i in range(3)]
    supports += [(tuple(3*i+j for i in range(3)), 0) for j in range(3)]
    supports += [(rectangle(i,j), signs[3*i+j])
                 for i in range(3) for j in range(3)]
    data = []
    for cells, sg in supports:
        bs = 2 if sg else 0
        tm, ops = options((cells,sg), low, budget-2*r+bs, slack)
        data.append((cells,sg,tm,ops,bs))
    data.sort(key=lambda item: len(item[3]))
    rest = [0]*(len(data)+1)
    for i in range(len(data)-1,-1,-1):
        rest[i] = rest[i+1] + data[i][4]
    seen = set()
    nodes = 0
    witness = None

    def rec(i,cost,slackused,yes,no,once,twice,inc,chosen):
        nonlocal nodes,witness
        if cost+rest[i] > budget or slackused > slack:
            return False
        key=(i,cost,slackused,yes,no,once,twice,inc)
        if key in seen:
            return False
        seen.add(key)
        nodes += 1
        if i == len(data):
            assert yes|no == TRIMASK and not yes&no
            # A triangle is one-support-clean iff it is nonempty (yes)
            # and at most one of its three pair supports has an m=2 mark.
            one_clean = TRIMASK & ~(no|twice)
            req = sum(max(0,3-b) for b in inc)
            q = one_clean.bit_count()
            D = 2*cost + 3*req + q
            if D <= bound:
                witness = (D,cost,req,q,one_clean.bit_count(),twice.bit_count(),inc,chosen)
                return True
            return False
        cells,sg,tm,ops,bs=data[i]
        for c,cov,m,iv in ops:
            if cov&no or (tm^cov)&yes:
                continue
            new_twice = twice | (once & m)
            new_once = (once & ~m) | (m & ~(once|twice))
            if rec(i+1,cost+c,slackused+c-bs-sum(iv),
                   yes|cov,no|(tm^cov),new_once,new_twice,
                   tuple(min(3,x+y) for x,y in zip(inc,iv)),
                   chosen+[(cells,sg,c,cov,m,iv)]):
                return True
        return False

    rec(0,0,0,0,0,0,0,(0,)*L,[])
    return witness,nodes

if __name__ == "__main__":
    raw = patterns()
    classes = sorted({canonical(p) for p in raw})
    assert len(raw) == 493 and len(classes) == 19
    for bound in (49,50):
        candidates = [p for p in classes
                      if sum(bool(x) for x in p) > 0
                      and bound-18-4*sum(bool(x) for x in p)-3*len(lows(p)) >= 0]
        print(f"D<={bound}: candidates={[(sum(bool(x) for x in p),len(lows(p))) for p in candidates]}", flush=True)
        for p in candidates:
            witness,nodes = solve_one_support(p,bound)
            print(f"  profile={(sum(bool(x) for x in p),len(lows(p)))} nodes={nodes} witness={witness}", flush=True)
            assert witness is None, witness
    print("PASS: one-support-clean charge excludes every nonadditive profile through D=50")
