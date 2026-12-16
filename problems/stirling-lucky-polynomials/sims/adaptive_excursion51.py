#!/usr/bin/env python3
"""Exact certificate and independent diagnostics for adaptive excursion orbits.
All numerical inequalities use rational arithmetic; the float output is diagnostic.
"""
from fractions import Fraction as F
from math import ceil, exp, factorial
from functools import lru_cache
from collections import defaultdict, Counter
from itertools import permutations
import argparse

Z=F(13,20)
M=1-Z
K=F(79,100)
A=M*K/2
B=M-A
U=F(3,2)
Q0=F(9,11)
TARGET=F(177,200)
GRID=4000

@lru_cache(None)
def log_series(x):
    assert 1 <= x <= 2
    t=(x-1)/(x+1)
    terms=12
    lo=2*sum((t**(2*j+1)/F(2*j+1) for j in range(terms)),F(0))
    hi=lo+2*t**(2*terms+1)/((2*terms+1)*(1-t*t))
    return lo,hi

@lru_cache(None)
def log_bounds(x):
    assert x>0
    k=0
    while x<1: x*=2; k-=1
    while x>=2: x/=2; k+=1
    lo,hi=log_series(x)
    l2,h2=log_series(F(2))
    return lo+k*(l2 if k>=0 else h2), hi+k*(h2 if k>=0 else l2)

def ub(terms):
    ans=F(0)
    for coeff,x in terms:
        lo,hi=log_bounds(x)
        ans+=coeff*(hi if coeff>=0 else lo)
    return ans

def certify():
    assert K<1 and 1<U<(2-K)/K
    assert A+B==M and 0<A<B and 1-Q0<A/M
    assert 1-Q0==F(6,5)*Q0-F(4,5)
    qs=[Q0]+[F(i,GRID) for i in range(ceil(Q0*GRID),GRID+1)]
    assert qs[0]==Q0 and qs[-1]==1 and all(a<b for a,b in zip(qs,qs[1:]))
    tlo=log_bounds(TARGET)[0]
    peak=[None,None]
    n=0
    for q,r in zip(qs,qs[1:]):
        low=1-q
        high=(q-1/U)/(U-1/U)
        delta=high-low
        assert 0<low<=high<1 and 0<=delta<1
        x=low/(A+Z*low)
        y=(1-low)/(B+Z*(1-low))
        assert 0<x<=y<1/Z
        low_bound=ub([(Z,r),(A,M/(1-Z*x)),(B,M/(1-Z*y)),(-Z*low,x),(-Z*(1-low),y)])
        y=(1-delta)/(M+Z*(1-delta))
        assert 0<y<=1 and Z*y<1
        gap_bound=ub([(Z,r),(Z*delta,Z),(M,M/(1-Z*y)),(-Z*(1-delta),y)])
        for i,v in enumerate((low_bound,gap_bound)):
            assert v<tlo,(i,q,r,float(v-tlo))
            if peak[i] is None or v>peak[i][0]:peak[i]=(v,q,r)
        n+=2
    print('rational logarithm certificates',n,'PASS; intervals',len(qs)-1)
    for name,p in zip(('low-tail','large-gap'),peak):
        print(name,'peak interval',p[1],p[2],'upper base (diagnostic)',2*exp(float(p[0])))
    print('strict upper base',2*TARGET)


def stirling(n):
    if n==0: yield ();return
    for w in stirling(n-1):
        for i in range(len(w)+1):yield w[:i]+(n,n)+w[i:]

def displace(w):
    used=set();d=[]
    for x in w:
        j=x
        while j in used:j+=1
        used.add(j);d.append(j-x)
    return tuple(d)

def prefix(w,m,r):
    count=0
    for i,x in enumerate(w):
        if x<=m:
            count+=1
            if count==r:return w[:i]
    return w

