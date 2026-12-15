#!/usr/bin/env python3
"""Exact necessary spectral sieve for n=2 mod 4 near-balanced degree parity.
W=( (n-1)I-S^2 )/2 = K_{a,b}+2Z, Z an integer multigraph.
Enumerate colored components of Z up to the Rayleigh edge-unit bound.
All computations are integers/rationals; no floating feasibility decisions.
"""
from collections import defaultdict, Counter
from itertools import permutations, product
from functools import lru_cache
from math import isqrt
from fractions import Fraction
import sys
import sympy as sp

# Graph is tuple of vertex colors (0/1) and upper triangular multiplicities.
def matrix(g):
    cs, es = g; n=len(cs); A=[[0]*n for _ in range(n)]; k=0
    for i in range(n):
        for j in range(i+1,n):
            A[i][j]=A[j][i]=es[k]; k+=1
    return A

def canonical(cs,A):
    n=len(cs)
    # Equivariant equitable refinement; final labels order invariant cells.
    labs=list(cs)
    while True:
        sig=[(labs[i],tuple(sorted((labs[j],A[i][j]) for j in range(n) if A[i][j]))) for i in range(n)]
        rank={s:k for k,s in enumerate(sorted(set(sig)))}
        nl=[rank[s] for s in sig]
        if len(set(nl))==len(set(labs)):
            labs=nl;break
        labs=nl
    groups=[[i for i in range(n) if labs[i]==k] for k in sorted(set(labs))]
    # If all vertices in a group are interchangeable, only one ordering needed.
    def orders(G):
        if all(all(A[i][k]==A[j][k] for k in range(n) if k!=i and k!=j) for i in G for j in G):
            return [tuple(G)]
        return permutations(G)
    best=None
    for blocks in product(*(orders(G) for G in groups)):
        p=sum(blocks,()); key=(tuple(cs[i] for i in p),tuple(A[i][j] for k,i in enumerate(p) for j in p[k+1:]))
        if best is None or key<best:best=key
    return best

def connected_components(maxe):
    by={1:{((0,0),(1,)),((0,1),(1,)),((1,1),(1,))}}
    for e in range(2,maxe+1):
        out=set()
        for g in by[e-1]:
            cs,es=g; A=matrix(g); n=len(cs)
            for i in range(n):
                for j in range(i+1,n):
                    A[i][j]+=1;A[j][i]+=1
                    out.add(canonical(cs,A))
                    A[i][j]-=1;A[j][i]-=1
            for i in range(n):
                B=[row+[int(j==i)] for j,row in enumerate(A)]+[[int(j==i) for j in range(n)]+[0]]
                for c in (0,1):out.add(canonical(cs+(c,),B))
        by[e]=out
    return by

def statistics(g):
    cs,es=g; A=matrix(g); u=v=w=0
    for i in range(len(cs)):
        for j in range(i+1,len(cs)):
            if cs[i]!=cs[j]:w+=A[i][j]
            elif cs[i]==0:u+=A[i][j]
            else:v+=A[i][j]
    return (cs.count(0),cs.count(1),u,v,w)

def max_units(a,b):
    # e < a/2 * ((n-1)/2 - sqrt(ab)); squared with positive RHS.
    n=a+b; e=0
    while True:
        E=e+1; r=Fraction(n-1,2)-Fraction(2*E,a)
        if r<=0 or r*r<=a*b:return e
        e=E

def rayleigh_ok(a,b,u,v,w):
    r=Fraction(a+b-1,2)-Fraction(2*u,a)-Fraction(2*v,b)
    return r>0 and (a*b+2*w)**2<r*r*a*b

def enumerate_multisets(a,b,by,cap=None):
    bound=max_units(a,b) if cap is None else min(max_units(a,b),cap)
    components=[]
    for e in range(1,bound+1):
        for g in sorted(by[e]):
            x,y,u,v,w=statistics(g)
            if x<=a and y<=b and rayleigh_ok(a,b,u,v,w):
                components.append((e,g,x,y,u,v,w))
    # sorted nondecreasing component index => exact multiset enumeration
    def rec(start,left,x,y,u,v,w,gs):
        yield gs
        for i in range(start,len(components)):
            e,g,X,Y,U,V,W=components[i]
            if e>left:break
            if x+X>a or y+Y>b or not rayleigh_ok(a,b,u+U,v+V,w+W):continue
            yield from rec(i,left-e,x+X,y+Y,u+U,v+V,w+W,gs+(g,))
    yield from rec(0,bound,0,0,0,0,0,())

