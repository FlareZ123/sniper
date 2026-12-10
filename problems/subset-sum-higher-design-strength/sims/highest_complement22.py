#!/usr/bin/env python3
"""Exact checks for the highest active order-p complement obstruction.

No numerical roots of unity: only the integer coefficients at nonzero
residues of the p-th cyclotomic polynomial are compared. The all-parameter
proof is analytic; these tests are diagnostics, not a cutoff.
"""
from math import comb
from random import Random


def C(n, r):
    return comb(n, r) if 0 <= r <= n else 0


def fs(d, p, a, v, k, X, y):
    g, L = p**v, p**(a-v-1)
    e, M = p*g, d*L
    J = k//(d*e)
    U = (-1)**J*C(L-1, J)
    out = []
    for s in range(1, p):
        i = g*s
        q, r0 = divmod(k-i, e)
        if q < 0:
            out.append(0)
            continue
        A = (-1)**q*((r0+1)*C(M-2, q)-e*C(M-3, q-1))
        eps = 0
        for j in range((q+1) % d):  # exact cancellation of full periods
            ij = i+e*j
            eps += (-X+ij*y-1) % d - (k-X+ij*(y-1)) % d
        out.append(A+U*eps)
    return out


def test_bounds():
    total = 0
    for p in (5, 7, 11, 13, 17, 19):
        for d in (3, 5, 7, 11, 13, 17, 19, 23, 31):
            if p == d:
                continue
            for L in (1, p, p*p):
                M = d*L
                for l in range(L, min((M-1)//2, L+80)+1):
                    J = l//d
                    U = C(L-1, J)
                    for q in (l-1,l):
                        c = C(M-2, q)
                        assert U > 0 and c >= U
                        if q:
                            if d >= 7:
                                assert 2*c >= (d-2)*(q+1)*U
                            elif d == 5:
                                assert c >= (q+1)*U
                        total += 1
    return total


def test_top_vectors():
    rng = Random(22122026)
    count = 0
    for p,d,a in [(5,3,2),(5,7,2),(7,5,2),(7,3,2),(5,11,2),
                  (11,5,2),(5,3,3),(5,7,3),(7,5,3),(11,3,3)]:
        E = p**a
        upper = (d*E-3)//2
        for v in range(1,a):
            ks = range(E, upper+1) if upper-E < 200 else sorted({E,upper,*[rng.randint(E,upper) for _ in range(200)]})
            for k in ks:
                for X in range(d):
                    assert any(len(set(fs(d,p,a,v,k,X,y)))>1 for y in range(2,d))
                    count += 1
    return count


def literal(d, p, a, v, ks, Xs, zs):
    E = p**a; n = d*E; g=p**v
    K=max(ks)
    def crt(y,w):
        return w + E*((y-w)*pow(E,-1,d) % d)
    pts=[x for x in range(n) if x not in (0,crt(1,0))]
    dp=[[0]*n for _ in range(K+1)]; dp[0][0]=1
    for i,x in enumerate(pts,1):
        for k in range(min(i,K),0,-1):
            src=dp[k-1]; dst=dp[k]
            for t in range(n):
                dst[t] += src[(t-x)%n]
    count=0
    for k in ks:
        sign=d*(-1)**(k-1)
        for X in Xs:
            for z in zs:
                t=crt(X,z)
                for y in range(2,d):
                    direct=[0]*p
                    for w in range(E):
                        x=crt(y,w)
                        value=sum((-1)**(j-1)*dp[k-j][(t-j*x)%n] for j in range(1,k+1))
                        direct[-w%p]+=sign*value
                    top=[0]*p
                    for s,F in enumerate(fs(d,p,a,v,k,X,y),1):
                        top[-(z//g)*pow(s,-1,p)%p]+=g*F
                    # The exact unfiltered polynomial can differ by a constant
                    # coefficient (lower layers) and by Phi_p times a scalar.
                    assert len({direct[r]-top[r] for r in range(1,p)})==1
                    count+=1
    return count


if __name__ == '__main__':
    print('scalar bounds',test_bounds())
    print('highest coefficient vectors',test_top_vectors())
    a=literal(3,5,2,1,list(range(25,37)),range(3),range(5,25,5))
    b=literal(5,7,2,1,[49,50,54,60,78,97,121],range(5),[7,14,42])
    c=literal(7,5,2,1,[25,26,34,49,60,86],range(7),[5,15,20])
    print('literal Fourier contrasts',a+b+c)
