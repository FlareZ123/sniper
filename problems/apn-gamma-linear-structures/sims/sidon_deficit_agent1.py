#!/usr/bin/env python3
"""Exact finite diagnostics; no finite enumeration is used in the proof."""
from itertools import combinations
from functools import reduce
from operator import xor
from random import Random

def xs(seq): return reduce(xor,seq,0)
def check(S, dim, n=None):
    S=tuple(S); m=len(S); sigma=xs(S)
    pairs={a^b:(a,b) for a,b in combinations(S,2)}
    assert len(pairs)==m*(m-1)//2
    D=set(pairs); periods=[]
    for h in range(1,1<<dim):
        R={d for d in D if d^h not in D}
        w=2*len(R)
        if not w: periods.append(h)
        M={s:[] for s in S}
        for e in R:
            a,b=pairs[e]; M[a].append(b); M[b].append(a)
        assert sum(map(len,M.values()))==w
        if h not in D:
            for s,U in M.items():
                k,rem=divmod(m-1-len(U),3)
                assert not rem and xs(U)==sigma^s^((s^h) if k%2 else 0)
        else:
            a,b=pairs[h]
            assert M[a]==[b] and M[b]==[a]
            for s,U in M.items():
                if s in (a,b): continue
                k,rem=divmod(m-3-len(U),3)
                assert not rem and xs(U)==sigma^s^h^((s^h) if k%2 else 0)
        if n is not None and n>=3:
            N=1<<n
            if n%2:
                assert w >= (5*N-8 if h in D else 4*N)
            elif h in D:
                assert w >= (4*N-6 if sigma==0 else 4*N-12)
            else:
                assert w >= (8*N-8 if sigma==h else 6*N if sigma==0 else 3*N+6)
    assert periods==([sigma] if m==4 else [])
    return (1<<dim)-1

def mul(a,b,n,poly):
    z=0
    while b:
        if b&1: z^=a
        a<<=1
        if a>>n: a^=poly
        b>>=1
    return z

def graph(n,poly):
    return [x | (mul(mul(x,x,n,poly),x,n,poly)<<n) for x in range(1<<n)]

def main():
    rng=Random(1701); sets=directions=0
    for d in range(2,7):
        for _ in range(32):
            seq=list(range(1<<d)); rng.shuffle(seq)
            S=[]; D=set()
            target=rng.randrange(2, min(12,1<<d)+1)
            for x in seq:
                ds={s^x for s in S}
                if D.isdisjoint(ds):
                    S.append(x); D.update(ds)
                if len(S)==target: break
            directions+=check(S,d); sets+=1
    # Gold F(x)=x^3 over irreducible binary polynomials.
    for n,p in [(1,3),(2,7),(3,11),(4,19),(5,37),(6,67)]:
        directions+=check(graph(n,p),2*n,n); sets+=1
    print(f"PASS {sets} Sidon sets / APN graphs, {directions} directions")
if __name__=="__main__": main()
