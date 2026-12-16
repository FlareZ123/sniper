#!/usr/bin/env python3
"""Verify every small-prime exceptional semidirect case from witness stdout."""
import sys
from math import gcd,isqrt

def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def satbound(p):
    return min(a+3*((p+a-1)//a)-2 for a in range(1,p+1))
def order(a,p):
    y=a;r=1
    while y!=1:
        y=y*a%p;r+=1
    return r

def expected_cases():
    minimal=[6,8,9,10,14,15,21,25,35,49]+[x for x in range(11,97) if prime(x)]
    return {(p,d,r,k) for p in range(5,97) if prime(p)
            for d in minimal for r in range(3,gcd(d,p-1)+1)
            if d%r==0 and (p-1)%r==0
            for k in range(p//3+1 if p>=13 else 3,min(p,satbound(p)-1)+1)}

def check(p,d,r,k,A,B,C):
    a=next(x for x in range(2,p) if order(x,p)==r)
    powers=[pow(a,i,p) for i in range(d)]
    n=p*d
    def mul(x,y):
        i,u=divmod(x,p);j,v=divmod(y,p)
        return ((i+j)%d)*p+(u+powers[i]*v)%p
    assert len(set(A))==len(A)==k and len(B)<len(C)
    assert all(0<=x<n for seq in (A,B,C) for x in seq)
    for X in (B,C):
        S={mul(a,b) for a in A for b in X}
        assert len(S)==k*len(X)
        assert all(any(mul(a,g) in S for a in A) for g in range(n))

cases=expected_cases();seen=set()
for line in sys.stdin:
    p,d,r,k,A,B,C=line.split();p,d,r,k=map(int,(p,d,r,k))
    case=(p,d,r,k);assert case in cases and case not in seen;seen.add(case)
    check(*case,*[[int(x) for x in seq.split(',')] for seq in (A,B,C)])
assert seen==cases and len(seen)==637
# Special cyclic quotient of order 6, kernel C3 with inversion action:
check(3,6,2,3,[0,1,3],[0,8,13],[0,4,6,10,12,16])
# Arithmetic tail for cyclic kernel m>=97: test one period; adding six
# increments the LHS by one and the RHS by two.
assert all((m+5)//6+16 <= m//3+1 for m in range(97,103))
print('PASS: 637 finite semidirect witnesses, one exceptional k=3 witness, arithmetic tail')
