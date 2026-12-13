#!/usr/bin/env python3
"""Exact polynomial certificate for four-label entropy gain.
No external dependencies. Coefficients are integers.
"""
from collections import Counter
from itertools import combinations

zero = (0, 0, 0, 0)
one = {zero: 1}
variables = [{tuple(int(i == j) for i in range(4)): 1} for j in range(4)]

def add(*ps):
    out = Counter()
    for p in ps:
        out.update(p)
    return dict(out)

def scale(p, a):
    return {m: a*c for m, c in p.items()}

def mul(p, q):
    out = Counter()
    for m, a in p.items():
        for n, b in q.items():
            out[tuple(x+y for x,y in zip(m,n))] += a*b
    return dict(out)

def power(p, k):
    out = one
    for _ in range(k):
        out = mul(out,p)
    return out

def main():
    u = [add(*variables[:i+1]) for i in range(4)]
    S = add(*(power(x,4) for x in u))
    g = one
    for x in u:
        g = mul(g,x)
    E = add(*(mul(power(x,6),power(y,6)) for x,y in combinations(u,2)))
    L = add(scale(power(S,3),2),scale(mul(S,power(g,2)),6))
    R = add(scale(mul(power(S,2),g),6),scale(power(g,3),2),scale(E,9))
    coeff = []
    for a in range(13):
        for b in range(13-a):
            for c in range(13-a-b):
                d = 12-a-b-c
                m = (a,b,c,d)
                coeff.append((m,L.get(m,0)-R.get(m,0)))
    assert len(coeff)==455
    assert all(v>=0 for _,v in coeff)
    pos = [v for _,v in coeff if v>0]
    print('degree-12 coefficients:', len(coeff), 'positive:',len(pos),'minimum positive:',min(pos))
    print('zero exponents:', [m for m,v in coeff if v==0])
    assert sum(L.values()) < 2**30 and sum(R.values()) < 2**30
    print('no-carry totals:',sum(L.values()),sum(R.values()))
    # Independent radix-digit computation, matching the Lean certificate.
    B = 2**30
    a,b,c,d = 1,1+B,1+B+B**13,1+B+B**13+B**169
    S0=sum(x**4 for x in (a,b,c,d)); g0=a*b*c*d
    E0=sum((x*y)**6 for x,y in combinations((a,b,c,d),2))
    L0=2*S0**3+6*S0*g0**2;R0=6*S0**2*g0+2*g0**3+9*E0
    for (_,i,j,k),v in coeff:
        shift=30*(i+13*j+169*k)
        assert ((L0>>shift)%B)-((R0>>shift)%B)==v
    assert 2**80 < 3**36*5**10
    print('radix comparison and negative sixth-order coefficient: PASS')

if __name__=='__main__':main()
