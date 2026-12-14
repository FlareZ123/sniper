"""Exact F2 alternating 3-space Burnside sums via rational canonical classes.
No sampling. Independent rank-one fixed-subspace formula and class-size audit.
Usage: python alternating_rank1_29.py 3 12 (inclusive n range).
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from fractions import Fraction
import sys
import time


def poly_mod(a, f):
    while a and a.bit_length() >= f.bit_length():
        a ^= f << (a.bit_length() - f.bit_length())
    return a


def poly_mul(a, b):
    c = 0
    while b:
        if b & 1:
            c ^= a
        a <<= 1
        b >>= 1
    return c


def poly_gcd(a, b):
    while b:
        a, b = b, poly_mod(a, b)
    return a


def irreducible(f):
    n = f.bit_length() - 1
    if n == 1:
        return True
    x = 2
    for k in range(1, n + 1):
        x = poly_mod(poly_mul(x, x), f)
        if k <= n // 2 and poly_gcd(x ^ 2, f) != 1:
            return False
    return x == 2


@lru_cache(None)
def partitions(n, cap=None):
    if n == 0:
        return ((),)
    if cap is None:
        cap = n
    return tuple((a,) + p for a in range(min(n, cap), 1 - 1, -1)
                 for p in partitions(n-a, a))


def all_types(n, polys, start=0):
    if n == 0:
        yield ()
        return
    for i in range(start, len(polys)):
        e, f = polys[i]
        if e > n:
            break
        for m in range(1, n // e + 1):
            for p in partitions(m):
                for tail in all_types(n-e*m, polys, i+1):
                    yield ((e, f, p),) + tail


@lru_cache(None)
def gaussian(n, d, q=2):
    if d < 0 or d > n or n < 0:
        return 0
    d = min(d, n-d)
    a = b = 1
    for j in range(1, d+1):
        a *= q**(n-d+j)-1
        b *= q**j-1
    assert a % b == 0
    return a // b


def gl_size(n, q=2):
    a = 1
    for i in range(n):
        a *= q**n - q**i
    return a


def centralizer(typ):
    size = 1
    for e, f, p in typ:
        end = e * sum(sum(a >= j for a in p)**2 for j in range(1, p[0]+1))
        m = Counter(p)
        den = sum(e*b*(b+1)//2 for b in m.values())
        c = 1 << (end-den)
        for b in m.values():
            for j in range(1, b+1):
                c *= (1 << (e*j))-1
        size *= c
    return size


def representative(typ):
    cols = []
    for e, f, p in typ:
        for a in p:
            h = 1
            for _ in range(a):
                h = poly_mul(h, f)
            m = a*e
            off = len(cols)
            cols.extend(1 << (off+j+1) for j in range(m-1))
            cols.append((h ^ (1 << m)) << off)
    return cols


def wedge(cols):
    n = len(cols)
    pairs = list(combinations(range(n), 2))
    ind = {p:i for i,p in enumerate(pairs)}
    ones = [tuple(i for i in range(n) if c >> i & 1) for c in cols]
    result = []
    for a,b in pairs:
        col = 0
        for i in ones[a]:
            for j in ones[b]:
                if i != j:
                    col ^= 1 << ind[(min(i,j),max(i,j))]
        result.append(col)
    return result


def apply(A, b):
    c = 0
    while b:
        bit = b & -b
        c ^= A[bit.bit_length()-1]
        b ^= bit
    return c


def compose(A, B):
    return [apply(A, b) for b in B]


def nullity(cols):
    piv = [0] * len(cols)
    rank = 0
    for x in cols:
        while x:
            i = x.bit_length()-1
            if piv[i]:
                x ^= piv[i]
            else:
                piv[i] = x
                rank += 1
                break
    return len(cols) - rank


def fixed3(T):
    M = len(T)
    I = [1 << i for i in range(M)]
    A = [x^y for x,y in zip(T,I)]
    A2 = compose(A,A)
    A3 = compose(A,A2)
    k1, k2, k3 = map(nullity, (A,A2,A3))
    v1, v2, v3 = k1, k2-k1, k3-k2
    assert v1 >= v2 >= v3 >= 0
    answer = gaussian(v1, 3)
    if v1 >= 2 and v2 >= 1:
        answer += (1 << (v1-2))*gaussian(v1-1,1)*gaussian(v2,1)
    if v3 >= 1:
        answer += (1 << (v1+v2-2))*gaussian(v3,1)
    T2 = compose(T,T)
    T3 = compose(T,T2)
    kq = nullity([a^b^c for a,b,c in zip(T2,T,I)])
    assert kq % 2 == 0
    answer += gaussian(v1,1)*gaussian(kq//2,1,4)
    for cols in ([a^b^c for a,b,c in zip(T3,T,I)],
                 [a^b^c for a,b,c in zip(T3,T2,I)]):
        k = nullity(cols)
        assert k % 3 == 0
        answer += gaussian(k//3,1,8)
    return answer


def fixed_square_zero(M, r, d, q=2):
    k = M-r
    return sum(gaussian(r,j,q)*gaussian(k-j,d-2*j,q)*q**(j*(k-d+j))
               for j in range(min(r,d//2)+1) if 0 <= d-2*j <= k-j)


def run(n, polys):
    M = n*(n-1)//2
    order = gl_size(n)
    grass = gaussian(M,3)
    rank1_expected = ((1<<n)-1)*((1<<(n-1))-1)*fixed_square_zero(M,n-2,3)
    total, non_scalar, r1, classes = 0, 0, 0, 0
    for typ in all_types(n, polys):
        classes += 1
        cent = centralizer(typ)
        assert order % cent == 0
        size = order // cent
        total += size
        if typ == ((1,3,(1,)*n),):
            continue
        T = wedge(representative(typ))
        f = fixed3(T)
        non_scalar += size*f
        if typ == ((1,3,(2,)+(1,)*(n-2)),):
            assert f == fixed_square_zero(M,n-2,3)
            r1 += size*f
    assert total == order
    assert r1 == rank1_expected
    assert (grass + non_scalar) % order == 0
    orbits = (grass+non_scalar)//order
    ratio = Fraction(non_scalar-r1,r1)
    print(n, classes, orbits, non_scalar, r1, f'{float(ratio):.12g}',
          sep=',', flush=True)


def main(lo=3, hi=12):
    start = time.monotonic()
    polys = [(e,f) for e in range(1,hi+1)
             for f in range((1<<e)+1,1<<(e+1),2) if irreducible(f)]
    print('n,classes,orbits,non_scalar_fixed_sum,rank1_fixed_sum,other_over_rank1',flush=True)
    for n in range(lo,hi+1):
        run(n,polys)
    print('elapsed_seconds',time.monotonic()-start,flush=True)

if __name__ == '__main__':
    main(*map(int,sys.argv[1:]))
