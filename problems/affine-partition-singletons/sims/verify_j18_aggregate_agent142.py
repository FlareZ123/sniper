#!/usr/bin/env python3
"""Exact e=3 certificate for J<=18. No LP solver or floating point in replay.

Inherited necessary column inequalities:
A145 verify_e3_j12_agent145.py; A104 verify_j16_upstream_agent104.py
(pinned commit 484db504fafa925255edb835a93fe643e09a9235), and the 38
forbidden weight-one histograms / local cut in A104 J14Cut104.lean
(pinned commit 07c1e1d8d47ac59c5589fc27817cc2c9319a178a).
We use a relaxation of A30's exact unit-pencil catalogue: a column is
discarded only if it violates one of those inherited necessary conditions.
New cuts are exact integer inequalities on this larger set of columns.
"""
from math import comb
from itertools import combinations

EXCL=[(8,0,7,0,0,0),(0,8,0,2,1,0),(0,6,0,3,1,0),(0,4,0,4,1,0),(1,3,0,3,2,0),(1,1,0,4,2,0),(2,2,0,2,3,0),(0,3,0,2,3,0),(1,1,1,2,3,0),(2,0,0,3,3,0),(0,1,0,3,3,0),(1,2,0,1,4,0),(2,0,1,1,4,0),(0,1,1,1,4,0),(1,0,0,2,4,0),(1,0,1,0,5,0),(0,0,0,1,5,0),(0,3,0,3,1,1),(1,2,0,2,2,1),(0,1,1,2,2,1),(1,0,0,3,2,1),(2,0,2,0,3,1),(0,1,2,0,3,1),(0,2,0,1,3,1),(1,0,1,1,3,1),(0,0,0,2,3,1),(1,1,0,0,4,1),(0,0,1,0,4,1),(0,2,0,2,1,2),(0,0,0,3,1,2),(0,2,1,0,2,2),(1,0,2,0,2,2),(0,0,1,1,2,2),(0,1,0,0,3,2),(0,1,3,0,0,3),(0,0,2,0,1,3),(0,1,0,1,1,3),(0,0,0,0,1,4)]
OLD=[[-88,-100,-61,-100,-42,46,-48,18,24,65,39,-100,-100,24,39,42,45,61,41,37,30,100,57,36,87,-6,58,-14,100,-100,100,100,-11,-100,-100,38],[104,-100,-100,-100,-100,-100,-100,16,28,33,33,28,-38,23,29,37,39,44,32,39,36,58,39,35,33,26,40,16,100,-100,100,-47,-27,-14,-16,-26,100],[110,-1,-21,-35,-100,-52,-100,-3,-5,-5,33,-45,-38,-4,-4,2,-12,-8,-5,9,-15,9,12,-21,-13,-4,43,-27,100,-100,100,100,100,100,-14,100,100],[1016,415,172,26,-980,-749,-1000,-106,-167,163,313,-366,6,-148,57,223,-215,-108,91,708,-153,-338,491,-373,-395,-415,149,-343,1000,-1000,1000,1000,1000,1000,1000,1000,1000]]
CUT16={1:[-13,-12,78,100,-100,-100,-100,100,-22,100,81,100,100,100,100,-58,97,99,-45,-18,-18,99,-5,75,-100,-27,-15,91,100,-100,100,100,100,100,-94,100,100],2:[68,-92,23,-7,-23,-52,-100,20,-17,10,-32,-36,66,6,18,22,36,100,22,-17,-22,-21,4,-42,-29,-43,-24,-54,100,-100,100,-42,100,100,100,100,100],3:[20,-1,69,51,-76,-100,-100,34,3,1,42,-29,61,-4,-18,-18,23,100,-1,19,28,35,100,-35,-42,-43,-50,-25,100,-100,100,-11,-100,88,100,100,100]}
NEW14=[-15,100,100,100,-100,-100,-100,61,1,92,75,6,37,18,-100,4,-14,100,-14,-24,10,37,100,-7,-100,-67,13,-60,100,-100,100,12,-44,46,100,100,100]
NEW18=[
[694,-26,18,90,167,248,167,10,14,-4,-62,-167,-167,13,15,17,7,27,7,-2,-16,18,-20,-55,-14,-111,-2,-108,-1000,307,67,-13,-41,-167,-238,-250],
[9761,-295,-190,-77,269,299,110,62,95,95,-182,-278,-476,79,108,90,117,167,101,54,66,227,6,-8,106,-227,-100,-136,-10000,-10000,5972,417,333,193,148,-556,224],
[10016,-320,-224,122,33,163,-38,71,95,91,-33,-278,-476,73,122,126,130,148,109,152,88,227,11,-111,-148,-217,26,-83,-10000,-9850,6849,417,333,333,97,-556,154],
[5403,-126,77,667,746,925,873,52,95,95,-116,-278,-476,75,93,139,130,167,79,120,121,201,-29,-101,-205,-316,-127,-78,-7282,-10000,4410,417,333,333,455,-556,301]
]

