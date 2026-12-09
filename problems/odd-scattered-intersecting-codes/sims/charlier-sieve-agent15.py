#!/usr/bin/env python3
"""Exact diagnostics for the Charlier/localized good-set sieve (standard Python)."""
from fractions import Fraction as F
from math import comb, factorial, isqrt
from itertools import combinations
from random import Random


def mul_bin(a, b):
    z = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            for k in range(max(i, j), i+j+1):
                z[k] += x*y*comb(k, i)*comb(i, i+j-k)
    return z


def expectation(a, lam):
    return sum(x*lam**i/factorial(i) for i, x in enumerate(a))


def charlier(j, lam):
    return [(-1)**i*F(factorial(j), factorial(j-i))/lam**i for i in range(j+1)]


def poly_value(a, n):
    return sum(x*comb(n,i) for i,x in enumerate(a) if i<=n)


def polynomials():
    tests=0
    for lam in map(F, ['1/3','1','7/3','5','11','25']):
        for k in range(9):
            cs=[charlier(j,lam) for j in range(k+1)]
            ss=[sum(lam**j/factorial(j) for j in range(i+1)) for i in range(k+1)]
            for j in range(k+1):
                for i in range(k+1):
                    assert expectation(mul_bin(cs[i],cs[j]),lam)==(F(factorial(i),1)/lam**i if i==j else 0)
                    tests+=1
            g=[(-1)**i*ss[k-i]/ss[k] for i in range(k+1)]
            h=mul_bin(g,g)
            f=mul_bin([F(1),F(-1)],h)
            assert expectation(f,lam)==(ss[k]-lam**(k+1)/factorial(k))/ss[k]**2
            for n in range(25):
                assert poly_value(g,n+1)==lam**k/factorial(k)/ss[k]*poly_value(cs[k],n)
                assert poly_value(f,n)==(1-n)*poly_value(g,n)**2
                assert poly_value(f,n)<=int(n==0)
                tests+=3
    print('Charlier exact identities:',tests,'PASS')


def span_binary(S):
    W={0}
    for x in S: W |= {y^x for y in W}
    return W


def goodsets():
    rng=Random(15020261202); tests=0
    for _ in range(1200):
        X=set(rng.sample(range(1,32),rng.randint(1,15)))
        Y=sorted(x for x in X if rng.randrange(3))
        n=len(Y); D=min(n,5)
        G=[1]; B=[0]; goods=[{()}]
        for j in range(1,D+1):
            good=set(); bad=0
            for S in combinations(Y,j):
                W=span_binary(S)
                if len(W)!=1<<j: continue
                if W&X==set(S): good.add(S)
                else: bad+=1
            goods.append(good);G.append(len(good));B.append(bad)
        E=[0]
        for j in range(1,D+1):
            e=(n-j+1)*G[j-1]-j*G[j]
            assert 0<=e<=j*B[j]
            exact=sum(F(E[r],r)*F(comb(n-r,j-r),comb(j,r)) for r in range(1,j)) + F(e,j)
            assert comb(n,j)-G[j]==exact
            E.append(e);tests+=2
        for j in range(D):
            for t in range(1,D-j+1):
                for M in range(D,n+1):
                    rhs=F(comb(j+t,t),comb(M-j,t))*G[j+t]+sum(F(comb(j+s,s),comb(M-j,s))*B[j+s] for s in range(1,t+1))
                    assert G[j]<=rhs
                    tests+=1
    print('Good-set recurrence and tail:',tests,'PASS')


def log_unit(x, n=48):
    assert 1<=x<=2
    z=(x-1)/(x+1)
    lo=2*sum(z**(2*i+1)/F(2*i+1) for i in range(n))
    hi=lo+2*z**(2*n+1)/F(2*n+1)/(1-z*z)
    return lo,hi


def log_bounds(x):
    x=F(x);assert x>=1
    p=x.numerator.bit_length()-x.denominator.bit_length()
    while x<F(2)**p:p-=1
    while x>=F(2)**(p+1):p+=1
    a,b=log_unit(x/F(2)**p);c,d=log_unit(F(2))
    return a+p*c,b+p*d


def sqrt_bounds(x, scale=10**30):
    a=isqrt(x.numerator*scale*scale//x.denominator)
    return F(a,scale),F(a+1,scale)


def ceil(x): return -(-x.numerator//x.denominator)


def cutoffs():
    rows=[]
    for q in list(range(64,129))+[149,251,509,1024,10007,65536,100003,1000003]:
        L=F(q**6,(q*q-1)*(q*q-q))
        hlo,hhi=log_bounds(8*L)
        lo=sqrt_bounds(2*L*hlo)[0]+L+2*hlo
        hi=sqrt_bounds(2*L*hhi)[1]+L+2*hhi
        k=ceil(hi);assert ceil(lo)==k
        delta=k-L;D=2*k+1
        a,b=log_bounds(F(q,4));num=F(27,10)*L+2*delta
        t=ceil(num/a);assert t==ceil(num/b)
        M=ceil(D+t+L*q/4);m=D+t+2
        assert k<=F(27,25)*L and t<F(107,100)*L
        assert D<=F(2161,1000)*L and M>=2*D
        # e < 11/4 suffices for the proof's eM/D <= q/2.
        assert F(11,4)*M<=F(q,2)*D
        assert m<F(18,5)*L
        assert (k-L)**2>=2*k*hhi
        # All exponential-error bounds in the paper reduce to these rational/log tests.
        assert log_bounds(F(768*q*q*(1+2*D)*(D+1)))[1]+F(6,5)<L/50
        assert log_bounds(F(5,2))[1]<F(23,25)
        old=2*ceil(F(9,5)*L+1)+1
        rows.append((q,m,old))
    print('Exact cutoff intervals:',len(rows),'PASS')
    for q,m,old in rows:
        if q in [64,67,81,101,127,149,251,509,1024,10007,65536,100003,1000003]:
            print('q=%d new=%d old=%d'%(q,m,old))


if __name__=='__main__':
    polynomials();goodsets();cutoffs()
