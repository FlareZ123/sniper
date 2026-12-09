"""Seeded diagnostics; the theorem is analytic, not inferred from these tests."""
from itertools import combinations
import random
from rank_monotone_pivot_agent29 import rank, sub, schur


def joint_rows(a, s, q):
    return [row for i in s[1:] for row in sub(a[i], a[s[0]], q)]


def check(a, q, rng):
    n, m = len(a[0]), len(a)
    subsets = [s for h in range(2, m+1) for s in combinations(range(m), h)]
    chosen = rng.choice(subsets)
    rows = joint_rows(a, chosen, q)
    pivot = next((r for r in rows if r[0] % q), None)
    if pivot is None: return 0
    u = [(x*pow(pivot[0], -1, q)-y)%q for x,y in zip(pivot[1:],a[chosen[0]][0][1:])]
    v = [rng.randrange(q) for _ in range(n-1)]
    b = [schur(x,u,v,q) for x in a]
    assert rank(joint_rows(b, chosen, q),q) < rank(rows,q)
    for s in subsets:
        assert rank(joint_rows(b,s,q),q) <= rank(joint_rows(a,s,q),q)
    return len(subsets)


def threshold(m, q):
    if m == 1: return 1, 0, 0
    d=1
    while q**d<4*m: d+=1
    a=m*q**d
    k=0
    while q**k<8*a*a: k+=1
    return (k+1)*(m-1)+1, d, k


if __name__ == '__main__':
    rng=random.Random(2920261204)
    successful=checks=0
    for q in (2,3,5,7):
        for n in range(2,9):
            for _ in range(60):
                m=rng.randint(2,min(n,6))
                a=[[[0 if i==j==0 else rng.randrange(q) for j in range(n)] for i in range(n)] for _ in range(m)]
                c=check(a,q,rng)
                successful+=bool(c); checks+=c
    print('Strict-subset descent cases:',successful,'; all-subset joint-rank inequalities:',checks,'PASS')
    for m in (5,6,10,20,50,100,1000): print('m',m,'binary (N,d,K)',threshold(m,2))
