#!/usr/bin/env python3
"""Exact finite regression for the sharp sparse c=5 analytic family."""
from collections import Counter

def quotient(L,h,r):
    e=L**(h+1)
    return {0:1,L:1,e:-1,e+L:-1,2*e:1,2*e+L:1,e-L+r:1,e+r:1,e+L+r:1}

def binary_mask(U,L):
    P=Counter()
    for j,c in U.items():
        for i in range(L):
            P[j+i]+=c
    assert P[0]==1 and all(c in (0,1) for c in P.values())
    assert sum(P.values())==5*L
    assert sum(c<0 for c in U.values())==2
    return P

def compare(L,h,r,lim=50000):
    e=L**(h+1); N=e-L+r
    U=quotient(L,h,r)
    B=[1]+[0]*lim
    states=[[1]+[0]*lim for _ in range(1<<h)]
    for n in range(1,lim+1):
        B[n]=sum(v*B[(n-j)//L] for j,v in U.items() if n>=j and (n-j)%L==0)
        for S in range(1<<h):
            A=(0,3*L) if S&1 else (0,L)
            T=(N,N+2*L,N+4*L) if S&1 else (N,N+L,N+2*L)
            sh=S>>1
            states[S][n]=sum(states[sh|(1<<(h-1))][(n-j)//L] for j in A if n>=j and (n-j)%L==0)+sum(states[sh][(n-j)//L] for j in T if n>=j and (n-j)%L==0)
        assert B[n]==states[0][n] and B[n]>=0

def main():
    cases=0
    for L in range(6,31):
        for h in range(1,5):
            for r in range(1,L):
                binary_mask(quotient(L,h,r),L); cases+=1
    print("PASS binary identities:",cases)
    for L in (6,7,9):
        for h in (1,2,3):
            compare(L,h,L-1)
    print("PASS 450000 coefficient comparisons, direct signed vs nonnegative state recurrence")

if __name__=="__main__":
    main()
