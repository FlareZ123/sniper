#!/usr/bin/env python3
"""Independent exact regression for inert-grid rank-deficit compression.
Synthetic local factors are algebra tests, not asserted realizable fields.
Actual small norm rows and the D=7, n=195 witness are checked separately.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import gcd, isqrt, lcm, prod
import random


def factor(n):
    n = abs(n); assert n
    out = Counter()
    p = 2
    while p*p <= n:
        while n % p == 0:
            out[p] += 1; n //= p
        p = 3 if p == 2 else p+2
    if n > 1: out[n] += 1
    return out


def divisors(n):
    return sorted(prod(p**a for p,a in zip(f,es))
                  for f in [factor(n)] for es in product(*(range(v+1) for v in f.values())))


def mobius(n):
    f = factor(n)
    return 0 if any(e > 1 for e in f.values()) else (-1)**len(f)


def jacobi(a,n):
    assert n > 0 and n%2
    z = 1; a %= n
    while a:
        while a%2 == 0:
            a //= 2
            if n%8 in (3,5): z = -z
        a,n = n,a
        if a%4 == n%4 == 3: z = -z
        a %= n
    return z if n == 1 else 0


@lru_cache(None)
def class_number(D):
    assert D%8 == 7
    total = 0
    for a in range(1,isqrt(D//3)+1):
        for b in range(-a,a+1):
            if (D+b*b)%(4*a): continue
            c = (D+b*b)//(4*a)
            if c < a or gcd(gcd(a,b),c) != 1: continue
            if b < 0 and (abs(b)==a or a==c): continue
            total += 1
    return total


def tri(e): return e*(e+1)//2


def mask(n,r,ps):
    assert n%r == 0
    return sum(1<<j for j,p in enumerate(ps) if (n//r)%p == 0)


def compressed(n, entries, w=1, N=1):
    """entries=(relative rank, first valuation, conductor prime, chi)."""
    ps = list(factor(n)); size = 1<<len(ps); full = size-1
    b = [0]*size; T = 0
    for r,e,q,chi in entries:
        m = mask(n,r,ps)
        b[m] ^= e%2
        if not m: T ^= tri(e)%2
    if w >= 4: return 0
    if w == 3: return 4*N*(n==1)%8
    if w == 2: return (2*N*(n==1)+4*N*b[0])%8
    z = b.copy(); z[0] = 0
    for j in range(len(ps)):
        for m in range(size):
            if m&(1<<j): z[m] = (z[m]+z[m^(1<<j)])%4
    ordered = sum(b[m]*z[full^m] for m in range(1,size))%4
    assert ordered in (0,2)
    C = sum(b[1:])%2; Q = ordered//2
    return N*((n==1)-2*b[0]+4*(T+b[0]*C+Q))%8


def compressed_general(n,entries,w,N,modulus):
    """Exact order by Boolean coverage; multiplicative zeta, no division."""
    ps=list(factor(n)); d=len(ps); size=1<<d; full=size-1
    f=[1]*size
    for r,e,q,chi in entries:
        f[mask(n,r,ps)] = f[mask(n,r,ps)]*(1+2*e)%modulus
    for j in range(d):
        for a in range(size):
            if not a&(1<<j): f[a]=f[a]*f[a|(1<<j)]%modulus
    return (2**(w-1)*N*sum((-1)**a.bit_count()*f[a] for a in range(size)))%modulus


def direct(n,entries,w,N):
    F = W = 0
    for k in range(len(entries)+1):
        for J in combinations(entries,k):
            if lcm(*(r for r,e,q,chi in J)) != n: continue
            F += 2**(w-1+k)*N*prod(e for r,e,q,chi in J)
            W += prod((q-chi)*sum(q**i for i in range(e)) for r,e,q,chi in J)
    return F,W


def sign_transform(n,entries):
    ps=list(factor(n))
    return sum((-1)**len(S)*prod((chi*(1 if q%8==1 else -1))**e
                    for s,e,q,chi in entries if (n//prod(S))%s==0)
               for k in range(len(ps)+1) for S in combinations(ps,k))


def weighted_compressed(n,entries,H,R,t):
    Tstar = sum(tri(e) for r,e,q,chi in entries if r==n and q%8==1 and chi==-1)%2
    return t*H*R*(sign_transform(n,entries)+4*Tstar)%8


def lucas(U,h,n):
    a,b=0,1
    for _ in range(n): a,b=b,U*b-(1<<h)*a
    return a


def norm_rows(t):
    rows={}
    for U in range(1,isqrt((1<<(t+2))-1)+1,2):
        f=factor((1<<(t+2))-U*U)
        D=prod(p for p,e in f.items() if e%2)
        V=prod(p**(e//2) for p,e in f.items())
        assert D%8==7 and D not in rows
        assert all(p%8 in (1,7) for p in f)
        rows[D]=(U,V)
    return rows


def actual_small():
    ts=(1,3,5,9,11,13,15); rows={t:norm_rows(t) for t in ts}; count=0; orders=0
    for t in ts:
        for D,(U,V) in rows[t].items():
            h=next(a for a in divisors(t) if D in rows[a]); n=t//h
            U0,V0=rows[h][D]; H=class_number(D); w=len(factor(D))
            fac=factor(V); ram={p:e for p,e in fac.items() if D%p==0}
            assert all(factor(V0)[p]==e for p,e in ram.items())
            N=prod(e+1 for e in ram.values()); R=prod(sum(p**i for i in range(e+1)) for p,e in ram.items())
            entries=[]
            for q,e in fac.items():
                if D%q==0: continue
                r=next(a for a in divisors(n) if (V0*lucas(U0,h,a))%q==0)
                assert factor(V0*lucas(U0,h,r))[q]==e
                entries.append((r,e,q,jacobi(-D,q)))
            F0=W0=0
            for f in divisors(V):
                if any(rows[a].get(D,(0,0))[1]%f==0 for a in divisors(t) if a<t and D in rows[a]): continue
                Df=D*f*f; K=class_number(Df)
                assert K%t==0
                F0+=2**(len(factor(Df))-1); W0+=K//t; orders+=1
            F,W=direct(n,entries,w,N)
            assert F0==F and H*R*W==t*W0
            assert compressed(n,entries,w,N)==F0%8
            assert weighted_compressed(n,entries,H,R,t)==W0%8
            epsprod=prod((jacobi(p,D)-1)*jacobi(p,D)**(e-1) for p,e in factor(n).items())
            J1=jacobi(D, V0//prod(p**e for p,e in ram.items()))
            expected=J1*epsprod if D!=7 else -J1*epsprod+2*J1*mobius(n)
            assert sign_transform(n,entries)==expected
            if w==1:
                assert H==sum(jacobi(a,D) for a in range(1,(D-3)//4+1))
                assert H%4==(-prod(jacobi(a,D) for a in range(1,(D-1)//2+1)))%4
            count+=1
    print('actual fields',count,'literal exact-order conductors',orders)


def witness():
    for n,expected in [(165,0),(195,4)]:
        P={r:abs(lucas(1,1,r)) for r in divisors(n)}
        # Obtain exact primitive factors by dividing the cumulative Lucas value.
        for r in P:
            P[r]//=prod(P[d] for d in P if d<r and r%d==0)
        entries=[]
        for r,v in P.items():
            for q,e in factor(v).items():
                assert factor(q)=={q:1} and q%8 in (1,7)
                assert lucas(1,1,r)%q==0 and all(lucas(1,1,d)%q for d in divisors(r) if d<r)
                assert lucas(1,1,r)%q**e==0 and lucas(1,1,r)%q**(e+1)!=0
                entries.append((r,e,q,jacobi(-7,q)))
        top=[e for r,e,q,chi in entries if r==n]
        assert sum(top)%2==sum(map(tri,top))%2==0
        F,W=direct(n,entries,1,1)
        assert compressed(n,entries)==F%8==expected and W%n==0
        assert weighted_compressed(n,entries,1,1,n)==W//n%8
        print('D=7',n,'entries',entries,'F',F,'W/t mod8',W//n%8)


def synthetic():
    rng=random.Random(8706609); count=0
    ps=[3,5,11,13,19,29,37]
    for d in range(8):
        for _ in range(350):
            primes=ps[:d]; exps=[rng.randrange(1,4) for p in primes]
            n=prod(p**a for p,a in zip(primes,exps)); entries=[]
            for i in range(rng.randrange(9)):
                r=prod(p**rng.randrange(a+1) for p,a in zip(primes,exps)); e=rng.randrange(1,5)
                chi=rng.choice((-1,1)); qmod=rng.choice((1,7)); q=chi+r*((qmod-chi)*pow(r,-1,8)%8+8*(i+1))
                entries.append((r,e,q,chi))
            w=rng.randrange(1,6); N=rng.randrange(1,15); H=2**(w-1)*rng.randrange(1,15); R=rng.randrange(1,15)
            F,W=direct(n,entries,w,N)
            assert compressed(n,entries,w,N)==F%8
            for M in (2,4,8,16,32,64,256): assert compressed_general(n,entries,w,N,M)==F%M
            t=n*3; assert weighted_compressed(n,entries,H,R,t)==t*H*R*W%8
            count+=1
    print('synthetic rank grids',count,'all dyadic moduli 2..256 as selected')


if __name__=='__main__':
    actual_small(); witness(); synthetic()
