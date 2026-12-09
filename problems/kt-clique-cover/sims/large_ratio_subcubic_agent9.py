#!/usr/bin/env python3
"""Exact alteration certificates for the last 16 subcubic large-ratio pairs.
Only the Python standard library is needed; all acceptance decisions are integers.
"""
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, product
from math import factorial, prod

SCALE = 10**12
PAIRS = ((25,5),(26,5),(27,5),(28,5),(30,6),(31,6),(32,6),(33,6),
         (35,7),(36,7),(37,7),(40,8),(41,8),(45,9),(46,9),(50,10))

def check(ok, msg):
    if not ok:
        raise AssertionError(msg)

@lru_cache(None)
def weight(t, N, d):
    # ceil(SCALE / sum_{i=0}^{48} x^i/i!) >= SCALE*exp(-x).
    check(d >= 0, ('negative defect', t, N, d))
    x = Fraction(N, 4**t) * Fraction(8,7)**d
    term = total = Fraction(1)
    for i in range(1,49):
        term *= x/i
        total += term
    y = SCALE/total
    return (y.numerator+y.denominator-1)//y.denominator

def simple(n, t, N):
    @lru_cache(None)
    def F(j,u):
        if j == t:
            return weight(t,N,4*j-n+u)
        if u < t-j:
            return 0
        return u*max(F(j+1,u-a) for a in range(1,min(4,u)+1))
    return F(0,n)

# Transitions of the core degree deficit after selecting a degree-d vertex.
# (deficit removed, signed change of total deficit).
def make_transitions():
    result = []
    for d in range(4):
        options = set()
        edges = list(combinations(range(d),2))
        for mask in range(1<<len(edges)):
            if d == 3 and mask == 7:
                continue  # would be a K4 component, excluded from the core
            minimum = [1]*d
            for i,(a,b) in enumerate(edges):
                if mask>>i & 1:
                    minimum[a] += 1
                    minimum[b] += 1
            for q in product(*(range(s,4) for s in minimum)):
                removed = 3-d+sum(3-z for z in q)
                change = -3*(d+1)+2*(sum(q)-mask.bit_count())
                options.add((removed,change))
        result.append(tuple(sorted(options)))
    return tuple(result)

TRANS = make_transitions()

@lru_cache(None)
def counts(u,D):
    result = []
    for c3 in range(u+1):
        for c2 in range(u-c3+1):
            c1 = 3*u-D-3*c3-2*c2
            if 0 <= c1 <= u-c3-c2:
                result.append((u-c3-c2-c1,c1,c2,c3))
    return tuple(result)

def deficit(n,t,N):
    @lru_cache(None)
    def F(j,u,r,D):
        if j == t:
            return weight(t,N,4*j-n+u+4*r)
        if u+4*r < t-j:
            return 0
        k4 = 4*r*F(j+1,u,r-1,D) if r else 0
        if u == 0:
            return k4
        vals = []
        high = 0
        for d in range(4):
            v = u-d-1
            best = 0
            for removed,change in TRANS[d]:
                E = D+change
                if removed <= D and 0 <= E <= 3*v and (3*v-E)%2 == 0:
                    z = F(j+1,v,r,E)
                    best = max(best,z)
                    if d == 3 and removed == 0:
                        high = max(high,z)
            vals.append(best)
        core = 0
        for c0,c1,c2,c3 in counts(u,D):
            b = min(c3,c1+2*c2)
            core = max(core,c0*vals[0]+c1*vals[1]+c2*vals[2]+b*vals[3]+(c3-b)*high)
        return k4+core
    maxima = []
    for r in range(n//4+1):
        u=n-4*r
        maxima.append(max(F(0,u,r,D) for D in range(u%2,3*u+1,2)))
    return maxima

def main():
    for n,t in PAIRS:
        Q=prod((n+j)//t for j in range(t))
        if (n,t)==(25,5):
            N=2200
            values=deficit(n,t,N)
        else:
            N=Q*65//100
            values=[simple(n,t,N)]
        denominator=SCALE*factorial(t)
        for v in values:
            check(N*denominator+v < Q*denominator, ('FAIL',n,t,N,v))
        bounds=[N+(v+denominator-1)//denominator for v in values]
        print(n,t,'samples',N,'ceil expectation bounds',bounds,'target',Q)
    print('PASS: all 16 residual pairs, including all 7 K4 counts at (25,5)')

if __name__ == '__main__':
    main()
