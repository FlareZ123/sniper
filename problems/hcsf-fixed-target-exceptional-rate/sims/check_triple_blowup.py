"""Universal lift rank for r-1 doubles and one triple.
No graph enumeration; original y coordinates, exact modular elimination.
The analytic rank upper bound in the accompanying manuscript is separate.
"""
from functools import lru_cache
from collections import defaultdict, Counter
from math import factorial

P = 1000000007

@lru_cache(None)
def parts(n, least=1):
    if n == 0:
        return ((),)
    return tuple((a,) + p for a in range(least, n+1)
                 for p in parts(n-a, a))

@lru_cache(None)
def coeff(m, n):
    """[w^n](1 + sum y_j*w^j)^m as sparse coefficient dictionary."""
    out = {}
    for a in parts(n):
        if len(a) <= m:
            z = factorial(m) // factorial(m-len(a))
            for k in Counter(a).values():
                z //= factorial(k)
            out[a] = z % P
    return out

def mul(d, e):
    out = defaultdict(int)
    for a, x in d.items():
        for b, y in e.items():
            c = tuple(sorted(a+b))
            out[c] = (out[c] + x*y) % P
    return out

def rank(r):
    n = 2*r+1
    cols = parts(n)
    basis = {}
    # a is the special class weight; b lists positive double-class weights.
    for a in range(n+1):
        for b in parts(n-a):
            if len(b) > r-1:
                continue
            d = coeff(3, a)
            for s in b:
                d = mul(d, coeff(2, s))
            v = [d.get(c, 0) for c in cols]
            for i, w in basis.items():
                z = v[i]
                if z:
                    v = [(x-z*y) % P for x, y in zip(v, w)]
            for i, x in enumerate(v):
                if x:
                    basis[i] = [y*pow(x, -1, P) % P for y in v]
                    break
    return len(basis), len(cols)

if __name__ == "__main__":
    for r in range(1, 9):
        got, cap = rank(r)
        assert got == cap-2, (r, got, cap)
        print(f"r={r}, n={2*r+1}: rank {got}/{cap}")
