#!/usr/bin/env python3
"""Exact independent Laurent replay for the single-block strengthening.

Uses the original hook weights in collapsed form (not the positive-moment
coefficient formula) for one side of the check.  No numerical extrapolation.
"""
from collections import Counter
from fractions import Fraction as F
from math import comb, factorial, prod


def parts(n, lo=1):
    if n == 0:
        yield ()
    for i in range(lo, n + 1):
        for p in parts(n - i, i):
            yield (i,) + p


def tail_coeff(rho):
    # Coefficients of Q(z)=prod(1-z^d)/(1-z).
    a = sum(rho)
    c = [1] + [0] * a
    for d in rho:
        for j in range(a, d - 1, -1):
            c[j] -= c[j - d]
    for j in range(1, a + 1):
        c[j] += c[j - 1]
    assert c[a] == 0
    return c[:-1]


def choose(n, r):
    return comb(n, r) if 0 <= r <= n else 0


def principal(num, den, coeff, h):
    # num,den are multisets of integer roots, coeff is exact rational.
    a, b = Counter(num), Counter(den)
    p = a & b
    a -= p
    b -= p
    d = b.pop(h, 0)
    if not d:
        return F(0), F(0)
    assert d <= 2 and a[h] == 0
    v = coeff * F(prod((h-i)**e for i,e in a.items()),
                  prod((h-i)**e for i,e in b.items()))
    if d == 1:
        return F(0), v
    l = sum((F(e,h-i) for i,e in a.items()), F(0)) - sum((F(e,h-i) for i,e in b.items()), F(0))
    return v, v*l


def direct(k, rho, eps):
    a = sum(rho)
    b = tail_coeff(rho)
    terms = [([], [0], F(-1))]
    for j in range(a):
        w = (-1)**j*b[j]*factorial(j)
        terms.append(([],[0]+list(range(1,j+1)),F((1+eps)*w)))
        if j >= k:
            terms.append(([],list(range(k))+list(range(1,j+1)),
                          F(-factorial(k-1)*w*comb(j-1,k-1))))
        terms.append((list(range(k,k+j+1)),list(range(j+2))+list(range(1,j+1)),F(-eps*w)))
    out = []
    for h in range(a+1):
        ds = [principal(n,d,c,h) for n,d,c in terms if c]
        out.append(tuple(sum(x) for x in zip(*ds)))
    return out


def moment_predictions(k,rho,eps):
    a,L=sum(rho),len(rho)-1
    b=tail_coeff(rho)
    moment=[sum(bj*choose(j,r) for j,bj in enumerate(b)) for r in range(a)]
    sign=(-1)**L
    T=[sign*v for v in moment]
    assert all(v==0 for v in T[:L]) and all(v>0 for v in T[L:])
    def t(r):return T[r] if r<a else 0
    v0=sign*sum(((1+eps)*(r==0)+(-1)**(r+1)-eps*choose(k,k-1-r))*t(r) for r in range(k))
    U={}
    for h in range(1,min(k,a)):
        K=F(factorial(k-1),factorial(h)*factorial(h-1)*factorial(k-h-1))
        U[h]=sign*K*sum(((-1)**k*choose(h-1,k-1-r)-eps*choose(k,k-1-r))*(factorial(h+r)//factorial(r))*t(h+r) for r in range(k))
    return v0,U


def main():
    cases=0
    for a in range(1,11):
        for rho in parts(a):
            L=len(rho)
            for k in range(2,15):
                for eps in [-1,1]:
                    R=direct(k,rho,eps)
                    v0,U=moment_predictions(k,rho,eps)
                    assert R[0][0]==0 and R[0][1]==v0,(a,rho,k,eps,R,v0)
                    assert (v0!=0)==(L<=k-1 or (L==k and eps!=(-1)**k))
                    for h in range(1,a):
                        assert R[h][0]==U.get(h,0),(a,rho,k,eps,h,R[h],U.get(h,0))
                        assert (R[h][0]!=0)==(h<k and (L<=h+k-1 or (L==h+k and eps!=(-1)**k)))
                    assert R[a][0]==0
                    assert (R[a][1]!=0)==(k>a)
                    if k>a:
                        assert R[0][1] and R[a][1] and all(R[h][0] for h in range(1,a))
                    cases+=1
    print('PASS',cases,'exact tail/block/parity Laurent cases')
if __name__=='__main__':main()
