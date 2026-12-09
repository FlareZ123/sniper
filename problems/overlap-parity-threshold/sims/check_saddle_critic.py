#!/usr/bin/env python3
"""Exact signed sums; numerical comparison to the proved saddle asymptotics."""
from fractions import Fraction
from math import comb
import mpmath as mp

mp.mp.dps = 65
TURN = (1-1/mp.sqrt(2))/2


def exact(n, c):
    k, d = n-c, n-2*c
    K, S = 0, Fraction(0)
    for j in range(c+1):
        m = d+j
        a = (-1)**j*comb(c,j)*comb(k,c-j)
        K += a
        if m >= 2:
            W = Fraction(m,m+2)+Fraction(k*(k-m)*(4*m+2),m*(m+1)*(m+2))
            S += a*W
    return K, S  # common factors (-1)^n / binom(n,c) suppressed


def approx(n,c):
    a=mp.mpf(c)/n
    u=1-a
    D=1-8*a+8*a*a
    # Stable small root, or upper-half complex root.
    z=2*a/(1-2*a+mp.sqrt(D)) if D>0 else (1-2*a+mp.sqrt(D))/(2*u)
    B=u*z/(1+z)**2-a*z/(1-z)**2
    L=(1+z)**(n-c)*(1-z)**c*z**(-c)/mp.sqrt(2*mp.pi*n*B)
    A=(1+2*z)**2*L
    if D>0:
        return mp.re(L),mp.re(A),abs(L)
    return 2*mp.re(L),2*mp.re(A),2*abs(L)


def asmp(x):
    return mp.mpf(x.numerator)/x.denominator


def check():
    # The exact sums agree with literal m-overlap probabilities at all small n.
    count=0
    for n in range(4,42):
        for c in range(n//2+1):
            k=n-c
            K,S=exact(n,c)
            T=sum((-1)**m*comb(k,m)*comb(c,k-m) for m in range(max(0,2*k-n),k+1))
            U=sum(((-1)**m*comb(k,m)*comb(c,k-m)*(Fraction(m,m+2)+Fraction(k*(k-m)*(4*m+2),m*(m+1)*(m+2))) for m in range(max(2,2*k-n),k+1)),Fraction(0))
            assert (-1)**n*K==T and (-1)**n*S==U
            count+=1
    print('exact complement identities:',count)
    for n in (400,1600,6400):
        print('n =',n)
        for c in (round(n**0.6),n//10,n//7,n//5,n//3,n//2):
            K,S=exact(n,c)
            p,q,M=approx(n,c)
            eK=abs(mp.mpf(K)-p)/M
            eS=abs(asmp(S)-q)/M
            print('  c =',c,'K error',mp.nstr(eK,6),'S error',mp.nstr(eS,6))
            if n==6400 and c != n//7:
                assert eK<mp.mpf('0.015') and eS<mp.mpf('0.04')
    for k in (400,401,402,403,1600,1601,1602,1603):
        K,S=exact(2*k,k)
        M=mp.mpf(2)**k*mp.sqrt(2/(mp.pi*k))
        v=asmp(S)/M
        target=(-3,4,3,-4)[k%4]
        if k%2:
            assert K==0
        assert abs(v-target)<mp.mpf('0.03')
        print('central k =',k,'S normalized',mp.nstr(v,10),'target',target)
    r=mp.sqrt(2)-1
    gamma=2**(-mp.mpf(5)/6)
    for n in (400,1600,6400):
        for T in (-1,0,1,2):
            c=int(mp.nint(n*TURN+T*n**(mp.mpf(1)/3)))
            t=(mp.mpf(c)/n-TURN)*n**(mp.mpf(2)/3)
            K,S=exact(n,c)
            M=(1+r)**(n-c)*(1-r)**c*r**(-c)/(gamma*n**(mp.mpf(1)/3))
            p=mp.airyai(-2*t/gamma)
            q=(1+2*r)**2*p
            eK=abs(mp.mpf(K)/M-p)
            eS=abs(asmp(S)/M-q)
            print('Airy n =',n,'t =',mp.nstr(t,5),'K error',mp.nstr(eK,6),'S error',mp.nstr(eS,6))
            if n==6400:
                assert eK<mp.mpf('0.04') and eS<mp.mpf('0.12')
    print('PASS: exact identities and numerical saddle diagnostics (not proof)')


if __name__=='__main__':
    check()
