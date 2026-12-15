#!/usr/bin/env python3
"""Exact diagnostics for the two-minimum classification and interior family.
All predicates use integers. The asymptotic lower bound is proved analytically.
"""
from itertools import combinations
from math import gcd
from random import Random
import argparse

def w(p): return sum(max(0,x) for x in p)
def dotrows(rows,a,b): return tuple(a*x+b*y for x,y in rows)
def sat(rows):
    g=0
    for (a,b),(c,d) in combinations(rows,2):g=gcd(g,a*d-b*c)
    return g==1

def active(rows,h):
    # A nonzero row minor gives a complete coefficient rectangle by inversion.
    (a,b),(c,d)=max(combinations(rows,2),key=lambda p:abs(p[0][0]*p[1][1]-p[0][1]*p[1][0]))
    m=abs(a*d-b*c)
    if not m:return []
    A=h*(abs(b)+abs(d))//m;B=h*(abs(a)+abs(c))//m
    result=[]
    for i in range(-A,A+1):
        for j in range(0,B+1):
            if j==0 and i<=0:continue
            if gcd(i,j)!=1:continue
            p=dotrows(rows,i,j)
            if w(p)<=h:result.append(((i,j),p))
    return result

def generic(ar):
    return all(all(x for x in col) and len({abs(x) for x in col})==len(col) for col in zip(*(p for _,p in ar)))
def corners(ar,i):
    cs={r:tuple(max(0,-x if p[i]>0 else x) for x in p) for r,p in ar}
    return {r for r,c in cs.items() if not any(r!=s and all(x<=y for x,y in zip(d,c)) for s,d in cs.items())}

def check(rows,h):
    u=dotrows(rows,1,0);v=dotrows(rows,0,1);s,t=w(u),w(v)
    ar=active(rows,h)
    if not ar or not generic(ar) or not (s<=t<=h):return None
    if any(w(p)<s or (r!=(1,0) and w(p)<t) for r,p in ar):return None
    T={(x>0,y>0) for x,y in rows}
    cross_plus={(True,False),(False,True)}<=T
    cross_minus={(True,True),(False,False)}<=T
    wp=w(dotrows(rows,1,1));wm=w(dotrows(rows,-1,1))
    pred=(not cross_plus or wp>h) and (not cross_minus or wm>h)
    for i in range(5):
        C=corners(ar,i)
        assert ((len(C)==2)==pred), (rows,h,i,C,T,wp,wm)
        if pred:
            assert C=={(1,0),(0,1)}
            P,Q=(tuple(max(0,-x if p[i]>0 else x) for x in p) for p in (u,v))
            join=sum(max(x,y) for x,y in zip(P,Q))
            assert join>h and s+t>=h+2
    return pred,len(ar)

def family(s,t,a,e,c,d,c1,d1):
    return [(a,c1),(s-a,c-c1),(-(s-d),t-c),(-d1,-e),(-(d-d1),-(t-e))]

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=20000);ap.add_argument('--seed',type=int,default=89);args=ap.parse_args()
    rng=Random(args.seed);random_count=0;twomin=0;extra=0;fam_count=0;fam_generic=0
    for _ in range(args.trials):
        rows=[(rng.randint(-35,35),rng.randint(-35,35)) for _ in range(4)]
        rows.append(tuple(-sum(z[i] for z in rows) for i in range(2)))
        u=dotrows(rows,1,0);v=dotrows(rows,0,1)
        if w(u)>w(v):rows=[(y,x) for x,y in rows];u,v=v,u
        if not sat(rows) or not w(u):continue
        h=rng.randint(w(v),max(w(v),int(2.5*w(v))))
        result=check(rows,h)
        if result is not None:
            random_count+=1;twomin+=result[0];extra+=result[0] and result[1]>2
    for _ in range(args.trials):
        h=rng.randint(4000,16000);s=rng.randint(3*h//10,7*h//10);t=rng.randint(max(s,11*h//10-s),9*h//10)
        E=h//1000
        a=rng.randint(s//3,2*s//3);e=rng.randint(t//3,2*t//3);c=rng.randint(E,2*E);d=rng.randint(E,2*E);c1=rng.randint(max(1,E//4),max(1,E//2));d1=rng.randint(max(1,E//4),max(1,E//2))
        rows=family(s,t,a,e,c,d,c1,d1)
        assert w(dotrows(rows,1,0))==s and w(dotrows(rows,0,1))==t
        assert w(dotrows(rows,1,1))==max(t+d,s+c)<=h
        assert w(dotrows(rows,-1,1))==s+t-c-d>h
        if not sat(rows):continue
        fam_count+=1
        result=check(rows,h)
        if result is not None:
            fam_generic+=1
            assert result[0] and result[1]>2
    # The sharp-margin family is different from the first interior construction:
    # only one ++ row and one -- row, with the three other rows crossing.
    sharp_sat=0;sharp_generic=0;sharp_near=0;sharp_min_gap=0
    for _ in range(args.trials):
        h=rng.randint(4000,16000);s=rng.randint(h//5,4*h//5)
        g=rng.choice([3,4,5,rng.randint(3,max(3,s//4)),rng.randint(3,max(3,s-h//10))])
        t=h-s+g
        if not s<=t<=9*h//10:continue
        L=max(1,g//1000);c=rng.randint(1,L);d=rng.randint(1,L)
        if gcd(c,d)!=1:continue
        radius=max(1,h//1000)
        aa=[(s-d)//3+rng.randint(-radius,radius) for _ in range(2)]
        bb=[(t-c)//3+rng.randint(-radius,radius) for _ in range(2)]
        aa.append(s-d-sum(aa));bb.append(t-c-sum(bb))
        rows=[(s,c),(-d,-t)]+[(-x,y) for x,y in zip(aa,bb)]
        assert min(aa+bb)>0 and c+d<g
        assert w(dotrows(rows,1,1))<=h and w(dotrows(rows,1,-1))>h
        if not sat(rows):continue
        sharp_sat+=1
        result=check(rows,h)
        if result is None:continue
        sharp_generic+=1
        assert result[0] and result[1]>2
        sharp_near+=g<=s//4;sharp_min_gap+=g==3
    assert random_count and twomin and extra and fam_generic and sharp_generic and sharp_min_gap
    print('random generic shortest-basis tests',random_count,'two minima',twomin,'with extra active rays',extra)
    print('interior family saturated',fam_count,'generic',fam_generic,'of',args.trials)
    print('sharp-margin family saturated/generic',sharp_sat,sharp_generic,'near gap',sharp_near,'minimum g=3',sharp_min_gap)
if __name__=='__main__':main()
