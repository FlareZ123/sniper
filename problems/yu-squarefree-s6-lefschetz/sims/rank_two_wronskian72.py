"""Independent exact arithmetic checks for the binary-span and S6 partial theorems.
No external libraries. All ranks are integer-preserving Gaussian elimination.
The all-parameter statements rest on the analytic proof, not these samples.
"""
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
from math import gcd
from random import Random

DIRECTIONS = [(1, 0), (0, 1), (1, 1), (1, -1), (1, 2)]


def rank(rows):
    pivots = {}
    for row in rows:
        row = list(row)
        for p, v in sorted(pivots.items()):
            a = row[p]
            if a:
                b = v[p]
                row = [b*x-a*y for x,y in zip(row,v)]
                c = gcd(*row)
                if c:
                    row = [x//c for x in row]
        p = next((i for i,x in enumerate(row) if x), None)
        if p is not None:
            c = gcd(*row)
            row = [x//c for x in row]
            pivots[p] = row
    return len(pivots)


def poly_product(forms):
    p = [1]
    for a,b in forms:
        q = [0]*(len(p)+1)
        for i,v in enumerate(p):
            q[i] += a*v
            q[i+1] += b*v
        p = q
    return p


def multiset_products(types, counts, d):
    for es in product(*(range(c+1) for c in counts)):
        if sum(es) == d:
            yield poly_product([v for v,e in zip(types,es) for _ in range(e)])


def literal_mul(A,B):
    C = Counter()
    for a,x in A.items():
        for b,y in B.items():
            if not (a&b):
                C[a|b] += x*y
    return {m:x for m,x in C.items() if x}


def lin(vals):
    return {1<<i:v for i,v in enumerate(vals) if v}


def power(A,m):
    out = {0:1}
    for _ in range(m):
        out = literal_mul(out,A)
    return out


def masks(n,k):
    return [sum(1<<i for i in S) for S in combinations(range(n),k)]


def mul_rank(n,k,B):
    if not B:
        return 0
    d = next(iter(B)).bit_count()
    targets = masks(n,k+d)
    return rank([tuple(B.get(t^f,0) if t&f==f else 0 for t in targets)
                 for f in masks(n,k)])


def main():
    span_checks = 0
    for n in range(1,8):
        for ids in combinations_with_replacement(range(len(DIRECTIONS)),n):
            counts = [ids.count(i) for i in range(len(DIRECTIONS))]
            for d in range(n+1):
                R = sum(max(0,m-(n-d)) for m in counts)
                actual = rank(multiset_products(DIRECTIONS,counts,d))
                assert actual == d-R+1, (ids,d,R,actual)
                span_checks += 1
    rng = Random(721206)
    product_checks = 0
    for _ in range(12000):
        n = rng.randrange(2,10)
        cols = [rng.choice(DIRECTIONS) for _ in range(n)]
        t = rng.randrange(1,min(5,(n+1)//2)+1)
        rows = rng.sample(DIRECTIONS,t)
        exps = [1]*t
        for _ in range(rng.randrange(n-2*t+2)):
            exps[rng.randrange(t)] += 1
        if sum(exps)+t-1>n:
            continue
        coeffs = [[a*x+b*y for x,y in cols] for a,b in rows]
        if any(sum(v!=0 for v in vv)<e for vv,e in zip(coeffs,exps)):
            continue
        P = {0:1}
        for vv,e in zip(coeffs,exps):
            P = literal_mul(P,power(lin(vv),e))
        assert P, (cols,rows,exps)
        product_checks += 1
    gap_checks = 0
    mixed = [(1,a) for a in [-2,-1,1,2]]
    for m in range(1,7):
        for ids in combinations_with_replacement(range(len(mixed)),m):
            t = len(set(ids))
            B = poly_product([mixed[x] for x in ids])
            for k in range(4):
                for P,Q in product(range(9),repeat=2):
                    if P+Q < 2*k+m+t-1:
                        continue
                    src = range(max(0,k-P),min(k,Q)+1)
                    D = k+m
                    dst = range(max(0,D-P),min(D,Q)+1)
                    actual = rank([[B[j-i] if 0<=j-i<len(B) else 0 for j in dst]
                                   for i in src])
                    assert actual == len(src), (ids,k,P,Q)
                    gap_checks += 1
    s6_checks = 0
    for k,i in [(1,1),(1,2),(1,3),(2,1)]:
        s = 2*k+i+2
        n = s+2
        u = lin([1]*s+[0,0])
        for _ in range(80):
            a = [rng.randrange(-2,3) for _ in range(s)]
            b = [rng.randrange(-2,3) for _ in range(s)]
            g = literal_mul(lin(a+[1,0]),lin(b+[0,1]))
            assert literal_mul(g,power(u,2*k+i+2))
            A = mul_rank(n,k,g)
            B = mul_rank(n,k,literal_mul(g,power(u,i)))
            assert A == B, (k,i,a,b,A,B)
            s6_checks += 1
    print('PASS:',span_checks,'exact binary subproduct-span ranks;',
          product_checks,'literal squarefree rank-two products;',
          gap_checks,'binary-gap multiplication ranks;',s6_checks,
          'literal S6 private-factor rank comparisons')

if __name__ == '__main__':
    main()
