#!/usr/bin/env python3
"""Exact sparse record recursion and paired-root experiments (standard library)."""
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
from itertools import permutations
from math import factorial
from random import Random

def clean(D): return {k:v for k,v in D.items() if v}
def multiply(A,B):
    C=Counter()
    for (i,j,c),v in A.items():
        for (r,s,d),w in B.items():
            C[(i+r,j+s,tuple(sorted(c+d,reverse=True)))]+=v*w
    return clean(C)

@lru_cache(None)
def H(T):
    A={(0,0,()):Q(1)}
    for child in T:A=multiply(A,H(child))
    D=Counter()
    for (i,j,c),v in A.items():
        D[(i+1,j+1,c)]+=v
        cy=tuple(sorted(c+(j+1,),reverse=True))
        D[(0,0,cy)]+=v/Q(i+1)
        D[(i+1,0,cy)]-=v/Q(i+1)
    return clean(D)

@lru_cache(None)
def size(T):return 1+sum(map(size,T))

def record(T):
    D=Counter()
    for (i,j,c),v in H(T).items():
        if i==0:
            assert j==0
            D[c]+=v
    D=clean(D)
    assert sum(D.values())==1 and min(D.values())>0
    assert all(sum(c)==size(T) for c in D)
    return D

def literal(T):
    children=[]
    def visit(t,parent):
        i=len(children);children.append(parent)
        for ch in t:visit(ch,i)
    visit(T,-1)
    D=Counter();n=len(children)
    for labels in permutations(range(n)):
        owner=[0]*n
        for i,p in enumerate(children):
            owner[i]=i if p<0 or labels[i]>labels[owner[p]] else owner[p]
        cy=tuple(sorted(Counter(owner).values(),reverse=True));D[cy]+=1
    return {c:Q(v,factorial(n)) for c,v in D.items()}

@lru_cache(None)
def forests(n,lo=()):
    if n==0:return ((),)
    out=[]
    for k in range(1,n+1):
        for t in trees(k):
            if t<lo:continue
            for rest in forests(n-k,t):out.append((t,)+rest)
    return tuple(out)

@lru_cache(None)
def trees(n):return forests(n-1)

@lru_cache(None)
def cycle_schur(cycles):
    if not cycles:return {():1}
    r=cycles[-1];prev=cycle_schur(cycles[:-1]);L=sum(cycles)
    out=Counter()
    for p,c in prev.items():
        beta=[(p[i] if i<len(p) else 0)+L-i-1 for i in range(L)]
        occupied=set(beta)
        for x in beta:
            y=x+r
            if y in occupied:continue
            b=sorted((occupied-{x})|{y},reverse=True)
            q=tuple(v-L+i+1 for i,v in enumerate(b) if v-L+i+1)
            out[q]+=c*(-1)**sum(x<v<y for v in beta)
    return clean(out)

def schur(R):
    D=Counter()
    for cy,v in R.items():
        for p,w in cycle_schur(cy).items():D[p]+=v*w
    return D

def thoma(R,alpha,beta):
    P={1:Q(1)}
    n=sum(next(iter(R)))
    for k in range(2,n+1):
        P[k]=sum((x**k for x in alpha),Q(0))+(-1)**(k-1)*sum((x**k for x in beta),Q(0))
    def ev(c):
        v=Q(1)
        for k in c:v*=P[k]
        return v
    return sum((w*ev(c) for c,w in R.items()),Q(0))

def main():
    ct=0
    for n in range(1,8):
        for T in trees(n):
            assert record(T)==literal(T),(T,record(T),literal(T))
            ct+=1
    print("Literal recursive-distribution comparisons:",ct,flush=True)
    ct=0;bad=[];minval=None;rng=Random(65)
    for k in range(0,8):
        for F in forests(k):
            T=tuple(sorted(F+F));n=size(T);R=record(T)
            D=schur(R)
            neg=[(p,v) for p,v in D.items() if v<0]
            if neg:bad.append((n,T,len(neg),str(min(v for p,v in neg))))
            if n>1:
                eps=Q(1,2*factorial(n));delta=eps**(2*n-1)/(4*(n-1)*2**(n-1))
            else:delta=Q(1)
            specs=[([],[]),([Q(1)],[]),([],[Q(1)]),([Q(1,2)],[Q(1,2)])]
            for _ in range(12):
                vals=[rng.randrange(21) for i in range(4)]
                den=sum(vals)+rng.randrange(1,8)
                specs.append(([Q(x,den) for x in vals[:2]],[Q(x,den) for x in vals[2:]]))
            for a,b in specs:
                v=thoma(R,a,b)
                assert v>=delta>0,(T,a,b,v,delta)
                minval=v if minval is None else min(minval,v)
            ct+=1
        print("Paired half-order",k,"cumulative trees",ct,"negative unpadded",len(bad),flush=True)
    print("Paired roots with unpadded negatives:",bad,flush=True)
    print("Exact rational signed-moment checks:",16*ct,"minimum",str(minval),flush=True)

if __name__=="__main__":main()
