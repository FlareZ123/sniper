#!/usr/bin/env python3
"""Finite diagnostics for the root-signature classification.

Requires SymPy for the integral cyclotomic lattice HNF. No GAP/database.
Analytic proof in root-signature-lattice-agent17.md; tests are supplementary.
"""
from itertools import product, combinations
from math import comb
from sympy import Matrix, zeros
from sympy.matrices.normalforms import hermite_normal_form


def cyclotomic(p, j):
    d, L = p - 1, j * (p - 1) + 1
    C = zeros(d)
    for i in range(d - 1):
        C[i + 1, i] = 1
    for i in range(d):
        C[i, d - 1] = -comb(p, i + 1)
    H = hermite_normal_form(C ** L)
    H = [list(map(int, H.row(i))) for i in range(d)]
    diag = [H[i][i] for i in range(d)]
    assert __import__('math').prod(diag) == p ** L
    mats = [Matrix.eye(d)]
    for _ in range(p - 1):
        mats.append((Matrix.eye(d) + C) * mats[-1])
    mats = [[list(map(int, M.row(i))) for i in range(d)] for M in mats]

    def red(v):
        v = list(v)
        for i in reversed(range(d)):
            a = v[i] // H[i][i]
            for k in range(i + 1):
                v[k] -= a * H[k][i]
        return tuple(v)

    def scale(a, v):
        return red([a * x for x in v])

    def add(v, w):
        return red([a + b for a, b in zip(v, w)])

    def act(a, v):
        return red([sum(c * x for c, x in zip(row, v)) for row in mats[a % p]])

    Z = (0,) * d
    A = list(product(*(range(h) for h in diag)))
    q = p ** j

    def mul(g, h):
        v, a = g
        w, b = h
        return add(v, act(a, w)), (a + b) % q

    def power(g, n):
        y = (Z, 0)
        while n:
            if n & 1:
                y = mul(y, g)
            n >>= 1
            g = mul(g, g)
        return y

    # Literal power tests on every element, every height. Store base
    # vectors by actor residue; commutation can be checked exactly via
    # the sets of all (sigma^a-1)v values instead of quadratic pairs.
    G = list(product(A, range(q)))
    powers = 0
    roots = []
    for i in range(1, j + 2):
        bins = [set() for _ in range(p)]
        for v, a in G:
            observed = power((v, a), p ** i) == (Z, 0)
            predicted = i >= j if a % p else (
                a * p ** i % q == 0 and scale(p ** i, v) == Z
            )
            assert observed == predicted, (p, j, i, v, a)
            powers += 1
            if observed:
                bins[a % p].add(v)
        roots.append(bins)
    pairs = 0
    for i in range(1, j + 2):
        for k in range(i, j + 2):
            commutes = True
            for a in range(p):
                for b in range(p):
                    if not roots[i-1][a] or not roots[k-1][b]:
                        continue
                    S = {add(act(b, v), scale(-1, v)) for v in roots[i-1][a]}
                    T = {add(act(a, w), scale(-1, w)) for w in roots[k-1][b]}
                    commutes &= len(S) == len(T) == 1 and S == T
            low = 1 if p > 2 or j == 1 else 2
            assert (not commutes) == (i >= low and k >= j), (p, j, i, k)
            pairs += 1
    # Nonclosure witness and all other levels lie in an abelian subgroup
    # or are the whole group; check the witness literally.
    v = (1,) + (0,) * (d - 1)
    g, h = (v, 1), (Z, q - 1)
    assert power(g, q) == power(h, q) == (Z, 0)
    assert power(mul(g, h), q) != (Z, 0)
    return len(G), powers, pairs


def rectangle(p, a, b):
    qa, qb = p ** a, p ** b
    G = list(product(range(qa), range(qb), range(p)))
    identity = (0, 0, 0)
    def mul(g, h):
        u, v, w = g
        x, y, z = h
        return (u+x) % qa, (v+y) % qb, (w+z+u*y) % p
    def power(g, n):
        x = identity
        for _ in range(n):
            x = mul(x, g)
        return x
    roots = [{g for g in G if power(g, p ** i) == identity}
             for i in range(1, b + 2)]
    pairchecks = 0
    for i, Ri in enumerate(roots, 1):
        closure = all(mul(g, h) in Ri for g in Ri for h in Ri)
        assert closure == (not (p == 2 and a == b == i == 1))
        for k, Rk in enumerate(roots, 1):
            if i > k:
                continue
            nc = any(mul(g, h) != mul(h, g) for g in Ri for h in Rk)
            assert nc == (i >= a and k >= b), (p, a, b, i, k)
            pairchecks += 1
    return len(G), pairchecks


def upsets(t, lo=1):
    if lo > t:
        yield frozenset()
        return
    # The first row cutoff determines all pairs with second coordinate
    # >= cutoff. A cutoff beyond t leaves the entire first row absent.
    for b in range(lo, t + 2):
        forced = {(i, j) for j in range(b, t + 1) for i in range(lo, j+1)}
        for earlier in upsets(b-1, lo+1):
            yield frozenset(forced | earlier)


