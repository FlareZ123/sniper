#!/usr/bin/env python3
"""Exact finite diagnostics for the convex-polyiamond shape asymptotic.
No numerical computation is used as a proof of the asymptotic.
"""
from collections import defaultdict, Counter
from fractions import Fraction
from math import isqrt


def canonical(lengths):
    z = tuple(lengths)
    w = z[::-1]
    return min(s[i:] + s[:i] for s in (z, w) for i in range(6))


def count_shapes(K):
    shapes = set()
    for a in range(1, isqrt(K) + 1):
        mod = 2*a
        roots = defaultdict(list)
        for d in range(a+1):
            roots[d*d % mod].append(d)
        for c in range(a+1):
            for d in roots.get((-K-c*c) % mod, ()):
                b = (K+c*c+d*d)//mod
                if b >= a and c+d <= b:
                    shapes.add(canonical((a-c,b-d,d,a-d,b-c,c)))
    return len(shapes)


def a2(K):
    s = 0
    while K % 4 == 0:
        K //= 4
        s += 1
    base = {1:Fraction(1,2), 3:Fraction(3,2), 5:Fraction(1,2),
            7:Fraction(3,2), 2:Fraction(3,4), 6:Fraction(5,4)}[K%8]
    return 1+(base-1)/4**s


def chi(d):
    return 0 if d%2==0 else (1 if d%4==1 else -1)


def main_term(K):
    # K * divisor sum, evaluated exactly.
    s = sum(chi(d)*(K//d) + (0 if d*d==K else chi(K//d)*d)
            for d in range(1,isqrt(K)+1) if K%d==0)
    return a2(K)*s/24


def odd_formula(K,p,e):
    v = 0
    u = K
    while u%p==0:
        v+=1; u//=p
    if p%4==1:
        if e<=v:
            return p**e+e*(p**e-p**(e-1))
        return (v+1)*(p**e-p**(e-1))
    if e<=v:
        return p**(2*(e//2))
    return 0 if v%2 else p**e+p**(e-1)


def two_formula(K,e):
    if e==0: return 1
    if e==1: return 2
    if K%4==0: return 4*two_formula(K//4,e-2)
    if K%2: return 2**(e+1) if K%4==3 else 0
    if e==2: return 4
    return 2**(e+1) if K%8==6 else 0


def local_checks():
    checked=0
    for p,maxe in [(2,9),(3,5),(5,4),(7,3),(13,2),(17,2)]:
        for e in range(1,maxe+1):
            q=p**e
            cnt=Counter(x*x%q for x in range(q))
            for K in range(1,129):
                actual=sum(k*cnt.get((-K-r)%q,0) for r,k in cnt.items())
                expected=two_formula(K,e) if p==2 else odd_formula(K,p,e)
                assert actual==expected,(K,p,e,actual,expected)
                checked+=1
    return checked


if __name__=='__main__':
    # First 64 values of OEIS A096004, accessed 2026-12-11.
    seq=[1,1,1,2,1,2,2,3,2,2,2,3,2,3,3,5,2,3,3,4,2,4,4,6,3,3,4,5,2,5,5,7,3,4,5,6,3,5,5,8,3,4,5,6,4,7,7,9,4,5,5,7,3,7,8,9,3,5,7,8,4,8,8,11]
    assert [count_shapes(k) for k in range(1,len(seq)+1)]==seq
    print('OEIS A096004 first',len(seq),'PASS')
    print('Local prime-power counts:',local_checks(),'PASS')
    print('K actual main actual/main')
    for K in [2000,10003,10009,100003,100049,1000003,1000033,5*13*17*29*37,3*7*11*19*23*31,2**10*1009,6*100003]:
        c=count_shapes(K); pred=main_term(K)
        print(K,c,str(pred),f'{float(c/pred):.6f}')
