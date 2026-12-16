#!/usr/bin/env python3
"""Exact diagnostics for minimum-cycle endpoint separation; no dependencies."""
from functools import lru_cache
from fractions import Fraction
from math import comb, lcm, prod

@lru_cache(None)
def partitions(n, least=2):
    if n == 0:
        return ((),)
    return tuple((k,)+p for k in range(least,n+1)
                 for p in partitions(n-k,k))

@lru_cache(None)
def cycle(l):
    # 2**l F_l(y), including F_1=1.
    return tuple(2*comb(l,i) if (l-i)%2 else 0 for i in range(l+1))

def multiply(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                c[i+j]+=x*y
    return tuple(c)

@lru_cache(None)
def polynomial(p):
    if not p:
        return (1,)
    return multiply(cycle(p[0]),polynomial(p[1:]))

@lru_cache(None)
def integral_weights(n,rho,eps):
    # Common positive integer denominator, omitting 2**sum(rho).
    q=polynomial(rho)
    den=lcm(*range(1,n+len(q)+eps+1))
    return tuple(sum(a*(den//(i+j+eps+1)) for j,a in enumerate(q) if a)
                 for i in range(n+1))

def value(poly,y):
    z=Fraction(0)
    for a in reversed(poly):
        z=z*y+a
    return z

@lru_cache(None)
def endpoint(n,delta):
    return tuple(comb(n,i)*(1+delta*(-1)**i) for i in range(n+1))

@lru_cache(None)
def beta_poly(n,h):
    return multiply(tuple(comb(n-h,i) for i in range(n-h+1)),
                    tuple((-1)**i*comb(h,i) for i in range(h+1)))

@lru_cache(None)
def kernel(n,h,rho,eps):
    return sum(a*b for a,b in zip(beta_poly(n,h),integral_weights(n,rho,eps)))

def main():
    tails=tuple(p for c in range(9) for p in partitions(c))
    checks=constant_equalities=pointwise=derivative=lower=strong=upper=0
    for l in range(2,81):
        f=cycle(l);g=cycle(l-1)
        assert all(i*f[i]==l*g[i-1] for i in range(1,l+1))
        derivative+=1
    for n in range(4,43):
        for p in partitions(n):
            if len(p)<2:continue
            L=p[0];d=L+1;sgn=(-1)**(L+1)
            poly=polynomial(p)
            actual=(-1)**(n-len(p))
            for delta_sign in (-1,1):
                delta=tuple(a-b for a,b in zip(poly,endpoint(n,delta_sign)))
                for rho in tails:
                    C=sum(rho)
                    for eps in (0,1):
                        ws=integral_weights(n,rho,eps)
                        gap=sgn*sum(a*b for a,b in zip(delta,ws))
                        equal=(not rho and eps==0 and L%2==1 and delta_sign==1
                               and all(k==d for k in p[1:]))
                        assert (gap==0 if equal else gap>0),(p,rho,eps,gap)
                        checks+=1
                        constant_equalities+=equal
                        if eps==1:
                            if n>=3*d:
                                kd=kernel(n,d,rho,eps)
                                assert 3*(n+1)*gap >= 2*kd>0
                                lower+=1
                            if n+1>=8*d:
                                kd=kernel(n,d,rho,eps)
                                assert 6*d*gap >= (C+3)*kd>0
                                strong+=1
                            if delta_sign==actual:
                                kl=kernel(n,L,rho,eps)
                                assert gap <= 6*(n//L)*kl
                                upper+=1
            # Exact pointwise envelope at positive rational y. Raising to d
            # clears the fractional power; both sides share 2**(n*d).
            if n<=26:
                for y in (Fraction(1,9),Fraction(1,2),Fraction(8,9)):
                    left=value(poly,y)**d
                    right=value(cycle(L),y)**d*value(cycle(d),y)**(n-L)
                    equal=all(k==d for k in p[1:])
                    assert (left==right if equal else sgn*(left-right)>0),(p,y)
                    pointwise+=1
    print(f'PASS {checks:,} signed endpoint integrals; {constant_equalities:,} exact constant-weight equalities; {pointwise:,} rational pointwise envelopes; {derivative} derivative identities; {lower:,} general lower bounds; {strong:,} strengthened lower bounds; {upper:,} folded upper bounds')

if __name__=='__main__':main()
