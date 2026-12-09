#!/usr/bin/env python3
"""Exact certificate for Q6.5 at q=8, all e>3.
Carry sets are parity supports; each update is symmetric difference.
No external dependency; q62.py supplies exact F2 polynomial arithmetic.
"""
from q62 import mul, power, irreducibility_data

h_exponents = (1, 57, 169, 281, 393)
H_exponents = (1, 8, 57, 169, 281, 393, 456, 1352, 2248, 3144)

def carry_word(exponents, s, n):
    support = {0}
    for i in range(n):
        ds = exponents if (s >> i) & 1 else (0,)
        nxt = set()
        for c in support:
            for d in ds:
                if (c+d) & 1:
                    k = (c+d-1)//2
                    if k in nxt: nxt.remove(k)
                    else: nxt.add(k)
        support = nxt
    return support

def trace8(x,e,p):
    t=0
    for _ in range(e):
        t ^= x
        x = power(x,8,p)
    return t

def h(x,p):
    return x ^ power(x,57,p) ^ power(x,169,p) ^ power(x,281,p) ^ power(x,393,p)

def g(x,e,p):
    t=trace8(x,e,p)
    y=power(x,8**(e-1),p)
    a=x^power(x,8,p)
    z=y^mul(mul(x^t,y^t,p),power(a,6,p),p)
    assert power(z,8,p)==(t^h(x^t,p))
    return z

def main():
    assert carry_word(h_exponents,175,12)=={0}
    assert carry_word(H_exponents,175,12)^carry_word(H_exponents,343,12)^carry_word(H_exponents,791,12)=={0}
    for n,s in [(15,119),(21,5439)]:
        D=1<<n
        assert 0 < s < D-1 and 393*s >= D and 393*(s+1) < 2*D-2
        assert 0 in carry_word(h_exponents,s,n)
        print('h seed',n,s,'PASS')
    for n,s in [(18,119),(24,5495)]:
        D=1<<n
        assert 0 < s < D-1 and 3144*s>=D and 3144*(s+1) < 15*D//8-2
        assert 0 in carry_word(H_exponents,s,n)
        print('H seed',n,s,'PASS')
    for p in (0x203,0x1009,0x8003):
        a,gs=irreducibility_data(p)
        assert a==2 and all(v==1 for _,v in gs)
    p=0x203
    assert h(3,p)==h(7,p)==439
    p=0x1009
    assert h(27,p)==h(114,p)==211
    assert h(27,p)^trace8(27,4,p)==h(114,p)^trace8(114,4,p)==3571
    p=0x8003
    assert g(183,5,p)==g(314,5,p)==29860
    print('finite collisions, carry identities, bounds PASS')

if __name__=='__main__':main()
