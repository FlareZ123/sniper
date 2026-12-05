#!/usr/bin/env python3
"""Exact finite arithmetic certificates for the degree-six/nine examples."""
from collections import Counter

def field(n, poly):
    Q = 1 << n
    def mul(a,b):
        c = 0
        while b:
            if b & 1:
                c ^= a
            b >>= 1
            a <<= 1
            if a & Q:
                a ^= poly
        return c
    def pw(a,e):
        c = 1
        while e:
            if e & 1:
                c = mul(c,a)
            e >>= 1
            a = mul(a,a)
        return c
    assert all(pw(a,Q-1)==1 for a in range(1,Q))
    return Q,mul,pw

def check(n,d,poly):
    Q,mul,pw=field(n,poly)
    E={a for a in range(Q) if pw(a,1<<d)==a}
    assert len(E)==1<<d
    def T(x):
        return x ^ pw(x,1<<d) ^ pw(x,1<<(2*d))
    def f(x): return pw(x,1<<d) ^ pw(T(x),2)
    def g(x): return pw(x,1<<(2*d)) ^ pw(T(x),2)
    def adj(x): return pw(x,1<<(2*d)) ^ pw(T(x),1<<(d-1))
    def slopes(h):
        return Counter(mul(h(x),pw(x,Q-2)) for x in range(1,Q))
    sf,sg,sa=map(slopes,(f,g,adj))
    assert sf==sg==sa
    def equivalent(h,k):
        return any(all(mul(a,h(x))==k(mul(a,x)) for x in range(Q))
                   for a in range(1,Q))
    assert not equivalent(f,g)
    if n==6:
        assert equivalent(g,adj)
        pre=lambda h: {x for x in range(1,Q) if h(x)==mul(15,x)}
        assert pre(f)=={3,13,14} and pre(g)=={24,36,60}
        assert pre(f)=={mul(3,e) for e in E if e}
        assert not any(pre(g)=={mul(a,e) for e in E if e} for a in range(1,Q))
        assert len(sf)==39
    if n==9:
        assert not equivalent(g,adj)
        assert len(sf)==403 and Counter(sf.values())=={1:385,7:18}
        C1={(x,f(x)) for x in range(Q) if T(x)==0}
        C2={(x,g(x)) for x in range(Q) if T(x)==0}
        assert len(C1)==len(C2)==64
        assert not any(C1=={(mul(a,x),mul(a,y)) for x,y in C2} for a in range(1,Q))
        for h,C in ((f,C1),(g,C2)):
            assert C=={(x,h(x)) for x in range(Q)
                       if all(h(mul(e,x))==mul(e,h(x)) for e in E)}
    print(f"n={n}: {len(sf)} slopes; multiplicities {dict(sorted(Counter(sf.values()).items()))}; all tests PASS")

if __name__=="__main__":
    check(6,2,(1<<6)|2|1)
    check(9,3,(1<<9)|16|1)
