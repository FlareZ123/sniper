#!/usr/bin/env python3
"""Exact bridge and infinite-tail base for r=2.
The manuscript proves monotonicity on [8192,infty) and a tail from 32768.
Finite smooth-window certificate covers L<=8191.
"""
from math import isqrt, factorial
BASE=32768
CNUM,CDEN=177,392

def first_primes(count):
    bound=count*2
    while True:
        prime=bytearray(b'\x01')*(bound+1)
        prime[:2]=b'\x00\x00'
        for p in range(2,isqrt(bound)+1):
            if prime[p]: prime[p*p::p]=b'\x00'*((bound-p*p)//p+1)
        ps=[p for p in range(2,bound+1) if prime[p]]
        if len(ps)>=count: return ps[:count]
        bound*=2
ps=first_primes(BASE+2)
Q=[1]*(BASE+1)
pset=set(ps)
for n in range(1,BASE+1):Q[n]=Q[n-1]*(n if n in pset else 1)
# Maintain P_{a+2} a! exactly as a increases.
P=6; f=1; prev=0
blocks=0; a=8192
while a<=BASE:
    for k in range(prev+1,a+1): P*=ps[k+1]; f*=k
    prev=a
    num=P*f*CDEN**a; den=(CNUM*a*a)**a
    if a==BASE:
        assert num>den*3**a, 'tail base'
        break
    b=min(BASE-1,a+max(1,a//16))
    while num<=Q[b]*den:
        assert b>a, f'bridge fails at {a}'
        b=a+(b-a)//2
    blocks+=1
    a=b+1
assert 15*69*121*CDEN>100*900*3*CNUM
print(f'PASS: {blocks} exact monotone bridge blocks; tail base {BASE}')
