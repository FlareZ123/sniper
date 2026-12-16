#!/usr/bin/env python3
"""Exact certificate for J_*(q) >= (1-q^(8/5))/6, 0<=q<=1.
Analytic endpoint intervals are handled in the manuscript.  On the compact
middle interval use positive Lagrange-inversion terms, rational exponential
bounds, and monotonicity on each grid cell. No floating-point assertions.
"""
from fractions import Fraction as F
from math import factorial

S=10**22
K=120


def exp_lower(x,N=25):
    return sum((x**h/factorial(h) for h in range(N+1)),F(0))


def exp_upper(x,N=25):
    assert 0<=x<=1
    return exp_lower(x,N)+F(2,factorial(N+1))


def lower_coeffs(K):
    # z=1-v solves z=A exp(z), A=e^{-1} E(u) E(q).
    # c_k = k^(k-1) e^(-k)/k! * integral u E(u)^k du.
    # Expand exp(ku) positively and integrate u^(h+1)(1-u)^k.
    eu=exp_upper(F(1))
    assert eu<F(2719,1000)
    out=[0]
    for k in range(1,K+1):
        H=2*k+30
        D=factorial(H+k+2)
        n=0
        ratio=D//factorial(k+2)
        power=1
        for h in range(H+1):
            n+=(h+1)*power*ratio
            power*=k
            if h<H:ratio//=h+k+3
        lower=F(k**(k-1)*n,D)/eu**k
        out.append((S*lower.numerator)//lower.denominator)
    return out


def j_lower_int(q,cs):
    E=exp_lower(q)*(1-q)
    z=(S*E.numerator)//E.denominator
    val=0
    for c in reversed(cs[1:]):val=c+val*z//S
    return val*z//S


def main():
    # q<=1/5: f=1-6J <=3H(q)<=7q^2/4 <=q^(8/5),
    # with last inequality raised to fifth power.
    assert F(7,4)**5*F(1,5)**2<1
    # q>=19/20: 6J/(1-q) >=6(3-e)exp(q-1)>8/5.
    assert 6*(3-exp_upper(F(1)))*F(19,20)>F(8,5)
    cs=lower_coeffs(K)
    D=10000
    minimum_margin=None
    for a in range(2000,9500):
        b=a+1
        jl=j_lower_int(F(b,D),cs)
        f=max(0,S-6*jl)
        # (1-6J_lower(b))^5 <= a^8, with a interpreted as a/D.
        assert f**5*D**8<=a**8*S**5,(a,b,jl)
        m=F(a**8,D**8)-F(f**5,S**5)
        if minimum_margin is None or m<minimum_margin:minimum_margin=m
    # Reuse the exact renewal coefficient/tail certificate in the same directory.
    from active_renewal_agent49 import coeffs, partial
    bs=coeffs(500)
    z0=F(7,25)
    z1,z2=F(4,15),F(7,30)
    lo=F(1,2)+partial(bs,z1)+partial(bs,z2)
    hi=lo+136*((z1/z0)**501+(z2/z0)**501)
    assert F(636546,1000000)<lo<=hi<F(636548,1000000)
    print('8/5-band exact top-dominance sufficient threshold in (0.636546,0.636548)')
    print('PASS 7500 exact rational middle cells and analytic endpoint constants')
    print('minimum rational margin (diagnostic):',float(minimum_margin))

if __name__=='__main__':main()
