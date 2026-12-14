#!/usr/bin/env python3
"""Small exact diagnostic for the nonfundamental split and trace-sector identities.
The proofs in the accompanying manuscript, not these tests, handle all orders.
"""
from collections import Counter
from math import isqrt


def factor(n):
    out = {}
    p = 2
    while p*p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def square_residues(n):
    a = [1]
    for p, e in factor(n).items():
        a = [d*p**j for d in a for j in range(e % 2, e+1, 2)]
    return a


def profile(n):
    c = [0]*4
    for p in factor(n):
        assert p % 2
        c[(p % 8-1)//2] += 1
    return tuple(c)


def norm_orders(t):
    N = 2**(t+2)
    out = set()
    for u in range(1, isqrt(N-1)+1, 2):
        for m in square_residues(N-u*u):
            assert m % 8 == 7
            assert m not in out
            out.add(m)
    return out


def split_orders(t):
    M = 2**(t+2)
    out = set()
    for a in range(1, M//2, 2):
        b = M-a
        for x in square_residues(a):
            for y in square_residues(b):
                if x > 1 and y > 1:
                    assert x*y not in out
                    out.add(x*y)
    return out


def coeff(n):
    return sum((e+1)//2 if e % 2 else e//2 for p,e in factor(n).items()
               if p % 8 in (1,7) and all(f % 2 == 0 for q,f in factor(n).items() if q != p))


def rank_one_principal(m):
    f = factor(m)
    return len(f) == 2 and all(p % 8 in (1,7) for p in f)


def sector(m):
    f = factor(m)
    return len(f)==2 and f.get(7)==1 and any(p != 7 and p % 8 == 7 and e % 2 == 0 for p,e in f.items())


def trace7(n):
    """Return signed trace and coefficient of ((1+sqrt(-7))/2)^n."""
    # Multiply elements in the integral basis (1, alpha), alpha^2=alpha-2.
    def mul(x,y):
        a,b = x; c,d = y
        return a*c-2*b*d, a*d+b*c+b*d
    u,v = (1,0), (0,1)
    while n:
        if n & 1:
            u = mul(u,v)
        n >>= 1
        v = mul(v,v)
    a,b = u
    return 2*a+b,b


def val(n,p):
    e=0
    assert n != 0
    while n % p == 0:
        n//=p; e+=1
    return e


for t in range(1,9):
    old = norm_orders(t)
    new = norm_orders(2*t)-old
    assert new == split_orders(t)
    assert Counter(map(profile,new)) == Counter(map(profile,split_orders(t)))
    M=2**(t+2)
    lhs=sum(map(rank_one_principal,new))
    rhs=sum(coeff(a)*coeff(M-a) for a in range(1,M,8))
    assert lhs == rhs
    if t >= 4 and t & (t-1) == 0:
        u,v = trace7(t)
        assert sum(map(sector,new)) == sum(e for q,e in factor(abs(u)).items() if q % 8 == 7)
        assert sum(map(sector,new))%2 == int(u<0)
    print(f"t={t}, new={len(new)}, principal rank-one={lhs}: PASS")

for s in range(2,7):
    t=2**s
    u,v=trace7(t)
    u2,v2=trace7(2*t)
    assert u2 == u*u-2**(t+1) and v2 == u*v
    assert u % (2**(s+1)) == 1 and val(v,7)==0
    f=factor(abs(u))
    assert all(q % (2**(s+1)) in (1,2**(s+1)-1) for q in f)
    assert all(val(v,q)==0 and val(v2,q)==e for q,e in f.items())
    assert sum(e for q,e in f.items() if q % 8 == 7)%2 == int(u<0)
    print(f"s={s}, trace={u}, factors={f}: PASS")

for r in range(5):
    for s in range(7):
        u,v=trace7(7**r*2**s)
        assert val(v,7)==r and u % 2**(s+1)==1
print("All exact diagnostics passed.")
