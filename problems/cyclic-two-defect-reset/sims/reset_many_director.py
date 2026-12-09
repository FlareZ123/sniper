#!/usr/bin/env python3
"""Independent exact reverse-infection diagnostic; no external dependencies."""
from itertools import combinations
from math import gcd
from random import Random

def threshold(n, letters):
    g=n
    for p,d in letters:g=gcd(g,d)
    if g!=1:return None
    full=(1<<n)-1
    best=n*n
    for x0 in { (p+d)%n for p,d in letters }:
        infected=1<<x0
        for t in range(best-(n-1)+1):
            phase=t%n
            while True:
                before=infected
                for p,d in letters:
                    y=(phase+p)%n
                    if infected & (1<<((y+d)%n)):
                        infected |= 1<<y
                if infected==before:break
            if infected==full:
                best=min(best,n-1+t);break
    assert best<n*n,(n,letters)
    return best

def predicted(n,m):
    candidates=[d for d in range(m,n//2+1) if gcd(n,d)==1]
    if not candidates:return None
    d=min(candidates)
    return d,n-1+(n-2)*(n-d)-(m-1)

def is_extremal(n,letters,d):
    if any(e!=d for _,e in letters):return False
    H={p for p,_ in letters}
    return any(H=={(s+i)%n for i in range(len(letters))} for s in H)

def check(n,m,sets):
    d,T=predicted(n,m)
    count=sync=eq=0
    for L in sets:
        count+=1
        v=threshold(n,L)
        if v is not None:
            sync+=1
            assert v<=T and ((v==T)==is_extremal(n, L,d)),(n,m,L,v,T)
            eq+=v==T
    return count,sync,eq

if __name__=='__main__':
    tot=0
    for n in range(7,10):
        letters=[(p,d) for p in range(n) for d in range(1,n)]
        for m in range(2,min(3,n//2)+1):
            if predicted(n,m) is None:continue
            counts=check(n,m,combinations(letters,m))
            tot+=counts[0]
            print('exhaustive',n,m,predicted(n,m),counts,flush=True)
    rng=Random(20261209)
    for n in range(7,31):
        letters=[(p,d) for p in range(n) for d in range(1,n)]
        for m in range(2,n//2+1):
            pred=predicted(n,m)
            if pred is None:continue
            d,T=pred
            samples=[tuple(rng.sample(letters,m)) for _ in range(40)]
            # Equal-step samples deliberately overrepresent the only possible extremal step.
            samples += [tuple((p,d) for p in rng.sample(range(n),m)) for _ in range(40)]
            samples += [tuple(((s+i)%n,d) for i in range(m)) for s in range(n)]
            counts=check(n,m,samples)
            tot+=counts[0]
    print('PASS',tot,'automata total; exhaustive n=7..9 m<=3 plus seeded and all consecutive witnesses n=7..30')
