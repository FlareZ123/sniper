#!/usr/bin/env python3
"""Exact TTSP census and independent 12-vertex counterexample review.
Polynomials have integer coefficients in ascending powers of w=q-1.
No external libraries or floating-point arithmetic.
"""
from functools import lru_cache, reduce
from math import comb, gcd
from fractions import Fraction
import sys


def trim(p):
    p = list(p)
    while p and not p[-1]: p.pop()
    return tuple(p)


def add(*ps):
    c = [0] * max(map(len, ps))
    for p in ps:
        for i, x in enumerate(p): c[i] += x
    return trim(c)


def shift(p): return (0,) + p if p else ()
def neg(p): return tuple(-x for x in p)


@lru_cache(maxsize=200000)
def mul(a, b):
    if not a or not b: return ()
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): c[i+j] += x*y
    return trim(c)


def census(N=9):
    # State: terminal degrees, terminal edge flag, same/distinct color polynomials.
    # Layer index is number of nonterminal vertices. Both orientations retained.
    levels = [{(1,1,1,(),(1,))}]
    for n in range(1, N+1):
        out = set()
        for i in range(n):
            j = n-1-i
            for ds,dt,ed,a,b in levels[i]:
                for es,et,ee,c,d in levels[j]:
                    if dt+es > 3: continue
                    bd = mul(b,d)
                    out.add((ds,et,0,add(mul(a,c),shift(bd)),
                             add(mul(a,d),mul(b,c),shift(bd),neg(bd))))
        for i in range(1,n):
            j = n-i
            if i > j: break
            for ds,dt,ed,a,b in levels[i]:
                for es,et,ee,c,d in levels[j]:
                    if ds+es > 3 or dt+et > 3 or ed+ee > 1: continue
                    out.add((ds+es,dt+et,ed+ee,mul(a,c),mul(b,d)))
        # A zero-internal-vertex operand is the unique simple edge.
        for ds,dt,ed,a,b in tuple(out):
            if not ed and ds < 3 and dt < 3:
                out.add((ds+1,dt+1,1,(),b))
        levels.append(out)
    return levels


def monic_div(p, f):
    p = list(p); q = [0] * max(0,len(p)-len(f)+1)
    for i in range(len(q)-1,-1,-1):
        q[i] = p[i+len(f)-1]
        for j,x in enumerate(f): p[i+j] -= q[i]*x
    return trim(q),trim(p)


def strip(p):
    for f in [(-1,3,-2,1),(0,1),(-1,1),(1,1)]:
        while len(p) >= len(f):
            q,r = monic_div(p,f)
            if r: break
            p = q
    return p


def schur(p, num=38, den=25):
    # Schur's strict disk test after scaling the argument by num/den.
    n = len(p)-1
    a = [c*num**i*den**(n-i) for i,c in enumerate(p)]
    while len(a)>1:
        lo,hi = a[0],a[-1]
        if abs(lo)>=abs(hi): return False
        a = [hi*a[i]-lo*a[-i-1] for i in range(1,len(a))]
        g = reduce(gcd,a); a = [x//g for x in a]
    return bool(a[0])


def chromatic(n, edges):
    p = [0]*(n+1)
    for mask in range(1<<len(edges)):
        par = list(range(n)); cc = n
        def find(a):
            while par[a]!=a: a = par[a]
            return a
        for i,(a,b) in enumerate(edges):
            if mask>>i&1:
                x,y = find(a),find(b)
                if x!=y: par[x]=y; cc-=1
        p[cc] += (-1)**mask.bit_count()
    return [sum(p[j]*comb(j,i) for j in range(i,n+1)) for i in range(n+1)]


def gaussian_product(a,b):
    return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]


def review():
    E=[]
    for i in range(3):
        s,t,a,b=range(4*i,4*i+4)
        E += [(s,a),(a,t),(s,b),(b,t),(t,4*((i+1)%3))]
    p=chromatic(12,E)
    assert p==[0,1,-6,12,-8,0,1,-3,6,-7,6,-3,1]
    assert chromatic(5,[(a,b) for a in range(2) for b in range(2,5)])==[0,-1,2,1,-1,1]
    P=p[1:]; c=(10166,11545); den=10000; powers=[(1,0)]
    for _ in range(11): powers.append(gaussian_product(powers[-1],c))
    T=[]
    for j in range(12):
        x=y=0
        for l in range(j,12):
            u,v=powers[l-j]; a=P[l]*comb(l,j)*den**(11-l)
            x+=a*u; y+=a*v
        T.append((Fraction(x,den**(11-j)),Fraction(y,den**(11-j))))
    assert sum(map(abs,T[0]))<Fraction(3,1000)
    assert abs(T[1][0])>112
    assert all(sum(map(abs,t))<=4000 for t in T[2:])
    assert Fraction(3,1000)+4000*Fraction(1,1000)**2/(1-Fraction(1,1000))<Fraction(112,1000)
    assert Fraction(c[0]**2+c[1]**2,den**2)>Fraction(1531,1000)**2
    u=Fraction(54,125)
    assert u**3-2*u*u+3*u-1>0 and 1/u>Fraction(38,25)**2
    print('PASS 32768 edge subsets, K23, 12 Taylor coefficients, rational radius checks')


if __name__=='__main__':
    levels=census(); residuals=set()
    expected=[(1,1),(2,2),(8,4),(21,7),(51,12),(117,21),(269,38),(578,66),(1248,117),(2610,205)]
    for n,lev in enumerate(levels):
        polys={add(a,shift(b)) for _,_,_,a,b in lev}
        assert (len(lev),len(polys))==expected[n]
        residuals.update(strip(p) for p in polys)
        print(n+2,len(lev),len(polys))
    assert len(residuals)==98 and all(schur(p) for p in residuals)
    print('PASS all 98 distinct residual polynomials at radius 38/25')
    review()
    if '--lean-list' in sys.argv:
        print('[\n  '+',\n  '.join(str(list(p)) for p in sorted(residuals,key=lambda p:(len(p),p)))+'\n]')
