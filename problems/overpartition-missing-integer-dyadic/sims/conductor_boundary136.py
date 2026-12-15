#!/usr/bin/env python3
"""Independent exact finite regression for the odd-ray conductor boundary."""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from math import gcd, isqrt, prod


def factor(n):
    assert n > 0
    out = {}
    p = 2
    while p*p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        out[n] = 1
    return out


def divisors(n):
    return sorted(prod(p**k for p,k in zip(factor(n), ks))
                  for ks in product(*(range(e+1) for e in factor(n).values())))


def jacobi(a,n):
    assert n > 0 and n%2 == 1
    a %= n
    j = 1
    while a:
        while a%2 == 0:
            a //= 2
            if n%8 in (3,5): j = -j
        a,n = n,a
        if a%4 == n%4 == 3: j = -j
        a %= n
    return j if n == 1 else 0


@lru_cache(None)
def class_number(m):
    # Reduced primitive positive definite forms of discriminant -m.
    ans = 0
    for a in range(1,isqrt(m//3)+1):
        for b in range(1,a+1,2):
            c,r = divmod(b*b+m,4*a)
            if r or c < a or gcd(gcd(a,b),c) != 1: continue
            ans += 1 if b == a or a == c else 2
    return ans


@lru_cache(None)
def norm_fields(t):
    n = 1 << (t+2)
    out = {}
    for a in range(1,isqrt(n-1)+1,2):
        fs = factor(n-a*a)
        D = prod(p for p,e in fs.items() if e%2)
        B = prod(p**(e//2) for p,e in fs.items())
        assert D % 8 == 7 and D not in out
        assert all(p%8 in (1,7) for p in fs)
        out[D] = a,B
    return out


def local(q,d,e):
    return 1+(q-d)*sum(q**j for j in range(e))


def split_B(D,B):
    fs = factor(B)
    R = prod(sum(p**j for j in range(e+1)) for p,e in fs.items() if D%p == 0)
    M = prod(p**e for p,e in fs.items() if D%p == 0)
    P = sum(e*(e+1)//2 for p,e in fs.items()
            if D%p and p%8 == 1 and jacobi(-D,p) == -1) % 2
    return R,B//M,P


def trace(t):
    a,b = 2,1
    for _ in range(t): a,b = b,b-2*a
    return a


def sector(D):
    return jacobi(3,D),jacobi(5,D)


@lru_cache(None)
def census(t):
    cum, boundary, old = defaultdict(int),defaultdict(int),defaultdict(int)
    orders = 0
    for D,(a,B) in norm_fields(t).items():
        h = next(d for d in divisors(t) if D in norm_fields(d))
        a0,B0 = norm_fields(h)[D]
        e,f = sector(D)
        n = t//h
        H = class_number(D)
        R,X,P = split_B(D,B)
        R0,X0,P0 = split_B(D,B0)
        assert R == R0
        u=v=0
        while n%3 == 0: n//=3; u+=1
        while n%5 == 0: n//=5; v+=1
        assert n==1
        assert jacobi(D,X) == jacobi(D,X0)*e**u*f**v*(-1 if D==7 and t>h else 1)
        W = sum(class_number(D*d*d) for d in divisors(B))
        orders += len(divisors(B))
        weighted = H*R*prod(local(q,jacobi(-D,q),k) for q,k in factor(X).items())
        assert W == weighted
        assert (W-H*R*jacobi(D,X)*(1+4*P))%8==0
        cum[e,f]+=W
        if h == t: boundary[e,f]+=W
        elif len(factor(D)) == 1 and R%2:
            # Relative rank r is determined by first divisibility among the
            # norm coordinates on the divisor lattice. No class group oracle.
            for q,k in factor(X).items():
                if q%8==1 and jacobi(-D,q)==-1:
                    rank = next(d//h for d in divisors(t) if d%h==0 and norm_fields(d)[D][1]%q==0)
                    if rank == t//h: old[e,f]+=k*(k+1)//2
    for e,f in product((1,-1), repeat=2):
        assert 4*cum[e,f] == (1<<t)-1-e-f+e*f*trace(t)
    return dict(cum),dict(boundary),dict(old),len(norm_fields(t)),orders


def main():
    for q,d,e in product((1,7,17,23,41,47),(1,-1),range(32)):
        s = d*(1 if q%4==1 else -1)
        assert local(q,d,e)%8 == s**e*(1+4*(q%8==1 and d==-1)*(e*(e+1)//2))%8
    for t in (1,3,5,9,15):
        c,b,p,n,o = census(t)
        print(f't={t}: {n} fields, {o} orders; boundary {b}; old bits {p}')
    for e,f in product((1,-1),repeat=2):
        s=(e,f)
        c9,b9,p9,*_=census(9)
        c3,*_=census(3)
        assert (b9.get(s,0)-c9.get(s,0)+e*c3.get(s,0)+4*p9.get(s,0))%8==0
    # Exact modular arithmetic for arbitrarily large b via trace period 8 mod 32.
    for b in range(3,41):
        def U(t,e,f): return ((-1-e-f+e*f*pow(27,t,32))//4)%8
        t=3**b
        for e,f in product((1,-1),repeat=2):
            pure=(U(t,e,f)-e*U(t//3,e,f))%8
            mixed=(U(5*t,e,f)-e*U(5*t//3,e,f)-f*U(t,e,f)+e*f*U(t//3,e,f))%8
            assert pure%4==(2 if e==1 else 0)
            assert mixed==(4 if e==1 and f==-1 else 0)
    print('All checks passed; finite census is not a proof of the unbounded theorem.')


if __name__ == '__main__': main()
