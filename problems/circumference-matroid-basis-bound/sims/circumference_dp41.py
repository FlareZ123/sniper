"""Exact circumference-four/five extremal basis counts from classified types.
The mathematical proof is in review-agent41.md and circumference-five-agent41.md.
No external dependencies. Integer arithmetic; small constant-dimensional
weight enumerations are intended as an exact algorithm, not a fast large-n code.
"""
from functools import lru_cache, reduce
from itertools import combinations
from math import comb, prod
from operator import xor
import argparse


def partitions(total, length):
    """All ordered nonnegative vectors with given sum."""
    if length == 1:
        yield (total,)
        return
    for a in range(total + 1):
        for tail in partitions(total - a, length - 1):
            yield (a,) + tail


def binary_bases(columns, rank):
    result = []
    for inds in combinations(range(len(columns)), rank):
        basis = [0]*rank
        for i in inds:
            x = columns[i]
            while x:
                j = x.bit_length() - 1
                if basis[j]:
                    x ^= basis[j]
                else:
                    basis[j] = x
                    break
            if not x:
                break
        else:
            result.append(inds)
    return tuple(result)


CUBE = binary_bases(tuple(8+i for i in range(8)), 4)
CUBE_B = tuple(tuple(i-1 for i in inds) for inds in CUBE if 0 not in inds)
CUBE_A = tuple(tuple(i-1 for i in inds if i) for inds in CUBE if 0 in inds)
SPIKE = binary_bases(tuple(2**i for i in range(5)) + tuple(31 ^ (2**i) for i in range(5)), 5)
assert (len(CUBE), len(CUBE_B), len(CUBE_A), len(SPIKE)) == (56,28,28,176)


def polynomial(bases, w):
    return sum(prod(w[i] for i in b) for b in bases)


@lru_cache(None)
def page(q, s):
    """Balanced single-choice count P and double-page count Q."""
    if q <= 0 or s < q:
        return 0, 0
    a, j = divmod(s, q)
    p = a**(q-j)*(a+1)**j
    assert p*(s-q) % 2 == 0
    return p, p*(s-q)//2


@lru_cache(None)
def cube_book_coeff(t, p, q):
    """Maximum of p*B(w)+q*A(w) for seven cube weights totalling t."""
    return max(p*polynomial(CUBE_B,w)+q*polynomial(CUBE_A,w) for w in partitions(t,7))


@lru_cache(None)
def spike_coeff(m):
    return max(polynomial(SPIKE,w) for w in partitions(m,10))


@lru_cache(None)
def component4(m,k):
    if k <= 3:
        return comb(m,k)
    if k == 4 and m in (7,8,9):
        return {7:28,8:56,9:84}[m]
    return page(k-1,m)[1]


@lru_cache(None)
def component5(m,k):
    if k <= 4:
        return comb(m,k)
    ans = page(k-1,m)[1]
    if k == 5:
        ans = max(ans,spike_coeff(m))
    # Central uniform rank three, one spine. P and Q count page selections.
    a = k-3
    for t in range(m-a+1):
        p,q = page(a,m-t)
        ans = max(ans,p*comb(t,3)+q*comb(t,2))
    # Central affine cube, with distinguished point 0, one spine.
    a = k-4
    for t in range(m-a+1):
        p,q = page(a,m-t)
        ans = max(ans,cube_book_coeff(t,p,q))
    # Two distinct spine points in a central uniform rank-two matroid.
    for a in range(1,k-2):
        b = k-2-a
        for s in range(a,m-b+1):
            p,q = page(a,s)
            for z in range(b,m-s+1):
                t = m-s-z
                pp,qq = page(b,z)
                ans = max(ans,p*pp*comb(t,2)+t*(q*pp+p*qq)+q*qq)
    return ans


@lru_cache(None)
def extremal(n,r,circumference):
    if r == 0:
        return int(n == 0)  # auxiliary DP feasibility convention
    component = component4 if circumference == 4 else component5
    return max(component(m,k)*extremal(n-m,r-k,circumference)
               for k in range(1,r+1) for m in range(k,n-r+k+1))


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('n',type=int)
    ap.add_argument('r',type=int)
    ap.add_argument('--circumference',type=int,choices=(4,5),default=4)
    args = ap.parse_args()
    assert args.n >= args.r >= 1
    print(extremal(args.n,args.r,args.circumference))
