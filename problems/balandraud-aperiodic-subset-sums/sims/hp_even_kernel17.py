#!/usr/bin/env python3
"""Exact scalar closure of the odd-subgroup virtual-bin extraction.
S symmetric, lex-min BGGH counterexample in a subgroup/quotient-closed class.
Finite range is a superset of F(m-1)<M, 2F(m)>M.
"""
from math import isqrt
from collections import Counter
F=lambda a: 1+(a+1)**2//4
def Q(c,b):
    t,r=divmod(c,b)
    return (b-r)*F(t)+r*F(t+1)-b+1

def oddfactor(N):return N&(N-1)!=0

def credit(M,m,N,a):
    q=M//N;c=m-a-2
    assert c>=0
    z=Q(c,N)
    return z>=q or N*z+(q-z)*F(a)>=F(m)

stats=Counter()
for M in range(6,10000,2):
    ds=[d for d in range(3,isqrt(M)+1) if M%d==0]
    ds=sorted(set(ds+[M//d for d in ds]+[M//2]))
    ds=[N for N in ds if N<M and oddfactor(N)]
    for m in range(2,isqrt(4*M-5)+1,2):
        if 2*F(m)<=M:continue
        for N in ds:
            q=M//N
            for a in range(0,min(m-2,N-1)+1,2):
                if F(a)>=N or q*F(a)>=F(m):continue
                stats['small rows']+=1
                assert credit(M,m,N,a),(M,m,N,a,Q(m-a-2,N),F(m),q)
assert stats['small rows']==15492202
exceptions=[]
for N in range(3,21):
    if not oddfactor(N):continue
    for a in range(0,N,2):
        if F(a)>=N:continue
        slope=2*(N-a-3); D=slope*140+a*a+4*a-2*N*a
        assert slope>=0
        if D<0:exceptions.append((N,a,slope,D))
assert exceptions==[(5,2,0,-8)]
assert [5*Q(m-4,5)-F(m) for m in range(4,14,2)]==[-2,2,4,4,2]
print(stats,'zero finite exceptions; tail exception',exceptions,'paid by origin credit')
