#!/usr/bin/env python3
"""Exact supplementary checks for the all-dimensional signed-partition proof."""
from itertools import combinations, permutations, product
from collections import defaultdict
from fractions import Fraction as F
from math import gcd,lcm,comb,factorial
import argparse

def parts(J):
    if not J:
        yield ()
        return
    a,*R=J
    for p in parts(R):
        yield ((a,),)+p
        for i,b in enumerate(p):
            yield ((a,)+b,)+p[:i]+p[i+1:]

def canonical(P):
    return tuple(sorted(tuple(sorted(B)) for B in P))

def selected(E,P):
    assert len(P)>=2
    J=set().union(*map(set,P))
    m=min(set(E)-J, default=len(E))
    return P[:1] if m<P[1][0] else P[:2]

def verify_partitions(D):
    E=tuple(range(D+1));count=merges=radials=0;points=0
    for s in range(2,D+2):
        for J in combinations(E,s):
            for P in parts(J):
                k=len(P)
                if k<2:continue
                count+=1
                P=canonical(P);S=selected(E,P)
                points+=len(S)*(2**(s-k))*(2**(k-1))*factorial(D)//factorial(D-k+1)
                if k>=3:
                    for d in S:
                        for b in P:
                            if d==b:continue
                            Q=canonical([x for x in P if x!=d and x!=b]+[d+b]);merges+=1
                            assert tuple(sorted(d+b)) in selected(E,Q),(E,P,d,b,Q)
                if k<=D:
                    missing=sorted(set(E)-set(J));R=False
                    for t in range(1,len(missing)+1):
                        for b in combinations(missing,t):
                            Q=canonical(P+(b,));radials+=1
                            if b in selected(E,Q):R=True
                    assert R==(len(S)%2==1),(E,P,S,R)
    print(f'D={D}: partitions={count}, merge implications={merges}, missing-block tests={radials}, point bound per gadget={points}',flush=True)
    return points

def orbit(D,A):
    return {tuple(s[i]*a if a else 0 for i,a in enumerate(v)) for v in set(permutations(list(A)+[0]*(D-len(A)))) for s in product((-1,1),repeat=D)}

def norm(v):
    den=lcm(*(x.denominator if isinstance(x,F) else 1 for x in v));z=[int(x*den) for x in v];g=gcd(*z)
    if not g:return tuple(z)
    z=[x//g for x in z]
    if next(x for x in z if x)<0:z=[-x for x in z]
    return tuple(z)

def verify_geometry(D,T):
    U=[tuple(int(i==j) for j in range(D)) for i in range(D)]
    S=T|set(U)
    assert len(S)==len(T)+D and len(S)%2==0 and all(tuple(-x for x in p) in T for p in T) and (0,)*D not in T
    R={norm(p) for p in T};H=defaultdict(set);UU=defaultdict(list)
    for i,u in enumerate(U):
        for p in T:H[norm(tuple(x-y for x,y in zip(p,u)))].add(i)
    for i,j in combinations(range(D),2):UU[norm(tuple(x-y for x,y in zip(U[i],U[j])))].append((i,j))
    for w in R|H.keys()|UU.keys():
        parent=list(range(D))
        def find(i):
            while parent[i]!=i:i=parent[i]
            return i
        for i,j in UU.get(w,[]):parent[find(i)]=find(j)
        classes={find(i) for i in range(D)};hits={find(i) for i in H.get(w,set())}
        assert ((w in R)+len(classes)-len(hits))%2==0,w
    print(f'D={D}: exact parity PASS for {len(S)} points, {len(R|H.keys()|UU.keys())} relevant directions',flush=True)

def seed(D):
    T=set()
    for A in [(F(2,5),F(3,5)),(F(3,2),F(5,2))]+[(x,) for x in [F(4),F(1,5),F(7,3),F(3,2),F(5,3)]]:T|=orbit(D,A)
    assert len(T)+D==8*D*D+3*D
    return T

def gadget(D,p):
    E=tuple(range(D+1));x=(1,)+tuple(p);T=set()
    for s in range(2,D+2):
        for J in combinations(E,s):
            for P in parts(J):
                k=len(P)
                if k<2:continue
                P=canonical(P);S=selected(E,P)
                lists=[]
                for b in P:
                    lists.append([x[b[0]]+sum(sign*x[i] for i,sign in zip(b[1:],signs)) for signs in product((-1,1),repeat=len(b)-1)])
                for v in product(*lists):
                    for b in S:
                        i=P.index(b);A=[F(z,v[i]) for j,z in enumerate(v) if j!=i]
                        assert len(set(map(abs,A)))==len(A) and all(z and abs(z)!=1 for z in A)
                        T|=orbit(D,A)
    return T

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-d',type=int,default=8);ap.add_argument('--gadget',action='store_true');args=ap.parse_args()
    for D in range(2,args.max_d+1,2):
        verify_partitions(D)
        if D<=6:verify_geometry(D,seed(D))
    if args.gadget:
        import random
        rng=random.Random(44);D=4;p=[rng.randint(10**12,10**14) for _ in range(D)]
        T=seed(D)|gadget(D,p);verify_geometry(D,T)
