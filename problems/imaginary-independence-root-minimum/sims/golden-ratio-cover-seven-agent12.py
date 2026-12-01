#!/usr/bin/env python3
"""Exact all-orders exclusion of fixed golden-ratio roots at cover <=6."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction as F
from math import comb

def mul(v,w):
    z=[0]*7
    for i,a in enumerate(v):
        for j,b in enumerate(w):z[i+j]+=a*b
    for i in range(6,3,-1):z[i-2]-=3*z[i];z[i-4]-=z[i]
    return tuple(z[:4])
X=(0,1,0,0)
U=(1,1,0,0)
INV=tuple(F(z,5) for z in (4,-4,1,-1))
assert mul(U,INV)==(1,0,0,0)
W0=(100000,89339,-193820,-218215)
B=(4990,2206,1881,2640,20570)
def dot(v,w):return sum(a*b for a,b in zip(v,w))
vals={};v=(1,0,0,0)
for s in range(1,7):
    v=mul(v,X);p=v
    for a in range(223):
        if a>=s:vals[s,a]=p
        p=mul(p,INV)
# Infinity-norm contraction of multiplication by u^{-20}.
cols=[]
for j in range(4):
    v=tuple(int(i==j) for i in range(4))
    for _ in range(20):v=mul(v,INV)
    cols.append(v)
norm=max(sum(abs(cols[j][i]) for j in range(4)) for i in range(4))
assert norm<1
def tail(s):
    return max(sum(map(abs,W0))*max(map(abs,vals[s,a])) for a in range(100,120))
for s,b in enumerate(B,1):
    assert all(dot(W0,vals[s,a])>=-b for a in range(s,120))
    assert tail(s)<=b
margin=W0[0]-sum(comb(5,s)*b for s,b in enumerate(B,1))
assert margin==410
# Prior six-cover structural restriction.
for counts in [(6,13,12,4,0),(6,12,10,3,0)]:
    assert W0[0]-dot(counts,B)>0
# Degree >=38: split off all terms containing that vertex.
high=0
for s in range(1,7):
    b=max(tail(s),max(abs(dot(W0,vals[s,a])) for a in range(38,120)))
    high+=comb(5,s-1)*b
assert high<margin
print('PASS infinite tail; all six cover degrees <=37; negative tail budget <',margin)

# Fixed integer functionals discovered by numerical LP, used only as data.
W=[W0,
(100000,-4472,-100813,-50813),(100000,15200,-97236,-68523),
(100000,-47399,-108618,56911),(100000,-34668,-115932,32848),
(100000,-3270,-170387,-11241),(100000,-22382,-154544,12858),
(100000,-53314,-207763,131582),(100000,16536,-96993,-71242),
(100000,-17689,-181635,30032),(100000,25343,-201073,-50608),
(100000,82448,-175408,-198854),(100000,10017,-98179,-64775),
(100000,71261,-180352,-172923),(100000,50509,-133342,-135290)]
WE=[(100000,-100000,-137607,162393),
(100000,-233155,-70313,372584),(100000,-1204926,318358,2000000),
(100000,-985417,330629,2000000),(100000,-985417,357113,2000000),
(100000,-2000000,2000000,-2000000)]
D=5**222
num={key:tuple(int(a*D) for a in v) for key,v in vals.items()}
assert all(F(a,D)==v for key,ns in num.items() for a,v in zip(ns,vals[key]))
@lru_cache(None)
def lower(w,s,a,b):return min(dot(w,num[s,k]) for k in range(a,b+1))
def positive(w,intervals):
    return w[0]*D+sum(c*lower(w,s,a,b) for (s,a,b),c in intervals.items())>0
def independent_subsets(d):
    return [tuple(i for i in range(6) if S>>i&1) for S in range(1,64)
            if not (S&1 and S&((1<<(d+1))-2))]
def certify_star(d):
    # Star center 0, leaves 1..d, rest isolated. Sort symmetric groups.
    groups=[list(range(6))] if d==0 else [list(range(1,d+1)),list(range(d+1,6))]
    subs=independent_subsets(d)
    def canon(lo,hi):
        lo=list(lo);hi=list(hi)
        for g in groups:
            for i,j in zip(g,g[1:]):lo[j]=max(lo[j],lo[i])
            for i,j in zip(g[::-1],g[-2::-1]):hi[j]=min(hi[j],hi[i])
        if any(a>b for a,b in zip(lo,hi)):return None
        return tuple(lo),tuple(hi)
    stack=[((1,)*6,(37,)*6)]
    nodes=0;closed=0;exception=[]
    while stack:
        lo,hi=stack.pop();nodes+=1
        intervals=Counter((len(S),max(len(S),max(lo[i] for i in S)),sum(hi[i] for i in S)) for S in subs)
        assert all(a<=b for s,a,b in intervals)
        if any(positive(w,intervals) for w in W):
            closed+=1;continue
        if lo==hi:
            assert d==0 and lo==(6,)*6
            exception.append(lo);continue
        j=max(range(6),key=lambda j:(hi[j]-lo[j],-lo[j]))
        t=(lo[j]+hi[j])//2
        assert lo[j]<=t<hi[j]
        l=list(lo);l[j]=t+1;h=list(hi);h[j]=t
        for box in (canon(l,hi),canon(lo,h)):
            if box is not None:stack.append(box)
    assert exception==([(6,)*6] if d==0 else [])
    print('PASS star',d,'nodes',nodes,'closed',closed,'exception',len(exception))
for d in range(6):certify_star(d)
# Exceptional all-six degrees: equal-neighborhood partition.
def partitions(n,lo=1):
    if n==0:yield ()
    for k in range(lo,n+1):
        for p in partitions(n-k,k):yield (k,)+p
nparts=0
for sizes in partitions(6):
    labels=[i for i,k in enumerate(sizes) for _ in range(k)]
    intervals=Counter()
    for S in independent_subsets(0):
        s=len(S);t=len({labels[i] for i in S})
        # Distinct six-sets have union >=7, at most six per class.
        intervals[s,max(s,6+(t>1)),6*t]+=1
    assert any(positive(w,intervals) for w in WE),sizes
    nparts+=1
assert nparts==11
print('PASS',nparts,'equal-neighborhood partitions; minimum vertex cover >=7')
