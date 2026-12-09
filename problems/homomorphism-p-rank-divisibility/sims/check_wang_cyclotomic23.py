#!/usr/bin/env python3
"""Exact diagnostics for A23's elementary ring-size realization.
No external libraries. The analytic proof gives general existence; the small
base-norm searches below are deliberately exhaustive finite searches.
"""
from itertools import product
from math import gcd, prod
from random import Random


def reduce_q(raw, q):
    z = [0] * q
    for i, x in enumerate(raw):
        z[i % q] += x
    return tuple(x - z[-1] for x in z[:-1])


def mul(a, b, q):
    z = [0] * q
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            z[(i + j) % q] += x * y
    return tuple(x - z[-1] for x in z[:-1])


def mat(a, q):
    n = q - 1
    cols = [mul(a, tuple(int(i == j) for i in range(n)), q) for j in range(n)]
    return [list(row) for row in zip(*cols)]


def det_bareiss(a):
    a = [r[:] for r in a]
    n = len(a)
    last, sign = 1, 1
    for k in range(n - 1):
        j = next((j for j in range(k, n) if a[j][k]), None)
        if j is None:
            return 0
        if j != k:
            a[k], a[j] = a[j], a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                v = a[i][j]*pivot - a[i][k]*a[k][j]
                assert v % last == 0
                a[i][j] = v // last
            a[i][k] = 0
        last = pivot
    return sign*a[-1][-1]


def det_mod(a, p):
    a = [[x % p for x in r] for r in a]
    n = len(a)
    out = 1
    for k in range(n):
        j = next((j for j in range(k, n) if a[j][k]), None)
        if j is None:
            return 0
        if j != k:
            a[k], a[j] = a[j], a[k]
            out = -out
        z = a[k][k]
        out = out*z % p
        iz = pow(z, -1, p)
        for i in range(k + 1, n):
            c = a[i][k]*iz % p
            for j in range(k + 1, n):
                a[i][j] = (a[i][j]-c*a[k][j]) % p
    return out % p


def norm(a, q):
    return det_bareiss(mat(a, q))


def norm_reps(q, p):
    """Find one alpha per nonzero norm residue modulo p."""
    reps = {}
    for a in product(range(p), repeat=q-1):
        u = det_mod(mat(a, q), p)
        if u:
            reps.setdefault(u, a)
            if len(reps) == p-1:
                break
    assert len(reps) == p-1, (q,p,reps)
    return reps


def geom_mod(q, x, m):
    r = 0
    for _ in range(q):
        r = (1+x*r) % m
    return r


def norm_lift(q, p, k, u, reps):
    modulus = p**k
    a = reps[u % p]
    n0 = norm(a, q)
    ratio = u*pow(n0, -1, modulus) % modulus
    assert ratio % p == 1
    x = 0
    for j in range(1, k):
        m = p**(j+1)
        assert (geom_mod(q,x,m)-ratio) % (p**j) == 0
        x = (x + ratio-geom_mod(q,x,m)) % m
        assert geom_mod(q,x,m) == ratio % m
    b = reduce_q((1,-x), q)
    assert norm(b,q) % modulus == ratio
    c = mul(a,b,q)
    assert norm(c,q) % modulus == u % modulus
    return tuple(v % modulus for v in c)


def crt(a, m, b, n):
    assert gcd(m,n)==1
    return (a + ((b-a)*pow(m,-1,n) % n)*m) % (m*n)


def ring(q, prescriptions, forbidden, reps):
    """prescriptions: [(prime, exponent, desired unit residue)]; forbidden
    is a list of additional primes to exclude from the resulting ring size."""
    n = q-1
    a = (0,)*n
    M = 1
    for p,k,u in prescriptions:
        m = p**k
        c = norm_lift(q,p,k,u,reps[q,p])
        a = tuple(crt(x,M,y,m) for x,y in zip(a,c))
        M *= m
    for s in sorted(set(forbidden)):
        if M % s == 0:
            continue
        a = tuple(crt(x,M,int(i==0),s) for i,x in enumerate(a))
        M *= s
    a = (a[0]+n*M,) + a[1:]
    m = norm(a,q)
    assert 1 < m < (2*n*M)**n
    for p,k,u in prescriptions:
        assert m % (p**k) == u % (p**k)
    assert all(m % s for s in forbidden)
    return a,m


