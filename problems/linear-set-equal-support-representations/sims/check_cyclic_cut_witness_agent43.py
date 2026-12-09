#!/usr/bin/env python3
"""Independent exact regression for cyclic cut witnesses and compressed cut trees.

No third-party packages. Brute-force all bipartitions of each sampled matrix;
compare with pair-of-cosets strong-cut detection and reconstructed quotient types.
The computations are diagnostics, not premises of the theorem.
"""
from itertools import product
from math import gcd
from random import Random
from collections import Counter


def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]


def coset(n, d, r=0):
    return sum(1 << ((r + j * (n // d)) % n) for j in range(d))


def members(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def cross(a, b, full):
    return bool(a & b and a & (full ^ b) and b & (full ^ a) and full ^ (a | b))


def rank1(A, R, C, mul):
    pivot = next(((i, j, A[i][j]) for i in R for j in C if A[i][j]), None)
    if pivot is None:
        return False
    i0, j0, a = pivot
    return all(mul(a, A[i][j]) == mul(A[i][j0], A[i0][j]) for i in R if i != i0 for j in C if j != j0)


def cut(A, s, mul):
    n = len(A)
    full = (1 << n) - 1
    if not s or s == full:
        return False
    R = list(members(s))
    C = list(members(full ^ s))
    return rank1(A, R, C, mul) and rank1(A, C, R, mul)


def proper_base(a):
    g = len(a)
    for i, v in enumerate(a):
        if v:
            g = gcd(g, i)
    return g == 1


def circulant(a):
    n = len(a)
    return [[a[(j-i) % n] for j in range(n)] for i in range(n)]


def rem(a, b):
    while a and a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length() - b.bit_length())
    return a


def poly_gcd(a, b):
    while b:
        a, b = b, rem(a, b)
    return a


def gf_mul(a, b, f):
    n = f.bit_length()-1
    z = 0
    while b:
        if b & 1:
            z ^= a
        b >>= 1
        a <<= 1
        if a >> n:
            a ^= f
    return z


def irreducible(n):
    # Rabin's criterion, using all proper divisors (redundant but small).
    for f in range((1 << n) | 1, 1 << (n+1), 2):
        x = 2
        for i in range(1, n+1):
            x = gf_mul(x, x, f)
            if i < n and n % i == 0 and poly_gcd(x ^ 2, f) != 1:
                break
        else:
            if x == 2:
                return f
    raise AssertionError(n)


def dickson(a, mul):
    n = len(a)
    powers = [list(a)]
    for _ in range(1, n):
        powers.append([mul(x, x) for x in powers[-1]])
    return [[powers[i][(j-i) % n] for j in range(n)] for i in range(n)]


def check(A, mul, stats):
    n = len(A)
    full = (1 << n)-1
    cuts = set()
    for s in range(1, full, 2):
        if cut(A, s, mul):
            cuts.update((s, full ^ s))
    # Ground truth uses all cuts, without coset or quotient assumptions.
    strong = {s for s in cuts if not any(cross(s, t, full) for t in cuts)}
    ds = divisors(n)
    pairs = {(d, r): cut(A, coset(n,d) | coset(n,d,r), mul)
             for d in ds if 4*d <= n for r in range(1, n//d)}
    pred = [1]
    for b in ds:
        if not (2 <= b <= n//2):
            continue
        s = coset(n,b)
        if s not in cuts:
            continue
        witnesses = [(d,r) for (d,r),yes in pairs.items()
                     if yes and d < b and b%d == 0 and not (s >> r & 1)]
        assert (not witnesses) == (s in strong), (n,b,witnesses)
        stats['coset_cut_candidates'] += 1
        if witnesses:
            stats['nonstrong_cosets'] += 1
            for d,r in witnesses:
                assert cross(s,coset(n,d)|coset(n,d,r),full)
            if all(d > 1 for d,r in witnesses):
                stats['larger_coset_required'] += 1
        else:
            pred.append(b)
    predicted_strong = set()
    for b in pred:
        for r in range(n//b):
            s = coset(n,b,r)
            predicted_strong.update((s,full ^ s))
    assert predicted_strong == strong, (n, pred, strong ^ predicted_strong)
    # Predict every cut using only the recovered hierarchy and pair cuts.
    predicted_cuts = set(predicted_strong)
    levels = pred + [n]
    for d,b in zip(levels, levels[1:]):
        k = b//d
        for r in range(n//b):
            B = coset(n,b,r)
            children = [coset(n,d,s) for s in range(n//d) if B>>s&1]
            assert len(children)==k
            # All child-to-child pair cuts determine each quotient type.
            edges = {(i,j) for i in range(k) for j in range(i+1,k)
                     if cut(A,children[i]|children[j],mul)}
            if b<n:
                if k<=2:
                    continue
                if len(edges)==k*(k-1)//2:
                    stats['internal_complete'] += 1
                    for x in range(1, (1<<k)-1):
                        s=sum(children[i] for i in members(x))
                        predicted_cuts.update((s,full ^ s))
                else:
                    assert not edges, (n,d,b,r,edges)
                    stats['internal_prime'] += 1
            elif k>=4:
                if len(edges)==k*(k-1)//2:
                    stats['root_complete'] += 1
                    for x in range(1,(1<<k)-1):
                        s=sum(children[i] for i in members(x))
                        predicted_cuts.update((s,full ^ s))
                elif not edges:
                    stats['root_prime'] += 1
                else:
                    stats['root_linear'] += 1
                    # Root children are indexed by residues mod k.
                    steps=[s for s in range(1,k) if (0,s) in edges]
                    assert len(steps)==2 and gcd(steps[0],k)==1
                    step=steps[0]
                    expected={tuple(sorted((i,(i+step)%k))) for i in range(k)}
                    assert edges==expected
                    for i in range(k):
                        s=0
                        for l in range(1,k):
                            s|=children[(i+(l-1)*step)%k]
                            predicted_cuts.update((s,full ^ s))
    assert predicted_cuts == cuts, (n,levels,predicted_cuts^cuts)
    stats['matrices'] += 1
    stats['oriented_cuts'] += len(cuts)
    stats['oriented_strong'] += len(strong)


def main():
    stats=Counter()
    rng=Random(431205)
    for p, cap in ((2,10),(3,7)):
        mul=lambda a,b,p=p:a*b%p
        for n in range(2,cap+1):
            for tail in product(range(p),repeat=n-1):
                a=(0,)+tail
                if proper_base(a):
                    check(circulant(a),mul,stats)
    for n in range(2,13):
        f=irreducible(n)
        mul=lambda a,b,f=f:gf_mul(a,b,f)
        N=1<<n
        for _ in range(80):
            # Both sparse and dense full-base Dickson matrices.
            k=rng.randrange(1,n)
            a=[0]*n
            for i in rng.sample(range(1,n),k):
                a[i]=rng.randrange(1,N)
            if proper_base(a):
                check(dickson(a,mul),mul,stats)
        # Force coset cuts, including complete, primitive and sparse quotients.
        for m in divisors(n):
            if not (1<m<n):
                continue
            E=[]
            for x in range(N):
                y=x
                for _ in range(m):
                    y=mul(y,y)
                if y==x:
                    E.append(x)
            assert len(E)==1<<m
            for _ in range(25):
                lower=[0]+[rng.choice(E) for _ in range(m-1)]
                if not proper_base(lower):
                    continue
                a=[lower[i%m] if i%m else rng.randrange(N) for i in range(n)]
                a[0]=0
                check(dickson(a,mul),mul,stats)
    # Explicit family needing a pair of larger strong cosets, not two vertices.
    n=12
    A=circulant([int(i not in (0,6)) for i in range(n)])
    check(A,lambda a,b:a*b%2,stats)
    assert stats['larger_coset_required']>0
    for k in sorted(stats):
        print(f'{k}: {stats[k]}')
    print('PASS: exhaustive cut sets, strong coset witnesses and all quotient cut sets')

if __name__=='__main__':
    main()
