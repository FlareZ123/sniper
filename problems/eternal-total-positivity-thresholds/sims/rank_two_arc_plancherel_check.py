#!/usr/bin/env python3
"""Finite exact checks for the Plancherel edge decomposition; not a sign proof."""
from fractions import Fraction as F
from math import factorial, prod, comb
from functools import lru_cache

@lru_cache(None)
def parts(n, bound=None):
    if n==0: return ((),)
    if bound is None: bound=n
    return tuple((j,)+p for j in range(min(n,bound),0,-1) for p in parts(n-j,j))

def boxes(lam):
    for i, row in enumerate(lam, 1):
        for j in range(1,row+1):
            yield j-i, row-j+1+sum(s>=j for s in lam[i:])

def hook(lam): return prod(h for c,h in boxes(lam))
def content(lam): return sum(c for c,h in boxes(lam))
def schur(lam,r): return F(prod(r+c for c,h in boxes(lam)),hook(lam))
def vand(S): return prod(S[j]-S[i] for i in range(len(S)) for j in range(i+1,len(S)))
def shifted(p,q,lam,mu):
    return sorted([p-i+1+(lam[i-1] if i<=len(lam) else 0) for i in range(1,p+2)]+[-q+i-1-(mu[i-1] if i<=len(mu) else 0) for i in range(1,q+1)])
def factorial_weight(S): return F(vand(S)**2,prod(factorial(abs(v)) for v in S))

def main():
    cnt=0
    for n in range(17):
        ps=parts(n)
        assert sum(F(factorial(n),hook(l)**2) for l in ps)==1
        assert sum(F(factorial(n)*content(l)**2,hook(l)**2) for l in ps)==comb(n,2)
        for r in range(1,8):
            assert sum(schur(l,r)*F(factorial(n),hook(l)) for l in ps if len(l)<=r)==r**n
            cnt+=1
    decomp=translation=0
    for r in range(2,19):
      for p in range(r):
        q=r-1-p; T=tuple(range(-q,p+1)); v=vand(T)
        for n in range(6):
          for k in range(6-n):
            for l in parts(n):
              if len(l)>p+1: continue
              for u in parts(k):
                if len(u)>q: continue
                S=shifted(p,q,l,u)
                assert sum(S)==sum(T)+n-k
                assert sum(abs(i) for i in S)==sum(abs(i) for i in T)+n+k
                assert F(vand(shifted(p,q,l,())),v)==schur(l,r)
                assert F(vand(shifted(p,q,(),u)),v)==schur(u,r)
                assert F(vand(S),v)<=schur(l,r)*schur(u,r)
                expected=prod((p+1+c) for c,h in boxes(l))*prod((q+1+c) for c,h in boxes(u))
                assert F(prod(factorial(abs(i)) for i in S),prod(factorial(abs(i)) for i in T))==expected
                decomp+=1
                if r%2==0 and p==r//2 and len(l)<=p-1 and len(u)<=q-1:
                    S2=shifted(p-1,q+1,l,u)
                    assert S2==[i-1 for i in S]
                    m=r//2
                    ratio=prod(F(m+c+1,m+c) for c,h in boxes(l))*prod(F(m+c,m+c+1) for c,h in boxes(u))
                    assert factorial_weight(S2)/factorial_weight(S)==ratio
                    translation+=1
    print('PASS',cnt,'Schur sums;',decomp,'decompositions;',translation,'translation ratios; Plancherel content variance n=0..16')
if __name__=='__main__': main()
