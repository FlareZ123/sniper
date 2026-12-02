#!/usr/bin/env python3
"""Exact diagnostics for the near-maximal occurrence manuscript.

Python 3 standard library, no external input. Counts are integers or Fractions.
The asymptotic statements are proved analytically, not inferred from these tests.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import permutations
from math import comb, factorial, prod


def standardize(xs):
    order = {x: i + 1 for i, x in enumerate(sorted(xs))}
    return tuple(order[x] for x in xs)


def nonoverlap(v):
    d = len(v)
    return all(standardize(v[:-s]) != standardize(v[s:]) for s in range(1, d-1))


def endpoint(v):
    a, b = v[0], v[-1]
    if a > b:
        a, b = b, a
    return a-1, len(v)-b, b-a


def cluster_volumes(p, q, ell, K):
    """Independent exact beta integration of the polynomial Volterra kernel."""
    f = {0: Q(1)}
    out = [Q(1)]
    for _ in range(K):
        g = defaultdict(Q)
        for i, a in f.items():
            c = a * Q(factorial(i+p), factorial(i+p+ell)*factorial(p)*factorial(q))
            for j in range(q+1):
                g[i+p+ell+j] += c * (-1)**j * comb(q,j)
        f = {i: a for i, a in g.items() if a}
        out.append(sum((a / (i+1) for i,a in f.items()), Q(0)))
    return out


def marked_coefficients(h, s, n):
    """Exact E binom(X,j), using a sequence of positive-length marked blocks."""
    K = (n-1)//s if n else 0
    if n == 0:
        return [Q(1)]
    out = []
    for j in range(K+1):
        m = n-s*j
        a = [Q(1)] + [Q(0)]*j
        for _ in range(m):
            a = [sum((a[i-k]*h[k] for k in range(i+1)), Q(0)) for i in range(j+1)]
        out.append(a[j])
    return out


def compositions(n):
    if n == 0:
        yield ()
        return
    for mask in range(1 << (n-1)):
        parts = []
        last = 0
        for i in range(1,n):
            if mask & (1 << (i-1)):
                parts.append(i-last)
                last = i
        yield tuple(parts+[n-last])


def exact_runs(parts):
    """Inclusion-exclusion on missing descents at the specified run boundaries."""
    k = len(parts)
    n = sum(parts)
    ans = 0
    for mask in range(1 << (k-1)):
        groups = [parts[0]]
        for i,x in enumerate(parts[1:]):
            if mask & (1 << i):
                groups[-1] += x
            else:
                groups.append(x)
        ans += (-1)**mask.bit_count() * (factorial(n)//prod(factorial(x) for x in groups))
    return ans


def run_lengths(pi):
    lens = [1]
    for a,b in zip(pi,pi[1:]):
        if a < b:
            lens[-1] += 1
        else:
            lens.append(1)
    return lens


def main():
    ps = {d: [v for v in permutations(range(1,d+1)) if nonoverlap(v)] for d in range(3,6)}
    H = {endpoint(v): cluster_volumes(*endpoint(v), 4) for vv in ps.values() for v in vv}
    assert H[(0,1,1)] == [Q(1, 2**k*factorial(k)*(2*k+1)) for k in range(5)]
    checks = countchecks = runchecks = upperchecks = 0
    for n in range(1,9):
        fact = factorial(n)
        direct = defaultdict(Counter)
        direct_runs = defaultdict(Counter)
        for pi in permutations(range(1,n+1)):
            for d, vv in ps.items():
                if d > n:
                    continue
                hits = Counter(standardize(pi[i:i+d]) for i in range(n-d+1))
                for v,c in hits.items():
                    if v in vv:
                        direct[v][c] += 1
            lens = run_lengths(pi)
            for q in range(1,5):
                r = sum(max(0,L-q) for L in lens)
                k = sum(L >= q for L in lens)
                direct_runs[q][r,k] += 1
        for d, vv in ps.items():
            for v in vv:
                obs = direct[v]
                obs[0] = fact-sum(obs.values())
                marks = marked_coefficients(H[endpoint(v)], d-1, n)
                K = len(marks)-1
                for j, a in enumerate(marks):
                    assert a*fact == sum(comb(r,j)*c for r,c in obs.items() if r>=j), (n,v,j)
                    checks += 1
                for r in range(K+1):
                    count = fact*sum(((-1)**(j-r)*comb(j,r)*marks[j] for j in range(r,K+1)),Q(0))
                    assert count == obs[r], (n,v,r,count,obs[r])
                    countchecks += 1
        exact = defaultdict(Counter)
        for parts in compositions(n):
            c = exact_runs(parts)
            assert c >= 0
            for q in range(1,5):
                r = sum(max(0,L-q) for L in parts)
                k = sum(L>=q for L in parts)
                exact[q][r,k] += c
        for q in range(1,5):
            assert exact[q] == direct_runs[q], (n,q)
            runchecks += len(exact[q])
            for (r,k),c in exact[q].items():
                if k == 0:
                    continue
                e = n-r-q*k
                assert e >= 0
                upper = comb(k+e,e) * (fact//factorial(n-e)) * k**(n-e)
                assert c <= upper
                upperchecks += 1
    print('PASS:',checks,'marked moments;',countchecks,'binomial inversions;',runchecks,'exact run-profile cells;',upperchecks,'run-profile upper bounds; 132 closed cluster formula through k=4')


if __name__ == '__main__':
    main()
