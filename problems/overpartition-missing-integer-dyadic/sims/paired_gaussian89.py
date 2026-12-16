#!/usr/bin/env python3
"""Exact parity-paired Gaussian CRT formula; no floating point."""
from math import isqrt


def sieve(n):
    spf = list(range(n + 1))
    for p in range(2, isqrt(n) + 1):
        if spf[p] == p:
            for j in range(p*p, n + 1, p):
                if spf[j] == j:
                    spf[j] = p
    return spf


def roots(K, m, spf):
    """Positive odd representatives of q^2=K^2 mod m, period 2m."""
    rs, M, t = [0], 1, m
    while t > 1:
        p, pp = spf[t], 1
        while t % p == 0:
            t //= p
            pp *= p
        inv = pow(M, -1, pp)
        rs = [r + M*((v-r)*inv % pp) for r in rs for v in (K % pp, -K % pp)]
        M *= pp
    assert M == m
    return [r if r % 2 else r + m for r in rs]


def phi(b, D, rs, m):
    """Signed cumulative at (b+sqrt(D))/3, which is not a root."""
    s = isqrt(D)
    t = (b+s-(s*s == D))//3  # largest integer strictly below endpoint
    return sum((t-r)//(2*m)+1 for r in rs)


def paired_layers(k, spf=None, literal=False):
    assert k >= 3
    R = 1 << k
    if spf is None:
        spf = sieve(isqrt((9*(R//4)**2-1)//8))
    base = R//2 + (R+3)//6
    out = []
    for i in range(1, k//2+1):
        L, K = 1 << i, R >> (i+1)
        cap = isqrt((9*K*K-1)//(2*L*L))
        total = 0
        for m in range(1, cap+1, 2):
            M = L*m
            D = 9*K*K-2*M*M
            rs = roots(K, m, spf)
            plus, minus = phi(M,D,rs,m), phi(-M,D,rs,m)
            v = plus-minus+L*len(rs) if 2*M*M < K*K else plus+minus
            assert v >= 0
            total += v
            if literal:
                brute = 0
                for q in range(1, R//L, 2):
                    if (q*q-K*K) % m:
                        continue
                    B = M*M-K*K+q*q
                    G = M*M+K*K-q*q
                    Y = 2*M*q
                    brute += (abs(G)+Y > 2*abs(B)) + (abs(abs(G)-Y) > 2*abs(B))
                assert brute == v, (k,i,m,brute,v)
        out.append(total)
    return base, out


def cf_count(k):
    """Independent continued-fraction count from A27 (via A61)."""
    N = 2*(1 << k)**2
    x = isqrt(N)
    p, q = x, N-x*x
    initial, s = (p,q), 0
    while True:
        r = (x+p)//q
        if q % 2:
            s += r
        p = r*q-p
        q = (N-p*p)//q
        if (p,q) == initial:
            break
    assert s % 4 == 0
    return s//4


def literal_norm(k):
    R = 1 << k
    N = 2*R*R
    count = 0
    for b in range(1,R,2):
        for a in range(2*b+1,isqrt(N+2*b*b-1)+1,2):
            z = N+2*b*b-a*a
            if z > 0 and isqrt(z)**2 == z and isqrt(z)%2:
                count += 1
    return count


if __name__ == '__main__':
    import argparse
    p = argparse.ArgumentParser()
    p.add_argument('--max-k', type=int, default=19)
    p.add_argument('--literal-k', type=int, default=9)
    args = p.parse_args()
    R = 1 << args.max_k
    spf = sieve(isqrt((9*(R//4)**2-1)//8))
    for k in range(3,args.max_k+1):
        base, layers = paired_layers(k,spf,k<=args.literal_k)
        count = base+sum(layers)
        assert count == cf_count(k), (k,count,cf_count(k))
        if k <= args.literal_k:
            assert count == literal_norm(k), (k,count,literal_norm(k))
        print(k,base,layers,count,count%4,flush=True)
    print('PASS',args.max_k-2,'CF counts; all literal m-intervals and norm triples through',args.literal_k)
