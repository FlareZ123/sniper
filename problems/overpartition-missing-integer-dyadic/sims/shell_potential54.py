#!/usr/bin/env python3
"""Both-ray exact shell potentials; finite diagnostics only."""
from argparse import ArgumentParser
from functools import lru_cache
from math import isqrt, gcd
from short_shell54 import primes_to, stats


def spf_table(n):
    spf = list(range(n+1))
    for p in range(2, isqrt(n)+1):
        if spf[p] == p:
            for i in range(p*p, n+1, p):
                if spf[i] == i:
                    spf[i] = p
    return spf


def tonelli(c, p):
    """One square root mod an odd prime, or None."""
    if c == 1:
        return 1
    if pow(c, (p-1)//2, p) != 1:
        return None
    if p % 4 == 3:
        return pow(c, (p+1)//4, p)
    q, s = p-1, 0
    while q % 2 == 0:
        q //= 2
        s += 1
    z = 2
    while pow(z, (p-1)//2, p) != p-1:
        z += 1
    x, t, g = pow(c, (q+1)//2, p), pow(c, q, p), pow(z, q, p)
    while t != 1:
        i, v = 1, t*t % p
        while v != 1:
            i += 1
            v = v*v % p
        b = pow(g, 1 << (s-i-1), p)
        x, g, t, s = x*b % p, b*b % p, t*b*b % p, i
    assert x*x % p == c % p
    return x


def make_roots(spf):
    @lru_cache(None)
    def roots(c, m):
        if m == 1:
            return (0,)
        p, rest, pp = spf[m], m, 1
        while rest % p == 0:
            pp *= p
            rest //= p
        if rest != 1:
            left, right = roots(c, pp), roots(c, rest)
            inv = pow(pp, -1, rest)
            return tuple(a+pp*((b-a)*inv % rest) for a in left for b in right)
        r = tonelli(c, p)
        if r is None:
            return ()
        q = p
        while q < pp:
            r += q*(-((r*r-c)//q)*pow(2*r, -1, p) % p)
            q *= p
        assert r*r % pp == c % pp
        return (r, pp-r)
    return roots


def xfloor(c, j):
    return isqrt(c << (2*j))


def level(c, m):
    # floor(log2(m/sqrt(c))), exact even at endpoints.
    return ((m*m//c).bit_length()-1)//2


def potential(c, m, j, roots):
    if m == 1:
        return xfloor(c, j)
    A, B = xfloor(c, j), 1 << j
    return sum((A-B*z)//m+(A+B*z)//m for z in roots(c,m) if 2*z < m)


def P(c, m, j, roots):
    return potential(c,m,j,roots)-potential(c,m,j-1,roots)


def diagonal(c, k, roots):
    if c == 1:
        return 1 << (k//2-1) if k % 2 == 0 else 0
    if k % 2 == 0:
        s = k//2
        return (1 << s)-P(c,1,s,roots)
    s = (k+1)//2
    return 2*P(c,1,s-1,roots)-(1 << (s-1))


def shell_term(c, k, m, roots):
    ell = level(c,m)
    if ell > k:
        return 0
    rho = len(roots(c,m))
    if ell == k:
        return potential(c,m,k,roots)-int(c == 1)
    if ell == k-1:
        return rho-P(c,m,k,roots)
    s = (k-ell)//2
    q = P(c,m,k-s,roots)
    return ((1 << s)*rho-q if (k-ell)%2 else 2*q-(1 << (s-1))*rho)


def shell_u(c, k, roots):
    return diagonal(c,k,roots)+sum(shell_term(c,k,m,roots)
             for m in range(3, xfloor(c,k+1)+1, 2) if level(c,m) <= k)


def sums(c, k, roots):
    """Return A-2B, C_k and R_k. Also test the two-branch potential identity."""
    A = B = C = R = 0
    for m in range(3, xfloor(c,k+1)+1, 2):
        ell = level(c,m)
        if ell > k:
            continue
        if ell == k:
            C += potential(c,m,k,roots)
            R += len(roots(c,m))
        elif (k-ell)%2:
            A += potential(c,m,(k+ell-1)//2,roots)
        else:
            B += potential(c,m,(k+ell-2)//2,roots)
    return A-2*B,C,R


def fhat(H,q):
    return 2*max(q-H,0)-3*max(q-2*H,0)+max(q-4*H,0)


def main():
    ap = ArgumentParser()
    ap.add_argument('--max-k', type=int, default=13)
    a = ap.parse_args()
    kmax = a.max_k
    roots = make_roots(spf_table(xfloor(2,kmax+3)))
    primes = primes_to(xfloor(2,kmax))
    local = 0
    for H in range(1,65):
        for q in range(6*H+1):
            lens = [(q+H-1-i)//H for i in range(H)]
            assert fhat(H,q) == sum(2 if x == 2 else int(x == 3) for x in lens)
            local += 1
    print('PASS',local,'exact parity-subsequence hat counts')
    nroots = ndigit = 0
    for c in (1,2):
        for m in range(3,256,2):
            z = roots(c,m)
            assert sorted(z) == [i for i in range(m) if i*i % m == c % m]
            assert potential(c,m,0,roots)==(int(c==1)-len(z)//2)
            nroots += 1
            for j in range(1,9):
                N = c << (2*j)
                q = sum((N-u*u)%m==0 for u in range(1,isqrt(N-1)+1,2))
                assert P(c,m,j,roots)==q, (c,m,j,q,P(c,m,j,roots))
                ndigit += 1
    print('PASS',nroots,'CRT root sets and',ndigit,'literal positive odd count differences')
    for c in (1,2):
        vals={k:sums(c,k,roots) for k in range(1,kmax+3)}
        for k in range(3,kmax+1):
            T = stats(c << (2*k),primes)[3]
            U = shell_u(c,k,roots)
            assert 2*U==T, ('exact shell',c,k,T,U)
            p,C,R=vals[k]
            v=diagonal(c,k,roots)+p-vals[k+2][0]+vals[k+1][1]-C+vals[k-1][2]-vals[k-2][2]
            assert (U-v)%4==0, ('potential',c,k,U,v)
            print('c=',c,'k=',k,'T=',T,'U mod4=',U%4,'diagonal mod4=',diagonal(c,k,roots)%4)
    print('PASS both exact shell and mod-4 potential equations; finite evidence only')


if __name__ == '__main__':
    main()