def good_labels(w,m,band):
    at=defaultdict(list)
    for i,x in enumerate(w):at[x].append(i)
    bands=defaultdict(list)
    for x in at:
        if x>m:bands[(x-m-1)//band].append(x)
    bad=set()
    for vs in bands.values():
        for i,x in enumerate(vs):
            for y in vs[i+1:]:
                l,r=at[x];p,q=at[y]
                if l<p<q<r or p<l<r<q:bad|={x,y}
    return set(at)-bad

def groups(w,m,r,band,L):
    pref=prefix(w,m,r);c=Counter(pref);good=good_labels(w,m,band)
    carry=0
    for x in range(1,m+1):carry=max(0,carry+c[x]-1)
    start=None
    pats=defaultdict(list)
    for x in range(m+1,max(w)+1):
        if carry==0 and c[x]==2:start=x
        carry=max(0,carry+c[x]-1)
        if carry==0 and start is not None:
            a=start;start=None
            vs=tuple(y for y in range(a,x+1) if c[y]==2)
            if len(vs)<=L and (a-m-1)//band==(x-m-1)//band and all(y in good for y in vs):
                pats[((a-m-1)//band,x-a+1,tuple(y-a for y in vs))].append(vs)
    return pats

def is_stirling(w):
    for x in set(w):
        i=w.index(x);j=w.index(x,i+1)
        if any(y<=x for y in w[i+1:j]):return False
    return True

def orbit_diagnostic(maxn):
    checks=orbits=cases=multi=nonleaf=0
    for n in range(1,maxn+1):
        for w in stirling(n):
            d=displace(w)
            for m in range(1,n):
                for r in range(1,2*m+2):
                    # wide artificial bands maximize the number of tested swaps
                    for band in {n-m,max(1,(n-m+1)//2)}:
                        pats=groups(w,m,r,band,3);cases+=1
                        for vs in pats.values():
                            if len(vs)<2:continue
                            orbits+=1
                            if len(vs[0])>1:multi+=1
                            if any(w.index(x,w.index(x)+1)>w.index(x)+1 for v in vs for x in v):nonleaf+=1
                            # all group permutations, and simultaneous reverse across all groups
                            for order in permutations(vs):
                                relabel={x:y for v,u in zip(vs,order) for x,y in zip(v,u)}
                                z=tuple(relabel.get(x,x) for x in w)
                                assert is_stirling(z) and displace(z)==d
                                checks+=1
                        relabel={x:y for vs in pats.values() for v,u in zip(vs,reversed(vs)) for x,y in zip(v,u)}
                        if relabel and any(x!=y for x,y in relabel.items()):
                            z=tuple(relabel.get(x,x) for x in w)
                            assert is_stirling(z) and displace(z)==d
                            checks+=1
    print('literal excursion orbit diagnostic',cases,'prefix/band cases',orbits,'nontrivial groups',multi,'multi-label groups',nonleaf,'nonleaf groups',checks,'swaps PASS')


def explicit_witnesses():
    # Two four-slot UUDD excursions in the same band, and two
    # primitive pairs including a pair enclosing a larger-band child.
    cases=[((2,2,3,3,6,6,7,7,1,1,4,4,5,5,8,8,9,9),1,1,8,2),
           ((2,6,6,2,4,4,1,1,3,3,5,5,7,7),1,1,4,1)]
    for w,m,r,band,size in cases:
        assert is_stirling(w)
        cand=[vs for vs in groups(w,m,r,band,3).values() if len(vs)==2 and len(vs[0])==size]
        assert cand
        vs=cand[0]
        relabel={x:y for v,u in zip(vs,reversed(vs)) for x,y in zip(v,u)}
        z=tuple(relabel.get(x,x) for x in w)
        assert z!=w and is_stirling(z) and displace(z)==displace(w)
    print('explicit multi-label (n=9) and nonleaf (n=7) excursion swaps PASS')


def carry(w,k):
    c=Counter(w[:k]);u=0
    for x in range(1,max(w)+1):u=max(0,u+c[x]-1)
    return u

def reverse_carry(w,k):
    D=0;C=0
    for x in range(max(w),0,-1):
        i=w.index(x);assert w[i+1]==x
        seen=max(0,min(2,k-i))
        D+=seen-1;C=max(C,D)
        k-=seen;w=w[:i]+w[i+2:]
    return C

def reverse_diagnostic(maxn):
    checks=0
    for n in range(1,maxn+1):
        for w in stirling(n):
            for k in range(2*n+1):
                assert carry(w,k)==reverse_carry(w,k);checks+=1
    # exact conditional positive/negative ratio inequalities, including boundary
    ratios=0
    for m in range(1,101):
        for k in range(1,m+1):
            for t in range(m):
                # maximal k_t in a nonnegative excursion
                b=max(0,k-t)
                if b==0:continue
                s=m-t;assert b<=s
                assert (b-1)*(2*m-k)<=k*(2*s-1-b);ratios+=1
    print('reverse carry',checks,'literal checks;',ratios,'ratio checks PASS')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--diagnostic-n',type=int,default=5)
    args=ap.parse_args();certify();reverse_diagnostic(args.diagnostic_n);orbit_diagnostic(args.diagnostic_n);explicit_witnesses()
