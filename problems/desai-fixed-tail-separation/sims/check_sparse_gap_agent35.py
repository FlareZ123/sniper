#!/usr/bin/env python3
"""Exact diagnostics for transformed-degree and sparse binary-gap gates."""
from fractions import Fraction as F
from random import Random
from check_binary_valuation_agent35 import profile
from check_binary_residue_agent35 import Rprod, mul2, bit, degreeQ, residue


def shifted_G(N,s,rho):
    lam=rho+[N-2*s]
    e=sum(l%2==0 for l in lam)
    assert e%2==1
    p=profile(lam)[0]
    beta=F(1,e+2)
    for k in range(1,s+1): beta*=F(k,2*(e+2+2*k))
    z=F(0)
    for j,c in enumerate(p):
        k=s+j
        if j:beta*=F(k,2*(e+2+2*k))
        z+=c*beta
    assert z>0
    return z


def run():
    rng=Random(35354108)
    # Exact constants and all sampled midpoint hypotheses (not collision tests).
    assert 47*F(997272,48828125)<1
    assert F(11)*F(47830853,1994544)>263
    assert F(1,15)+F(1,16)+F(1,1000)<F(2,15)
    assert 45**2<4*512 and 2000*3**32<4**32
    assert F(324,16303)<F(1,50)
    c=F(15,13)*F(81,64)*F(529,264)/(F(149,100)-F(81,16384))
    assert c==F(171396000,86983897)<2
    for E in range(8,201,2):
        eta=F(152,125)*F(3,5)**E
        lmin=(E+3)*(1-eta)/(2*eta)-1
        assert (5*E+7)*eta<1 and lmin>262 and 4*lmin>9*(E+3)*(E+2)
    # Exact derivative comparison, independent of the hyperbolic argument.
    deriv=0
    for _ in range(2000):
        l=rng.randrange(2,129); t=F(rng.randrange(1,1000),1000)
        z=l&-l; h=l-z
        if not h:continue
        sign=(-1)**l
        ratio=F(l,h)*(1+sign*t**(l-1))/(1-sign*t**l)
        m=F(1) if t<=F(1,2) else F(3,2)*(1-t*t)/(1+t**3)
        assert ratio>=m>=0
        assert m>=1-3*max(F(0),t-F(1,2))
        deriv+=1
    # Direct exact folded beta integrals check adjacent transformed-degree tilt.
    adj=0
    for _ in range(40):
        L=rng.randrange(263,600); E=2*rng.randrange(4,21);N=3*L+E+4
        rho=[rng.randrange(2,20) for _ in range(rng.randrange(2,8))]
        if (sum(l%2==0 for l in rho)+int(L%2==0))%2==0:rho.append(2)
        h=sum(l-(l&-l) for l in rho)
        G=[shifted_G(N,L+j,rho) for j in range(3)]
        for j in range(2):
            s=L+j; a=s+2;b=N-s
            mu=F(a,b-1); var=F(a*(a+b-1),(b-1)**2*(b-2))
            assert mu<=F(1,2) and var<=F(1,2*L)
            assert (s+1)*G[j]>=(N-s+F(13,15)*h)*G[j+1]
            adj+=1
    # Entire prefix intervals for general sparse high-bit patterns.
    prefix=0
    for m in range(1,4096,2):
        if m&(2*m):continue
        for b in range(9):
            q=1<<b;n=m*q
            assert all((n-j)&(2*n)==0 for j in range(q+1))
            prefix+=1
    # Non-power sparse gaps, direct GF(2) coefficient (not merely the sieve).
    gates=0
    for _ in range(2000):
        k=rng.randrange(4,9); b=rng.randrange(3,8);q=1<<b;P=1<<(k+b)
        m=rng.choice([m for m in range(5,1<<(k-1),2) if not m&(2*m)])
        n=m*q;L=P-n-1;E=2*rng.randrange(1,q//2)
        rho=[rng.randrange(2,15) for _ in range(rng.randrange(6))]
        if sum(l%2==0 for l in rho)%2==0:rho.append(2)
        H=Rprod(rho); h=H.bit_length()-1
        if E+h+1>q:continue
        a=[L,L+1,L+E+3];d=[L+2,L+2,L+E]
        if max(degreeQ(a+rho),degreeQ(d+rho))>=2*P-1:continue
        assert residue(n+1,E,H)==1
        assert bit(mul2(Rprod(a)^Rprod(d),H),2*P-2)==1
        gates+=1
    print(f'PASS: 97 midpoint hypotheses, {deriv} exact derivative bounds, {adj} exact adjacent ratios, {prefix} sparse prefix intervals, {gates} non-power residue gates')

if __name__=='__main__':run()
