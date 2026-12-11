"""Exact corner-distribution check for Alexandersson-Panova Open Problem 15.
No external packages. The all-order proof is analytic; these are cross-checks.
"""
from itertools import product
from math import comb


def formula(n):
    return [k*comb(n,k)**2 + 2*comb(n,k)*comb(n-1,k)
            - comb(2*n,2*k) for k in range(n+1)]


def brute(n):
    out = [0]*(n+1)
    for a in product(range(n),repeat=n):
        if any(a[i]-1>a[(i+1)%n] for i in range(n)):
            continue
        k = sum(a[i]<n-1 and a[(i+1)%n]>=a[i] for i in range(n))
        out[k] += 1
    return out


def transfer(n):
    # Count closed walks with k eligible corners in the n-height automaton.
    # Keep coefficients in w instead of specializing w=2. Prefix sums across
    # source heights implement all nondecreasing transitions in O(n^4).
    out = [0]*(n+1)
    for start in range(n):
        d = [[0]*(n+1) for _ in range(n)]
        d[start][0] = 1
        for step in range(n):
            e = [[0]*(n+1) for _ in range(n)]
            prefix = [0]*(n+1)
            for j in range(n):
                if j<n-1:
                    for k in range(step+1):
                        prefix[k] += d[j][k]
                        e[j][k] += d[j+1][k]
                else:
                    for k in range(step+1):
                        e[j][k] += d[j][k]
                for k in range(step+1):
                    e[j][k+1] += prefix[k]
            d = e
        for k in range(n+1):
            out[k] += d[start][k]
    return out


def main():
    expected = [1,9,65,449,3009,19721,127105,808705,5093249,31815433]
    got = []
    for n in range(1,31):
        f = formula(n)
        assert f == transfer(n), (n,f,transfer(n))
        if n<=6:
            assert f == brute(n), (n,f,brute(n))
        # Unmarked source Lemma 5, and the number of marked diagrams.
        assert sum(f) == (n+2)*comb(2*n-1,n-1)-2**(2*n-1)
        v = sum(c*2**k for k,c in enumerate(f))
        got.append(v)
        if n<=10: print(n,f,v)
    assert got[:10] == expected
    print('PASS: brute n=1..6; full corner polynomials and unmarked count n=1..30')


if __name__ == '__main__':
    main()
