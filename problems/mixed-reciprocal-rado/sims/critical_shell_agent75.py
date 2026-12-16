#!/usr/bin/env python3
"""Exact maximal-prime-power necessary cost table and local-shell arithmetic."""
from math import lcm, isqrt
from fractions import Fraction as F
import heapq
import argparse

L0 = 1749342047920660916901891145781670987072592322134428432000
R0 = 3694398150731560266
C0 = F(L0, R0)
C4 = 2601116902725336483092863879030757424000
LO = 3639257879825119068

def prime(n):
    return n >= 2 and all(n%d for d in range(2, isqrt(n)+1))

def groups(n):
    L = lcm(*range(1,n+1))
    out = []
    for p in range(n,1,-1):
        if not prime(p): continue
        A = p
        while A*p <= n: A *= p
        d = lcm(*range(1,n//A+1))
        assert A*A > n and d%p != 0 and L%(A*d) == 0
        c = L//(A*d)
        ci = pow(c,-1,p)
        weights = [d//j for j in range(1,n//A+1)]
        H = [10**20]*p
        H[0] = 0
        heap = [(0,0)]
        while heap:
            x,r = heapq.heappop(heap)
            if x != H[r]: continue
            for w in weights:
                a = (r+w)%p
                if x+w < H[a]:
                    H[a] = x+w
                    heapq.heappush(heap,(x+w,a))
        out.append((p,A*d,[H[(-r*ci)%p] for r in range(p)]))
    return L,out

def check():
    assert all(lcm(*range(1,n+1)) == L0 for n in range(131,135))
    assert LO == (132*R0+133)//134
    assert C0/132 == F(2414194020851492958959074130674315578000,673)
    assert F(C4,268) > C0/132
    assert -(-268*L0//(134*C4)) == 1345069916763661686
    for b,a,z in [(132,2,671),(133,3,12784),(134,11,45080)]:
        r = F(b)/C0
        assert r.numerator == a+z
        assert r.denominator%a == r.denominator%z == 0
        assert F(1,r.denominator//a)+F(1,r.denominator//z) == r
    L,gs = groups(133)
    S=1<<40
    assert sum(S*h[R0%p]//d for p,d,h in gs)==960216025420
    print("PASS: shell arithmetic, three exact endpoint repairs, survivor lower cost")

if __name__ == "__main__":
    import sys
    if sys.argv[1:] == ["check"]:
        check()
    else:
        ap = argparse.ArgumentParser()
        ap.add_argument("n",type=int)
        ap.add_argument("lo",type=int)
        ap.add_argument("hi",type=int)
        ap.add_argument("--part",type=int,default=0)
        ap.add_argument("--parts",type=int,default=1)
        a=ap.parse_args()
        assert 0<a.lo<=a.hi and 0<=a.part<a.parts
        width=a.hi-a.lo+1
        lo=a.lo+width*a.part//a.parts
        hi=a.lo+width*(a.part+1)//a.parts-1
        assert lo<=hi
        L,gs=groups(a.n)
        print(len(gs),lo,hi)
        for p,d,h in gs: print(p,d,*h)