def check_norms():
    qs = (2,3,5,7,11)
    ps = (2,3,5,7,11,13)
    rng = Random(231208)
    reps = {}
    checks = 0
    for q in qs:
        for p in ps:
            if q==p:
                continue
            reps[q,p] = norm_reps(q,p)
            for k in (1,2,3,4):
                for r in range(1,p):
                    u = r + p*rng.randrange(p**(k-1))
                    norm_lift(q,p,k,u,reps[q,p])
                    checks += 1
    joint = 0
    for q in qs:
        allowed = [p for p in ps if p != q]
        for _ in range(20):
            pp = rng.sample(allowed,3)
            pres = [(p, rng.randint(1,4), 0) for p in pp]
            pres = [(p,k,rng.randrange(1,p)+p*rng.randrange(p**(k-1))) for p,k,_ in pres]
            ring(q,pres,[q,17,19],reps)
            joint += 1
    return reps,checks,joint


def mod_ring_c3(a,b):
    """Enumerate Z[zeta_3]/(a+b*zeta_3) by canonical coset keys.
    For the multiplication matrix M, adj(M)v modulo det(M) is an
    injective coset key. Enumerate via additive generators.
    """
    m = a*a-a*b+b*b
    # M=[[a,-b],[b,a-b]], adj(M)=[[a-b,b],[-b,a]]
    def key(x,y):
        return (((a-b)*x+b*y)%m,(-b*x+a*y)%m)
    def add(x,y):
        return ((x[0]+y[0])%m,(x[1]+y[1])%m)
    e0,e1=key(1,0),key(0,1)
    zero=(0,0)
    reps={zero:(0,0)}
    todo=[zero]
    for k in todo:
        x,y=reps[k]
        for kk,xy in ((add(k,e0),(x+1,y)),(add(k,e1),(x,y+1))):
            if kk not in reps:
                reps[kk]=xy
                todo.append(kk)
    assert len(reps)==m
    def zeta(k):
        x,y=reps[k]
        return key(-y,x-y)
    def power_zeta(k,i):
        for _ in range(i): k=zeta(k)
        return k
    def group_mul(g,h):
        x,i=g; y,j=h
        return (add(x,power_zeta(y,i)),(i+j)%3)
    identity=(zero,0)
    count=0
    for v in reps:
        for i in range(3):
            g=(v,i)
            if group_mul(group_mul(g,g),g)==identity:
                count+=1
    assert count==1+2*m
    return m,count


def check_residue_spectra(reps):
    # For G=C_q^d and forbidden primes not q, the sole cyclic-image
    # complement Q=C_q gives exact F(m)=1+(q^d-1)m.  Verify every
    # residue with v_p(c-1)=v_p(q^d-1), then the product fill.
    checks=0
    for q in (2,3,5,7):
        for p in (2,3,5,7,11):
            if q==p: continue
            for d in (1,2,3):
                e=q**d-1
                t=0
                while e%(p**(t+1))==0:t+=1
                k=t+2
                mod=p**k
                # e/p^t is invertible mod p^2; all p^2 unit residues.
                for u in range(1,p*p):
                    if u%p==0: continue
                    c=(1+e*u)%mod
                    _,m=ring(q,[(p,2,u)],[q],reps)
                    assert (1+e*m)%mod==c
                    checks+=1
                # The exact-deviation class generates the stated full class
                # via products of at most two values.
                base={ (1+e*u)%mod for u in range(1,p*p) if u%p }
                closure=base | {a*b%mod for a in base for b in base} | {1}
                if t:
                    assert closure==set(range(1,mod,p**t))
                elif p>2:
                    assert closure==set(range(mod))
                else:
                    assert set(range(0,mod,2))<=closure
    return checks


if __name__ == '__main__':
    reps, checks, joint = check_norms()
    rchecks=check_residue_spectra(reps)
    literal=[mod_ring_c3(3,1),mod_ring_c3(12,4),mod_ring_c3(3,71)]
    assert literal==[(7,15),(112,225),(4837,9675)]
    assert all(h%5==0 for _,h in literal)
    assert literal[1][1]%25==0 and literal[1][1]%125!=0
    print('PASS', checks, 'prime-power norm lifts;',joint,'simultaneous CRT norms;',rchecks,'cyclic count residue lifts; literal group counts',literal)