def quotient(a,b,gs):
    cs=[]; Z=[]
    for g in gs:
        c,e=g; A=matrix(g); m=len(c); p=len(cs)
        Z=[row+[0]*m for row in Z]+[[0]*p+row for row in A]
        cs+=c
    sizes=[1]*len(cs)
    for col,total in ((0,a),(1,b)):
        rem=total-cs.count(col)
        if rem:
            cs.append(col);sizes.append(rem)
            Z=[row+[0] for row in Z]+[[0]*len(cs)]
    d=len(cs); n=a+b
    # W quotient has K_ab block entries equal target class size.
    B=[[(n-1)*int(i==j)-2*(sizes[j]*int(cs[i]!=cs[j])+2*Z[i][j]) for j in range(d)] for i in range(d)]
    return B,sizes

def det(A):
    n=len(A)
    if n==0:return 1
    M=[row[:] for row in A]; sign=1; prev=1
    for k in range(n-1):
        if M[k][k]==0:
            j=next((j for j in range(k+1,n) if M[j][k]),None)
            if j is None:return 0
            M[k],M[j]=M[j],M[k];sign=-sign
        p=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                num=M[i][j]*p-M[i][k]*M[k][j]
                q,r=divmod(num,prev);assert r==0
                M[i][j]=q
            M[i][k]=0
        prev=p
    return sign*M[-1][-1]

def positive_det(B,sizes):
    H=[[sizes[i]*B[i][j] for j in range(len(B))] for i in range(len(B))]
    assert all(H[i][j]==H[j][i] for i in range(len(B)) for j in range(len(B)))
    # Sylvester on the symmetric quotient congruence.
    for k in range(1,len(B)+1):
        if det([row[:k] for row in H[:k]])<=0:return None
    return det(B)

x=sp.Symbol('x')
def trace_possible(B,n):
    # char S squared variable polynomial must be f(x) f(-x), f monic integer.
    d=len(B)
    cp=sp.Matrix(B).charpoly(x).as_expr().subs(x,x*x)
    fs=Counter({sp.Poly(p,x):e for p,e in sp.factor_list(cp,x)[1]})
    if n>d:
        for p,e in sp.factor_list(x*x-(n-1),x)[1]:fs[sp.Poly(p,x)]+=e*(n-d)
    sums={0}
    for p,e in list(fs.items()):
        if p not in fs:continue
        pp=sp.Poly((-1)**p.degree()*p.as_expr().subs(x,-x),x)
        if pp==p:
            if e%2:return False,'self_even_odd'
            del fs[p]
        else:
            assert fs[pp]==e
            c=int(p.nth(p.degree()-1));
            sums={s+c*(2*j-e) for s in sums for j in range(e+1)}
            del fs[p];del fs[pp]
    return 0 in sums,'trace' if 0 not in sums else 'survivor'

def check(a,b,by,verbose=False,cap=None):
    n=a+b; stats=Counter(); survivors=[]
    for gs in enumerate_multisets(a,b,by,cap):
        stats['rayleigh_candidates']+=1
        B,sizes=quotient(a,b,gs)
        # Quick perfect-square necessary condition before Sylvester.
        D=det(B)*(n-1)**(n-len(B))
        if D<=0:stats['nonpositive_det']+=1;continue
        if isqrt(D)**2!=D:stats['nonsquare_det']+=1;continue
        if positive_det(B,sizes) is None:stats['not_PD']+=1;continue
        stats['PD_square']+=1
        ok,why=trace_possible(B,n)
        stats[why]+=1
        if ok:survivors.append(gs)
    print(f'a={a} b={b} max_units={max_units(a,b) if cap is None else min(max_units(a,b),cap)} {dict(stats)}',flush=True)
    for s in survivors:print('SURVIVOR',s,flush=True)
    return survivors

if __name__=='__main__':
    cases=[(12,6,None),(16,6,None),(18,8,None),(14,4,None),(16,2,5),(20,2,7)] if len(sys.argv)==1 else [(int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]) if len(sys.argv)>3 else None)]
    maxe=max(max_units(a,b) if cap is None else min(max_units(a,b),cap) for a,b,cap in cases)
    by=connected_components(maxe) if maxe else {}
    print('components',[(e,len(g)) for e,g in by.items()],flush=True)
    for a,b,cap in cases:check(a,b,by,cap=cap)
