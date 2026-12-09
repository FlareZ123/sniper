"""Finite diagnostics for short-displacement bounds; not a proof.
Run python check_short79.py [max_length] (default 7).
"""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb, factorial as fac
from sys import argv


def carries(c):
    q = [0]
    for x in c:
        q.append(max(0, q[-1] + x - 1))
    return q


@lru_cache(None)
def moves(c):
    n = len(c)
    q = carries(c)
    h = max((i for i, x in enumerate(c, 1) if x == 1), default=0)
    out = []
    for j in range(1, n + 1):
        x = c[j-1]
        if not ((x == 1 and j == h) or (x == 2 and j > h)):
            continue
        b = next((i for i in range(j, n+1) if q[i] == 0), n+q[-1])
        d = b-j
        if d <= 3:
            cc = list(c)
            cc[j-1] -= 1
            out.append((d, j, tuple(cc)))
    return out


def histories(c):
    if not any(c):
        yield (), ()
    for d, j, cc in moves(c):
        for ds, js in histories(cc):
            yield (d,) + ds, (j,) + js


def test(nmax):
    nstates = nhist = nwords = nshort = npure = 0
    for n in range(nmax+1):
        for c in product(range(3), repeat=n):
            q = carries(c)
            if max(q) > 3 or any(q[i] + c[i] == 0 for i in range(n)):
                continue
            nstates += 1
            e = q[-1]
            a = {j for j in range(1,n+1) if c[j-1] == 2 and q[j] == 1}
            b = {j for j in range(1,n+1) if c[j-1] == 2 and q[j] == 2}
            cc = {j for j in range(1,n+1) if c[j-1] == 2 and q[j] == 3}
            f = {j for j in b if j > 1 and c[j-2] > 0 and q[j-1] == 1}
            r = b-f
            s = [{j for j in range(1,n+1) if c[j-1] == 1 and q[j] == i}
                 for i in range(4)]
            A,F,R,C = map(len, (a,f,r,cc))
            S0,S1,S2,S3 = map(len,s)
            t = A+F+R+C
            h = (sum(c)-e+1)//2
            counts = Counter()
            for ds,js in histories(c):
                nhist += 1
                counts[ds] += 1
                dd = {j: tuple(d for d,k in zip(ds,js) if k == j)
                      for j in range(1,n+1)}
                low = {j for j in f if dd[j] == (1,0)}
                assert all(dd[j] in ((1,0),(3,0)) for j in a)
                assert all(dd[j] in ((2,1),(1,0)) for j in f)
                assert all(dd[j] == (2,1) for j in r)
                assert all(dd[j] == (3,2) for j in cc)
                assert {j for j in a|s[1] if dd[j][0] == 3} == {j-1 for j in low}
                for i in (0,2,3):
                    assert all(dd[j] == (i,) for j in s[i])
                assert all(dd[j] in ((1,),(3,)) for j in s[1])
            for ds,m in counts.items():
                nwords += 1
                k = ds.count(2) - R-C-S2
                assert 0 <= k <= F
                l = F-k
                E = comb(F,k)*fac(R+C+S2+k)*fac(A+S0+l)//(fac(S0)*fac(S2))
                U = t+S1+S3
                den = min(fac(S3+i)*fac(S1-i) for i in range(max(0,l-A),min(l,S1)+1))
                O = comb(F,k)*fac(C+S3+l)*fac(U-C-S3-l)//den
                assert m <= min(E,O), (c,ds,m,E,O)
                if max(ds, default=0) <= 2:
                    assert m <= fac(h), (c,ds,m,h)
                    nshort += 1
                if not any(s):
                    assert m <= fac(h), (c,ds,m,h)
                    npure += 1
        print(n,nstates,nhist,nwords,nshort,npure,flush=True)
    print('PASS: states histories words D<=2 words pure words')

if __name__ == '__main__':
    test(int(argv[1]) if len(argv)>1 else 7)
