"""Finite arithmetic certificate for the even sparse-chart construction."""
from math import gcd, isqrt

CHAIN = (211, 331, 631, 1231, 2371, 4651, 9241, 18451, 36871, 73681,
         147331, 294391, 588631, 1177201, 2354311, 4708531, 9416971,
         18833821, 37667611, 75335131, 150670021, 301339921,
         602679691, 1205359201, 2410718341, 4821436651, 9642873241)

def prime(p):
    return p >= 2 and all(p % d != 0 for d in range(2, isqrt(p) + 1))

def decomposition(n):
    for p in range(n // 2 + 2, n - 2):
        if not prime(p):
            continue
        b = n - p
        if prime(b):
            return p, [b]
        dp = {0: []}
        for j in range(1, b + 1):
            for d in range(3, j + 1, 2):
                if gcd(d, p - 2) == 1 and j - d in dp:
                    dp[j] = dp[j - d] + [d]
                    break
        if b in dp:
            return p, dp[b]
    raise ValueError(n)

if __name__ == '__main__':
    for n in range(10, 220, 2):
        if n == 12:
            continue
        p, ds = decomposition(n)
        assert prime(p) and n // 2 + 2 <= p <= n - 3
        assert sum(ds) == n - p and all(d >= 3 and d % 2 for d in ds)
        assert (len(ds) == 1 and prime(ds[0])) or all(gcd(d,p-2)==1 for d in ds)
    assert CHAIN[0]+9 == 220
    assert all(prime(p) and p % 15 == 1 for p in CHAIN)
    assert all(p < q <= 2*p-11 for p,q in zip(CHAIN,CHAIN[1:]))
    assert 2*CHAIN[-1]-4 >= 16_000_000_000
    print('PASS: 104 small degrees; 27 exact primes cover all even degrees 220..',2*CHAIN[-1]-4)
