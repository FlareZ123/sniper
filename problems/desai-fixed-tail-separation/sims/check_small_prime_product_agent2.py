#!/usr/bin/env python3
"""Exact diagnostics for the small-prime normalized beta gate and band product.

No numerical root search and no assertion that test profiles are collisions.
The conditional divisibility theorem is proved in the accompanying manuscript.
"""
from fractions import Fraction as F
from itertools import product
from math import comb, factorial, gcd, lcm, prod
import random


def vp(x, p):
    if not x:
        return float('inf')
    x = F(x)
    a, b = abs(x.numerator), x.denominator
    k = 0
    while a % p == 0:
        a //= p
        k += 1
    while b % p == 0:
        b //= p
        k -= 1
    return k


def flog(B, p):
    a, v = 1, 0
    while a*p <= B:
        a *= p
        v += 1
    return v


def gb(x, k):
    ans = F(1)
    for i in range(k):
        ans *= (x-i)/F(i+1)
    return ans


def apoly(x, m):
    return gb(x, m)+2*gb(x, m+1)


def conv(a, b, j):
    ans = [F(0)]*(j+1)
    for i, x in enumerate(a):
        for k, y in enumerate(b[:j+1-i]):
            ans[i+k] += x*y
    return ans


def q(x, j):
    return [gb(F(x), 2*s+1) for s in range(j+1)]


def diagonal(e, H, rho, j):
    b = -F(e+H+3-2*j, 3)
    A = [F(1)]+[F(0)]*j
    for ell in rho:
        A = conv(A, [x/ell for x in q(ell,j)], j)
    X = conv(conv(q(b,j), q(b+1,j), j), q(b+e+3,j), j)
    Y = conv(conv(q(b+2,j), q(b+2,j), j), q(b+e,j), j)
    return conv(A, [x-y for x,y in zip(X,Y)], j)[j]


def params(e, rho, j):
    C, c = sum(rho), len(rho)
    H = C-c
    A = e+H+3-2*j
    b, t = -F(A,3), c+1+2*j
    R = e+C+3
    B = max(e+C+2*c+6+4*j, 2*e+2*H)
    return C,c,H,A,b,t,R,B


def signed_r(e, rho):
    terms = {0:1, 1:1, e+3:1, 2:-2}
    terms[e] = terms.get(e,0)-1
    # signed coefficient (-1)^o sigma_S times residual epsilon.
    a = {o:eps*(-1)**o for o,eps in terms.items()}
    for ell in rho:
        nxt = a.copy()
        for r,v in a.items():
            nxt[r+ell] = nxt.get(r+ell,0)+v*(-1)**(ell+1)
        a = nxt
    return a


def band(e, rho, j, z, p):
    C,c,H,A,b,t,R,B = params(e,rho,j)
    assert A % 3 and z % 3 and (z-A)%3==0
    lam, v = flog(B,p), vp(z,p)
    assert v > lam
    L, M = b+F(z,3), t+z
    assert L.denominator==1 and L>e+4
    h = prod(b-i for i in range(t+1))
    sf = h/factorial(t+2)
    Rz, R0 = F(1), F(1)
    sr = signed_r(e,rho)
    live, base = F(0),F(0)
    tested, branch = 0, [0,0]
    for r in range(R+1):
        if r:
            Rz *= (L+r)/(M-L-r+1)
            R0 *= (b+r)/(t-b-r+1)
        actual = sf*(M-2*L-2*r)*Rz
        initial = sf*(t-2*b-2*r)*R0
        assert initial == (-1)**(r+1)*apoly(b+r,t+1)
        assert vp(initial,p) >= 0
        assert vp(actual-initial,p) >= v-lam
        if r<=t:
            assert all(abs(3*(b+i))<=B for i in range(1,r+1))
            assert all(abs(3*(t-b-i+1))<=B for i in range(1,r+1))
            branch[0]+=1
        else:
            # Exact cancellation leaving one uniform shifted falling block.
            V=F(1)
            for u in range(-t,r-t):
                assert abs(3*(b+u))<=B
                V *= (b+u+(F(z,3) if u>0 else 0))/(b+u-F(2*z,3))
            x=b+r+F(z,3)
            alt=(-1)**r*(-apoly(x,t+1)+F(z,t+2)*gb(x,t+1))*V
            assert alt==actual
            assert vp(V-1,p)>=v-lam
            branch[1]+=1
        tested+=1
        live+=sr.get(r,0)*actual
        base+=sr.get(r,0)*initial
    B_j=diagonal(e,H,rho,j)
    P=prod(rho)
    assert base==(-1)**(c+1)*P*B_j/F(2**(2*j))
    assert vp(live-base,p)>=v-lam
    if vp(live,p)>=v-lam:
        assert vp(B_j,p)>=v-lam-vp(P,p)
    return tested,branch


def primes(n):
    s=[True]*(n+1)
    s[:2]=[False,False]
    for p in range(2,n+1):
        if s[p]:
            for k in range(p*p,n+1,p):
                s[k]=False
    return [p for p in range(2,n+1) if s[p]]


def check_product(n,J,ps,B,P):
    # Construct minimal test gates realizing the proved one-term divisibility;
    # these are synthetic integers, not generalized-binomial diagonals.
    S=[j for j in range(J+1) if (n-2*j)%3]
    qs=[n-2*j for j in S]
    ell=lcm(*range(1,B+1))
    K=[q//gcd(q,P*ell) for q in qs]
    assert all((k*P*ell)%q==0 for k,q in zip(K,qs))
    assert (factorial(J)*P*ell*lcm(*K))%prod(qs)==0
    for p in ps:
        if p in (2,3):
            continue
        j0=max(S,key=lambda j:vp(n-2*j,p))
        for j in S:
            if j!=j0:
                assert vp(n-2*j,p)<=vp(j-j0,p)
        assert sum(vp(q,p) for q in qs)<=max(vp(k,p) for k in K)+vp(P,p)+flog(B,p)+vp(factorial(J),p)


def main():
    rng=random.Random(2026121002)
    count=0
    branches=[0,0]
    cases=0
    ps=[5,7,11,13,17,19,23,29,31,43,61,97,127]
    for _ in range(220):
        e=2*rng.randint(4,14)
        rho=[rng.randint(2,12) for _ in range(rng.randint(0,5))]
        j=rng.randint(0,(e-2)//3)
        C,c,H,A,b,t,R,B=params(e,rho,j)
        if A%3==0:
            continue
        p=rng.choice(ps)
        v=flog(B,p)+rng.randint(1,3)
        z=p**v
        # Odd positive cofactor satisfying z=A mod 3 and large enough L.
        for k in range(1,1000,2):
            if k%p and (k*z-A)%3==0 and k*z>A+3*(e+4):
                z*=k
                break
        tested,br=band(e,rho,j,z,p)
        count+=tested
        branches=[x+y for x,y in zip(branches,br)]
        cases+=1
    for _ in range(240):
        J=rng.randint(1,25)
        n=2*rng.randint(10**8,10**18)+1
        B=rng.randint(5,140)
        P=prod(rng.randint(2,30) for _ in range(rng.randint(0,10)))
        check_product(n,J,primes(B+30),B,P)
    print(f'PASS {cases} nonintegral p-adic bands; {count} normalized terms ({branches[0]} short, {branches[1]} shifted-block); 240 exact aggregate lcm gates')

if __name__=='__main__':
    main()
