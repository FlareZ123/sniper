#!/usr/bin/env python3
"""Exact finite checks for the first two exceptional-residue classifications.
No computational premise for the unbounded realization lemma.
"""
from fractions import Fraction as F
from math import isqrt, comb

def B(m,n):
    q,r=divmod(n,m)
    return m*q*q+(2*q+1)*r

def c(j,s):
    return F(3*(s-1),(s+1)*(2*s+1)) if j==1 else F(3,2*s+3)

def E(j,s,n):
    return c(j,s)*comb(n,2)

def integral(x):
    return x.denominator==1

def target(j,s,n):
    return n+2*E(j,s,n)

A={1:[],2:[],3:[],4:[5,6,10,11,15,16],
   5:[11,12,22,23,33,34,44,45],
   6:[14,78,91,92,105,169,182,183,196,260,273,274,287,351,364,365,378,442,455,456]}
for s,expected in A.items():
    u=s*(1-c(1,s))/(1-s*c(1,s))
    found=[n for n in range(2,int(u)+1) if integral(E(1,s,n))]
    assert found==expected,(s,u,found)
    if s>=5:
        for n in found:
            assert B(s,n)<=target(1,s,n)<=B(4,n),(s,n)

def check_witness(j,s,n,x):
    assert len(x)==s and min(x)>=0 and sum(x)==n
    assert sum(a*a for a in x)==target(j,s,n),(j,s,n,x)

for n,x in zip(A[4],[(0,1,2,2),(0,2,2,2),(1,3,3,3),
                      (2,2,3,4),(3,4,4,4),(4,4,4,4)]):
    check_witness(1,4,n,x)
for n,x in [(7,(3,4)),(8,(4,4))]:
    check_witness(2,2,n,x)
for s,cut,rows in [
    (5,40,[(13,(0,1,4,4,4)),(14,(1,1,2,5,5)),(26,(1,3,6,7,9)),
            (27,(0,5,6,8,8)),(39,(0,9,10,10,10))]),
    (6,16,[(5,(0,0,0,1,2,2)),(6,(0,0,0,2,2,2)),(10,(0,0,1,3,3,3)),
            (11,(0,0,2,2,3,4)),(15,(0,0,3,4,4,4))]),
    (7,12,[]),(8,10,[])]:
    assert [n for n in range(3,cut) if integral(E(2,s,n))]==[n for n,x in rows]
    for n,x in rows:
        check_witness(2,s,n,x)

def norm_ok(n):
    p=2
    while p*p<=n:
        v=0
        while n%p==0:
            n//=p
            v+=1
        if p%3==2 and v%2:
            return False
        p+=1
    return n%3!=2

def three_ok(n):
    while n%4==0 and n:
        n//=4
    return n%8!=7

def predicted(j,s,n):
    if n<j+1:
        return False
    if j==1:
        return n in A[s] if s<=6 else integral(E(j,s,n))
    if s==1: return False
    if s==2: return n in (7,8)
    if s==3: return norm_ok(n)
    if s==4: return integral(E(j,s,n)) and three_ok(n*(n+32)//11)
    return integral(E(j,s,n))

def parts(n,s,lo=0):
    if s==1:
        if n>=lo: yield (n,)
        return
    for a in range(lo,n//s+1):
        for tail in parts(n-a,s-1,a):
            yield (a,)+tail

tests=0
for s in range(1,11):
    for n in range(2,41):
        qs={sum(a*a for a in x) for x in parts(n,s)}
        for j in (1,2):
            if n<j+1: continue
            assert (target(j,s,n) in qs)==predicted(j,s,n),(s,n,j)
            tests+=1
        if s>=5:
            assert all(q in qs for q in range(B(s,n),B(4,n)+1,2)),(s,n)
print("PASS: finite threshold tables; %d exhaustive threshold cases; bounded-length interval checks for s=5..10, n=2..40" % tests)
