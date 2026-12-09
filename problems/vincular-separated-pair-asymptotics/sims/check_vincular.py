#!/usr/bin/env python3
"""Independent exact checks for the running-minimum generating function."""
from collections import defaultdict
from itertools import permutations
from math import comb
import argparse

def egf_counts(N):
    T = [[0] * (N + 1) for _ in range(N + 1)]
    T[0][0] = 1
    for n in range(1, N + 1):
        for k in range(1, n + 1):
            T[n][k] = k * (T[n-1][k] + T[n-1][k-1])
    c = [0] * (N + 1)
    a = [1] + [0] * N
    for n in range(1, N + 1):
        c[n] = sum(T[i][k] * (T[n-1-i][k] + T[n-1-i][k+1])
                   for i in range(n) for k in range(min(i, n-1-i) + 1))
        a[n] = sum(comb(n-1,k-1) * c[k] * a[n-k] for k in range(1,n+1))
    return a, c

def insertion_counts(N, pattern):
    if N == 0:
        return [1]
    cur = {(2,1):1}
    counts = [1,1]
    for n in range(1,N):
        nxt = defaultdict(int)
        for (m,x), v in cur.items():
            for j in range(1,n+2):
                mp = m + (j <= m)
                xp = x + (j <= x)
                if xp < j:
                    if xp > mp:
                        continue
                    newm = min(mp,j) if pattern == '12-34' else mp
                else:
                    newm = mp if pattern == '12-34' else min(mp,xp)
                nxt[newm,j] += v
        cur = nxt
        counts.append(sum(cur.values()))
    return counts

def literal_counts(N, pattern):
    counts = []
    for n in range(N+1):
        total = 0
        for p in permutations(range(n)):
            ok = True
            for i in range(n-3):
                first = p[i] < p[i+1] if pattern == '12-34' else p[i] > p[i+1]
                if not first:
                    continue
                for j in range(i+2,n-1):
                    if max(p[i],p[i+1]) < p[j] < p[j+1]:
                        ok = False
                        break
                if not ok:
                    break
            total += ok
        counts.append(total)
    return counts

def main():
    p = argparse.ArgumentParser()
    p.add_argument('--max-n', type=int, default=80)
    p.add_argument('--brute-n', type=int, default=9)
    args = p.parse_args()
    assert 0 <= args.brute_n <= args.max_n
    a, c = egf_counts(args.max_n)
    published = [1,1,2,6,23,107,585,3669,25932,203768,1761109,16595757,
                 169287873,1857903529,21823488238,273130320026,
                 3627845694283,50962676849199,754814462534449,
                 11754778469338581,191998054346198680]
    assert a[:len(published)] == published[:len(a)]
    for pattern in ('12-34','21-34'):
        assert insertion_counts(args.max_n,pattern) == a
        assert literal_counts(args.brute_n,pattern) == a[:args.brute_n+1]
        print(f'{pattern}: insertion through n={args.max_n}, literal through n={args.brute_n}: PASS')
    print('a[0:11] =', a[:11])
    print('log EGF counts c[1:11] =',c[1:11])
    print('a[max_n] =', a[-1])

if __name__ == '__main__':
    main()
