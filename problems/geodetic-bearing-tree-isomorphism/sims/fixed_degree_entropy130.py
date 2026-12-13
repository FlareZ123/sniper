#!/usr/bin/env python3
"""Exact bounded-degree rooted block realization counts and certified rate bounds.

Usage: python fixed_degree_entropy130.py DELTA K
Computes all rooted unordered shapes up to (DELTA-1)*(K-1)+1.
The search grows exponentially; use small K for a quick demonstration.
The printed radical bounds are exact; decimal approximations are not certificates.
"""
import argparse
import itertools
import math
from collections import Counter
from functools import lru_cache

@lru_cache(None)
def partitions(n):
    if n == 0:
        return ((),)
    ps = partitions(n-1)
    return tuple(tuple(sorted(((n-1,),)+p)) for p in ps) + tuple(
        tuple(sorted(p[:i] + (g+(n-1,),) + p[i+1:]))
        for p in ps for i,g in enumerate(p))

@lru_cache(None)
def burnside_poly(delta, degrees, groups):
    n = len(degrees)
    feasible = [p for p in partitions(n)
                if all(len(g)+max(degrees[i] for i in g) <= delta for g in p)]
    inds = [tuple(i for i,t in enumerate(groups) if t==j)
            for j in range(max(groups,default=-1)+1)]
    ps = [list(itertools.permutations(gg)) for gg in inds]
    poly=Counter(); den=math.prod(map(len,ps))
    for perm in itertools.product(*ps):
        mapping={i:j for ss,tt in zip(inds,perm) for i,j in zip(ss,tt)}
        fixed=sum(tuple(sorted(tuple(sorted(mapping[i] for i in g)) for g in p))==p
                  for p in feasible)
        seen=set(); cycles=[0]*len(inds)
        for i in range(n):
            if i in seen: continue
            cycles[groups[i]]+=1; j=i
            while j not in seen:
                seen.add(j); j=mapping[j]
        if fixed: poly[tuple(cycles)]+=fixed
    return tuple(poly.items()),den

def count_children(delta, ts):
    degrees=tuple(x[0] for x in ts); groups=[]; values=[]; last=None
    for d,ident,a in ts:
        if (d,ident)!=last:
            values.append(a);last=(d,ident)
        groups.append(len(values)-1)
    poly,den=burnside_poly(delta,degrees,tuple(groups))
    num=sum(c*math.prod(a**e for a,e in zip(values,es)) for es,c in poly)
    assert num%den==0
    return num//den

def sizepart(total,k,lo=1):
    if k==1:
        if total>=lo: yield (total,)
        return
    for x in range(lo,total//k+1):
        for tail in sizepart(total-x,k-1,x): yield (x,)+tail

def enumerate_shapes(delta,L):
    T=[()];N=[1];A=[1];O=[0];by_n={1:[0]}
    for n in range(2,L+1):
        ids=[]
        for d in range(1,delta):
            for ns in sizepart(n-1,d):
                groups=list(Counter(ns).items())
                for ls in itertools.product(*(itertools.combinations_with_replacement(by_n[k],v)
                                              for k,v in groups)):
                    ch=sum(ls,());t=len(T)
                    aa=count_children(delta,tuple(sorted((O[i],i,A[i]) for i in ch)))
                    T.append(ch);N.append(n);A.append(aa);O.append(d);ids.append(t)
        by_n[n]=ids
    return T,N,A,O,by_n

def radical_greater(a,p,b,q):
    return a**q>b**p

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('delta',type=int);ap.add_argument('K',type=int)
    args=ap.parse_args();d=args.delta;K=args.K
    if d<3 or K<2:ap.error('require DELTA>=3 and K>=2')
    b=d-1;L=b*(K-1)+1;B=len(partitions(b))
    T,N,A,O,by_n=enumerate_shapes(d,L)
    def fmt(t):return '('+''.join(fmt(i) for i in T[t])+')'
    best=0
    for j in range(1,L+1):
        t=max(by_n[j],key=lambda t:A[t])
        print(j,len(by_n[j]),A[t],fmt(t))
        if radical_greater(A[t],j+1,A[best],N[best]+1):best=t
    # Theorem (1): upper = lower * [B*(bK+1)^(b+1)*2^b]^(1/K).
    E=B*(b*K+1)**(b+1)*2**b
    print('exact lower:',f'{A[best]}^(1/{N[best]+1})')
    print('exact upper:',f'{A[best]}^(1/{N[best]+1}) * {E}^(1/{K})')
    print('approx lower:',math.exp(math.log(A[best])/(N[best]+1)))
    print('approx upper:',math.exp(math.log(A[best])/(N[best]+1)+math.log(E)/K))
    print('total rooted shapes:',len(T))

if __name__=='__main__':main()
