#!/usr/bin/env python3
"""Finite diagnostics for the simultaneous prime cutoff proof. Stdlib only."""
from math import gcd, lcm, isqrt


def prime_factors(n):
    p = 2
    out = []
    while p*p <= n:
        if n % p == 0:
            out.append(p)
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        out.append(n)
    return out


def vp(n, p):
    assert n > 0
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def ordmod(a, m):
    assert gcd(a,m)==1
    h = 1
    x = a % m
    while x != 1:
        x = x*a % m
        h += 1
    return h


def least_period(seq):
    # KMP prefix function; seq is a full period, so the least period divides len(seq).
    pi = [0]*len(seq)
    for i in range(1,len(seq)):
        j = pi[i-1]
        while j and seq[i] != seq[j]:
            j = pi[j-1]
        if seq[i] == seq[j]:
            j += 1
        pi[i] = j
    q = len(seq)-pi[-1]
    return q if len(seq)%q == 0 else len(seq)


def progression(p):
    w = vp(pow(2,ordmod(2,p))-1,p)
    A = p**w
    cert = []
    for r in range(2,2*A,2):
        ell = next(z for z in prime_factors(r+A) if z != p)
        cert.append((r,ell,ordmod(p,ell)))
    L = lcm(*(c[2] for c in cert))
    return w,L,cert


def local_test():
    count=0
    for p in (3,5,7,11,13,17,19,23,29,31):
        w,L,cert = progression(p)
        a=1
        while p**a <= 10000:
            m=p**a
            ord2=ordmod(2,m)
            h=ord2//2 if pow(2,ord2//2,m)==m-1 else ord2
            x=2%m
            B=[]
            for _ in range(ord2):
                B.append(x%2)
                x=x*2%m
            D=[b^B[(j+1)%ord2] for j,b in enumerate(B)]
            for d in (1,2,4,8,16):
                V=[b^B[(j+d)%ord2] for j,b in enumerate(B)]
                assert least_period(D)==h
                assert vp(least_period(V),p)==max(0,a-w)
                count+=1
            a+=1
        # All listed factors exclude their corresponding candidate on the whole progression.
        for a in (L,2*L,3*L):
            if a<=w:
                continue
            for r,ell,_ in cert:
                assert (r*pow(p,a-w,ell)+1)%ell==0
        print(f'p={p}, w={w}, L={L}, competitors={len(cert)}')
    print(f'PASS {count} prime-power derivative periods (five widths each)')


def isprime(n):
    if n<2:return False
    return all(n%d for d in range(2,isqrt(n)+1))


def unique_high(m,p,a,w):
    assert p**a <= m < 2*p**a and a>w
    H=p**(a-w)
    return all(not isprime(r*H+1) for r in range(2,(m-1)//H+1,2))


def idempotents(m):
    z=m
    pp=[]
    for p in prime_factors(m):
        a=1
        while z%p==0:
            a*=p; z//=p
        pp.append(a)
    E=[0]
    for a in pp:
        c=m//a
        u=c*pow(c,-1,a)
        E=E+[(e+u)%m for e in E]
    return E


def V(m,j,E):
    r=pow(2,j,m)
    return sum(((r*e)%m)%2 ^ ((16*r*e)%m)%2 for e in E)%2


def small_simultaneous():
    # Finite illustration outside the restrictive sufficient progressions.
    # Exact full-cutoff shift witnesses, without enumerating its enormous period.
    M=6859
    aa=[(3,8,1),(19,3,1)]
    assert all(unique_high(M,p,a,w) for p,a,w in aa)
    data=[]
    L=1
    for m in range(3,M+1,2):
        h=ordmod(2,m)
        for p,a,w in aa:
            assert (vp(h,p)==a-w)==(m==p**a)
            assert vp(h,p)<=a-w
        L=lcm(L,h)
        data.append((m,m.bit_length()-1,idempotents(m)))
    def F(s,e):
        return sum(V(m,s+(e+b+1)//2,E) for m,b,E in data)%2
    for p,a,w in aa:
        m=p**a
        for e in (0,1):
            b=m.bit_length()-1
            E=[0,1]
            for s in range(1,ordmod(2,m)+1):
                j=s+(e+b+1)//2
                if V(m,j,E)!=V(m,j+L//p,E):break
            else:raise AssertionError('missing local high component')
            x,y=F(s,e),F(s+L//p,e)
            assert x!=y
            print(f'M={M}, p={p}, e={e}, witness s={s}, F(s)={x}, F(s+L/p)={y}')
    print(f'PASS full-cutoff simultaneous period divisor {3**7*19**2}; common period L has {L.bit_length()} bits')


if __name__=='__main__':
    local_test()
    small_simultaneous()
