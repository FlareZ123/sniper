#!/usr/bin/env python3
"""Independent exact Hankel and angular-moment replay, plus numerical diagnostics.
Requires sympy and mpmath. The analytic manuscript proves all-dimensional claims.
"""
from fractions import Fraction
from math import comb, factorial, prod
import sympy as sp
import mpmath as mp


def hog(d,n,k):
    return prod(Fraction(factorial(n+j)*factorial(j), factorial(k+j)*factorial(n-k+j)) for j in range(d))


def row(d,n):
    return sum(hog(d,n,k) for k in range(n+1))


def disk_mixed(j,a,b):
    # The beta expectation of |gamma|^(2h), followed by angular projection.
    return sum(Fraction(comb(a,h)*comb(b,h)*factorial(h)*factorial(j), factorial(h+j))
               for h in range(min(a,b)+1))


def exact_checks():
    mixed=0
    for j in range(1,13):
        for a in range(16):
            for b in range(16):
                assert disk_mixed(j,a,b)==Fraction(factorial(j)*factorial(j+a+b),factorial(j+a)*factorial(j+b))
                mixed+=1
    count=0
    for d in range(1,13):
        for n in range(17):
            result=sum(comb(n,k)*prod(disk_mixed(j,k,n-k) for j in range(1,d)) for k in range(n+1))
            assert result==row(d,n)
            count+=1
    x=sp.symbols('d')
    A=[sp.Poly(sum(prod((x+i+j-1)/sp.Integer(i+j-1) for i in range(1,k+1) for j in range(1,n-k+1))
                    for k in range(n+1)),x).as_expr() for n in range(8)]
    D=[sp.factor(sp.Matrix(m,m,lambda i,j:A[i+j+1]).det(method='domain-ge')) for m in range(1,5)]
    P=x**9+18*x**8+83*x**7-214*x**6-2605*x**5-5602*x**4-1235*x**3-3490*x**2-10068*x-1080
    expected=[2,x*x-1,x*x*(x-1)**2*(x+1)**2*(3*x+2)/72,-x**4*(x-1)**3*(x+1)**3*(x+2)*P/74649600]
    for a,b in zip(D,expected):assert sp.expand(a-b)==0
    assert all(c>0 for c in sp.Poly(P.subs(x,x+5),x).all_coeffs())
    for d,expected in [(3,[2,8,88,2832,202112,-115894592]),(4,[2,15,700,163385,-2220868988])]:
        a=[row(d,n) for n in range(2*len(expected))]
        got=[sp.Matrix(m,m,lambda i,j:a[i+j+1]).det() for m in range(1,len(expected)+1)]
        assert got==expected
    print('exact mixed moments:',mixed,'row checks:',count,'symbolic minors:',len(D),'small dimension minors:',11,flush=True)


def angular(j,s,m):
    # Normalized Fourier mode under R^s tilt. Reciprocal gamma handles zeros.
    a=mp.mpf(j)+1+s/2
    return mp.gamma(a)**2*mp.rgamma(a+mp.mpf(m)/2)*mp.rgamma(a-mp.mpf(m)/2)


def numerical_checks():
    mp.mp.dps=35
    nq=0
    for s in map(mp.mpf,['-0.8','0','0.6','1','2.3']):
        for j in (1,2,5):
            normal=mp.beta(mp.mpf('0.5'), j+(s+1)/2)
            for m in (0,1,2,3,7):
                got=2*mp.quad(lambda theta:mp.cos(theta)**(2*j+s)*mp.cos(m*theta),[0,mp.pi/2])/normal
                assert abs(got-angular(j,s,m))<mp.mpf('1e-27'),(s,j,m,got,angular(j,s,m))
                nq+=1
    # The exact even mode telescopes. At s=0 all even modes >=4 vanish.
    for s in map(mp.mpf,['-0.8','0','0.6','1','2.3']):
        for d in (2,3,8,32):
            a2=mp.fprod(angular(j,s,2) for j in range(1,d))
            assert abs(a2-(1+s/2)/(d+s/2))<mp.mpf('1e-30')
    for d in (2,3,4,8,16,64,256):
        # Compute sign bias from the Fourier series of sign(cos theta), independently
        # compared with its first mode; bound residual via |phi_1(m)|/m <= C/m^4.
        first=mp.fprod(angular(j,mp.mpf(0),1) for j in range(1,d))
        third_rest=mp.fprod(angular(j,mp.mpf(0),3) for j in range(2,d))
        bias=mp.mpf(0)
        for m in range(1,122,2):
            # gamma ratio recurrence gives every factor, including negative values.
            f=mp.fprod(angular(j,mp.mpf(0),m) for j in range(1,d))
            bias+=(-1)**((m-1)//2)*f/m
        bias*=4/mp.pi
        assert abs(bias-4/mp.pi*first)<=third_rest # deliberately loose rigorous residual bound
        assert 0<first<1
        print('d=%d  P(X<0) Fourier approx=%s  scaled first mode=%s'%(d,mp.nstr((1-bias)/2,12),mp.nstr(first*d**mp.mpf('.25'),12)))
    print('numerical angular quadratures:',nq,flush=True)

if __name__=='__main__':
    exact_checks()
    numerical_checks()
