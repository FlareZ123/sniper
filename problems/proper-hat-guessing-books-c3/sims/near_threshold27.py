#!/usr/bin/env python3
"""Exact section-cut certificate for ordinary threshold-minimal sets.
Dependency: sparse_hull_books61.py (pinned blob 7ba1383032f8558f5012ba82668723cbace51a96).
For 3 <= k <= 36, t in {1,2,3}, exclude the smallest-slice excess > 3
under the necessary cut g_k(e-n)+g_(k-1)(n) >= t.
"""
from sparse_hull_books61 import f,g,hull
from fractions import Fraction
from bisect import bisect_right

def T(k):return 1+sum(j**j for j in range(1,k+1))
def evalh(h,x):
    j=bisect_right(h,x,key=lambda p:p[0])-1
    a,v=h[j]
    if a==x:return Fraction(v)
    b,w=h[j+1]
    return Fraction(v*(b-x)+w*(x-a),b-a)
def check(k,t):
    d=k-1; K=k**d; W=K//k; L=T(d); e=k*K+L+t; S=K+L+t
    lo=L+4; nmax=e//(k+1)
    if lo>nmax:return 0
    assert nmax<K and S-nmax> L+3
    assert g(k,(k-1)*K)==-W
    pending=[(lo,min(nmax,S//2))]; nodes=0
    while pending:
        a,b=pending.pop()
        if a>b:continue
        nodes+=1
        h1=hull(d,a,b);h2=hull(d,S-b,S-a)
        knots=sorted(set(x for x,_ in h1)|set(S-x for x,_ in h2))
        vals=[evalh(h1,x)+evalh(h2,S-x) for x in knots]
        target=W+t
        if max(vals)<target:continue
        assert a<b, ('counterexample',k,t,a,g(d,a)+g(d,S-a))
        for u,v,fu,fv in zip(knots,knots[1:],vals,vals[1:]):
            if fu<target and fv<target:continue
            aa,bb=u,v
            if fu<target:
                x=Fraction(u)+(target-fu)*(v-u)/(fv-fu)
                aa=-(-x.numerator//x.denominator)
            if fv<target:
                x=Fraction(u)+(fu-target)*(v-u)/(fu-fv)
                bb=x.numerator//x.denominator
            if aa>bb:continue
            if aa==a and bb==b:
                m=(a+b)//2
                pending.extend(((a,m),(m+1,b)))
            else:pending.append((aa,bb))
    return nodes
if __name__=='__main__':
    total=0
    for k in range(3,37):
        ns=[check(k,t) for t in (1,2,3)]
        total+=sum(ns)
        print('PASS',k,ns,flush=True)
        f.cache_clear();hull.cache_clear()
    print('PASS',34*3,'threshold/dimension pairs;',total,'exact interval nodes')
