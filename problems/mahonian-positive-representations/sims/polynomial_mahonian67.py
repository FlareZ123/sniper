#!/usr/bin/env python3
"""Exact diagnostics for polynomial closure of inv, maj, MAK.
The manuscript supplies all-order analytic proofs; no finite extrapolation.
"""
from itertools import permutations
from collections import defaultdict, Counter
from fractions import Fraction as Q
from math import comb

def desc(w):return tuple(i+1 for i in range(len(w)-1) if w[i]>w[i+1])
def mak(w):return sum(1+sum(y<w[i+1] for y in w[:i])+sum(y<w[i] for y in w[i+2:]) for i in range(len(w)-1) if w[i]>w[i+1])
def inv(w):return sum(x>y for i,x in enumerate(w) for y in w[i+1:])
def rc(w):return tuple(len(w)-1-x for x in reversed(w))
def canonical(n,D):
    B=set(D);P=sorted(B,reverse=True)+[i for i in range(n) if i not in B];w=[0]*n
    for k,i in enumerate(P):w[i]=k
    return tuple(w)
def phi(w):
    D=desc(w);return len(D),inv(w),mak(w),sum(D)

def check(n):
    P=defaultdict(Counter);d0=Counter();sI=0;uu=vv=uv=ui=vi=0;ud=[0]*(n-1);id0=[0]*(n-1);N=comb(n,2);cnt=0
    for w in permutations(range(n)):
        D=desc(w);d,I,M,J=phi(w);cnt+=1;P[D][M]+=1;d0[d]+=1
        assert mak(rc(w))==n*d-M and mak(w[::-1])==N-M
        U=2*M-n*d;V=2*J-n*d;W=2*I-N
        uu+=U*U;vv+=V*V;uv+=U*V;ui+=U*W;vi+=V*W
        for k in D:ud[k-1]+=U;id0[k-1]+=W
    for D,c in P.items():
        d=len(D);a=comb(d+1,2);b=n*d-a
        assert set(c)==set(range(a,b+1)) and c[a]==c[b]==1
        w=canonical(n,D);assert desc(w)==D and mak(w)==a
    z=Q(n*(n*n+3*n-10),144)
    assert Q(uu,4*cnt)==Q(vv,4*cnt)==z
    assert uv==ui==vi==0 and ud==[0]*(n-1)
    assert all(Q(x,2*cnt)==Q(1,4) for x in id0)
    mu=Q(n-1,2);v=Q(n+1,12);m2=sum(Q(c)*(d-mu)**2 for d,c in d0.items())/cnt;m4=sum(Q(c)*(d-mu)**4 for d,c in d0.items())/cnt
    assert m2==v and m4-3*v*v==-Q(n+1,120)
    print('n',n,'words',cnt,'descent sets',len(P),'PASS')

if __name__=='__main__':
    p=(0,3,2,1,4)
    for w,z,delta in [((0,2,1,4,3),(0,3,1,4,2),(0,1,0,0)),(p,(2,0,1,4,3),(0,0,1,0)),(p,(1,2,0,4,3),(0,0,0,1))]:
        assert tuple(b-a for a,b in zip(phi(w),phi(z)))==delta
    for n in range(4,9):check(n)
    print('all exact checks PASS')
