"""Exact modular lower-rank diagnostic for the prime-power profile theorem.
No computation is required by the analytic proof. Python 3, stdlib only.
"""
from itertools import product
from random import Random
from fractions import Fraction

MOD = 1000003


def rank_mod(rows):
    a = [list(map(lambda x: x % MOD, row)) for row in rows]
    r = 0
    for j in range(len(a[0])):
        i = next((i for i in range(r, len(a)) if a[i][j]), None)
        if i is None:
            continue
        a[r], a[i] = a[i], a[r]
        v = pow(a[r][j], -1, MOD)
        a[r] = [x * v % MOD for x in a[r]]
        for i in range(r + 1, len(a)):
            if a[i][j]:
                v = a[i][j]
                a[i] = [(x-v*y) % MOD for x,y in zip(a[i], a[r])]
        r += 1
    return r


def profile(n, v):
    return [0 if min(i,n-1-i)==0 else v[min(i,n-1-i)-1] for i in range(n)]


def rank_profile(G):
    n = len(G)
    d = (n-1)//2
    g = [G[0]] + [G[i]-G[i-1] for i in range(1,n)]
    rows = [[0]*d for _ in range(n)]
    for i in range(n):
        j = min(i,n-1-i)
        if j:
            rows[i][j-1] += G[i]
        for t in range(i+1):
            j = min(i-t,n-1-(i-t))
            if j:
                rows[i][j-1] -= g[t]
    return rank_mod(rows)


def weighted_bound(p, pi):
    lam = sum(x*x for x in pi)
    R = sum((x*y/lam)**p for i,x in enumerate(pi) for j,y in enumerate(pi) if i!=j)
    return lam**(p-1)*(1+R)


def main():
    rng = Random(20261205)
    cases = 0
    for p,a in [(2,2),(2,3),(2,4),(2,5),(2,6),(3,1),(3,2),(3,3),(3,4),(5,1),(5,2),(7,1),(7,2),(11,1),(13,1),(17,1),(19,1),(23,1),(29,1)]:
        n = p**a
        d = (n-1)//2
        target = (n-n//p)//2
        vs = product((-1,0,1), repeat=d) if d<=7 else (tuple(rng.randrange(-2,3) for _ in range(d)) for _ in range(100))
        for v in vs:
            if not any(v):
                continue
            G = profile(n,v)
            assert rank_profile(G)>=target,(p,a,v)
            cases+=1
        # All smaller periods, with zero endpoints and reflection symmetry.
        for b in range(1,a):
            m=p**b
            if m<3:
                continue
            for _ in range(25):
                v=tuple(rng.randrange(-2,3) for _ in range((m-1)//2))
                if any(v):
                    G=profile(m,v)*(n//m)
                    assert rank_profile(G)>=target,(p,a,b,v)
                    cases+=1
        # The exact upper example at every odd prime power.
        if p%2:
            m=n//p
            G=[int((p-1)//2*m<=i<(p+1)//2*m) for i in range(n)]
            assert rank_profile(G)==target,(p,a,G)
            cases+=1
    # Check closed-form upper bound base < 1 and its elementary bound.
    probabilities=0
    for k in range(2,7):
        for v in product(range(1,5),repeat=k):
            pi=[Fraction(x,sum(v)) for x in v]
            lam=sum(x*x for x in pi)
            for p in (2,3,5,7):
                B=weighted_bound(p,pi)
                assert 0<B<=lam**(p-2)*(lam+Fraction(1,2**(p-1))*(1-lam))<1
                probabilities+=1
    print(f'PASS {cases} exact modular rank checks; {probabilities} rational probability-base inequalities')

if __name__=='__main__':
    main()