def signature_counts(t, binary, exact=False):
    total = 0
    Cs = list(upsets(t))
    assert len(Cs) == len(set(Cs)) == 2 ** t
    for C in Cs:
        eligible = {j for j in range(1, t + 1)
                    if (1 if not binary or j == 1 else 2, j) in C}
        forced = {1} if binary and (1, 1) in C else set()
        if exact and t in forced:
            continue
        if exact:
            eligible.discard(t)
        assert forced <= eligible
        total += 2 ** len(eligible-forced)
    return total


def expected(t, binary, exact):
    if not binary:
        return ((t+3)*2**(t-2) if t>=2 else 2) if exact else (t+2)*2**(t-1)
    if t == 1:
        return 1 if exact else 2
    if exact:
        return (t*t+3*t+6)*2**t//16
    return (t*t+3*t+4)*2**t//8


def visible_counts(p, t, M, exact=False):
    B = {1 % M}
    x = p % M
    while x not in B:
        B.add(x)
        x = x*p % M
    A = {(1+(p-1)*i) % M for i in range(M)}
    if len(B) == 1:
        return 1
    diag = p*(p-1)**2*(p+1) % M != 0
    mixed = (p-1)**2 % M != 0
    close = A != B
    signatures = set()
    for C in upsets(t):
        eligible = {j for j in range(1,t+1)
                    if (1 if p>2 or j==1 else 2,j) in C}
        forced = {1} if p==2 and (1,1) in C else set()
        if exact:
            if t in forced:
                continue
            eligible.discard(t)
        free = sorted(eligible-forced)
        for bits in product([0,1],repeat=len(free)):
            N = forced | {j for j,v in zip(free,bits) if v}
            Cv = frozenset((i,j) for i,j in C if (diag if i==j else mixed))
            Nv = frozenset(N) if close else frozenset()
            signatures.add((Cv,Nv))
    return len(signatures)



def visible_expected(p, t, M, exact=False):
    B = {1 % M}
    x = p % M
    while x not in B:
        B.add(x)
        x = x*p % M
    A = {(1+(p-1)*i) % M for i in range(M)}
    d, D2 = p-1, p*(p-1)**2*(p+1)
    if len(B) == 1 or d*d % M == 0:
        return 1
    diag = D2 % M != 0
    if A == B:
        return 2**(t if diag else t-1)
    if diag:
        return expected(t, p == 2, exact)
    if not exact:
        if p > 2:
            return (t+3)*2**t//4
        return (t*t+5*t+10)*2**t//16
    if t == 1:
        return 1
    if p > 2:
        return (t+4)*2**t//8
    if t == 2:
        return 3
    return (t*t+5*t+12)*2**t//32


def total_expected(p, s, M):
    d, D2 = p-1, p*(p-1)**2*(p+1)
    B = {1 % M}
    x = p % M
    while x not in B:
        B.add(x)
        x = x*p % M
    A = {(1+d*i) % M for i in range(M)}
    if len(B) == 1:
        return 1
    if d*d % M == 0:
        return s+1
    diag = D2 % M != 0
    if A == B:
        return 2**(s+1)-1 if diag else 2**s
    if p > 2:
        if diag:
            return (3*s+5)*2**s//4
        return 3 if s == 1 else (3*s+8)*2**s//8
    if diag:
        return 3 if s == 1 else (3*s*s+5*s+14)*2**s//16
    if s <= 2:
        return (3,8)[s-1]
    return (3*s*s+11*s+28)*2**s//32

def main():
    elements = powers = pairs = 0
    for p,j in [(2,j) for j in range(1,7)] + [(3,1),(3,2),(3,3),(5,1)]:
        n,c,d=cyclotomic(p,j)
        elements+=n; powers+=c; pairs+=d
    re=rp=0
    for p,a,b in [(2,a,b) for b in range(1,4) for a in range(1,b+1)] + [(3,1,1),(3,1,2),(3,2,2),(5,1,1)]:
        n,c=rectangle(p,a,b); re+=n; rp+=c
    for t,binary,exact in product(range(1,11),[False,True],[False,True]):
        assert signature_counts(t,binary,exact)==expected(t,binary,exact),(t,binary,exact)
    print(f'cyclotomic elements={elements}, literal power checks={powers}, root-set pair checks={pairs}')
    print(f'rectangle elements={re}, root-set pair/closure checks={rp}')
    print('40 full-signature count comparisons through cap 10 PASS')
    vc=tc=0
    from math import gcd
    for p in (2,3,5,7,11,13):
        for M in range(2,41):
            if gcd(p,M)!=1:
                continue
            for t,exact in product(range(1,7),[False,True]):
                assert visible_counts(p,t,M,exact)==visible_expected(p,t,M,exact),(p,t,M,exact)
                vc+=1
            for s in range(1,9):
                if p%M==1:
                    actual=1
                else:
                    actual=1+sum(visible_expected(p,t,M,True) for t in range(1,s))+visible_expected(p,s,M)
                assert actual==total_expected(p,s,M),(p,s,M,actual,total_expected(p,s,M))
                tc+=1
    print(f'{vc} projected-signature counts, {tc} total-spectrum formula checks PASS')

if __name__ == '__main__':
    main()
