#!/usr/bin/env python3
"""Exact small-instance check of the antitwin singleton-XOR reduction.
No external libraries. Every base tournament on at most five orbit types
with at most three paired types, every pair orientation and occupancy, plus
seeded larger random tests. The proof in the companion note is all-order.
"""
from itertools import combinations, product
from random import Random
import argparse

def base_matrix(q, mask):
    B = [[0] * q for _ in range(q)]
    for t, (i,j) in enumerate(combinations(range(q),2)):
        B[i][j]=(mask>>t)&1
        B[j][i]=1^B[i][j]
    return B

def check(B,b,D,S,U):
    # B incoming adjacency on quotient; plus internal indegree b_i.
    V=S+U; k=len(V); m=k+2*len(D)
    if not m%2: return False
    p=((m-1)//2)&1
    actual=0
    for bits in product(range(2),repeat=len(S)):
        labels=[(i,0) for i in D]+[(i,1) for i in D]+list(zip(S,bits))+[(i,0) for i in U]
        deg=[]
        for i,c in labels:
            d=0
            for j,e in labels:
                if (i,c)==(j,e):continue
                if i==j:
                    d ^= b[i]^c
                else:
                    d ^= B[i][j]^c^e
            deg.append(d)
        actual += int(all(x==p for x in deg))
    expect=0
    for u in (0,1):
        if any((sum(B[j][v] for v in V if v!=j)&1)!=u for j in U):continue
        if any((sum(B[i][v] for v in V)&1)!=(u^b[i]^1) for i in D):continue
        expect+=1
    assert actual==expect,(B,b,D,S,U,actual,expect)
    return True

def exhaustive(q, r):
    count=0
    for mask in range(1<<(q*(q-1)//2)):
        B=base_matrix(q,mask)
        for b in product(range(2),repeat=r):
            for occ in product(range(3),repeat=r):
                D=[i for i in range(r) if occ[i]==2]
                S=[i for i in range(r) if occ[i]==1]
                for us in product(range(2),repeat=q-r):
                    U=[r+i for i,t in enumerate(us) if t]
                    count+=check(B,b,D,S,U)
    return count

def random_cases(n):
    rng=Random(9214915); count=0
    for _ in range(n):
        q=rng.randrange(4,17); r=rng.randrange(1,min(9,q)+1)
        B=base_matrix(q,rng.getrandbits(q*(q-1)//2)); b=[rng.randrange(2) for _ in range(r)]
        occ=[rng.randrange(3) for _ in range(r)]
        D=[i for i in range(r) if occ[i]==2]; S=[i for i in range(r) if occ[i]==1]
        U=[i for i in range(r,q) if rng.randrange(2)]
        count+=check(B,b,D,S,U)
    return count

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-q',type=int,default=5);p.add_argument('--random',type=int,default=5000);a=p.parse_args()
    total=0
    for q in range(1,a.max_q+1):
        for r in range(1,min(3,q)+1):
            c=exhaustive(q,r);total+=c;print('exhaustive',q,r,c,flush=True)
    print('PASS total exhaustive',total,'random',random_cases(a.random),flush=True)
