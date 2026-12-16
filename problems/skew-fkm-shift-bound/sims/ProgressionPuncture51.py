#!/usr/bin/env python3
"""All-order arithmetic-progression NW-puncture finite certificates.
Uses the exact word and radix-carry functions from PuncturedStaircase51.py.
"""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb, factorial, prod
from PuncturedStaircase51 import carry, mul, word


def params(l,b,a):
    L = l*(l-1)//2
    N,q,K = l*b+a*L,a+1,b+a*(l-1)-2
    D = L+l-1 if a>=2 else l*l//4+2*l-2
    return L,N,q,K,D


def extension_count(l,b,a):
    L,N,q,K,D = params(l,b,a)
    e,rem = divmod(factorial(N)*q**L*prod(factorial(k) for k in range(l)),
                   prod(factorial(b+q*k) for k in range(l)))
    assert rem == 0
    return e


def sufficient(l,b,a):
    L,N,q,K,D = params(l,b,a)
    return extension_count(l,b,a) >= N*(K-1)*D*(q*K)**D


def rb(l,b,a):
    L,N,q,K,D = params(l,b,a)
    return Fraction((N+l)*K*(K+1)**D,N*(K-1)*K**D) <= Fraction(l,2)**l


def ra(l,b,a):
    L,N,q,K,D = params(l,b,a)
    return Fraction((N+L)*(K+l-2)*((q+1)*(K+l-1))**D,
                    N*(K-1)*(q*K)**D) <= Fraction(l,2)**L


def data(l,b,a):
    L,N,q,K,D = params(l,b,a)
    roots = Counter()
    for k in range(l):
        roots.update((k+j-1)*q for j in range(1,b+(a-1)*k+1))
        roots.update(k+j-q for j in range(b+(a-1)*k+1,b+a*k+1))
    assert sum(roots.values()) == N
    shifted = Counter({s-q:c for s,c in roots.items()})
    C = roots & shifted
    U,V = sorted((roots-C).elements()),sorted((shifted-C).elements())
    H = [s for s in C.elements() if s%q]
    I = [s//q for s in C.elements() if not s%q]
    assert len(U) == len(V)
    assert all(u-v>=q for u,v in zip(U,V))
    d = len(H)+len(U)-1
    assert d <= D
    return N,K,q,extension_count(l,b,a),I,H,U,V


def residual(l,b,a):
    N,K,q,e,I,H,U,V = data(l,b,a)
    d = len(H)+len(U)-1
    p,r = word(U,q),word(V,q)
    difference = [x-y for x,y in zip(p,r)]
    assert difference[-1] == 0
    F = mul(word(H,q),difference[:-1])
    out = []
    for x in F:
        y,rem = divmod(e*x,N*q**(d+1))
        assert rem == 0
        out.append(y)
    assert len(out) == d+1
    return K,I,out


def test_finite(l,b,a):
    N,K,q,e,I,H,U,V = data(l,b,a)
    d = len(H)+len(U)-1
    exceptional = (l,b,a)==(3,2,1)
    if not exceptional:
        r = len(U)
        idx = r-1 if a>=2 else 2 if b==2 else 1
        assert 0<=idx<r
        assert all(0<u<K*q for u in U[:idx])
        assert all(0<v<K*q for v in V[idx+1:])
        assert all(0<h<K*q for h in H)
        if e>=N*(K-1)*d*(q*K)**d:
            return 'reserve'
    K,I,f = residual(l,b,a)
    hs = [sum((-1)**(j-i)*comb(d-i,j-i)*K**i*f[i]
              for i in range(j+1)) for j in range(d+1)]
    if min(hs)>=d*(K-1)*K**d:
        return 'conductor'
    carry(f,K)
    return 'carry'


def two_row(b,a):
    """Explicit compressed integer construction for (b+a,b)/(1), b>=2."""
    K = b+a-2
    N = b+K+1
    B,C = comb(N,b),comb(N,b-2)
    E,S,P = B-C,B*(b-1)-C*K,C*(K+1)
    weights = Counter()
    if b==2:
        weights[1,1] = K+1
        weights[0,1] = (K*K-K+2)//2
        weights[0,0] = 2*K
    else:
        z,r = divmod(P,K*K)
        p,r = divmod(r,K)
        weights[K,K] = z
        if p:
            weights[p,K] += 1
        if r:
            weights[1,r] += 1
        left = E-sum(weights.values())
        mass = S-sum((x+y)*c for (x,y),c in weights.items())
        assert left>=0 and 0<=mass<=K*left
        full,rem = divmod(mass,K)
        weights[0,K] += full
        if rem:
            weights[0,rem] += 1
        weights[0,0] += left-full-int(rem>0)
    assert all(c>=0 and 0<=x<=K and 0<=y<=K for (x,y),c in weights.items())
    assert (sum(c*x*y for (x,y),c in weights.items()),
            sum(c*(x+y) for (x,y),c in weights.items()),sum(weights.values())) == (P,S,E)
    return K,weights


def bareiss(matrix):
    a = [r[:] for r in matrix]
    n,sign,prev = len(a),1,1
    for k in range(n-1):
        if a[k][k] == 0:
            i = next((i for i in range(k+1,n) if a[i][k]),None)
            if i is None:
                return 0
            a[i],a[k] = a[k],a[i]
            sign = -sign
        p = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                a[i][j],rem = divmod(a[i][j]*p-a[i][k]*a[k][j],prev)
                assert not rem
            a[i][k] = 0
        prev = p
    return sign*a[-1][-1]


def determinant_value(l,b,a,t):
    lam = [b+a*k for k in range(l-1,-1,-1)]
    mu = [1]+[0]*(l-1)
    def entry(i,j):
        h,r = t+lam[i]-mu[j]-1,lam[i]-mu[j]-i+j
        return comb(h,r) if 0<=r<=h else 0
    return bareiss([[entry(i,j) for j in range(l)] for i in range(l)])


def main():
    assert sufficient(36,1,2) and sufficient(36,2,1)
    cases = Counter()
    for l in range(3,36):
        A = next(a for a in range(2,100)
                 if ra(l,1,a) and rb(l,1,a) and sufficient(l,1,a))
        B = next(b for b in range(1,100)
                 if rb(l,b,2) and all(sufficient(l,b,a) for a in range(2,A)))
        B1 = next(b for b in range(2,100) if rb(l,b,1) and sufficient(l,b,1))
        for b in range(2,B1):
            cases[test_finite(l,b,1)] += 1
        for a in range(2,A):
            for b in range(1,B):
                cases[test_finite(l,b,a)] += 1
        print('thresholds',l,A,B,B1,flush=True)
    assert cases == Counter(reserve=249,conductor=99,carry=3)
    for l,b,a in product(range(3,6),range(1,4),range(1,4)):
        L,N,q,K,D = params(l,b,a)
        K,I,f = residual(l,b,a)
        F = mul(word(I),f)
        for t in range(1,N+1):
            assert sum(x*t**i for i,x in enumerate(F)) == factorial(N-1)*determinant_value(l,b,a,t)
        assert F[0] == 0
    for b,a in product(range(2,81),range(1,81)):
        two_row(b,a)
    print('PASS',dict(cases),'27 complete independent determinant polynomial comparisons; 6320 two-row constructors')


if __name__ == '__main__':
    main()
