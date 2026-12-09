"""Independent exact finite regression for the sharp basis and overlap formula.
The arbitrary-parameter proof is analytic; no finite scan is a premise.
"""
from itertools import permutations, product
from functools import lru_cache
from collections import Counter
from math import comb


def standardize(seq):
    seq = tuple(seq)
    rank = {v: i + 1 for i, v in enumerate(sorted(seq))}
    return tuple(rank[v] for v in seq)


def reflect(p):
    return tuple(len(p) + 1 - x for x in p)


def direct(*parts):
    out = []
    for p in parts:
        k = len(out)
        out.extend(k + x for x in p)
    return tuple(out)


def skew(*parts):
    return reflect(direct(*(reflect(p) for p in parts)))


def components(p):
    m = 0
    start = 0
    for i, v in enumerate(p, 1):
        m = max(m, v)
        if m == i:
            yield tuple(x - start for x in p[start:i])
            start = i


@lru_cache(None)
def is_layered(p):
    return all(all(a > b for a, b in zip(q, q[1:])) for q in components(p))


@lru_cache(None)
def atom_count(p):
    c = 0
    prev = False
    for q in components(p):
        if len(q) == 1:
            c += not prev
            prev = True
        else:
            if not is_layered(reflect(q)):
                return -1
            c += 1
            prev = False
    return c


def in_a(p, j):
    c = atom_count(p)
    return 0 <= c <= j


def in_c(p, r, s):
    return in_a(p, r) or in_a(reflect(p), s)


def atom_basis(j):
    out = set()
    for w in product('IDS', repeat=j+1):
        if w.count('S') != 1 or 'II' in ''.join(w):
            continue
        if any(a == 'D' and not ((i and w[i-1] == 'I') or
                                 (i+1 < len(w) and w[i+1] == 'I'))
               for i, a in enumerate(w)):
            continue
        for sp in ((2,3,1), (3,1,2)):
            parts = {'I': (1,), 'D': (2,1), 'S': sp}
            out.add(direct(*(parts[a] for a in w)))
    return out


def predicted_basis(r, s):
    out = {(2,4,1,3), (3,1,4,2)} | atom_basis(r) | {reflect(p) for p in atom_basis(s)}
    if s >= 2:
        h = {skew(p, (1,)) for p in ((1,3,2),(2,1,3))} | {skew((1,),p) for p in ((1,3,2),(2,1,3))}
        b = {direct(p,(1,)) for p in h} | {direct((1,),p) for p in h}
        out |= b | {reflect(p) for p in b}
    return out


def poly_mul(a, b, N):
    c = [0]*(N+1)
    for i, x in enumerate(a):
        for j,y in enumerate(b[:N-i+1]):
            c[i+j] += x*y
    return c


def t_counts(j, N):
    I = [0]+[1]*N
    D = [0,0]+[1]*(N-1)
    out = [1]+[0]*N
    for k in range(1,j+1):
        for w in product('ID', repeat=k):
            if 'II' in ''.join(w):
                continue
            c = [1]+[0]*N
            for a in w:
                c = poly_mul(c, I if a=='I' else D, N)
            out = [a+b for a,b in zip(out,c)]
    return out


def main():
    # All basis words for r up to six, including arbitrarily valid deletion checks.
    checked = 0
    for r in range(2,7):
        for s in range(1,r):
            b = predicted_basis(r,s)
            assert max(map(len,b)) == 2*r+3-(r+2)//3
            # U(z)=(1+z+z^2)/(1-z^2-z^3).
            u = [0]*(r+1)
            for i in range(r+1):
                u[i] = int(i<=2) + (u[i-2] if i>=2 else 0) + (u[i-3] if i>=3 else 0)
            v = poly_mul(u,u,r)
            assert len(b) == 2+2*(v[r]+v[s])+16*(s>=2)
            for p in b:
                assert not in_c(p,r,s)
                for i in range(len(p)):
                    assert in_c(standardize(p[:i]+p[i+1:]),r,s),(p,r,s,i)
                    checked += 1
    # Exhaustive comparison to all minimal nonmembers up to n=8.
    configs = [(r,s) for r in range(2,5) for s in range(1,r)]
    b = {k:predicted_basis(*k) for k in configs}
    tests = 0
    counts = {k:[0]*9 for k in configs}
    for n in range(9):
        for p in permutations(range(1,n+1)):
            cp = reflect(p)
            a = atom_count(p)
            d = atom_count(cp)
            for r,s in configs:
                if 0<=a<=r and 0<=d<=s:
                    counts[r,s][n]+=1
                member = 0<=a<=r or 0<=d<=s
                minimal = not member and all(in_c(standardize(p[:i]+p[i+1:]),r,s) for i in range(n))
                assert minimal == (p in b[r,s]),(r,s,p)
                tests += 1
    for r,s in configs:
        tr,ts = t_counts(r,8),t_counts(s,8)
        H = [1,1]+[2]*7
        assert counts[r,s]==[a+b-c for a,b,c in zip(tr,ts,H)]
    print(f'PASS: {tests} exhaustive membership/basis comparisons, {checked} predicted-basis deletion tests; exact overlap counts n<=8 for {len(configs)} configurations')

if __name__ == '__main__':
    main()
