"""Exact rational certificate for m=4,5 weighted Bernoulli entropy concavity.
Reads enumerator's lines 'weights : packed fiber profiles'. No floating-point
operations enter checks. Uses an analytic uniform edge bound on 0<t<=1/64.
"""
from fractions import Fraction as Q
from pathlib import Path
from collections import Counter
from functools import lru_cache
from math import comb
import sys

# 8 terms on [1,2], exact atanh expansion and geometric remainder.
N=8
@lru_cache(None)
def log_unit(x):
    assert 1 <= x <= 2
    z=(x-1)/(x+1); z2=z*z; v=z; s=Q(0)
    for j in range(N):
        s += 2*v/(2*j+1); v *= z2
    return s,s+2*v/((2*N+1)*(1-z2))

# Coarse outward dyadic rounding keeps later arithmetic inexpensive.
D=1<<24

def outward(lo,hi):
    return Q(lo*D//1,D),Q(-((-hi*D)//1),D)

@lru_cache(None)
def log_bounds(x):
    assert x>0
    k=0
    while x<1:x*=2;k-=1
    while x>2:x/=2;k+=1
    lo,hi=log_unit(x); L,U=log_unit(Q(2))
    return outward(lo+k*(L if k>=0 else U),hi+k*(U if k>=0 else L))

def decode(v,n):return tuple((v>>(6*k))&63 for k in range(n+1))
def mul_bounds(al,au,bl,bu):
    v=(al*bl,al*bu,au*bl,au*bu);return min(v),max(v)

def fiber_upper(c,a,b,n):
    """Upper bound on -p(1-p) d²/dp² (entropy loss of this fiber)."""
    ks=[k for k,x in enumerate(c) if x];m=min(ks)
    if sum(c)==1:return Q(0)
    assert 1<=m and max(ks)<n
    Ra=sum(c[k]*a**(k-m) for k in ks);Rb=sum(c[k]*b**(k-m) for k in ks)
    logRa=log_bounds(Ra)[0];logRb=log_bounds(Rb)[1]
    logta=log_bounds(a)[0];logtb=log_bounds(b)[1]
    ans=Q(0)
    for k in ks:
        elo=k*(k-1)-2*k*(n-k)*b+(n-k)*(n-k-1)*a*a
        ehi=k*(k-1)-2*k*(n-k)*a+(n-k)*(n-k-1)*b*b
        slo,shi=mul_bounds(a**(k-1)/(1+b)**n,b**(k-1)/(1+a)**n,elo,ehi)
        llo=max(Q(0),logRa-(k-m)*logtb);lhi=logRb-(k-m)*logta
        ans += c[k]*mul_bounds(-shi,-slo,llo,lhi)[1]
    # conditional score variance, algebraically scaled before interval enclosure
    ans += sum(c[k]*c[l]*(k-l)**2*b**(k+l-m-1) for k in ks for l in ks if k<l)/((1+a)**(n-2)*Ra)
    return outward(ans,ans)[1]

def verify(n,filename,grid=128):
    pfs=[]
    for line in Path(filename).read_text().splitlines():
        w,ps=line.split(':');w=list(map(int,w.split()));p=Counter(decode(int(x),n) for x in ps.split())
        # independently recompute this representative's exact fibers.
        z={}
        for mask in range(1<<n):
            s=sum(w[i] for i in range(n) if (mask>>i)&1);k=mask.bit_count();z.setdefault(s,[0]*(n+1))[k]+=1
        assert Counter(tuple(x) for x in z.values())==p
        assert all(sum(p[c]*c[k] for c in p)==comb(n,k) for k in range(n+1))
        pfs.append((w,p))
    assert len({tuple(sorted(p.items())) for w,p in pfs})==len(pfs)
    types=sorted(set().union(*(p for w,p in pfs)))
    worst=(-10,None)
    assert grid%64==0
    edge=Q(2*n*n*(n-1),64)+sum(Q(comb(n,k)*(k-1)**2,64**(k-1)) for k in range(2,n))
    assert edge<n
    for j in range(grid//64,grid):
        a,b=Q(j,grid),Q(j+1,grid)
        vals={c:fiber_upper(c,a,b,n) for c in types}
        for w,p in pfs:
            ub=sum(m*vals[c] for c,m in p.items())
            if ub>worst[0]:worst=(ub,(j,w))
            assert ub<n,(n,j,w,ub)
    print(f'n={n} profiles={len(pfs)} fiber_types={len(types)} intervals={grid-grid//64}, max bound={worst[0]}, location={worst[1]}, edge bound={edge}')
if __name__=='__main__':
    n=int(sys.argv[1]);verify(n,sys.argv[2],int(sys.argv[3]) if len(sys.argv)>3 else 128)
