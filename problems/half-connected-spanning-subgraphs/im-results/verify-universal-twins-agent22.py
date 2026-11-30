#!/usr/bin/env python3
"""Exact finite checks for the universal-twin and complete multipartite theorems.
No external libraries. The analytic tail uses Matveev, not this script.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from functools import lru_cache
from math import comb, factorial

# Strict rational logarithm brackets by positive series and geometric tails.
def ln2_interval(N=80):
    z=Q(1,3)
    lo=2*sum(z**(2*j+1)/(2*j+1) for j in range(N))
    hi=lo+2*z**(2*N+1)/((2*N+1)*(1-z*z))
    return lo,hi

def neglog_interval(d,N=80):
    x=Q(1,2**d)
    lo=sum(x**j/j for j in range(1,N+1))
    hi=lo+x**(N+1)/((N+1)*(1-x))
    return lo,hi

def check_log_window():
    lo2,hi2=ln2_interval()
    for d in range(5,50):
        loL,hiL=neglog_interval(d)
        lo,hi=lo2/hiL,hi2/loL
        k=lo.numerator//lo.denominator
        assert hi<k+1,(d,k,'nonunique floor')
        gap=Q(1,2) if d==5 else Q(1,128)
        assert lo>k+gap,(d,k,'small gap')
        rmin=3*2**(d-3)
        # Delta > gap*2^(-d-1), while Delta <= 2^(d-1-rmin).
        # Compare exponents, never instantiate an astronomically large integer.
        t=1 if d==5 else 7
        assert rmin>=2*d+t,(d,rmin)
    # Tail comparison at d=50; induction in the proof handles every larger d.
    assert 3*2**47-50>2*10**9*50*51
    print('45 exact rational log windows d=5..49; Matveev tail threshold passed')

# All unordered set partitions of {0,...,d-1} represented by bit masks.
def setparts(d):
    if d==0:
        yield ()
        return
    for p in setparts(d-1):
        yield p+(1<<(d-1),)
        for j in range(len(p)):
            yield p[:j]+(p[j]|(1<<(d-1)),)+p[j+1:]

def join_count(d,edges,r):
    ans=0
    for p in setparts(d):
        k=len(p)
        e=sum(any((b>>i&1) and (b>>j&1) for b in p) for i,j in edges)
        W=sum((1<<b.bit_count())-1 for b in p)
        ans+=(-1)**(k-1)*factorial(k-1)*2**e*W**r
    return ans

def check_small_cores():
    tested=0
    for d in range(1,5):
        pairs=list(combinations(range(d),2))
        for mask in range(1<<len(pairs)):
            edges=[p for j,p in enumerate(pairs) if mask>>j&1]
            for r in range(d+1,2**d):
                C=join_count(d,edges,r)
                assert 2*C!=1<<(len(edges)+d*r),(d,mask,r)
                tested+=1
    print(f'{tested} small-core universal-twin cases: none half-connected')

# Complete multipartite counts via the component containing one fixed root.
def norm(p): return tuple(sorted((a for a in p if a),reverse=True))
def ec(p): return sum(a*b for i,a in enumerate(p) for b in p[i+1:])
@lru_cache(None)
def c(p):
    if sum(p)==1:return 1
    total=1<<ec(p)
    for a in product(range(1,p[0]+1),*(range(b+1) for b in p[1:])):
        if a==p:continue
        ways=comb(p[0]-1,a[0]-1)
        for b,x in zip(p[1:],a[1:]):ways*=comb(b,x)
        total-=ways*c(norm(a))*(1<<ec(tuple(b-x for b,x in zip(p,a))))
    return total

def intparts(n,maxpart=None):
    if n==0:
        yield ()
        return
    for s in range(min(n,maxpart if maxpart is not None else n),1-1,-1):
        for p in intparts(n-s,s):yield (s,)+p

def check_multipartite():
    hits=[];nsmall=0;nbip=0
    for n in range(1,12):
        for p in intparts(n):
            if 2*c(p)==1<<ec(p):hits.append(p)
            nsmall+=1
    assert hits==[(1,1),(1,1,1)],hits
    for n in range(12,24):
        for a in range((n+2)//3,n//2+1):
            b=n-a
            assert 2*c((b,a))>1<<(a*b),(a,b)
            nbip+=1
    # Balanced-bipartite tail bound at n=24; each summand decreases thereafter.
    assert Q(16,256)+11*Q(3,4)**12<Q(1,2)
    print(f'{nsmall} multipartite small orders: exactly K2,K3; {nbip} balanced bipartite cases >1/2')

# Independent small check of the partition-Mobius formula and core recurrence.
def check_formulas():
    checked=0
    for d in range(1,5):
        for r in range(1,4):
            assert join_count(d,list(combinations(range(d),2)),r)==c(norm((r,)+(1,)*d))
            assert join_count(d,[],r)==c(norm((r,d)))
            checked+=2
    print(f'{checked} formula cross-checks passed')

def check_valuation():
    checked=0
    for d in range(1,21):
        target=d-d.bit_count()  # v2(d!)
        for r in range(2,11):
            C=0
            for p in intparts(d):
                den=1
                for s in p:den*=factorial(s)
                for s in set(p):den*=factorial(p.count(s))
                k=len(p)
                E=sum(s*(s-1)//2 for s in p)
                W=sum((1<<s)-1 for s in p)
                C+=(-1)**(k-1)*factorial(k-1)*(factorial(d)//den)*2**E*W**r
            assert C%(1<<target)==0
            assert (C%(1<<(target+1))!=0)==(d%6 in (1,2,3,4)),(d,r)
            checked+=1
    print(f'{checked} split-graph 2-adic regression cases passed')

if __name__=='__main__':
    check_log_window();check_small_cores();check_multipartite();check_formulas();check_valuation()
