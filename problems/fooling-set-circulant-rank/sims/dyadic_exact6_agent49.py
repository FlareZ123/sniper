#!/usr/bin/env python3
"""Complete b=6 CRT-rank certificate, exact integer support and linear tests.
Proof: ../im-results/dyadic-exact6-agent49.md.
Usage: python3 dyadic_exact6_agent49.py PATH_TO_COMPILED_COVER_ENGINE
"""
from collections import Counter
from functools import reduce
from math import gcd,lcm
import sys
import dyadic_residual62 as residual
from dyadic_cover_next49 import search,expand,target,profiles,classify,sign_unique,rigidity,missing_middle

class IntLinear:
    def __init__(self,n):self.n=n;self.rows={};self.bad=False
    def add(self,r,b=0):
        if self.bad:return
        r=list(r)+[b]
        d=lcm(*(x.denominator for x in r));r=[int(x*d) for x in r]
        for i,t in sorted(self.rows.items()):
            v=r[i]
            if not v:continue
            u=t[i];g=gcd(u,v);u//=g;v//=g
            r=[u*x-v*y for x,y in zip(r,t)]
            g=reduce(gcd,r)
            if g>1:r=[x//g for x in r]
        for i in range(self.n):
            if r[i]:
                g=reduce(gcd,r)
                if r[i]<0:g=-g
                self.rows[i]=[x//g for x in r]
                return
        if r[-1]:self.bad=True

# Same rational linear equations, integer row operations only.
residual.Linear=IntLinear
check=residual.check

def half_shift(S,b,p,a):
    Z={(i,j) for i,j,k in S if k}
    if len(Z)!=3:return False
    c=max(i for i,j in Z)
    if not 2<=c<b or (c,0) not in Z:return False
    low=Z-{(c,0)}
    A=[i for i,j in low if j==0];B=[i for i,j in low if j==1]
    if len(A)!=1 or len(B)!=1:return False
    l,m=A[0],B[0]
    if m>1 or l==m:return False
    if not any((i,0,0) in S and (i,1,0) not in S for i in range(c+1,b+1)):return False
    k=max(0,l-1)
    for j in range(2,a+1):
        I={i for i in range(c+1) if (i,j,0) in S}
        if c in I:continue
        if not I.intersection(range(k+1)) or any(i not in I for i in range(k+1,c)):
            return True
    return False

def parity_correlation(S,b,p,a):
    Z={(i,j) for i,j,k in S if k}
    if len(Z)!=4:return False
    c=max(i for i,j in Z)
    if not 3<=c<b or (c,0) not in Z:return False
    low=Z-{(c,0)}
    A=[i for i,j in low if j==0 and i<=1]
    B=[i for i,j in low if j==1]
    U=[i for i,j in low if j==0 and 2<=i<c]
    if len(A)!=1 or len(B)!=1 or len(U)!=1:return False
    if B[0]>1 or A[0]==B[0]:return False
    s=U[0]
    if not any((i,0,0) in S and (i,1,0) not in S for i in range(c+1,b+1)):return False
    return any((c,j,0) not in S and (s,j,0) not in S and ((0,j,0) in S)!=((1,j,0) in S) for j in range(2,a+1))

def twist(S):return frozenset((1-i if i<2 else i,j,k) for i,j,k in S)
def canon(S):return min(tuple(sorted(S)),tuple(sorted(twist(S))))

def older(S,b,p,a,q):
    if classify(b,p,a,q,S):return 'A49'
    if sign_unique(S,b,p,a,q):return 'sign_unique'
    if rigidity(S,b,p,a,q):return 'rigidity'
    if check(S,b,p,a,q):return 'linear'
    return 'surviving'

def exclude(S,b,p,a,q):
    for U in (S,twist(S)):
        if classify(b,p,a,q,U):return 'A49'
        if missing_middle(U,b):return 'missing_middle'
        if half_shift(U,b,p,a):return 'half_shift'
    for U in (S,twist(S)):
        if sign_unique(U,b,p,a,q):return 'sign_unique'
        if rigidity(U,b,p,a,q):return 'rigidity'
    for U in (S,twist(S)):
        if check(U,b,p,a,q):return 'linear'
    if parity_correlation(S,b,p,a):return 'parity_correlation'
    return 'surviving'

def main():
    exe=sys.argv[1];b=6;tot=Counter()
    for p,a,q in profiles(b):
        T=target((64,p**a,q));T,n,mins=search(b,p,a,q,T,exe)
        ALL=expand(b,p,a,q,T,mins);ct=Counter()
        if (p,a)==(3,4) and q in (83,89,97,101,103):
            counts=Counter(canon(S) for S in ALL)
            for s,m in counts.items():
                k=exclude(frozenset(s),b,p,a,q);ct[k]+=m
                assert k!='surviving',(p,a,q,s)
        else:
            for S in ALL:
                k=older(S,b,p,a,q);ct[k]+=1
                assert k!='surviving',(p,a,q,sorted(S))
        assert sum(ct.values())==len(ALL)
        tot.update(profiles=1,nodes=n,minima=len(mins),masks=len(ALL));tot.update(ct)
        print('PROFILE',p,a,q,T,n,len(mins),len(ALL),dict(ct),flush=True)
    print('TOTAL',dict(tot),flush=True)
    assert tot==Counter(profiles=176,nodes=8565381,minima=7481,masks=307097,
                        A49=145112,sign_unique=33,linear=21712,
                        half_shift=135392,parity_correlation=4848),tot
    print('EXACT EXPONENT SIX PASS: CRT formula for all p^a q',flush=True)
if __name__=='__main__':main()
