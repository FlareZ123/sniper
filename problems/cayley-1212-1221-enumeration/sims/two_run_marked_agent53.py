"""Exact marked-adjacency block integral replay and literal moment check."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from math import comb,factorial
from two_run_agent53 import literal

NX=7; NZ=6
ONE={(0,0):F(1)}
def add(a,b):
    c=defaultdict(F,a)
    for key,v in b.items(): c[key]+=v
    return {key:v for key,v in c.items() if v}
def scale(a,s): return {k:v*s for k,v in a.items() if v*s}
def mul(a,b):
    c=defaultdict(F)
    for (i,h),v in a.items():
        for (j,g),w in b.items():
            if i+j<=NX and h+g<=NZ: c[i+j,h+g]+=v*w
    return dict(c)
def beta(a,b):
    c=defaultdict(F)
    for (i,h),v in a.items():
        for (j,g),w in b.items():
            if i+j+1<=NX and h+g<=NZ:
                c[i+j+1,h+g]+=v*w*F(factorial(i)*factorial(j),factorial(i+j+1))
    return dict(c)
def cap(r):
    return {(0,0):F(1)}|{(l,h-l):F(comb(h-1,l-1),factorial(l)) for l in range(1,r) for h in range(l,r) if h-l<=NZ}
def trig(r):
    return {(l,g):F(comb(r-1,l),factorial(l)) for l in range(r) for g in range(r-1-l,NZ+1)}
def free():
    return {(0,0):F(1)}|{(l,g):F(comb(l+g-1,g),factorial(l)) for l in range(1,NX+1) for g in range(NZ+1)}
def formula(r,s,K):
    A,B,T=cap(r),cap(s),trig(r)
    ap=[ONE];bp=[ONE]
    for h in range(1,K): ap.append(mul(ap[-1],A));bp.append(mul(bp[-1],B))
    I=[{}]+[beta(mul(T,ap[h-1]),bp[h]) for h in range(1,K)]
    G=[ONE]
    for j in range(1,K):
        c={}
        for h in range(1,j+1): c=add(c,scale(mul(I[h],G[j-h]),F(h,j)))
        G.append(c)
    out=[ONE]
    for k in range(1,K+1):
        c={}
        for j in range(k): c=add(c,mul(ap[k-1-j],G[j]))
        out.append(mul(free(),c))
    return out

def main():
    cases=0;words=0
    for r,s in product(range(1,5),repeat=2):
        fs=formula(r,s,4)
        for k in range(1,5):
            for n in range(8):
                tot=[0]*(n+1)
                for w in product(range(k),repeat=n):
                    words+=1
                    if not literal(w,r,s,k): continue
                    a=sum(x==y for x,y in zip(w,w[1:]))
                    for h in range(a+1): tot[h]+=comb(a,h)
                for h,v in enumerate(tot):
                    if h>NZ: continue
                    assert fs[k].get((n-h,h),0)*factorial(n-h)==v,(r,s,k,n,h,v,fs[k].get((n-h,h),0))
                    cases+=1
    print('PASS',cases,'marked adjacency coefficient cases over',words,'literal words (r,s=1..4,k<=4,n<=7)')
if __name__=='__main__':main()
