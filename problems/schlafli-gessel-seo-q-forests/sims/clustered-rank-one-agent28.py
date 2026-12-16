#!/usr/bin/env python3
"""Exact replay of clustered rank-one positivity.
Unbounded proofs are in clustered-rank-one-agent28.md.
"""
from pathlib import Path
# Polynomial helpers and D^l H recurrence, without executing the prior scans.
exec(Path(__file__).with_name('ordered_dual_marks_agent28.py').read_text().split('# 1. Shifted Gaussian')[0])
from itertools import combinations
import random
from math import prod as intprod

@lru_cache(None)
def det2(U,J):
    if not U:return ONE
    z=ZERO
    for h,j in enumerate(J):
        p=Rbar(U[0],*j)
        if p:z=add(z,mul(p,det2(U[1:],J[:h]+J[h+1:])),(-1)**h)
    return z

@lru_cache(None)
def dd(u,nodes,q):
    return sum(Fraction(intprod(x-q**i for i in range(u)),intprod(x-y for y in nodes if y!=x)) for x in nodes)

def exact_det(a):
    if not a:return Fraction(1)
    if len(a)==1:return a[0][0]
    return sum((-1)**j*a[0][j]*exact_det([row[:j]+row[j+1:] for row in a[1:]]) for j in range(len(a)))

# Push every mark across the selected H chain; arbitrary node assignments.
rng=random.Random(7362142654)
count=0
for _ in range(120):
    n=tuple(sorted(rng.sample(range(1,6),rng.choice((2,3)))))
    m=n[-1];S=tuple(range(n[0]+1,m+1));j=tuple(rng.randrange(t) for t in n)
    J=tuple(sorted([(s,0,0) for s in S]+[(t,1,x) for t,x in zip(n,j)]))
    U=tuple(sorted(rng.sample(range(n[0],2*m+3),len(J))))
    for q in (2,3):
        def col(u,t,x):return dd(u,tuple(q**(2*i) for i in range(t+1))+( (q**(2*x+1),) if x>=0 else ()),q)
        d=exact_det([[col(u,t,x if l else -1) for t,l,x in J] for u in U])
        pushed=tuple([(s,0,0) for s in S]+[(m,1,x) for x in j])
        e=exact_det([[col(u,t,x if l else -1) for t,l,x in pushed] for u in U])
        fac=intprod(q**(2*a)-q**(2*x+1) for t,x in zip(n,j) for a in range(t+1,m+1))
        assert d==fac*e,(n,j,U,q,d,fac*e)
        count+=1
print('tail-push determinant identities:',count)

# Reciprocal weight determinant sign, with the row and node factors removed.
# q exponents from the tail product make reciprocity exact; here Q=q^2.
@lru_cache(None)
def gd(N,J):
    if not N:return ONE
    z=ZERO
    for i,j in enumerate(J):
        v=G(N[0],j)
        if v:z=add(z,mul(v,gd(N[1:],J[:i]+J[i+1:])),(-1)**i)
    return z
count=0
for k in (2,3,4):
    for N in combinations(range(8),k):
        for J in combinations(range(8),k):
            if any(j>n for j,n in zip(J,N)):continue
            z=gd(N,J)
            assert nonneg(z),(N,J,z)
            count+=1
print('Gaussian assignment minors:',count)

# Direct weighted determinant checks: bridged clusters, fully bridged,
# and saving the last mark when it is >=2 beyond all earlier ranks.
counts=[0,0,0]
for mode in range(3):
    for _ in range(350):
        k=rng.choice((2,3,4)) if mode<2 else 3
        marks=tuple(sorted(rng.sample(range(1,8),k)))
        if mode==0:
            if marks[-1]-marks[0]>4:continue
            S=set(range(marks[0]+1,marks[-1]+1))
            S.update(rng.sample(range(0,marks[0]+1),rng.randrange(0,2)))
        elif mode==1:
            # build clusters from the chosen marks, with cuts at >=k gaps
            cuts=[i for i in range(k-1) if marks[i+1]-marks[i]>=k]
            if not cuts:continue
            S=set();lo=0
            for hi in cuts+[k-1]:
                S.update(range(marks[lo]+1,marks[hi]+1));lo=hi+1
        else:
            if marks[-1]-marks[-2]<2:continue
            S=set(rng.sample(range(0,marks[-1]-1),rng.randrange(0,min(4,marks[-1]-1)+1)))
        J=tuple(sorted([(s,0) for s in S]+[(s,1) for s in marks]))
        U=[]
        for n,l in J:
            a=max(n,U[-1]+1 if U else n);b=2*n
            if a>b:break
            U.append(rng.randint(a,min(b,a+2)))
        if len(U)!=len(J):continue
        weight=prod(D(n-1) for n in (marks if mode<2 else marks[:-1]))
        d=mul(weight,det2(tuple(U),J))
        assert nonneg(d),(mode,marks,U,J,d)
        counts[mode]+=1
print('direct q-polynomial determinant signs (full, clustered, saved-last):',counts)

# The sparse fully bridged triple has only two unmarked high weights;
# verify actual Gram polynomial Taylor signs without the extra D_N.
count=0
for n in range(1,4):
    marks=(n,n+1,n+2);S=(n+1,n+2)
    J=tuple(sorted([(s,0) for s in S]+[(s,1) for s in marks]))
    rows=[U for U in combinations(range(n,2*(n+2)+1),5) if all(t<=u<=2*t for u,(t,l) in zip(U,J))]
    inds=rng.sample(rows,min(6,len(rows)))
    weights=[s-1 for s in marks]+list(S)
    base=shift(prod(D(t) for t in weights),3+sum(t*(t-1) for t in weights))
    for i,U in enumerate(inds):
        for V in inds[i:]:
            T=mul(mul(base,det2(U,J)),det2(V,J))
            assert nonneg(tay(T)),(n,U,V)
            count+=1
print('sparse fully bridged Gram Taylor checks:',count)
