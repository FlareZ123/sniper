#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the coupled graph-field 2-defect theorem.

This tests the witness orders, eigenvalue-congruence exclusions, all twists,
regular-unipotent coverage, and H-conjugacy count in a finite parameter range.
The all-parameter proof is analytic; this is not finite group enumeration.
"""
from math import gcd
from collections import Counter


def prime_power(q):
    p = next((p for p in range(2, q+1) if q % p == 0), q)
    while q % p == 0:
        q //= p
    return q == 1


def v2(x):
    assert x > 0
    return (x & -x).bit_length() - 1


def divisors(n):
    return [c for c in range(1, n+1) if n % c == 0]


def T(q, e):
    return (q**e - 1)//(q-1)


def no_involution(L, q, e, u, eps):
    return all((eps*u - q**i) % L for i in range(e))


def primary(q, e, t):
    L = T(q, e)//gcd(T(q, e), t)
    assert L > 1 and all((q**i-1) % L for i in range(1, e))
    return L


def twists(Q, m, c):
    # a_s = a * sum_{j=0}^{s-1}(-Q)^j, a_m = 0.
    s = [0]
    for _ in range(m):
        s.append(s[-1] + (-Q)**(len(s)-1))
    # direct check the geometric-sum identity (including s=0)
    assert all((Q+1)*v == 1-(-Q)**i for i,v in enumerate(s))
    k = m//2
    u = Q**k
    eps = (-1)**k
    S = {a for a in range(c) if a*s[m] % c == 0}
    good = set()
    count = 0
    for a in sorted(S):
        cover = True
        for x in range(c):
            P = [j for j in range(m) if ((1-(-Q)**j)*x-a*s[j]) % c == 0]
            assert bool(len(P)%2 == 0) == (k in P)
            if len(P)%2:
                cover = False
            count += 1
        expected = a*s[k] % c == 0 and (1-eps*u) % c == 0
        assert cover == expected
        if cover:
            good.add(a)
    shift = {(1+Q)*x % c for x in range(c)}
    assert shift <= S
    orbit = lambda a: {(a+x)%c for x in shift}
    all_orbits = {min(orbit(a)) for a in S}
    good_orbits = {min(orbit(a)) for a in good}
    assert all(orbit(a) <= good for a in good)
    assert len(all_orbits) == gcd(c,s[m])*gcd(c,1+Q)//c
    if (1-eps*u)%c:
        assert not good
    else:
        assert len(good_orbits) == gcd(c,s[k])*gcd(c,1+Q)//c
    if m%4 == 2:
        assert good == ({0} if (1+Q)%c == 0 else set())
    return len(S),len(good),count,len(all_orbits),len(good_orbits)


def verify(Q, m, n, c, counts):
    q, u = Q**m, Q**(m//2)
    eps = (-1)**(m//2)
    d = gcd(n,q-1)
    assert m%2 == 0 and d%c == 0
    if q%2 == 0 and n >= 4:
        e=n-1; L=T(q,e)
        assert no_involution(L,q,e,u,eps) and (q**e-1)%2
        counts['even-characteristic split'] += 1
    elif q%2 == 0: # n=3
        e=3;L=primary(q,e,c)
        assert no_involution(L,q,e,u,eps) and T(q,e)%2
        counts['even-characteristic cubic'] += 1
        if q==4: counts['q=4 coupled exception checked'] += 1
    elif n & (n-1):
        o=n//(n & -n);e=next(i for i in range(3,o+1,2) if o%i==0)
        k=n//e;t=c//gcd(c,k)
        assert t<=e and (q-1)%t==0 and (t*k)%c==0
        L=primary(q,e,t)
        assert L>u**e+1 and no_involution(L,q,e,u,eps)
        assert (T(q,e)*q**(n-e))%2
        counts['odd primary degree'] += 1
    elif c==d:
        h=v2(q-1);A=v2(n)
        if h<A:
            e=n-1;L=T(q,e)
            assert no_involution(L,q,e,u,eps)
            assert (q**e-1)%c==0 and ((q**e-1)//c)%2
            counts['PSL split'] += 1
        else:
            L=primary(q,n,c)
            assert L>q**(n//2)+1 and no_involution(L,q,n,u,eps)
            assert T(q,n)%c==0 and (T(q,n)//c)%2
            counts['PSL irreducible'] += 1
    else:
        assert d//c%2==0 and (n//2)%c==0
        e=2;L=primary(q,e,1)
        assert v2((q+1)*q**(n-2))==1
        for j in range(1,m):
            assert no_involution(L,q,e,Q**j,(-1)**j)
        S,G,N,A,B=twists(Q,m,c)
        counts['eligible diagonal cases'] += 1
        counts['admissible twists'] += S
        counts['defect-two twists'] += G
        counts['regular-unipotent residue tests'] += N
        counts['H-conjugacy classes'] += A
        counts['defect-two H-conjugacy classes'] += B
        if m%4==0:
            assert (1-u)%c==0
        counts['degree-two witnesses'] += 1


def main():
    counts=Counter()
    for Q in range(2,33):
        if not prime_power(Q):continue
        for m in range(2,13,2):
            q=Q**m
            for n in range(3,65):
                for c in divisors(gcd(n,q-1)):
                    verify(Q,m,n,c,counts)
                    counts['parameter quadruples (Q,m,n,c)'] += 1
    # Explicit examples distinguish both fiber conditions and conjugacy.
    for Q,m,n,c,want in [(3,2,4,2,(2,1,2,1)),
                           (5,2,8,4,(4,0,2,0)),
                           (7,2,8,4,(2,1,2,1)),
                           (3,4,8,4,(4,2,4,2)),
                           (3,4,16,8,(4,2,2,1))]:
        S,G,N,A,B=twists(Q,m,c)
        print('example',Q,m,n,c, 'twists / good / classes / good classes',S,G,A,B)
        assert (S,G,A,B)==want
    for k in sorted(counts):print(k,counts[k])
    print('PASS: coupled 2-defect arithmetic and twist diagnostics')


if __name__=='__main__':main()
