#!/usr/bin/env python3
"""Independent root-count bases and new leading-residue law (exact modular arithmetic)."""
from math import comb, prod


def terms(p, n, modulus):
    out = [1]
    u = 1
    for k in range(1, n + 1):
        u = u * prod(range(p*(k-1)+1, p*k)) % modulus
        out.append((-u if (k//p) % 2 else u) % modulus)
    return out


def mul(a, b, d, p):
    return [sum(a[i] * b[j-i] for i in range(j+1)) % p
            for j in range(d+1)]


def leading(p, n):
    h, r = divmod(n, p-1)
    if r == 0 and h:
        return h-1, (-1)**(h-1) % p
    if r == 0:
        return 0, -1 % p
    d = p-1-r
    f = [(-1)**i * pow(i+1, -1, p) % p for i in range(d+1)]
    g = [1] + [0]*d
    for _ in range(h):
        g = mul(g, f, d, p)
    def u(j):
        return 1 if j == p-1 else (-1)**(j+1)*pow(2,j,p)
    value = sum(g[i]*u(r+i) for i in range(d+1))
    if r == 1 and h >= 2:
        P0 = -prod(i for i in range(1,p*p) if i%p)
        assert (P0-1) % (p*p) == 0
        c = (P0-1)//(p*p) % p
        value += (h-1)*c
    if p == 3 and r == 1 and h >= 5:
        value -= comb(h-2,3)
    return h, (-1)**h * value % p


def root_bases():
    s = [0]
    for t in terms(2,32,512)[1:]:
        s.append((s[-1]+t)%512)
    assert s[32] == 256 and s[16]%256 == 0
    assert [r for r in range(32) if s[r]%64==0] == [0,16]
    for r in range(1,32):
        if r % 16:
            v = (r & -r).bit_length()-1
            assert s[r] % 2**(max(0,2*v-1)+1) == 2**max(0,2*v-1)
    print('binary bases and all 32 root-screen residues PASS')


def leading_test():
    cases = 0
    for p in (3,5,7,11,13,17,19,23):
        nmax = 24*(p-1)+p-2
        mod = p**26
        row = terms(p,nmax+1,mod)[1:]
        for n in range(nmax+1):
            v, c = leading(p,n)
            assert row[0] % p**(v+1) == p**v*c, (p,n,v,c,row[0] % p**(v+1))
            row = [(b-a)%mod for a,b in zip(row,row[1:])]
            cases += 1
    print('leading-residue exact differences PASS:', cases)
    print('p=3 exceptional h mod 9 (h>=2):', [h%9 for h in range(2,11) if leading(3,2*h+1)[1]==0])


if __name__ == '__main__':
    root_bases()
    leading_test()
