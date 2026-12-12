#!/usr/bin/env python3
"""Exact coefficient proof for order three, four generator factors, all m>=2.
No external dependencies. Variables are v=m-2 and b1,...,b4.
All polynomial products are ordinary sparse integer arithmetic.
"""
from collections import defaultdict
from itertools import permutations
from functools import reduce, lru_cache
from math import factorial, gcd
Z=(0,)*5
ONE={Z:1}

def add(a,b,scale=1):
    c=a.copy()
    for e,x in b.items():
        c[e]=c.get(e,0)+scale*x
        if not c[e]:del c[e]
    return c

def mul(a,b):
    c=defaultdict(int)
    for e,x in a.items():
        for f,y in b.items():c[tuple(i+j for i,j in zip(e,f))]+=x*y
    return {e:x for e,x in c.items() if x}

def scale(a,c):return {e:c*x for e,x in a.items() if c*x}
def var(j):return {tuple(int(i==j) for i in range(5)):1}
def const(c):return {Z:c} if c else {}
def conv(A,B):
    out=[{} for _ in range(len(A)+len(B)-1)]
    for i,a in enumerate(A):
        for j,b in enumerate(B):out[i+j]=add(out[i+j],mul(a,b))
    return out

def polynomial():
    v=var(0);e=[ONE,{}, {}, {}, {}]
    for j in range(1,5):
        for k in range(j,0,-1):e[k]=add(e[k],mul(var(j),e[k-1]))
    a=[scale(e[k],factorial(k)) for k in range(5)]
    C=[scale(reduce(mul,(add(v,const(2-j)) for j in range(k)),ONE),24//factorial(k)) for k in range(5)]
    # B_k = sum_j binom(m,j) a_{k+j} c^{4-k-j}; multiply by 24.
    B=[[mul(C[4-k-i],a[4-i]) for i in range(5-k)] for k in range(5)]
    H=[{} for _ in range(7)]
    for p in permutations(range(3)):
        sign=-(-1)**sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))
        for i,z in enumerate(reduce(conv,[B[i+j] for i,j in enumerate(p)])):
            H[i]=add(H[i],z,sign)
    # A single common positive scaling for the entire polynomial.
    g=reduce(gcd,(abs(c) for x in H for c in x.values()))
    assert g==4*24**3
    return [{e:c//g for e,c in x.items()} for x in H][::-1]

def hurwitz(H,k):
    @lru_cache(None)
    def go(mask):
        if not mask:return ONE
        i=k-mask.bit_count();out={}
        for j in range(k):
            q=2*j-i+1
            if mask>>j&1 and 0<=q<=6:
                sign=(-1)**((mask&((1<<j)-1)).bit_count())
                out=add(out,mul(H[q],go(mask^(1<<j))),sign)
        return out
    return go((1<<k)-1)

def test(P,deg,terms,at_zero):
    assert len(P)==terms and min(P.values())>0
    assert all(sum(e[1:])==deg for e in P)
    assert sum(c for e,c in P.items() if e[0]==0)==at_zero>0
    return terms,at_zero

if __name__=='__main__':
    H=polynomial()
    for i,(terms,at0) in enumerate(zip([10,56,93,80,50,24,7],[24,288,1584,4608,6912,6912,3456])):
        print('H',i,test(H[i],6+i,terms,at0))
    for k,(terms,at0) in enumerate(zip([56,720,2905,7040,12416],[288,345600,1066991616,4237899595776,14392567479140352]),1):
        print('D',k,test(hurwitz(H,k),6*k+k*(k+1)//2,terms,at0))
    print('PASS: all coefficients positive, constant in v present for every H and D')
