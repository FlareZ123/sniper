#!/usr/bin/env python3
"""Exact rational follow-up to degree20-saturated-c5-agent97.cpp, rank 1.
Usage: python3 degree20-saturated-c5-real-agent97.py path-to-rank1-output
No external libraries. Every exclusion is a positive arithmetic check or
an invariant that a transitive ternary-row space necessarily satisfies.
"""
from collections import Counter
from fractions import Fraction as Q
from functools import reduce
from itertools import product, combinations
from math import gcd
import sys

# Field F3[zeta]/(1+zeta+...+zeta^4), in base-three coefficients.
D=[tuple(x//3**j%3 for j in range(4)) for x in range(81)]
def mul(x,y):
    c=[0]*7
    for i,a in enumerate(D[x]):
        for j,b in enumerate(D[y]): c[i+j]+=a*b
    for k in range(6,3,-1):
        for j in range(4):c[k-4+j]-=c[k]
    return sum((c[j]%3)*3**j for j in range(4))
M=[[mul(a,b) for b in range(81)]for a in range(81)]
U=[tuple((x+sum(D[a]))%3 for x in D[a]+(0,))for a in range(81)]
assert all(U[M[x][3]][(j+1)%5]==U[x][j] for x in range(81) for j in range(5))
def ternary(x):return x if x<2 else -1

def inverse(A):
    n=len(A);B=[[Q(x) for x in a]+[Q(i==j) for j in range(n)] for i,a in enumerate(A)]
    for i in range(n):
        p=next(j for j in range(i,n) if B[j][i]);B[i],B[p]=B[p],B[i]
        v=B[i][i];B[i]=[x/v for x in B[i]]
        for j in range(n):
            if i!=j:
                v=B[j][i];B[j]=[x-v*y for x,y in zip(B[j],B[i])]
    assert all(B[i][j]==(i==j) for i in range(n)for j in range(n))
    return [b[n:] for b in B]

def projector(B):
    C=list(zip(*B));r=len(B)
    G=[[sum(x*y for x,y in zip(a,b)) for b in B] for a in B]
    E=inverse(G)
    # Check the inverse independently by exact multiplication.
    assert all(sum(G[i][k]*E[k][j] for k in range(r))==(i==j)for i in range(r)for j in range(r))
    EC=[tuple(sum(a*b for a,b in zip(row,c))for row in E)for c in C]
    def inner(i,j):return sum(a*b for a,b in zip(C[i],EC[j]))
    if any(inner(i,i)!=Q(r,20)for i in range(20)):return None
    return [[inner(i,j)for j in range(20)]for i in range(20)]

def line(v):
    g=reduce(gcd,v);assert g>0
    a=tuple(x//g for x in v)
    return a if next(x for x in a if x)>0 else tuple(-x for x in a)

def axis_certificate(B,P):
    # These pair groups are intrinsic to the unoriented equal-norm lines.
    O=[{j for j in range(20)if P[i][j]==0}for i in range(20)]
    pairs=[]
    for i in range(20):
        partners=[j for j in O[i]if len(O[i]&O[j])==6]
        assert len(partners)==1
        j=partners[0]
        if i<j:pairs.append((i,j))
    assert len(pairs)==10
    C=list(zip(*B));edges=[]
    for i,j in pairs:
        a=line(tuple(x+y for x,y in zip(C[i],C[j])))
        b=line(tuple(x-y for x,y in zip(C[i],C[j])))
        assert a!=b;edges.append(frozenset((a,b)))
    S=set().union(*edges)
    assert len(S)==5 and len(set(edges))==10
    assert set(edges)=={frozenset(x)for x in combinations(S,2)}
    # Every pair supplies its sum/difference lines, exactly the ten edges
    # of a complete graph on five axes. The proof excludes any transitive
    # orientation by the odd-order tournament automorphism argument.

def shifts(w):return [tuple(w[5*b+(i+j)%5]for b in range(4)for i in range(5))for j in range(5)]
def canon(w):return min(tuple(s*x for x in a)for a in shifts(w)for s in (-1,1))
def sums(w):return tuple(sum(w[5*b:5*b+5])for b in range(4))
def is_constant(w):return all(len(set(w[5*b:5*b+5]))==1 for b in range(4))

if __name__=='__main__':
    F=[tuple(map(int,l.split()))for l in open(sys.argv[1])if l.strip()]
    assert len(F)==len(set(F))==654
    stats=Counter();seen=set()
    for row in F:
        assert row[0]==1 and row[4] in (0,1)
        B=(1,)+row[1:4];r0=row[4];assert len(row)==5+4*r0
        C=[(0,)*4] if not r0 else [tuple(i*a%3 for a in row[5:9])for i in range(3)]
        W=[tuple((a+c[j])%3 for j,b in enumerate(B)for a in U[M[b][t]])for t in range(81)for c in C]
        assert len(set(W))==3**(4+r0)
        sig=[Counter()for _ in range(20)]
        for w in W:
            z=w.count(0)
            for i,a in enumerate(w):
                if not a:sig[i][z]+=1
        if any(c!=sig[0]for c in sig):
            stats['nontransitive_weight',r0]+=1;continue
        stats['weight_survivor',r0]+=1
        rows={canon(tuple(map(ternary,w)))for w in W if any(w)}
        const=[w for w in rows if is_constant(w)]
        for w in rows:
            if is_constant(w):continue
            S=shifts(w);s=sums(w)
            if not r0:
                if any(s):continue
                # The nonconstant cyclic augmentation has rank four.
                P=projector(S[:4]);assert P is None, 'rank-four equal-norm survivor'
                stats['rank4_norm_reject']+=1
            elif any(s):
                # Nonzero fixed and nonconstant parts generate rank five.
                P=projector(S)
                if P is None:stats['rank5_norm_reject']+=1;continue
                # Same cyclic span can arise from multiple normalized codes.
                if w not in seen:
                    axis_certificate(S,P);seen.add(w);stats['rank5_axis']+=1
            else:
                # If no original row has both parts, a constant row and an
                # augmentation row from the spanning ternary family suffice.
                for c in const:
                    P=projector(S[:4]+[c])
                    if P is None:stats['rank5_split_norm_reject']+=1;continue
                    axis_certificate(S[:4]+[c],P);stats['rank5_split_axis']+=1
    assert stats['weight_survivor',0]==18 and stats['weight_survivor',1]==24
    assert stats['rank5_axis']==96 and stats['rank5_split_axis']==0
    print(dict(stats));print('All rank-one residuals excluded.')
