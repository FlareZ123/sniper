#!/usr/bin/env python3
"""Exact rational diagnostics for TimeOrdered72; stdlib only."""
from fractions import Fraction as F
from itertools import product
from math import factorial
from random import Random

rng = Random(7205081)

def parity(x):
    return x.bit_count() & 1

def matrix_data(B):
    q = len(B)
    M = [sum((1 ^ B[g][h] ^ B[h][g]) << h for h in range(q)) for g in range(q)]
    JplusB = [sum((1 ^ B[g][h]) << h for h in range(q)) for g in range(q)]
    return M,JplusB

def target_bit(B,JplusB,g,c,N):
    return c ^ parity(JplusB[g]&N) ^ 1 ^ B[g][g]

def direct_success(B,word):
    for i,(g,c) in enumerate(word):
        deg = sum(B[h][g] for h,_ in word[:i]) + sum(1-B[g][h] for h,_ in word[i+1:])
        if deg%2 != c: return False
    return True

def endpoint(word):
    N=0
    for g,_ in word: N ^= 1<<g
    return N

def direct(B,blocks,n):
    # blocks give (interval mass, [(group, target, conditional probability)])
    assert len(blocks)==2
    (a,U),(b,V)=blocks
    ans=F(0); tests=0
    for k in range(n+1):
        mult=F(factorial(n),factorial(k)*factorial(n-k))*a**k*b**(n-k)
        for left in product(U,repeat=k):
            wl=F(1)
            for _,_,p in left: wl*=p
            for right in product(V,repeat=n-k):
                tests+=1
                wr=F(1)
                for _,_,p in right: wr*=p
                word=[(g,c) for g,c,_ in left+right]
                if direct_success(B,word): ans+=mult*wl*wr
    return ans,tests

def transfer(B,blocks,n):
    q=len(B); d=1<<q; M,JplusB=matrix_data(B)
    result=F(0)
    for N in range(d):
        coeff=[[F(0)]*d for _ in range(n+1)]; coeff[0][0]=F(1)
        for width,types in blocks:
            out=[[F(0)]*d for _ in range(n+1)]
            for k,initial in enumerate(coeff):
                row=initial[:]
                for j in range(n-k+1):
                    factor=width**j/factorial(j)
                    for u,val in enumerate(row): out[k+j][u]+=factor*val
                    if j<n-k:
                        nxt=[F(0)]*d
                        for u,val in enumerate(row):
                            if not val: continue
                            for g,c,p in types:
                                if parity(M[g]&u)==target_bit(B,JplusB,g,c,N):
                                    nxt[u^(1<<g)]+=p*val
                        row=nxt
            coeff=out
        result+=coeff[n][N]*factorial(n)
    return result

def random_types(q):
    weights=[rng.randrange(4) for _ in range(2*q)]
    if not sum(weights): weights[0]=1
    tot=sum(weights)
    return [(g,c,F(weights[2*g+c],tot)) for g in range(q) for c in range(2) if weights[2*g+c]]

cases=words=0
for q in range(1,4):
    for _ in range(18):
        B=[[rng.randrange(2) for _ in range(q)] for _ in range(q)]
        a=F(rng.randrange(1,6),6)
        blocks=[(a,random_types(q)),(1-a,random_types(q))]
        for n in range(1,6):
            d,t=direct(B,blocks,n)
            assert d==transfer(B,blocks,n),(q,B,blocks,n,d,transfer(B,blocks,n))
            cases+=1;words+=t

# An exact marked endpoint obstruction: n alternating time intervals, each
# direction fixed, each interval's mark is its own unit vector.  Requiring all
# marks odd admits precisely the all-one count word, hence only total n.
obstructions=0
for n in range(1,12):
    for occ in product(range(3),repeat=n):
        if any(k%2==0 for k in occ): continue
        state=0;ok=True
        for i,k in enumerate(occ):
            for _ in range(k):
                if state!=(i%2):ok=False
                state^=1
        assert ok==(occ==(1,)*n)
        obstructions+=1
print(f"PASS transfer_cases={cases} literal_words={words} endpoint_obstructions={obstructions}")
