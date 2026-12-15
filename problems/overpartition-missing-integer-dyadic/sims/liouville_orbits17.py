#!/usr/bin/env python3
"""Independent exact enumeration for the maximal residue-orbit identity."""
from collections import Counter, deque
from math import isqrt
import argparse

def signclass(x, m):
    x %= m
    return min(x, (-x) % m)

def sig(a, d, j, k):
    return (signclass(a*d*d, 1 << k), signclass(d, 1 << min(j,k)))

def pairs(n):
    N = 1 << n
    for u in range(1, isqrt(N-1)+1, 2):
        L = N-u*u
        for a in range(1, isqrt(L)+1, 2):
            if L % a == 0:
                b = L//a
                yield u,a,b
                if a != b:
                    yield u,b,a

def h_counts(n,j,k,triples):
    M = 1 << (j+k)
    H = Counter()
    for u,a,b in triples:
        r = (u*pow(a,-1,M)) % M
        if r % 4 == 3:
            r = (-r) % M
        q = r-1
        if q % (1 << j) == 0 and (q >> j) % 2:
            H[sig(a,q >> j,j,k)] += 1
    return H

def g_counts(n,j,k):
    e = n-2*j
    G = Counter()
    for v,a,z in pairs(e):
        if v < (1 << (j-1))*z:
            G[sig(a,v*pow(a,-1,1 << k),j,k)] += 4
    if e == 0:
        for a in range(1,1 << (j+1),2):
            G[sig(a,-pow(a,-1,1 << k),j,k)] += 1
    return G

def root_counts(n,j):
    e=n-2*j
    N=1 << e
    r=1 << min(j,e)
    C=Counter()
    for z in range(1,N//2,2):
        for v in range(1,isqrt(N-1)+1,2):
            if v < (1 << (j-1))*z and (N-v*v)%z == 0:
                C[(z,signclass(z*pow(v,-1,r),r))] += 4
        w=isqrt(z)
        if w*w == z:
            C[(z,signclass(w,r))] += 4
    return C

def check_orbits(j,k):
    M=1 << k
    states={(signclass(a,M),d) for a in range(1,M,2) for d in range(1,M,2)}
    seen_signatures=set();count=0
    while states:
        x=next(iter(states)); key=sig(*x,j,k)
        assert key not in seen_signatures, (j,k,key,'disconnected')
        seen_signatures.add(key)
        Q=deque([x]);states.remove(x)
        while Q:
            a,d=Q.popleft();count+=1
            r=(1+(1 << j)*d)%M
            for y in [(a,(-d)%M),(signclass(a*r*r,M),(-d*pow(r,-1,M))%M)]:
                assert sig(*y,j,k)==key,(j,k,x,y)
                if y in states:
                    states.remove(y);Q.append(y)
    return count,len(seen_signatures)

def main():
    p=argparse.ArgumentParser();p.add_argument('--max-n',type=int,default=18);p.add_argument('--max-k',type=int,default=8);args=p.parse_args()
    tests=roots=states=orbits=0
    for n in range(3,args.max_n+1):
        triples=list(pairs(n))
        for j in range(2,n//2+1):
            e=n-2*j
            for k in sorted({1, min(2,n-j), min(3,n-j), j, n-j, max(1,e)}):
                H=h_counts(n,j,k,triples);G=g_counts(n,j,k)
                assert H==G,(n,j,k,H-G,G-H);tests+=1
            if e>=2 and e<=13:
                assert h_counts(n,j,e,triples)==root_counts(n,j),(n,j,'root formula');roots+=1
    for j in range(2,7):
        for k in range(1,args.max_k+1):
            a,b=check_orbits(j,k);states+=a;orbits+=b
    print(f'PASS residue identities={tests}, root formulas={roots}, orbit states={states}, exact connected orbits={orbits}')
if __name__=='__main__':main()
