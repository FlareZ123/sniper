#!/usr/bin/env python3
"""Exact binary polynomial checks. Bits are coefficients, no field libraries."""
from itertools import product


def deg(a):
    return a.bit_length() - 1


def mul(a, b):
    c = 0
    while b:
        if b & 1:
            c ^= a
        a <<= 1
        b >>= 1
    return c


def rem(a, b):
    assert b
    while a and deg(a) >= deg(b):
        a ^= b << (deg(a) - deg(b))
    return a


def gcd(a, b):
    while b:
        a, b = b, rem(a, b)
    return a


def span(bs):
    out = [0]
    for b in bs:
        out += [a ^ b for a in out]
    assert len(set(out)) == 2 ** len(bs)
    return out[1:]


def good_gcd(n, bs):
    v = span(bs)
    return all(max(deg(a), deg(b)) - deg(gcd(a, b)) >= n
               for i, a in enumerate(v) for b in v[:i])


def good_product(n, bs):
    # Independent direct-product test, no gcd or reduced-ratio routine.
    seen = set()
    for b in span(bs):
        for a in range(1, 1 << n):
            c = mul(a, b)
            if c in seen:
                return False
            seen.add(c)
    return True




# Explicit witnesses. The first six cover n=6,...,11, height five.
SMALL=[[6,[18,109,163,294,513]],[7,[1,128,266,580,1100]],[8,[1,256,522,1196,2238]],[9,[1,512,1030,2122,4216]],[10,[1,1024,2058,4134,8776]],[11,[1,2048,4102,8258,16394]]]
EXTRA=[[5,[1,32,74,406,642]],[6,[1,78,280,668,1054,2186]],[8,[10,433,710,1220,2130,4100]],[9,[1,522,1174,2434,4276,8654]],[10,[1,1024,2062,4388,8694,16922]],[11,[1,2048,4106,9734,18324,33690]],[12,[1,4096,8206,17434,34072,67806]]]
L=[52,22,56]
MODULUS=2319415297570148603735902969678023771520
RESIDUE=95378
CORRECTIONS=[2218,98,2058,890,24762,80906,138842,122626,620202,1544026,3081114,4217746,2777626,9415002,4759106,3303618,3403698,110540322,2042034,8915010,12229042,10183706,4191098,15253114,10266714,9725114,356482,4549618,6589490,16715066,13416634,5637322,14949338,7326394,16243946,10496618,9942794,40223986,13932378,2439290,12018746,3878530,9170858,63786,11711410,4664018,4432994,2557442,3283058,6865962,14027562,14368178,11046082,39914490,11884618,2311818,13434570,9991346,11994666,2463962,6652650,15243962,11644330,4418954,9239034,261090,2172338,8719002,6538354,5715290,9283362,1355570,9960890,11639906,6432186,1790138,11999874,15388754,15505146,1354146,1121106,10007418,14256354,6655674,15308946,5107338,3515746,7008618,428842,4795226,2770090,148956682,16455074,122118018,8534874,4073002,136934522,7155074,10024754,7894834,5832290,14504010,1947010,14364066,8798890,1147898,13106906,2551738,5666866,15378074,9874330,5743250,11326786,1231106,12049858,10280530,81935690,527530]

def graph5(f):
    return [1,f,(f<<1)^L[0],(f<<2)^L[1],(f<<3)^L[2]]

def correction(p):
    return (L[0] if p&2 else 0)^(L[1] if p&4 else 0)^(L[2] if p&8 else 0)

def crt_check():
    assert deg(MODULUS)==130
    count=0
    for p in range(1,16):
        for q in range(1,p):
            for c,d in product(range(2),repeat=2):
                W=mul(p,correction(q)^d)^mul(q,correction(p)^c)
                assert W and rem(MODULUS,W)==0
                v=mul(RESIDUE,p)^correction(p)^c
                w=mul(RESIDUE,q)^correction(q)^d
                assert deg(gcd(v,w))<=max(deg(p),deg(q))
                count+=1
    assert count==420
    print('CRT determinant cases',count)

def check_field13():
    P=8219 # X^13+X^4+X^3+X+1
    assert deg(P)==13
    assert all(rem(P,h) for h in range(2,1<<7)) # all monic degrees 1..6
    B=span([1,884,5447,3754,4291])
    products=[rem(mul(a,b),P) for a in range(1,32) for b in B]
    assert len(products)==31*31 and 0 not in products
    assert len(set(products))==len(products)
    print('field degree 13 products',len(products))

if __name__=='__main__':
    for n,bs in SMALL+EXTRA:
        assert good_gcd(n,bs) and good_product(n,bs)
    print('small and extra polynomial witnesses',len(SMALL+EXTRA))
    assert len(CORRECTIONS)==118
    for n,r in enumerate(CORRECTIONS,12):
        assert 0<=r<1<<n
        bs=graph5((1<<n)^r)
        assert [deg(b) for b in bs]==[0,n,n+1,n+2,n+3]
        assert good_gcd(n,bs)
    print('height-five finite interval',len(CORRECTIONS))
    crt_check()
    for n in range(130,135):
        assert good_gcd(n,graph5(RESIDUE^(MODULUS<<(n-130))))
    check_field13()
    print('PASS')
