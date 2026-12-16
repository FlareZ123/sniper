#!/usr/bin/env python3
"""Exact counts for one split defect, grouped by cross-matrix margins."""
from collections import Counter
from itertools import combinations, product
from fractions import Fraction
from functools import lru_cache
import sys

@lru_cache(None)
def harmonic(n):
    return sum((Fraction(1,k) for k in range(1,n+1)),Fraction(0))

def margins(a,b):
    c=Counter({((0,)*a,(0,)*b):1})
    for i in range(a):
        nxt=Counter()
        for (r,s),k in c.items():
            for row in product((0,1),repeat=b):
                rr=list(r);rr[i]=sum(row)
                nxt[tuple(rr),tuple(x+y for x,y in zip(s,row))]+=k
        c=nxt
    return c

def check(a,b):
    n=a+b; C=margins(a,b)
    base=(a-1,)*a+(0,)*b
    G=[Counter(),Counter()];D=[Counter(),Counter(),Counter()]
    und=[(0,i,j) for i in range(a) for j in range(i+1,a)]+[(1,i,j) for i in range(a,n) for j in range(i+1,n)]
    for t,i,j in und:
        q=list(base);q[i]+=2*t-1;q[j]+=2*t-1
        for (r,s),k in C.items():G[t][tuple(x+y for x,y in zip(q,r+s))]+=k
    arcs=[(t,u,v) for t,i,j in und for u,v in ((i,j),(j,i))]
    for (t,i,j),(u,k,l) in combinations(arcs,2):
        out=list(base);inc=list(base)
        out[i]+=2*t-1;inc[j]+=2*t-1
        out[k]+=2*u-1;inc[l]+=2*u-1
        dr=[out[v]-inc[v] for v in range(a)]
        ds=[inc[v]-out[v] for v in range(a,n)]
        for (r,s),cnt in C.items():
            rr=tuple(x+y for x,y in zip(r,dr));ss=tuple(x+y for x,y in zip(s,ds))
            m=C.get((rr,ss),0)
            if m:
                d=tuple(out[v]+r[v] for v in range(a))+tuple(inc[v]+s[v-a] for v in range(a,n))
                D[t+u][d]+=cnt*m
    keys=set(G[0])|set(G[1])|set(D[0])|set(D[1])|set(D[2]);mx=Fraction(0);mxside=Fraction(0)
    for d in keys:
        g=G[0][d]+G[1][d];dd=sum(c[d] for c in D);N=sum(d)
        assert g>0, (a,b,d)
        assert not D[1][d] or (G[0][d]>0 and G[1][d]>0), (a,b,d)
        L=5+32*a+4*harmonic(N)
        assert D[1][d]<=2*L*G[0][d]*G[1][d],(a,b,d,'mixed')
        assert dd<=L*g*g,(a,b,d,dd,g)
        if N: assert 2*dd*dd<=113**2*N*g**4,(a,b,d,'sqrt')
        else: assert dd==g==1
        assert D[0][d]<=3*G[0][d]**2,(a,b,d,'A',D[0][d],G[0][d])
        assert D[2][d]<=3*G[1][d]**2,(a,b,d,'B',D[2][d],G[1][d])
        mx=max(mx,Fraction(dd,g*g))
        for t in (0,1):
            if G[t][d]:mxside=max(mxside,Fraction(D[2*t][d],G[t][d]**2))
    return len(keys),mx,mxside

if __name__=='__main__':
    for n in range(2,int(sys.argv[1])+1 if len(sys.argv)>1 else 8):
        for a in range(1,n):
            b=n-a
            k,m,s=check(a,b)
            print(f'n={n} a={a} b={b} vectors={k} max_ratio={m} max_same={s}',flush=True)
