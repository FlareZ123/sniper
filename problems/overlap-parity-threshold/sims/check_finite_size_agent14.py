#!/usr/bin/env python3
"""Diagnostic for independent B finite-size expansion, not a proof.
Exact hypergeometric weighted sums, high-precision convergent profile sums.
Run Python 3 + mpmath. No search/optimization certificate is inferred.
"""
from fractions import Fraction
from math import comb
import mpmath as mp
mp.mp.dps = 60

def exact_S(n,k):
    return sum((Fraction((-1)**m*comb(k,m)*comb(n-k,k-m),comb(n,k))
                * (Fraction(m,m+2)+Fraction(k*(k-m)*(4*m+2),m*(m+1)*(m+2))))
               for m in range(max(2,2*k-n),k+1))

def ratmp(q):
    return mp.mpf(q.numerator)/q.denominator

def moment_derivative(mu,j,weight):
    # Differentiate exp(-mu)*mu^m/m! j times by the product rule.
    return mp.exp(-mu)*mp.fsum((-1)**m * weight(m) *
        mp.fsum(mp.mpf(comb(j,l))*(-1)**(j-l)*mu**(m-l)/mp.factorial(m-l)
                for l in range(min(m,j)+1)) for m in range(2,151))

def wh(m): return mp.mpf(4*m+2)/(m*(m+1)*(m+2))
def wl(m): return mp.mpf(2)/(m+1)-mp.mpf(6)/(m+2)
def wq(m): return mp.mpf(m)/(m+2)

def profiles(mu):
    H=[moment_derivative(mu,j,wh) for j in range(5)]
    L=[moment_derivative(mu,j,wl) for j in range(3)]
    U=moment_derivative(mu,0,wq)
    F=mu*H[0]
    J=-mu**2*H[2]+L[0]
    T=mu**4*H[4]/2+5*mu**3*H[3]/3+(1+mu)*mu**2*H[2]/2-mu**2*L[2]+U
    return F,mp.sqrt(mu)*J,T+F

# Verify exact rational numerator expansion and the Bonferroni error for a
# broad deterministic grid; this is in addition to the universal Lean proof.
checks=0
for k in range(2,81):
    for r in range(k+1):
        A=r*(r-1)
        B=r*(r-1)*(2*r-1)//6
        P=Fraction(1)
        for j in range(r): P*=Fraction(k-j,k)**2
        tr=1-Fraction(A,k)+Fraction(A*A,2*k*k)-Fraction(B,k*k)
        assert 0<=tr-P<=Fraction(A**3,6*k**3)
        for n in (k*k//2,k*k,2*k*k):
            mu=Fraction(k*k,n)
            c=Fraction(A*A,2)-B+mu*A/2
            assert c==Fraction(r*(r-1)*(r-2)*(r-3),2)+Fraction(5*r*(r-1)*(r-2),3)+(1+mu)*A/2
            checks+=1
print('exact rational coefficient checks:',checks)

# Compute all three corrections at exact rational mu, not fixed target mu.
for lam in (mp.mpf('0.4'),mp.mpf('1.5'),mp.mpf('2.5'),mp.mpf('4')):
    print('target lambda',lam)
    for n in (400,1600,6400,25600):
        k=int(mp.nint(mp.sqrt(n*lam)))
        mu=mp.mpf(k*k)/n
        S=ratmp(exact_S(n,k))
        E=S/(n-1)
        F,G,T=profiles(mu)
        a=(E-F)*mp.sqrt(n)
        b=(E-F-G/mp.sqrt(n))*n
        c=(E-F-G/mp.sqrt(n)-T/n)*n**mp.mpf('1.5')
        print(n,k,'first residual',mp.nstr(a-G,8),'second residual',mp.nstr(b-T,8),'scaled third remainder',mp.nstr(c,8))
        assert abs(c)<1000 # generous diagnostic only

# A bounded numerical illustration of the unique limit maximum and lattice shift.
F=lambda x: profiles(x*x)[0]
G=lambda x: profiles(x*x)[1]
x0=mp.findroot(lambda x:mp.diff(F,x), (mp.mpf('1.3'),mp.mpf('1.8')))
shift=-mp.diff(G,x0)/mp.diff(F,x0,2)
print('x0',mp.nstr(x0,25),'mu0',mp.nstr(x0*x0,25),'C*',mp.nstr(F(x0),25),'shift',mp.nstr(shift,25))
for n in (400,1600,6400,25600):
    y=x0*mp.sqrt(n)+shift
    k0=int(mp.nint(y))
    vals={k: exact_S(n,k) for k in range(max(2,k0-3),k0+4)}
    best=max(vals,key=vals.get)
    print('n',n,'rounded prediction',k0,'local exact maximizer',best,'center',mp.nstr(y,16))
    assert best in (int(mp.floor(y)),int(mp.ceil(y)))
print('PASS: diagnostic only')
