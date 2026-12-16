#!/usr/bin/env python3
"""Exact rational certificate for the joint next-tier cutoff n >= 44.
No float enters an inequality. See joint-cutoff-agent125.md for completeness.
"""
from fractions import Fraction as F
from math import comb, factorial, prod

N, Q, S = 44, 10, 12
A, b = F(617,250), F(393,250)
K, gamma = (A/3)**2, A*A/12
x, zeta, u = A/2, F(11,2)*A/N, F(4,5)


def fall(n,k):
    assert n >= k >= 0
    return prod(range(n-k+1,n+1))


def tail(x,k):
    assert 0 <= x < k+1
    return x**k/factorial(k)/(1-x/(k+1))


def exp_upper(x):
    return sum(x**k/factorial(k) for k in range(12))+tail(x,12)


def profile_weights():
    """Sum 1/prod(j^c_j c_j!) by (#even,#odd>=3,excess)."""
    p={(0,0,0):F(1)}
    for j in range(2,S+3):
        out={}
        for (e,v,s),w in p.items():
            cmax=min(Q-e-v,(S-s)//(j-2) if j>2 else Q)
            for c in range(cmax+1):
                k=(e+c*(j%2==0),v+c*(j%2==1),s+(j-2)*c)
                out[k]=out.get(k,F(0))+w/(j**c*factorial(c))
        p=out
    return p


def Xg(t):
    assert 0 <= t < 1
    return sum(A*t**k/(k+2) for k in range(30))+A*t**30/(32*(1-t))


def Xa(t):
    assert 0 <= t < 1
    return sum((zeta**2 if k%2==0 else A)*t**k/(k+2) for k in range(30))+max(zeta**2,A)*t**30/(32*(1-t))


P=profile_weights()
# s>=2, generic character estimate; no defect penalty needed.
mixed2=sum(K*A**(e+v+s)*w/fall(N-e-v,s)
           for (e,v,s),w in P.items() if s>=2)
mixed2+=tail(Xg(zeta),Q+1)+exp_upper(Xg(u))*(zeta/u)**(S+1)

# Alternating character E_o on even n, zero on odd n with even cycles.
# Generic retained denominator after cancelling odd long cycles: (N-v)_(2e+s).
alt=sum(K*A**(2*e+v+s)*w/fall(N-v,2*e+s)
        for (e,v,s),w in P.items()
        if e+v and (e,v,s)!=(0,1,1))
alt+=tail(Xa(zeta),Q+1)+exp_upper(Xa(u))*(zeta/u)**(S+1)


def polynomial(d,q,kind):
    # Endpoint coefficient: avg high/low, both endpoints unrestricted, one endpoint.
    if kind=='avg': p=[F(1)]+[F(i+1,2) for i in range(1,q+1)]
    elif kind=='two': p=[F(i+1) for i in range(q+1)]
    elif kind=='one': p=[F(1) for _ in range(q+1)]
    else: raise ValueError(kind)
    for k in range(1,q+1):
        p=[sum(p[i-j*k]*comb(d*k,j)*b**j
               for j in range(min(i//k,d*k)+1)) for i in range(q+1)]
    return p


def residual(d):
    """All nonidentity types except exactly one 3-cycle."""
    t=mixed2+tail(x,9)+A*A/3*F(2,N)*tail(x,8)
    p=polynomial(d,8,'avg') if d<40 else None
    # Polynomial p is computed to degree 8: coefficients at q are unchanged.
    P2=polynomial(d,7,'two') if d<40 else None
    P1=polynomial(d,7,'one') if d<40 else None
    for q in range(1,9):
        g=A**q*K*gamma**max(0,d-2*q)/(2**q*factorial(q))
        if p is not None:
            h=factorial(q)*A**(2*q)*p[q]**2*K*gamma**max(0,d-6*q)/(2**q*fall(N,2*q))
            g=min(g,h)
        t+=g
        if q>=2:
            g=A**(q+1)*K*gamma**max(0,d-2*(q+1))/(3*2**(q-1)*factorial(q-1)*(N-q))
            if P2 is not None:
                C=b*sum(P2[:q])/2+sum(P1[:q])/N
                h=q*factorial(q)*A**(2*q+1)*K*gamma**max(0,d-6*q-2)*C*C*N*N/(3*2**(q-1)*fall(N,2*q+1))
                g=min(g,h)
            t+=g
    return t

# Machin pi enclosure, with alternating Taylor series at rational arguments.
def atan_bounds(z):
    p=sum((-1)**k*z**(2*k+1)/(2*k+1) for k in range(12))
    return p,p+z**25/25
l5,u5=atan_bounds(F(1,5)); l239,u239=atan_bounds(F(1,239))
pi_l,pi_u=16*l5-4*u239,16*u5-4*l239
assert F(31415926,10**7)<pi_l<pi_u<F(31415927,10**7)
a_l,a_u=2/pi_u,2/pi_l
assert A>1/a_l**2 and b>1/a_l and gamma<1
# For n and n-2 >=42, the alternating/one-defect spectral tails are <3^-19.
eps=F(1,3**19)
L0,U0=F(810568,10**6),F(810571,10**6)
LD,UD=F(537328,10**6),F(537331,10**6)
U1,Uh=F(518946,10**6),F(418,1000)
# c^2 R= 2a^2-2a+1, increasing for a>1/2.
assert L0 < 2*a_l*a_l-eps and 2*a_u*a_u+eps < U0
assert LD < 2*a_l*a_l-2*a_l+1-eps
assert 2*a_u*a_u-2*a_u+1+eps < UD
assert 2*a_u**3*(1+F(1,243)+F(1,648))+eps < U1
assert A*gamma/3 < Uh
# Single-3-cycle term is positive for D and dominates other one-defect terms.
assert (N-4)*LD+L0-U1 > (N-3)*U1+3*(UD-U1)
assert (N-4)*LD+L0-U1 > U0 and LD>U1
# Uniform residual bounds: d>=40 uses only monotone generic terms.
R=[residual(d) for d in range(41)]
assert alt < F(2063,10**6)
assert R[1] < F(25307,10**6)
assert max(R[2:]) < F(172651,10**6)
EA,E1,EH=F(2063,10**6),F(25307,10**6),F(172651,10**6)
# Square comparison avoids numerical roots.
C1,CH=F(723,10**5),F(1888,10**5)
assert C1*C1>EA*E1 and CH*CH>EA*EH
T=F(32,1000)
assert A*A*K/(3*(N-1))<T
lower=L0*LD-C1
assert lower>U0*U1+C1 # alt + wrong one defect; one 3-cycle cancels favorably
assert lower>U0*Uh+CH+T
assert lower>UD*UD+E1+T
assert lower>Uh*Uh+EH+T
assert lower>UD*Uh+(E1+EH)/2+T # AM-GM bound
assert L0*L0-EA > U0*UD+C1+T # alternating cross > next tier
print('profiles',len(P),'N',N)
print('alt residual upper < 2063/1000000; d=1 < 25307/1000000; d>=2 < 172651/1000000')
print('all 41 defect rows and all rational separation margins PASS')
