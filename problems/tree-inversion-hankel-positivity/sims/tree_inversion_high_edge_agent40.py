#!/usr/bin/env python3
"""Exact high-edge formula check; forward parking recurrence independent of P."""
from fractions import Fraction as F
from itertools import combinations, permutations
from math import factorial, prod
from tree_inversion_support_agent40 import normalized, det

def top3(I,J,normal):
    n=[i+j for i,j in zip(I,J)]
    U=sum(x*(x-1)//2 for x in n)
    lead=F(1,prod(factorial(x) for x in n)) if normal else F(1)
    R=[F(0)]*3
    for p in permutations(range(len(I))):
        E=sum(I[a]*(J[a]-J[p[a]]) for a in range(len(I)))
        if E>2:continue
        sign=(-1)**sum(p[a]>p[b] for a in range(len(I)) for b in range(a+1,len(I)))
        u=[I[a]+J[p[a]] for a in range(len(I))]
        weight=F(prod(factorial(x) for x in n),prod(factorial(x) for x in u)) if normal else F(1)
        S=sum(x for x in u if x>=2)
        q=[1,S,S*(S+1)//2-3*u.count(2)]
        for k in range(3-E):R[k+E]+=sign*weight*q[k]
    return U,[lead*x for x in R]

def main():
    a=[normalized(n) for n in range(13)]
    b=[[c*factorial(n) for c in p] for n,p in enumerate(a)]
    count=0
    for normal,seq in [(True,a),(False,b)]:
        for r in range(1,5):
            rows=list(combinations(range(6 if r<4 else 5),r))
            for k,I in enumerate(rows):
                for J in rows[k:]:
                    U,c=top3(I,J,normal)
                    d=det(I,J,seq)
                    assert len(d)==U+1
                    assert c==[d[U-k] if U>=k else 0 for k in range(3)],(I,J,normal,c,d)
                    assert c[1]**2>=c[0]*c[2],(I,J,normal,c)
                    count+=1
    print(f'{count} normalized/unnormalized arbitrary-gap minors: top-three exact formula and high-edge log-concavity PASS')
if __name__=='__main__':main()
