#!/usr/bin/env python3
"""Exact diagnostic for equal-arm single swaps, independent subtree pair counts."""
from fractions import Fraction
from itertools import product
from math import gcd
from collections import Counter

def subtrees(k):
    yield (1,)
    for start in (2, k+2):
        for a in range(k):
            for b in range(a+1,k+1):
                yield tuple(range(start+a,start+b))
    for a in range(k+1):
        for b in range(k+1):
            core=(0,)+tuple(range(2,2+a))+tuple(range(k+2,k+2+b))
            yield core
            yield core+(1,)

def rank_mod(columns,p=1000003):
    piv={}
    for col in columns:
        v=[x%p for x in col]
        for j in sorted(piv):
            if v[j]:
                c=v[j]
                v=[(x-c*y)%p for x,y in zip(v,piv[j])]
        j=next((j for j,x in enumerate(v) if x),None)
        if j is not None:
            c=pow(v[j],-1,p)
            piv[j]=[(x*c)%p for x in v]
    return len(piv)

def pair_columns(k):
    # For each subtree enumerate signed arm-membership products.
    # A vertex on the other arm has negative sign. This directly
    # computes the second-moment cross coefficient, not equation (2).
    cols={(i,j):[0]*(2*k+3) for i in range(1,k+1) for j in range(i+1,k+1)}
    for J in subtrees(k):
        d=[0]*(k+1)
        for v in J:
            if 2<=v<k+2: d[v-1]+=1
            if v>=k+2: d[v-k-1]-=1
        for i in range(1,k+1):
            if d[i]:
                for j in range(i+1,k+1):
                    if d[j]: cols[i,j][len(J)]+=d[i]*d[j]
    return cols

def signature(k,z,p,A,B):
    labels=(z,p)+tuple(A)+tuple(B)
    return Counter((len(J),sum(labels[v] for v in J)) for J in subtrees(k))

def check(max_k=25):
    ranks=0; basis_vectors=0; full=0
    for k in range(2,max_k+1):
        cols=pair_columns(k)
        for i in range(1,k+1):
            js=[j for j in range(1,k+1) if j!=i]
            C=[cols[tuple(sorted((i,j)))] for j in js]
            g=gcd(i,k+1); dim=(g-1)//2
            assert rank_mod(C)==k-1-dim,(k,i)
            ranks+=1
            for h in range(1,dim+1):
                v=[int(j%g==h)-int(j%g==g-h) for j in js]
                assert all(sum(a*b for a,b in zip(v,row))==0 for row in zip(*C))
                basis_vectors+=1
            if g>=3:
                A=(0,)*(g-2)+(1,); B=A[::-1]
                m=i//g; n=(k+1-i)//g
                for c,z,p in product((0,1),repeat=3):
                    X=(A+(c,))*(m-1)+A; Y=(B+(c,))*(m-1)+B
                    U=(A+(c,))*(n-1)+A; V=(B+(c,))*(n-1)+B
                    assert signature(k,z,p,X+(0,)+U,Y+(1,)+V)==signature(k,z,p,X+(1,)+U,Y+(0,)+V)
                    full+=1
    print(f"PASS {ranks} exact rank bounds, {basis_vectors} integral nullspace basis vectors, {full} literal full-spectrum swaps")

if __name__=="__main__":
    check()
