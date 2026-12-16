#!/usr/bin/env python3
"""Exact cuts for mass-47 minimal double blocking under line cap seven.
Compile WeightedPencils28.cpp; ./pencils 1 11 > unit11.out;
./pencils 2 11 > minblock2-11.out; python3 verify_minblock28.py
"""
from itertools import combinations
from math import comb
from pathlib import Path
K=5
PAIR=list(combinations(range(K),2))
def profiles(n,k=K):
    if k==0:
        if n==0: yield ()
        return
    for v in range(n//k+1):
        for p in profiles(n-k*v,k-1): yield p+(v,)
def read(name):
    return {tuple(map(int,l.split()[1:6])) for l in Path(name+'.out').read_text().splitlines() if l.startswith('P ')}
unit=read('unit11')
double=read('minblock2-11')
assert len(unit)==43 and len(double)==3
def feature(t,p):
    return (1,*p,*(comb(x,2) for x in p),*(p[i]*p[j] for i,j in PAIR),*(int(t==i) for i in range(3)),*(t*x for x in p))
def cols(v):
    for t,ps in [(0,profiles(11)),(1,unit),(2,double)]:
        if t==2 and v==0:continue
        for p in ps:
            assert sum((i+1)*p[i] for i in range(K))==11+17*t
            if t and sum(p)==18:continue
            yield feature(t,p)
def hs(v):
    W=232; E=540-34*v
    for h5 in range(W//5+1):
        for h4 in range((W-5*h5)//4+1):
            R=W-5*h5-4*h4;z=5*R-E+5*h5+8*h4
            if z<0:continue
            for h3 in range(min(R//3,z//6)+1):
                z2=z-6*h3
                if z2%2:continue
                h2=z2//2;h1=R-3*h3-2*h2
                if h1>=0:yield (h1,h2,h3,h4,h5)
def rhs(v,h):
    return (307,*(18*x for x in h),*(comb(x,2) for x in h),*(h[i]*h[j] for i,j in PAIR),260+v,47-2*v,v,*((i+3)*h[i] for i in range(K)))
def dot(a,b):
    assert len(a)==len(b)==29
    return sum(x*y for x,y in zip(a,b))
cuts=[
(0,80,3498,-10821121,[305139,-72150,-111111,75680,14737,179211,20557,45916,-81633,-78431,-215054,49608,36849,47205,4138,69488,83847,31956,71534,-84723,-93397,-384615,-46635,-100000000,432900,24780,145197,-326797,-460829]),
(1,83,2610,-28214300,[267339,-84175,-43805,125288,72220,173611,18941,105708,-70276,-69881,-201613,45368,16698,39493,27191,55856,22441,-81169,-42016,-119048,-27483,-383142,-794740,13463952,505051,432237,258175,-308642,-446429])]
for v,nc,nh,upper,y in cuts:
    C=list(cols(v));H=list(hs(v))
    lo=min(dot(y,c) for c in C);hi=max(dot(y,rhs(v,h)) for h in H)
    assert (len(C),len(H),lo,hi)==(nc,nh,0,upper),(v,len(C),len(H),lo,hi)
    print('PASS',v,len(C),len(H),lo,hi)
