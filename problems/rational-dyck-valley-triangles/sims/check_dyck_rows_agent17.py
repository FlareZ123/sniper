"""Independent exact regression for integer-slope reduction and row formulas.

No third-party packages required.  The proof is in review-b-and-real-roots-agent17.md.
"""
from collections import defaultdict
from math import comb, gcd, factorial
from fractions import Fraction


def literal_rows(B, A):
    if B < A:
        return literal_rows(A, B)
    # Interior vertices ordered by x; last gap has no restriction marking.
    verts = [(0, 0)] + [(x, y) for x in range(1, B)
                       for y in range(1, A) if A*x <= B*y] + [(B, A)]
    H = {(0, 0): {(0, 0): 1}}
    F = {(0, 0): {(0, 0): 1}}
    for x, y in verts[1:]:
        end = (x, y) == (B, A)
        hs, fs = defaultdict(int), defaultdict(int)
        for (u, v), p in F.items():
            d, e = x-u, y-v
            if min(d, e) <= 0:
                continue
            for (s, j), c in p.items():
                fs[s+min(d,e), j+int(not end)] += c
            if min(d, e) == 1:
                for (i, j), c in H[u, v].items():
                    hs[i+int(not end), j+int(not end and d+e>2)] += c
        H[x, y], F[x, y] = hs, fs
    return ({(i,j): c for (i,j),c in H[B,A].items() if c},
            {(s-1,j): c for (s,j),c in F[B,A].items() if c})


def cp(u, p):
    if u == p == 0:
        return 1
    return comb(u-1, p-1) if 1 <= p <= u else 0


def product_coeff(U, V, k):
    return sum((Fraction(cp(U,p)*cp(V,k-p),factorial(p)*factorial(k-p))
                for p in range(k+1)), Fraction())


def predicted(B, A):
    assert B >= A
    if B == A == 1:
        return {(0,0): 1}, {(0,0): 1}
    if B % A == 0:
        B += 1
    assert gcd(B,A)==1
    H, F = {}, {}
    for i in range(A):
        m = i+1
        U, V = B-m, A-m
        for j in range(i+1):
            k = j+1
            h = Fraction(factorial(m),m*factorial(m-k))*product_coeff(U,V,k)
            assert h.denominator == 1
            if h:
                H[i,j] = int(h)
        for j in range(i+1):
            m2 = j+1
            f = Fraction(comb(i,j),m2)*sum(
                Fraction(factorial(m2),factorial(m2-k))*product_coeff(U,V,k)
                for k in range(m2+1))
            assert f.denominator == 1
            if f:
                F[i,j] = int(f)
    return H, F


def run():
    rectangles = rows = 0
    for A in range(1, 13):
        for B in range(A, 31):
            if gcd(B,A) != 1 and B % A:
                continue
            h, f = literal_rows(B,A)
            assert (h,f)==predicted(B,A),(B,A)
            if B % A == 0:
                assert (h,f)==literal_rows(B+1,A),(B,A,'shift')
            for i in range(A):
                hr=[h.get((i,j),0) for j in range(i+1)]
                fr=[f.get((i,j),0) for j in range(i+1)]
                assert fr==[sum(hr[k]*comb(i-k,j-k) for k in range(j+1))
                            for j in range(i+1)]
                for r in (hr,fr):
                    for j in range(1,i):
                        assert r[j]**2*comb(i,j-1)*comb(i,j+1)>=r[j-1]*r[j+1]*comb(i,j)**2
                rows += bool(sum(hr))
            rectangles += 1
    print(f'PASS: {rectangles} rectangles, {rows} nonzero h rows; exact integer-slope shift, h/f formulas, transform, ULC')

if __name__ == '__main__':
    run()
