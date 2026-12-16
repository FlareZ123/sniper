#!/usr/bin/env python3
"""Exact diagnostics for the central C3/C4 rigidity and C8 obstruction.
The manuscript proves the unbounded statements; this is a finite cross-check.
Only Python standard-library integer arithmetic is used.
"""
from functools import lru_cache
from itertools import product
from math import comb


def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for a in range(n + 1):
        for b in compositions(n - a, k - 1):
            yield (a,) + b


def central_c3(counts, r):
    a, b, c = counts
    out = [0, 0, 0]
    for j in range(b + 1):
        for k in range(c + 1):
            i = r - j - k
            if 0 <= i <= a:
                out[(j + 2*k) % 3] += comb(a, i)*comb(b, j)*comb(c, k)
    return out


@lru_cache(maxsize=None)
def signs(pos, neg):
    """Coefficients of (1+z)^pos (1-z)^neg, by Newton recurrence."""
    n = pos + neg
    a = [1]
    if n:
        a.append(pos-neg)
    for j in range(1, n):
        num = (pos-neg)*a[j]-(n-j+1)*a[j-1]
        q, rem = divmod(num, j+1)
        assert rem == 0
        a.append(q)
    return tuple(a)


@lru_cache(maxsize=None)
def gaussian_coeffs(counts):
    a, b, c, d = counts
    A, B = signs(a, c), signs(b, d)
    re = [0]*(a+b+c+d+1)
    im = re.copy()
    for i, x in enumerate(A):
        for j, y in enumerate(B):
            if j % 4 == 0:
                re[i+j] += x*y
            elif j % 4 == 1:
                im[i+j] += x*y
            elif j % 4 == 2:
                re[i+j] -= x*y
            else:
                im[i+j] -= x*y
    return tuple(zip(re, im))


def central_c8(counts, r):
    A = gaussian_coeffs(counts[::2])
    B = gaussian_coeffs(counts[1::2])
    out = [0]*4  # basis 1, zeta, zeta^2, zeta^3; zeta^4=-1
    for j in range(max(0, r-len(A)+1), min(r, len(B)-1)+1):
        a, b = A[r-j]
        c, d = B[j]
        for s, x in ((j, a*c-b*d), (j+2, a*d+b*c)):
            out[s % 4] += x if (s//4) % 2 == 0 else -x
    return tuple(out)


def v2(x):
    if x == 0:
        return 10**9
    x = abs(x)
    return (x & -x).bit_length()-1


def verify():
    c3_n = c4_n = c8_n = c8_bad = c8_zero = val_n = 0
    for r in range(1, 41):
        # S3 acts on all C3 counts, preserving the vanishing condition.
        for a,b,c in compositions(2*r,3):
            if not a <= b <= c:
                continue
            out = central_c3((a,b,c),r)
            pred = a == b and a % 2 == 1 and c == a+1
            assert (len(set(out)) == 1) == pred, (r,a,b,c,out)
            c3_n += 1
    for r in range(1, 25):
        for a,b,c,d in compositions(2*r,4):
            if (b+d) % 2 != 1 or a < c or b < d:
                continue
            x = gaussian_coeffs((a,b,c,d))[r]
            pred = a == c+1 and b == d+1 and c % 2 == d % 2 == 1
            assert (x == (0,0)) == pred, (r,a,b,c,d,x)
            if r % 2 == 0:
                assert min(map(v2,x)) == r.bit_count()-1
            c4_n += 1
    # The lower valuation bound, including all odd and even central lengths.
    for u in range(1, 19):
        for n in (2*u-1,2*u):
            for counts in compositions(n,4):
                x = gaussian_coeffs(counts)[u]
                assert min(map(v2,x)) >= u.bit_count()-1, (u,counts,x)
                val_n += 1
    # Every lift of the normalized C4 profiles, no sampling.
    for r in range(3, 20, 2):
        for a in range(1,r-1,2):
            b = r-1-a
            n4 = (a+1,b+1,a,b)
            allowed = a % 4 == b % 4 == 3
            for u in product(*(range(c+1) for c in n4)):
                n8 = u+tuple(c-x for c,x in zip(n4,u))
                x = central_c8(n8,r)
                c8_n += 1
                c8_zero += not any(x)
                if not allowed:
                    assert any(x), (r,n8,x)
                    c8_bad += 1
    print('PASS',f'C3 profiles={c3_n}',f'C4 profiles={c4_n}',
          f'Gaussian valuation profiles={val_n}',f'C8 lifts={c8_n}',
          f'C8 excluded-profile lifts={c8_bad}',f'C8 zero coefficients={c8_zero}')

if __name__ == '__main__':
    verify()
