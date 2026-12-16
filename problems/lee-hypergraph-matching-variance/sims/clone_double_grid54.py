#!/usr/bin/env python3
"""Exact conservative grid generator for rank-five singleton/double clone certificate.
Default theorem: N=768, individual activity ceiling L=1001/1000.
Stdlib only; pipe stdout into clone_double_cert54.cpp executable.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import isqrt
import sys
N=int(sys.argv[1]) if len(sys.argv)>1 else 768
L=F(sys.argv[2]) if len(sys.argv)>2 else F(1001,1000)
Q=10**9
assert N>=2 and L>0

def arcs(t): return [(t,s,p,q) for s in (1,2) for p in range(t) for q in range(s)]
A=arcs(1)+arcs(2); n=len(A); ID={a:i for i,a in enumerate(A)}
def rev(a):
    t,s,p,q=a
    return (s,t,q,p)
def feasible(t,prof):
    if t==1:
        return sum(s-q for _,s,p,q in prof)<=5
    p=sum(p for _,s,p,q in prof)
    if p>1:
        return False
    load=2*(1-p)+sum(2 if s==1 else 2 if p1 and q else 3 if q else 4
                     for _,s,p1,q in prof)
    return load<=10
rows=[set() for _ in A]
for t in (1,2):
    for d in range(1,6):
        for prof in combinations_with_replacement(arcs(t),d):
            if not feasible(t,prof):
                continue
            for p in set(prof):
                ch=list(prof);ch.remove(p)
                rows[ID[p]].add(tuple(sorted(ID[rev(c)] for c in ch)))
assert sum(map(len,rows))==166
r=F(N-1,N)
J=[]
for a in A:
    j=0;z=F(1);cap=1/(1+L*a[0])
    # Each bin has lower occupancy 1-r**j <= cap occupancy, including endpoint.
    while z>=cap:
        j+=1;z*=r
    J.append(j)
M=max(J)*4
pw=[F(1)]
for j in range(M+2):
    pw.append(pw[-1]*r)
def ceilf(x):return -(-x.numerator//x.denominator)
def sqrt_upper(x):
    v=ceilf(x*Q*Q);q=isqrt(v)
    return q+(q*q<v)
print(n,Q)
for i,a in enumerate(A):
    print(J[i],len(rows[i]))
    for row in sorted(rows[i]):
        print(len(row),*row)
    for j in range(J[i]):
        lo=1-pw[j];hi=min(1-pw[j+1],L*a[0]/(1+L*a[0]))
        q=sqrt_upper(hi)
        assert F(q*q,Q*Q)>=hi>=lo
        if j==0:
            cap=M
        else:
            # Necessary R_lo <= L*t*r^sum(child bin indices).
            loR=lo/(1-lo);l=0;h=M
            assert loR<=L*a[0]
            while l<h:
                mid=(l+h+1)//2
                if loR<=L*a[0]*pw[mid]:
                    l=mid
                else:
                    h=mid-1
            cap=l
            assert loR<=L*a[0]*pw[cap] and (cap==M or loR>L*a[0]*pw[cap+1])
        print(q,cap)
print('N',N,'L',L,'J',J,'rows',sum(map(len,rows)),file=sys.stderr)
