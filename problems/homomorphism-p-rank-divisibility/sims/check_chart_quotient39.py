"""Finite-code diagnostic for the quotient obstruction; exact integer arithmetic."""
from itertools import product
from math import prod
from random import Random

def span(p, d, rows):
    out = {(0,) * d}
    for row in rows:
        out = {tuple((x+a*y)%p for x,y in zip(v,row))
               for v in out for a in range(p)}
    return out

def val(p, n):
    assert n > 0
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k

def support(W):
    return {i for q in W for i,x in enumerate(q) if x}

def check(p, d, rows, v):
    D = span(p,d,[*rows,(1,)*d])
    U = {q for q in product(range(p),repeat=d)
         if all(sum(x*y for x,y in zip(q,b))%p==0 for b in [*rows,(1,)*d])}
    t = val(p,len(U))
    A = [1+(p-1)*p**w for w in v]
    B = [-p**w for w in v]
    def T(W):
        return sum(prod(B[i] if x else A[i] for i,x in enumerate(q)) for q in W)
    actual = T(U)
    rhs = sum(prod(1+p**(v[i]+1) if z[i] else 1 for i in range(d)) for z in D)
    assert actual*p**d == rhs*p**t
    W = {q for q in U if all(not x or v[i]==0 for i,x in enumerate(q))}
    s = support(W)
    bound = d+t
    factor = 1
    count = 0
    stopped = False
    for w in sorted(set(v)-{0}):
        W2 = {q for q in U if all(not x or v[i]<=w for i,x in enumerate(q))}
        if W2==W: continue
        s2 = support(W2)
        ds = len(s2-s)
        assert ds>=1
        count += 1
        if not stopped:
            assert val(p,T(W))<=bound
            if w>val(p,T(W)):
                assert val(p,actual)==val(p,T(W))
                stopped=True
            else:
                assert w<=bound
                assert d+t+sum(v[i] for i in s2)<=bound*(1+ds)
        bound *= 1+ds
        factor *= 1+ds
        W,s = W2,s2
    assert W==U and count<=t
    assert val(p,actual)<=(d+t)*factor
    assert factor**p<=2**((p-1)*d+t)
    return val(p,actual)

def main():
    rng=Random(391210)
    trials=0
    best=0
    for p,max_d in [(3,6),(5,4),(7,3)]:
        for d in range(1,max_d+1):
            for k in range(d+1):
                for _ in range(20):
                    rows=[tuple(rng.randrange(p) for _ in range(d)) for _ in range(k)]
                    v=[rng.choice([0,1,2,3,7,15,31,63]) for _ in range(d)]
                    best=max(best,check(p,d,rows,v))
                    trials+=1
    print(f'PASS: {trials} code/weight cases; largest observed valuation {best}')
if __name__=='__main__': main()
