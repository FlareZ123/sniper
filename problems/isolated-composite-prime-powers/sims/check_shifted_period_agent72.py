#!/usr/bin/env python3
"""Exact certificate diagnostics for A72 shifted-prime-period isolation.

No huge prime power is constructed unless its exponent is small enough for a
direct integer comparison. Each successful row is certified by an assigned
prime q and exact q-adic valuation v:  q**v || p**m+c,  q**v < p**m+c.
The asymptotic proof is analytic, not inferred from these finite tests.
"""
from math import lcm
from itertools import product

def spf_table(B):
    a = list(range(B+1))
    for q in range(2, int(B**0.5)+1):
        if a[q] == q:
            for d in range(q*q, B+1, q):
                if a[d] == d:
                    a[d] = q
    return a

def setup(p, n, h=1, r=0):
    assert h >= 1 and n >= 0
    e, x = 2, p*p
    while x <= n+1 or e % h != r % h:
        e += 1
        x *= p
    B = x+n
    spf = spf_table(B)
    assert spf[p] == p and p >= 2
    witness = {}
    T = h
    for c in range(-n,n+1):
        if c:
            if c % p == 0:
                q = p
            else:
                q = spf[x+c]
                assert q >= 2 and spf[q] == q and q != p
                assert (x+c) % q == 0 and c % q
                T = lcm(T, q-1)
            witness[c] = q
    return e, T, B, witness

def exact_qpart(p,m,c,q):
    assert p >= 2 and m >= 2
    Q, v = q, 0
    while (pow(p,m,Q)+c) % Q == 0:
        Q *= q
        v += 1
    return Q//q, v

def witness_ok(p,m,c,q):
    Q,v = exact_qpart(p,m,c,q)
    assert v >= 1
    # If m is this large, p**m >= 2**m > Q+|c|, exactly.
    if m >= (Q+abs(c)).bit_length():
        return True
    return p**m+c > Q

def solve(p,n,h=1,r=0,full_window=False):
    e,T,B,witness = setup(p,n,h,r)
    first, bad = None, {c:0 for c in witness}
    checked = 0
    for u in range(2*n+1,4*n+2):
        m=e+T*u
        assert m % h == r % h and m >= e+1
        good=True
        for c,q in witness.items():
            checked+=1
            if not witness_ok(p,m,c,q):
                bad[c]+=1
                good=False
        if good and first is None:
            first=m
        if good and not full_window:
            break
    assert first is not None
    if full_window:
        assert max(bad.values(),default=0)<=1
    return first,T,B,checked,sum(bad.values())

def main():
    rows=checked=bad=0
    for p,n in product((2,3,5,7,11,13),range(0,16)):
        m,T,B,k,b=solve(p,n,full_window=True)
        rows+=1; checked+=k; bad+=b
    for p,n in product((2,3,5,7,11,13),(16,25,40,64,100,150,250,500,1000)):
        m,T,B,k,b=solve(p,n)
        rows+=1; checked+=k; bad+=b
    for p,n,h in product((2,3),(1,5,16,50,100),(2,3,4)):
        for r in range(h):
            m,T,B,k,b=solve(p,n,h,r,full_window=(n<=5))
            rows+=1; checked+=k; bad+=b
    print(f"PASS {rows} parameter rows; {checked} exact offset certificates; {bad} observed exceptions.")
    print("Selected exponent bit lengths (not the bit lengths of the centers):")
    for p,n in ((2,10),(2,100),(2,1000),(3,1000),(7,1000)):
        m,T,B,k,b=solve(p,n)
        print(f"p={p} n={n} B={B} period_bits={T.bit_length()} exponent_bits={m.bit_length()}")
if __name__=="__main__":
    main()
