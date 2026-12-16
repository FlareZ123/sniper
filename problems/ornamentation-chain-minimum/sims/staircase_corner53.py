"""Exact checks for the shifted-staircase corner transfer theorem.
Standard library only. Run with optional max height (default 12).
This verifies finite identities; the asymptotic proof is analytic.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import factorial as fac, comb, prod
import sys

@lru_cache(None)
def parts(mask):
    return tuple(i+1 for i in range(mask.bit_length()) if (mask>>i)&1)

@lru_cache(None)
def size(mask): return sum(parts(mask))

@lru_cache(None)
def count(mask):
    a=parts(mask)
    q=F(fac(sum(a)),prod(fac(x) for x in a))
    for i,x in enumerate(a):
        for y in a[i+1:]: q*=F(y-x,y+x)
    assert q.denominator==1
    return q.numerator

def shifted_pl(mask):
    m=size(mask)
    return F(2**(m-len(parts(mask)))*count(mask)**2,fac(m))

def finite_probability(h,mask):
    n=h*(h+1)//2; m=size(mask); a=parts(mask)
    p=F(fac(m)*fac(n-m),fac(n))
    for x in a:
        p*=F(fac(h+x),2*fac(x)**2*fac(h-x))
    for i,x in enumerate(a):
        for y in a[i+1:]: p*=F((y-x)**2,(y+x)**2)
    return p

@lru_cache(None)
def moves(mask):
    return tuple(mask^b^(b>>1) for i in range(mask.bit_length())
                 if (mask>>i)&1 for b in (1<<i,) if not mask&(b>>1))

@lru_cache(None)
def particle(mask,r):
    a=parts(mask)
    return a[-r] if len(a)>=r else 0

@lru_cache(None)
def extended(mask,z,r):
    q=particle(mask,r)
    if q==0: return count(mask)*comb(size(mask)+z,z)
    if z<=q:return 0
    return extended(mask,z-1,r)+sum(extended(b,z,r) for b in moves(mask))

def transfer(h,u):
    n=h*(h+1)//2; a=(1<<h)-1; z=u+1
    return F(extended(a,z,h-u+1),count(a)*comb(n+z,z))

def brute(h,u):
    # Direct ancestor-pair poset, with leaf column h+1 at depth u+1.
    cells=[(i,b) for b in range(1,h+1) for i in range(b)]
    cells += [(i,h+1) for i in range(u+1)]
    pre=[]
    for i,b in cells:
        mask=0
        for k,(j,c) in enumerate(cells):
            if (j,c)==(i,b) or j>i:continue
            if c==b or (b<=h and c<=b) or (b==h+1 and c<=u): mask|=1<<k
        pre.append(mask)
    @lru_cache(None)
    def go(s):
        if s==(1<<len(cells))-1:return 1
        return sum(go(s|1<<j) for j,p in enumerate(pre) if not (s>>j)&1 and p&s==p)
    return F(go(0),count((1<<h)-1)*comb(h*(h+1)//2+u+1,u+1))

if __name__=='__main__':
    for h in range(1,9):
        full=(1<<h)-1;n=h*(h+1)//2;totals=[F(0)]*(n+1)
        for a in range(full+1):
            p=finite_probability(h,a)
            assert p==F(count(a)*count(full^a),count(full))
            totals[size(a)]+=p
            if a: assert count(a)==sum(count(b) for b in moves(a))
        assert all(p==1 for p in totals)
    print('finite shape law, complement hook count, normalization, death recurrence PASS h<=8')
    for h in range(1,7):
        for u in range(1,h+1): assert transfer(h,u)==brute(h,u)
    print('transfer recurrence vs direct ancestor-pair ideal count PASS h<=6')
    for u in range(1,11):
        c=(u+1)*sum((shifted_pl(a) for a in range(1<<(u-1))),F(0))
        print('u',u,'coefficient',c,'approx',float(c))
    maxh=int(sys.argv[1]) if len(sys.argv)>1 else 12
    old=None
    for h in range(1,maxh+1):
        vals=[F(1)]+[transfer(h,u) for u in range(1,h+1)]
        assert vals[1]==F(h*(h+1)//2,h*(h+1)//2+2)
        assert all(vals[u]**2>=vals[u-1]*vals[u+1] for u in range(1,h))
        if old is not None:assert all(vals[u]>=old[u] for u in range(len(old)))
        print('h',h,'offset log-concavity and height monotonicity checks PASS')
        old=vals;extended.cache_clear();particle.cache_clear()
    print('The finite log-concavity checks are evidence only, not a theorem.')
