#!/usr/bin/env python3
"""Exact finite illustrations for star repair and path rigidity."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from check_forest_paired_roots65 import record, cycle_schur, schur, size

def add_box(p):
    yield p+(1,)
    for i in range(len(p)):
        if not i or p[i]<p[i-1]:yield p[:i]+(p[i]+1,)+p[i+1:]

def pieri(D):
    R=Counter()
    for p,v in D.items():
        if v:
            for q in add_box(p):R[q]+=v
    return R

def path_mul(D,L):
    R=Counter()
    for p,v in D.items():
        if not v:continue
        ranges=[range(p[i+1] if i+1<len(p) else 0,p[i]+1) for i in range(len(p))]
        for tail in product(*ranges):
            top=sum(p)+L-sum(tail)
            if top>=p[0]:
                q=(top,)+tuple(x for x in tail if x)
                R[q]+=v
    return R

def star_source(R,L):
    D=Counter()
    for cy,v in R.items():
        for p,w in cycle_schur(tuple(sorted(cy+(L,),reverse=True))).items():D[p]+=v*w
    return D

def double(a,b):
    return tuple(sorted(((),)*a+(((),)*b,)))

def main():
    examples=[("D(2,1)",double(2,1)),("D(1,6)",double(1,6)),
              ("D(2,3)",double(2,3)),("D(1,1) forbidden",double(1,1)),
              ("paired bad children",(double(1,1),double(1,1)))]
    for name,T in examples:
        R=record(T);D=schur(R);m=size(T)
        for L in (m,m+1,m+4):
            E=path_mul(D,L)
            assert all(E[(L,)+p]==v for p,v in D.items()),(name,L)
        C=Counter()
        neg=[]
        for L in range(1,19):
            C=pieri(C);C.update(star_source(R,L))
            N=m+L
            assert C[(N,)]==L
            bad=[p for p,v in C.items() if v<0]
            neg.append(len(bad))
            if not bad:assert C[(1,)*N]>=0
        print(name,"order",m,"negative coefficient counts by attached star L=1..18:",neg,flush=True)
    for n in range(1,16):
        S=Counter()
        for k in range(1,n+1):
            for p,v in cycle_schur((k,)+(1,)*(n-k)).items():S[p]+=v
        assert all(v>=0 for v in S.values())
        assert all(v>0 for p,v in S.items() if p!=(1,)*n or n%2)
        assert S[(1,)*n]==n%2
    print("Exact long-path reflection checks and star full-support checks passed.",flush=True)

if __name__=="__main__":main()
