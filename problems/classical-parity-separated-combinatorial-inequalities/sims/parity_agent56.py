#!/usr/bin/env python3
"""Independent exact count checks for Agent7's parity-marker injection and Agent56's A variant."""
from collections import Counter
from functools import lru_cache
from math import isqrt

@lru_cache(None)
def bounded(n, k):
    if n < 0: return 0
    if n == 0: return 1
    if k <= 0: return 0
    k = min(n, k)
    return sum(bounded(n-v*k,k-1) for v in range(n//k+1))

def check_prefix(S,T,K,U):
    def diff(j,i):
        return sum(bounded(j-t,i) for t in T)-sum(bounded(j-s,i) for s in S)
    neg = {h:-diff(h,K-1) for h in range(K) if diff(h,K-1)<0}
    B = 1+sum(neg.values())
    assert max(S+T)<U
    assert all(diff(j,i)>=(B if i==K-1 else 0)
               for i in range(1,K) for j in range(U,U+i))
    margins = {j:diff(j,K-1)-sum(v for h,v in neg.items() if h+K<=j)
               for j in range(K,U)}
    assert min(margins.values())>=1
    return B,margins

def marker_targets(e,R):
    # Direct j and l bounds, rather than parity-specific index formula.
    return sorted(((j*(j+1)//2+l*(l+1)-e)//2,j,l)
                  for j in range(isqrt(4*R+2)+2)
                  for l in range(isqrt(2*R+1)+2)
                  if (j*(j+1)//2-e)%2==0 and j*(j+1)//2+l*(l+1)<=2*R+e)

def lattice_count(e,R):
    # Solve l(l+1)<=2R+e-T_j by integer square root.
    total=0
    for j in range(isqrt(4*R+2)+2):
        t=j*(j+1)//2
        d=2*R+e-t
        if d>=0 and d%2==0:
            total += (isqrt(4*d+1)-1)//2+1
    return total

def partitions(n,lo=1):
    if n==0:
        yield ()
    for a in range(lo,n+1):
        for p in partitions(n-a,a): yield (a,)+p

def literal(n):
    c=y=z=x=xa=0
    for p in partitions(n):
        ev=tuple(a for a in p if a%2==0); od=tuple(a for a in p if a%2)
        eo=not ev or not od or ev[-1]<od[0]
        oe=not ev or not od or od[-1]<ev[0]
        ed=len(set(ev))==len(ev); odd=len(set(od))==len(od)
        c+=eo and odd; y+=eo and ed; z+=eo
        x+=oe and ed; xa+=oe and ed and bool(od)
    return c,y,z,x,xa

def main():
    cS=[2*r*r for r in range(5)]
    cT=[j*(j+1)//4 for j in range(12) if (j*(j+1)//2)%2==0][:6]
    assert cT==[0,3,5,14,18,33]
    Bc,mc=check_prefix(cS,cT,15,105)
    assert (Bc,min(mc.values()))==(11,2)
    for e,R0 in [(0,15),(1,10)]:
        assert all(lattice_count(e,R)>=R+2 for R in range(R0,900))
        T=[b for b,j,l in marker_targets(e,899)[:R0+1]]
        if e==0:
            Bx,mx=check_prefix(list(range(R0)),T,11,55)
            assert (Bx,min(mx.values()),mx[15],mx[21])==(6,1,12,93)
        else:
            assert all(sum(t<=j for t in T)>=min(j+1,R0) for j in range(max(T)+1))
    vals=[literal(n) for n in range(31)]
    assert all(c<=y and z<=x for c,y,z,x,xa in vals)
    assert [n for n,(c,y,z,x,xa) in enumerate(vals) if c==y]==[0,1,4]
    assert [n for n,(c,y,z,x,xa) in enumerate(vals) if z==x]==[0,1,2,4]
    assert [n for n,(c,y,z,x,xa) in enumerate(vals) if n and xa<z]==[2,4,6,8]
    assert all(vals[n][4]-vals[n][2]==-1 for n in [2,4,6,8])
    assert [n for n,(c,y,z,x,xa) in enumerate(vals) if n and xa==z]==[1,10,12]
    print('PASS: independent finite prefix windows and lattice counts; margins C>=2, X>=1, X(15)=12, X(21)=93')
    print('PASS: BW exceptions; A X-Z=-1 at 2,4,6,8, equals zero at 1,10,12, positive at all remaining checked positive n')

if __name__=='__main__': main()
