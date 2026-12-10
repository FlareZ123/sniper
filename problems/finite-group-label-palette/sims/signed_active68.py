#!/usr/bin/env python3
"""Exact scalar profiles for mixed genuine/physical-cap comparison graphs."""
from functools import lru_cache

@lru_cache(None)
def slack(B, L, lo):
    # T(d+L)=T(d)+1, so only the first L consecutive values are needed.
    return min(d - 2 * (min(d//L, 1+(d-lo)//L) if lo else d//L)
               for d in range(B, B+L))

@lru_cache(None)
def internal(p, F, c, L, h):
    z = p+F+c
    D = h*z
    lo = max(L, p) if not c else L
    bounds = [(z*z//4, 0)] if not c else [
        ((b+fo)*(p-b+F-fo)+b, p-b)
        for b in range(p+1) for fo in range(F+1)]
    val = min(2*eg + slack(max(lo, D-2*eb-2*eg), L, lo if not c else 0)
              for eb, eg in bounds)
    if c and p == h and z % 2 == 0:
        full = min(2*max(eg, (D+1)//2-eb) for eb, eg in bounds)
        val = min(val, full)
    return val

def cert(h, k, ac, L):
    free = 3 if max(h,L) >= 4 else 1
    bad = []
    for c in (0,1):
        for p in range(h+1):
            base = -p-2*min(p,k)-ac*c
            for F in range(max(0, (-4-base)//free+1)):
                C = base+free*F
                v = internal(p,F,c,L,h)+C
                if v <= -4:
                    bad.append((c,p,F,C,v))
    return bad

EXPECTED = {(4,4,2): [(0,4,0,-8,-4)],
            (4,5,3): [(1,5,0,-12,-4)],
            (5,3,2): [(1,2,0,-7,-4), (1,3,0,-8,-4)]}
for L, hs in [(3,range(8,14)), (4,range(4,8)), (5,[3])]:
    for h in hs:
        failures = []
        for m in range(h+1):
            ac,k = (1,m) if 2*m <= h else (3,h-m)
            b = cert(h,k,ac,L)
            assert b == EXPECTED.get((L,h,m), []), (L,h,m,b)
            if b: failures.append((m,b))
        print('lambda',L,'h',h,'exceptional profiles',failures)
