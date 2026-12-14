"""Exact conserved-slope renewal/dilation diagnostics; no floating point."""
from fractions import Fraction as F
from math import comb, gcd


def first_return_counts(r,s,m):
    d=r+s
    U=[comb(d*k,r*k) for k in range(m+1)]
    f=[0]*(m+1)
    for k in range(1,m+1):
        f[k]=U[k]-sum(f[i]*U[k-i] for i in range(1,k))
        assert f[k]>=0
    return U,f


def check(r,s,m):
    d=r+s; lam=F(r*s,d)
    U,f=first_return_counts(r,s,m)
    a=F(r**r*s**s,d**d)
    b=F(2**r,3**d)
    S=[F(1)];P=[F(1)];moment=F(0);pmoment=F(0)
    for k in range(1,m+1):
        u=U[k]*a**k
        # 1/4 <= sqrt(lam*k)*u <= 1.
        assert F(1,16)<=lam*k*u*u<=1
        x=f[k]*a**k; y=f[k]*b**k
        S.append(S[-1]-x);P.append(P[-1]-y)
        moment+=k*x;pmoment+=k*y
        assert P[k]>=S[k]>0
        assert S[k]**2>=min(F(1),lam/k)/576**2
        assert S[k]**2<=64*min(F(1),lam/(k+1))
        assert sum(S[:k])==moment+k*S[k]
        assert sum(P[:k])==pmoment+k*P[k]
        assert pmoment<=moment<=9216*k*P[k]
        # Rational tilt below the theorem's exponential tilt.
        t=1+F(1,20000*k)
        assert sum(f[i]*b**i*t**i for i in range(1,k+1))<=1
    return m


def run():
    profiles=0
    for r in range(1,13):
        for s in range(1,13):
            if gcd(r,s)==1:
                profiles+=check(r,s,32)
    print('exact renewal and tilt cutoff checks:',profiles)
    gaps=0
    for r in range(1,101):
        for s in range(1,101):
            if gcd(r,s)!=1 or r==2*s:continue
            d=r+s;lam=F(r*s,d)
            rho=F(2**r*d**d,3**d*r**r*s**s)
            assert 0<rho<1
            assert lam*(1-rho)>=F(1,45)
            gaps+=1
    print('exact noncritical gap parameter checks:',gaps)
    print('PASS')

if __name__=='__main__':run()
