#!/usr/bin/env python3
"""Exact adaptive construction for full refined Ramanujan Hankel positivity.
Variables are x,z, with y exponent recovered from homogeneity. At stage j,
all targeted coefficients are affine in c_j and independent of later weights.
The universal proof is in ramanujan-full-htp-large-weights-agent15.md.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations
from math import comb, prod
import sys

def mul(a,b):
    out=defaultdict(int)
    for (i,j),u in a.items():
        for (k,l),v in b.items():
            out[i+k,j+l]+=u*v
    return {ij:v for ij,v in out.items() if v}

def add(a,b,scale=1):
    out=defaultdict(int,a)
    for ij,v in b.items():out[ij]+=scale*v
    return {ij:v for ij,v in out.items() if v}

def moments(c,N):
    row=[{(0,0):1}]; F=[{(0,0):1}]
    for n in range(1,N+1):
        new=[{} for _ in range(n+1)]
        for i,A in enumerate(row):
            for k in range(1,i+2):
                B={(0,i-l):comb(i,l)*prod(c[h] for h in range(k,l+1))
                   for l in range(k-1,i+1)}
                new[k]=add(new[k],mul(A,B))
        row=new
        F.append({(k,j):v for k,A in enumerate(row) for (_,j),v in A.items() if v})
    return F

def determinants(F):
    @lru_cache(None)
    def det(I,J):
        if not I:return {(0,0):1}
        if len(I)==1:return F[I[0]+J[0]]
        out={}
        for k,b in enumerate(J):
            out=add(out,mul(F[I[0]+b],det(I[1:],J[:k]+J[k+1:])),(-1)**k)
        return out
    return det

def minors(n):
    for a in range(n+1):
        b=n-a
        for k in range(2,min(a,b)+2):
            for I in combinations(range(a),k-1):
                for J in combinations(range(b),k-1):
                    I1=I+(a,);J1=J+(b,)
                    if J1<I1:continue # Hankel symmetry
                    yield I1,J1

def support(I,J):
    D=sum(I)+sum(J); k=len(I);m=k-int(I[0]==J[0]==0)
    for X in range(m,D+1):
        for Z in range(D-X+1):
            R=D-X-Z
            t=max(k-R,0)
            if Z>=t*(t-1)//2:yield X,Z,R

def stage(c,j):
    N=j+2
    D0=determinants(moments(c+[0,0],N))
    D1=determinants(moments(c+[1,0],N))
    D2=determinants(moments(c+[2,3],N)) # independent of later c_{j+1}
    bound=1;checks=0;nm=0;worst=None
    for n in [j+1,j+2]:
        for I,J in minors(n):
            m=len(I)-int(I[0]==J[0]==0)
            C=sum(I)+sum(J)-n-(m-1)
            P0,P1,P2=D0(I,J),D1(I,J),D2(I,J)
            allowed=set((X,Z) for X,Z,R in support(I,J))
            assert set(P0)<=allowed and set(P1)<=allowed and set(P2)<=allowed,(I,J,'support')
            nm+=1
            for X,Z,R in support(I,J):
                if R==0 or (Z<=C)!=(n==j+1):continue
                beta=P0.get((X,Z),0);alpha=P1.get((X,Z),0)-beta
                assert alpha>0,(j,I,J,X,Z,R,alpha,beta)
                assert P2.get((X,Z),0)==beta+2*alpha,(j,I,J,X,Z,R,'affinity')
                b=(1-beta+alpha-1)//alpha
                if b>bound:bound=b;worst=(I,J,X,Z,R,alpha,beta)
                checks+=1
    new=max((j+1)*c[-1],bound)
    print(f'j={j} c={new} min_bound={bound} minors={nm} target_coefficients={checks} worst={worst}',flush=True)
    return new

def replay(c):
    N=len(c)
    det=determinants(moments(c,N))
    checks=0
    for n in range(2,N+1):
        for I,J in minors(n):
            expected={(X,Z) for X,Z,R in support(I,J)}
            actual=det(I,J)
            assert set(actual)==expected,(n,I,J,'missing',expected-set(actual))
            assert all(v>0 for v in actual.values()),(n,I,J,'negative')
            checks+=1
    print('Exact full support and positivity replay:',checks,'minors, maximum entry',N,flush=True)

if __name__=='__main__':
    c=[1]
    for j in range(1,int(sys.argv[1])+1):c.append(stage(c,j))
    print('c=',c,flush=True)
    replay(c)
