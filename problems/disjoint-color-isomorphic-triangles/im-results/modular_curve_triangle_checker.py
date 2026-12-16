#!/usr/bin/env python3
"""Finite toy instances of the modular-polynomial projection construction.
The large-parameter theorem is analytic; these are regression checks.
"""
from itertools import product, combinations
from collections import Counter
from math import comb
import random


def run(t, L, Q, A, B, suffix, seed=0):
    # t,L odd, L,Q prime, Q >= tL, A,B <= L, len(suffix)=AB.
    assert t % 2 == L % 2 == 1 and Q >= t*L and len(suffix) == A*B
    labels = list(product(range(t),range(L)))
    m, M = len(labels), len(suffix)
    coeff = list(range(Q))[:m]
    random.Random(seed).shuffle(coeff)
    n=m*M
    palette = {}
    def intern(c):
        if c not in palette: palette[c]=len(palette)
        return palette[c]
    b = (t-1).bit_length()
    def P(i,u):
        w,z=u
        return (z-coeff[i]*w)%Q
    own=[]
    for x,y in labels:
        pol=[]
        for a,beta in product(range(A),range(B)):
            gamma=(y-a*x*x-beta*x)%L
            deriv=(2*a*x+beta)%L
            pol.append((deriv,a,beta,gamma))
        own.append(sorted(pol))
    col=[[None]*n for _ in range(n)]
    for i in range(m):
        x,y=labels[i]
        for j in range(i,m):
            X,Y=labels[j]
            for u in range(M):
                for v in range(M):
                    if i==j and u>=v: continue
                    if i!=j:
                        color=('X',(x+X)%t,(y+Y)%L,x,P(i,suffix[v]))
                    else:
                        bad=[k for k in range(m) if P(k,suffix[u])==P(k,suffix[v])]
                        assert len(bad)<=1
                        bit=0
                        if bad:
                            bx=labels[bad[0]][0]
                            if bx!=x: bit=next(k for k in range(b) if ((x^bx)>>k)&1)
                        d,a,beta,gamma=own[i][u]
                        color=('I',a,beta,gamma,d%2,bit,(x>>bit)&1)
                    u0,v0=i*M+u,j*M+v
                    col[u0][v0]=col[v0][u0]=intern(color)
    common={}
    bycase=Counter()
    for i,j,k in combinations(range(n),3):
        typ=tuple(sorted((col[i][j],col[i][k],col[j][k])))
        mask=(1<<i)|(1<<j)|(1<<k)
        if typ in common:
            common[typ] &= mask
            if not common[typ]:
                rev={v:k for k,v in palette.items()}
                raise AssertionError((t,L,Q,seed,tuple(rev[x] for x in typ),(i,j,k)))
        else: common[typ]=mask
        bycase[len({i//M,j//M,k//M})]+=1
    assert sum(bycase.values())==comb(n,3)
    print(dict(t=t,L=L,Q=Q,M=M,n=n,seed=seed,colors=len(palette),types=len(common),triangles=sum(bycase.values()),bycase=dict(bycase)),flush=True)


def parity_lemma(L,t):
    # Check every pair of distinct polynomials over Z_L and every root pair.
    # If both derivative parities agree individually at both roots, derivative order flips.
    polys=list(product(range(L),repeat=3))
    through={}
    for f in polys:
        a,b,c=f
        for x in range(t):
            y=(a*x*x+b*x+c)%L
            through.setdefault((x,y),[]).append(f)
    intersections={}
    for (x,y),ps in through.items():
        for f,g in combinations(ps,2):
            intersections.setdefault((f,g),[]).append(x)
    shared=matched=0
    for (f,g),xs in intersections.items():
        assert len(xs)<=2
        if len(xs)==2:
            shared+=1
            u,v=xs
            f1=(2*f[0]*u+f[1])%L;g1=(2*g[0]*u+g[1])%L
            f2=(2*f[0]*v+f[1])%L;g2=(2*g[0]*v+g[1])%L
            assert f1!=g1 and f2!=g2
            if f1%2==f2%2 and g1%2==g2%2:
                matched+=1
                assert (f1-g1)*(f2-g2)<0
    print(dict(parity_prime=L,hashes=t,double_intersections=shared,matched_parity=matched),flush=True)

if __name__=='__main__':
    parity_lemma(5,3);parity_lemma(7,5);parity_lemma(11,7)
    for seed in range(3):run(3,5,17,4,4,list(product(range(2),range(8))),seed)
