#!/usr/bin/env python3
"""Finite arithmetic certificate for Fernando--Kousik Q6.2.
All polynomial encodings are little-endian binary coefficient masks.
No external dependencies.  The analytic large-e argument is in the manuscript.
"""

def poly_mod(a, b):
    assert b > 0
    while a and a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length() - b.bit_length())
    return a


def poly_gcd(a, b):
    while b:
        a, b = b, poly_mod(a,b)
    return a


def poly_mul(a,b):
    out = 0
    while b:
        if b & 1:
            out ^= a
        a <<= 1
        b >>= 1
    return out


def mul(a,b,p):
    return poly_mod(poly_mul(a,b),p)


def power(a,k,p):
    out = 1
    while k:
        if k & 1:
            out = mul(out,a,p)
        a = mul(a,a,p)
        k >>= 1
    return out


def prime_divisors(n):
    return [d for d in range(2,n+1) if n%d == 0 and all(d%i for i in range(2,d))]


def irreducibility_data(p):
    n = p.bit_length()-1
    # Rabin criterion: X^(2^n) == X mod p, and gcd(X^(2^(n/r))-X,p)=1
    return power(2,1<<n,p), [(r,poly_gcd(power(2,1<<(n//r),p)^2,p)) for r in prime_divisors(n)]


def trace(x,e,p):
    out=0
    for _ in range(e):
        out ^= x
        x = power(x,4,p)
    return out


def f(x,e,p):
    return mul(x,trace(x,e,p),p)^power(x,5,p)^power(x,8,p)


def g_formula(x,e,p):
    S=lambda n: trace(x,n,p)
    a=S(e-1); t=S(e)
    shifted=power(S(2),4**(e-2),p)
    return mul(a,t,p)^mul(shifted,a,p)^mul(t,t,p)


def main():
    for e,p in [(3,0x43),(5,0x409),(7,0x4021)]:
        data=irreducibility_data(p)
        assert data[0]==2 and all(g==1 for _,g in data[1])
        print('e',e,'modulus',hex(p),'Rabin',data)
        # Check the displayed source expression and simplified expression agree.
        for x in range(4**e):
            assert g_formula(x,e,p)==f(power(x,4**(e-2),p),e,p)
        if e==3:
            vals=[f(x,e,p) for x in range(64)]
            assert sorted(vals)==list(range(64))
            print('e=3 permutation table:', vals)
        else:
            a,b=(39,40) if e==5 else (10289,14393)
            assert 0<=a<b<4**e and f(a,e,p)==f(b,e,p)
            print('collision',a,b,'traces',trace(a,e,p),trace(b,e,p),'value',f(a,e,p))
    print('Q6.2 finite certificate PASS')

if __name__=='__main__':main()