def dot(a,b):
    assert len(a)==len(b)
    return sum(x*y for x,y in zip(a,b))

def hist(v):
    W=267
    E=489-34*v
    for h6 in range(7+v): # H6<=S/2<=6+v
        R=W-6*h6; D=5*R-E
        if not 0<=D<=4*R:continue
        for h5 in range(min(R//5,D//20)+1):
            for h4 in range(min((R-5*h5)//4,(D-20*h5)//12)+1):
                for h3 in range(min((R-5*h5-4*h4)//3,(D-20*h5-12*h4)//6)+1):
                    q=D-20*h5-12*h4-6*h3
                    if q%2:continue
                    h2=q//2;h1=R-5*h5-4*h4-3*h3-2*h2
                    if h1<0:continue
                    h=(h1,h2,h3,h4,h5,h6)
                    assert sum((i+1)*x for i,x in enumerate(h))==W
                    assert sum((i+1)*(5-i)*x for i,x in enumerate(h))==E
                    if sum(h[:5])>=33 and sum(h)>=57:yield h

def pats(total,cap=18,k=6):
    if total<0 or cap<0:return
    if k==1:
        if total<=cap:yield (total,)
        return
    for n in range(min(total//k,cap)+1):
        for h in pats(total-n*k,cap-n,k-1):yield h+(n,)

def features(p):
    return (1,*p,*(comb(x,2) for x in p),*(p[i]*p[j] for i,j in combinations(range(6),2)))

def rhs(h,ts):
    return (307,*(18*x for x in h),*(comb(x,2) for x in h),*(h[i]*h[j] for i,j in combinations(range(6),2)),*ts,*((4+j)*h[j] for j in range(6)))

def col(t,p,nt):
    return features(p)+tuple(int(t==j) for j in range(nt))+tuple(t*x for x in p)

ALL=[(2,OLD[0])]+[(3,y) for y in OLD[1:]+list(CUT16.values())+[NEW14]]

def inherited_ok(t,p):
    return all(t>=nt or dot(col(t,p,nt),v)>=0 for nt,v in ALL)

def columns(ts):
    for t,n in enumerate(ts):
        if not n:continue
        for p in pats(12+17*t):
            if (t==0 and sum(p)<3) or not sum(p[:5]) or (t==1 and p in EXCL) or not inherited_ok(t,p):continue
            yield col(t,p,len(ts))

def main():
    for v in range(4):
        ts=(241+v,66-2*v,v) if v else (241,66)
        C=list(columns(ts)); H=list(hist(v))
        assert len(H)==(12734,9822,7062,4641)[v]
        assert len(C)==(883,3949,3949,3949)[v]
        B=[rhs(h,ts) for h in H]
        for y in [OLD[v]]+([CUT16[v]] if v else [])+([NEW14] if v==3 else []):
            assert min(dot(y,c) for c in C)>=0
            B=[b for b in B if dot(y,b)>=0]
        assert len(B)==(258,778,300,111)[v]
        y=NEW18[v]
        lo=min(dot(y,c) for c in C); hi=max(dot(y,b) for b in B)
        assert lo==0 and hi==(-3499,-17574,-30980,-50031)[v]
        print('PASS v',v,'H',len(H),'C',len(C),'residual',len(B),'min/max',lo,hi)
    print('J18 e=3 exact relaxed-column exclusion PASS')

if __name__=='__main__':main()
