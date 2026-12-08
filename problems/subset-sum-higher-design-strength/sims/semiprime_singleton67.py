#!/usr/bin/env python3
"""Independent exact diagnostics for A67 singleton lemmas; not a finite cutoff proof."""
def prime(n):
    return n>=2 and all(n%d for d in range(2,int(n**0.5)+1))
def triangle(d,r,c):
    return [sum((c-i*y)%d <= r-i for i in range(1,r+1)) for y in range(d)]
P=[p for p in range(5,70) if prime(p)]
columns=0
for R in P:
    for S in P:
        if R==S: continue
        for k in range(2,(R*S-3)//2+1):
            Ts=[sum(k-i+1 for i in range(c,k+1,S) if i%R)%R for c in range(1,S)]
            assert len(set(Ts))>1,(R,S,k,Ts)
            columns+=1
triangles=0
for d in P:
    for r in range(1,d-2):
        t=d-2-r
        for c in range(d):
            v=triangle(d,r,c);w=triangle(d,t,d-1-c)
            assert len({t*a+r*b for a,b in zip(v,w)})>1,(d,r,c)
            triangles+=1
    assert len(set(triangle(d,d-1,(d-1)//2)))==1
    for c in range(d):
        if c!=(d-1)//2: assert len(set(triangle(d,d-1,c)))>1
print('column profiles',columns,'resonant triangle profiles',triangles,'special primes',len(P),'PASS')
