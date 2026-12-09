#!/usr/bin/env python3
"""Exact rational and integer certificates; standard library only."""
from fractions import Fraction as F
from math import comb, factorial, prod


def expected_negative(n, k):
    return 1 <= k <= 2*n-25 and k % 4 in ((0,1) if n % 2 else (2,3))


def power_sum(m,n):
    e=[1]+[comb(m+j,2*j) if j<=m else 0 for j in range(1,n+1)]
    s=[0]*(n+1)
    for i in range(1,n+1):
        s[i]=sum((-1)**(j-1)*e[j]*s[i-j] for j in range(1,i))+(-1)**(i-1)*i*e[i]
    return s[n]


def scaled_coefficients(n):
    d=2*n+2; row=[]; a=b=0
    for m in range(1,d+2):
        a+=power_sum(m,n); b+=a; row.append(b)
    f=factorial(d); out=[0]*(d+1); poly=[1]
    for j in range(d+1):
        scale=row[0]*(f//factorial(j))
        for k,c in enumerate(poly): out[k]+=scale*c
        row=[v-u for u,v in zip(row,row[1:])]
        if j<d:
            poly=[-j*poly[0]]+[poly[k-1]-j*poly[k] for k in range(1,len(poly))]+[poly[-1]]
    return out


def signed_ws(N):
    w=[F(1)]
    for q in range(1,N+1):
        w.append(-sum(w[q-i]/(4**i*factorial(2*i+1)) for i in range(1,q+1)))
    return w


def check_tail():
    W=signed_ws(23)
    for odd in (True,False):
        B=[(F(5,2) if odd else 1-2*q)*w for q,w in enumerate(W)]
        H=[B[0]]
        for q in range(1,24):
            p=2*q-(1 if odd else 2)
            H.append(B[q]+(2*F(1,2)**p+F(3,2)**p)/factorial(p))
        assert all(0<H[q]<=4000*abs(B[q]) for q in range(13))
        assert 0<=H[13]-B[13]<abs(B[13])/3
        for q in range(13,24):
            n=q+1; tail=F(0)
            for r in range(1,q+1):
                j=n-r
                majorant=F(5,4)*F(5,16)**r/(factorial(r)*prod(2*i-1 for i in range(j+1,n+1)))
                majorant*=prod((F(j,3)+h)/(j+h) for h in range(r))
                tail+=majorant*abs(H[q-r]/H[q])
            assert H[q]*B[q]>0 and tail<F(3,4),(odd,q,tail)
    rho=F(25,98)
    assert F(16,9)*rho/(1-rho)+F(16000,3)*rho**12/(1-rho)<F(2,3)


if __name__=='__main__':
    check_tail()
    count=0
    for n in range(3,24):
        cs=scaled_coefficients(n)
        for k,c in enumerate(cs):
            assert c!=0 and (c<0)==expected_negative(n,k),(n,k,c)
            count+=1
    print(f'PASS: exact tail inequalities and {count} finite coefficient signs')
