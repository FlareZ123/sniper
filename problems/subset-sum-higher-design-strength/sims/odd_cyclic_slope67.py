#!/usr/bin/env python3
"""Exact diagnostic for the oblique slope count; proof is analytic."""
from math import isqrt, comb


def prime(p):
    return p >= 2 and all(p % q for q in range(2, isqrt(p) + 1))


def formula(p, s, r, d):
    total = 0
    for u in range(1, p):
        t = d * u % p
        ell = (t + u) % p
        L = s + (r - t - u) // p
        assert L >= -2
        total += (r + 1 - ell) * (L + 1) * (L + 2) // 2
    return total % p


def literal(p, k):
    ans = [0] * p
    for u in range(1, k):
        if u % p == 0:
            continue
        for t in range(1, k-u+1):
            d = t * pow(u, -1, p) % p
            if 1 <= d < p-1:
                ans[d] += k-t-u+1
    return [v % p for v in ans]


def main():
    total = literals = 0
    for p in range(5, 60):
        if not prime(p):
            continue
        survivors = []
        for s in range(p):
            for r in range(p):
                values = [formula(p, s, r, d) for d in range(1,p-1)]
                assert (6*sum(values)-(r+1)*(6*s*s-6*r*s+r*(r-1)))%p == 0
                assert (4*values[0]-(2*(r+1)*s*(r-s)+s+r*r-r%2))%p == 0
                if r <= (p-1)//2:
                    assert (8*values[-1]-s*(4*(r+1)*(r-s)-1))%p == 0
                if not any(values):
                    survivors.append(p*s+r)
                total += 1
        assert survivors == [0,1,p*p-3,p*p-2,p*p-1], (p,survivors)
        if p <= 13:
            for k in range(2, 2*p*p):
                s,r = divmod(k,p)
                exact = literal(p,k)
                for d in range(1,p-1):
                    assert exact[d] == formula(p,s,r,d), (p,k,d)
                    literals += 1
    print(f'{total} digit profiles; {literals} literal slope counts; PASS')


if __name__ == '__main__':
    main()
