#!/usr/bin/env python3
"""Independent exact checks of common-double subset sums. Python 3, stdlib only."""
from random import Random

def rank_kernel(cols):
    piv, ker = {}, []
    for i, c in enumerate(cols):
        x, w = c, 1 << i
        while x:
            h = x.bit_length() - 1
            if h not in piv:
                piv[h] = (x, w)
                break
            a, b = piv[h]
            x, w = x ^ a, w ^ b
        if not x:
            ker.append(w)
    return len(piv), ker

def prediction(S):
    buckets = {}
    for s in S:
        v = (s >> 2) * 2 + (s & 1)
        buckets[v] = buckets.get(v, 0) + 1
    P = [v for v, c in buckets.items() if c == 2]
    U = [v for v, c in buckets.items() if c == 1]
    p, u = len(P), len(U)
    rank, K = rank_kernel(U)
    if rank_kernel(U + P)[0] != rank + p:
        return None
    if any((x & y).bit_count() % 2 for x in K for y in K):
        return None
    k = len(K)
    return (1 << (p + u - k + 1)) - (1 << (u - 2*k))

def group(d):
    N = 4 << d
    def add(a,b):
        return ((a ^ b) & ~3) | ((a+b)&3)
    T = [tuple(add(a,b) for b in range(N)) for a in range(N)]
    def shift(A,a):
        B=0
        while A:
            x=A & -A; A-=x
            B |= 1 << T[a][x.bit_length()-1]
        return B
    def check(A,S):
        pred = prediction(S)
        ap = all(shift(A,a)!=A for a in range(1,N) if A>>a&1)
        assert ap == (pred is not None), (d,S,A,ap,pred)
        if ap:
            n=len(S)
            assert A.bit_count()==pred, (d,S,A,pred)
            if n:
                bound=(1 << (n//2+1))-1 if n%2==0 else (1 << ((n+1)//2+1))-2
                assert pred>=bound and 4*pred>=n*(n+2)+4
        return ap
    return N,shift,check

def main():
    total, valid = 0,0
    for d in range(4):
        N,shift,check=group(d)
        pool=list(range(1,N,2))
        states=[1]*(1<<len(pool))
        for mask in range(1,1<<len(pool)):
            bit=mask&-mask; a=pool[bit.bit_length()-1]
            old=states[mask^bit]; states[mask]=old|shift(old,a)
        minima={}
        for mask,A in enumerate(states):
            S=[a for i,a in enumerate(pool) if mask>>i&1]
            if check(A,S):
                valid+=1; minima[len(S)]=min(minima.get(len(S),N),A.bit_count())
            total+=1
        print('d',d,'exhaustive',len(states),'minima',sorted(minima.items()),flush=True)
    rng=Random(601216)
    for d in range(4,8):
        N,shift,check=group(d); pool=list(range(1,N,2))
        for _ in range(1000):
            S=rng.sample(pool,rng.randrange(0,min(25,len(pool))+1))
            A=1
            for a in S: A |= shift(A,a)
            valid+=check(A,S); total+=1
    print('PASS',total,'cases,',valid,'aperiodic; 4000 random larger cases')
if __name__=='__main__': main()
