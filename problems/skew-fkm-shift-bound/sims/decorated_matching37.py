#!/usr/bin/env python3
"""Exact symbolic matching certificates; no expansion of high-degree x words."""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from math import comb,factorial,prod
from collections import defaultdict,Counter
import random,argparse

def lam(k):return [F(1,2),F(3,5),F(13,20),F(7,10)][k-1] if k<=4 else F(3,4)
def check_table():
 for k in range(1,6):
    for l in range(1,5):
        b=comb(k+l-1,k)*F(k,k+l)**k*F(l,k+l)**l
        assert b<=(1-lam(k))*lam(l)*(1 if (k,l)==(1,1) else F(80,81))
    b=F(k**k,factorial(k))*F(10,27)**k
    assert b<=F(80,81)*(1-lam(k))*F(3,4)

def subsets(S):
 S=tuple(S)
 for r in range(len(S)+1):yield from map(frozenset,combinations(S,r))
def groups(Q,C):
 b=(0,)+tuple(sorted(C))+(Q,)
 return tuple(zip(b,b[1:]))
def multi(ns):
 n=sum(ns);a=1
 for k in ns:a*=comb(n,k);n-=k
 return a

def certify(a,A=0):
 Q=len(a);q=Q-1;H=frozenset(range(1,Q));L=128*Q*Q
 assert min(a)>=L and (A==0 or A>=L)
 s=[0]
 for n in a:s.append(s[-1]+n)
 @lru_cache(None)
 def m(C,extra):return multi(tuple(s[r]-s[l]+extra*(r-l) for l,r in groups(Q,C)))
 @lru_cache(None)
 def B(D,C):
    assert C<=D
    x,y=m(D,0),m(C,0);assert x%y==0;return x//y
 counts=Counter()
 for K in subsets(H):
    active=H-K;r=len(active)
    classes=defaultdict(dict)
    for C in subsets(active):
        D=set(C);h=A**len(C) if A else 1
        for l,u in groups(Q,C):
            inn=sorted(j for j in active if l<j<u)
            if len(inn)%2:D.add(inn[-1])
            for j in range(l+1,u):
                if j in K:h*=j-l
                elif A:h*=A+j-l
        D=frozenset(D);T=D-C
        assert T not in classes[D]
        classes[D][T]=m(C,1)*h
    for D,w in classes.items():
        base=groups(Q,D);elig=[]
        for (l,u),(u2,v) in zip(base,base[1:]):
            assert u==u2
            if not any(u<j<v for j in active):elig.append(u)
        loc={e:i for i,e in enumerate(sorted(D))}
        expect={T for T in subsets(elig) if all(abs(loc[i]-loc[j])>=2 for i,j in combinations(T,2))}
        assert set(w)==expect
        c={}
        for S in w:
            c[S]=sum((-1)**(len(T)-len(S))*wt*B(D-S,D-T) for T,wt in w.items() if S<=T)
            assert c[S]>0,(a,A,K,D,S)
        for T,wt in w.items():
            assert sum(cs*B(D-T,D-S) for S,cs in c.items() if T<=S)==wt
        counts['classes']+=1;counts['matching_coefficients']+=len(w)
    counts['decorations']+=1
 return counts

if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--maxq',type=int,default=5);ap.add_argument('--samples',type=int,default=2);args=ap.parse_args()
 check_table();rng=random.Random(37);allcounts=Counter()
 for q in range(1,args.maxq+1):
    L=128*(q+1)**2
    for it in range(args.samples):
        a=(L,)*(q+1) if it==0 else tuple(L+rng.randrange(0,L+1) for _ in range(q+1))
        for A in (0,L):
            counts=certify(a,A);allcounts.update(counts)
            print('PASS q',q,'sample',it,'A',A,dict(counts),flush=True)
 print('TOTAL',dict(allcounts),flush=True)
