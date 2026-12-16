"""Exact diagnostics for the analytic S_(1,k,l) sum-reconstruction proof.
Requires numpy. No finite computation is a premise of the theorem.
"""
from collections import Counter
from math import gcd
import numpy as np


def incidence(arms):
    n = 1 + sum(arms)
    center = np.array([1], dtype=np.int64)
    for length in arms:
        center = np.convolve(center, np.ones(length + 1, dtype=np.int64))
    columns = [center]
    for a, length in enumerate(arms):
        others = np.array([1], dtype=np.int64)
        for b, other in enumerate(arms):
            if a != b:
                others = np.convolve(others, np.ones(other + 1, dtype=np.int64))
        for i in range(1, length + 1):
            columns.append(np.convolve(np.ones(length-i+1, dtype=np.int64),
                                       np.r_[np.ones(i, dtype=np.int64), others]))
    return np.array([np.pad(c, (0, n-len(c))) for c in columns]).T


def brute_incidence(arms):
    n = 1 + sum(arms)
    adj = [0]*n
    index = 1
    for length in arms:
        parent = 0
        for _ in range(length):
            adj[parent] |= 1 << index
            adj[index] |= 1 << parent
            parent = index
            index += 1
    m = np.zeros((n, n), dtype=np.int64)
    for s in range(1, 1 << n):
        visited = frontier = s & -s
        while frontier:
            bit = frontier & -frontier
            frontier ^= bit
            extra = adj[bit.bit_length()-1] & s & ~visited
            visited |= extra
            frontier |= extra
        if visited == s:
            k = s.bit_count()-1
            for i in range(n):
                if s >> i & 1:
                    m[k, i] += 1
    return m


def mod_nullspace(matrix, p=1009):
    A = matrix.copy() % p
    n = A.shape[1]
    pivots = []
    for j in range(n):
        r = len(pivots)
        nz = np.flatnonzero(A[r:, j])
        if len(nz) == 0:
            continue
        i = r + int(nz[0])
        A[[r, i]] = A[[i, r]]
        A[r] = (A[r]*pow(int(A[r, j]), -1, p)) % p
        coeff = A[:, j].copy()
        coeff[r] = 0
        A = (A - coeff[:, None]*A[r][None, :]) % p
        pivots.append(j)
    nulls = []
    for free in set(range(n)) - set(pivots):
        v = np.zeros(n, dtype=np.int64)
        v[free] = 1
        v[pivots] = -A[:len(pivots), free] % p
        assert np.all((matrix @ v) % p == 0)
        nulls.append(v)
    return nulls


def spectrum(arms, center, leaf):
    # Path medium leaf -> root -> long leaf, plus one pendant vertex.
    left, right = arms
    w = list(reversed(left)) + [center] + list(right)
    root = len(left)
    N = len(w)
    prefix = [0]
    for b in w:
        prefix.append(prefix[-1]+b)
    out = Counter()
    for i in range(N):
        for j in range(i+1, N+1):
            out[j-i, prefix[j]-prefix[i]] += 1
            if i <= root < j:
                out[j-i+1, prefix[j]-prefix[i]+leaf] += 1
    out[1, leaf] += 1
    return out


def main():
    direct = 0
    for k in range(1, 6):
        for l in range(k, 12-k):
            A = incidence((1, k, l))
            assert np.array_equal(A, brute_incidence((1,k,l)))
            direct += 1
    checked = 0
    for k in range(4, 17, 2):
        for m in range(3):
            l = 2*k-1 + m*k*(k+1)
            A = incidence((1,k,l))
            ns = mod_nullspace(A)
            assert len(ns) <= 1
            if ns:
                v = ns[0]
                # A nonzero ternary kernel vector would need a=+/-1 and b2=-2a.
                assert v[1] != 0 and (v[3]+2*v[1]) % 1009 == 0
            checked += 1
            print('sum-positive', k, l, 'n', len(A), 'nullity mod 1009', len(ns))
    # Further positive congruences, beyond the one progression per k.
    extra = 0
    for k in range(4, 17, 2):
        for j in range(2, k//2+1):
            l = 2*j*(k+1)-3
            if gcd(k,l) != 1:
                continue
            A = incidence((1,k,l))
            ns = mod_nullspace(A)
            assert len(ns) <= 1
            if ns:
                v = ns[0]
                assert v[1] != 0 and (v[3]+2*v[1]) % 1009 == 0
            extra += 1
    shared = 0
    for k in range(2, 25):
        for l in range(k+1, 101):
            g = gcd(k,l)
            if g <= 1:
                continue
            def pat(i):
                return 1 if i % g == g-1 else (-1 if i % g == 0 else 0)
            v = np.array([0,0]+[pat(i) for i in range(1,k)]+[0]
                         +[-pat(i) for i in range(1,l)]+[0], dtype=np.int64)
            assert np.any(v) and np.all(incidence((1,k,l))@v == 0)
            shared += 1
    negative = 0
    for k in range(2, 13):
        for q in range(2, 9):
            U = [0]*(k-1)+[1]
            Ur = U[::-1]
            left, right = U[::-1], (U+[0])*(q-1)+U
            left2, right2 = Ur[::-1], (Ur+[0])*(q-1)+Ur
            assert len(right)==q*(k+1)-1 and len(left)==k
            assert (left,right)!=(left2,right2)
            assert spectrum((left,right),0,0)==spectrum((left2,right2),0,0)
            negative += 1
    print('PASS', direct, 'direct incidence cases;', checked+extra, 'modular sum-positive cases;', shared, 'shared-gcd ternary kernel pairs;', negative, 'exact full-confusable pairs')

if __name__ == '__main__':
    main()
