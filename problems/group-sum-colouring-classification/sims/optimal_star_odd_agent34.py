#!/usr/bin/env python3
"""Exact diagnostics for optimal universal nowhere-zero stars at odd prime powers."""
from math import comb

def vp(x, p):
    assert x
    v = 0
    while x % p == 0:
        x //= p
        v += 1
    return v

def partitions(n, cap=None):
    if n == 0:
        yield ()
        return
    cap = min(n, cap if cap is not None else n)
    for k in range(cap, 0, -1):
        for tail in partitions(n-k, k):
            yield (k,) + tail

def coefficients(p, s):
    m = p**s + 1
    C = [0]*(s+1)
    for i in range(1, s+1):
        q = p**i
        C[i] = sum(comb(m, b+1) for b in range(q, m, q) if b//q % p)
    return C

def normalized_s2_i1_mod_p2(p):
    M = p*p
    H = 0
    T = 0
    for a in range(1, p):
        ia = pow(a, -1, M)
        T += (-1)**(a-1) * ia * (1-p*H) * (1-a*p)
        T %= M
        H = (H + ia) % M
    return T

def main():
    groups = coefficients_checked = 0
    for p in (3,5,7,11,13,17,19,23,29,31):
        w = vp(pow(2,p-1)-1, p)
        assert w == 1
        for s in range(1, (4 if p <= 7 else 3)+1):
            C = coefficients(p,s)
            assert C[s] == 1
            for i in range(1,s):
                assert vp(C[i],p) == s-i
                coefficients_checked += 1
                if p >= 5:
                    r = s-i
                    D = pow(2,p**r,p**(r+2)) - pow(2,p**(r-1),p**(r+2))
                    assert D % p**r == 0
                    assert C[i]//p**r % p**2 == D//p**r % p**2
            for n in (2*s,2*s+1):
                signatures = set()
                for lam in partitions(n):
                    z = sum(C[i]*p**sum(min(i,x) for x in lam) for i in range(1,s+1))
                    assert z not in signatures, (p,n,lam)
                    signatures.add(z)
                groups += len(signatures)
    for p, expected in ((1093,974),(3511,102)):
        M=p**3
        Q=(pow(2,p-1,M)-1)//p**2
        assert pow(2,p-1,p**2) == 1 and Q != 0
        c=(2*Q)%p
        assert c == expected and c not in (0,1)
        assert normalized_s2_i1_mod_p2(p) == p*c
        print(f'p={p}: c={c}; direct s=2,i=1 normalized coefficient mod p^2 = {p*c}')
    print(f'PASS: {groups} group types, {coefficients_checked} exact coefficient valuations; both explicit Wieferich residues checked')

if __name__ == '__main__':
    main()
