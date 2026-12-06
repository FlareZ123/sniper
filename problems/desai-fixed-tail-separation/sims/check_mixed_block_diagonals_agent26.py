#!/usr/bin/env python3
"""Exact diagnostics for mixed-block diagonal nonvanishing and affine-ray rigidity.

The floating trigonometry proposes rational lobe witnesses only; every
accepted witness is verified with exact rational polynomial evaluation.
The universal lobe comparison and analytic moment argument are in the proof.
Requires only the standard library and check_diagonal_primes_agent26.py.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from math import atan2, cos, exp, log, pi, sin, tan
from check_diagonal_primes_agent26 import D0, parity, parts, tail_q, mul, primes, modfrac, vden, fpoly


@lru_cache(None)
def power_coeff(block,a,j):
    p=tail_q(block); D=D0(block); alpha=F(a,D)
    P=tuple(F(x,p[0]) for x in p); v=[F(1)]
    for k in range(1,j+1):
        v.append(sum(P[i]*((alpha+1)*i-k)*v[k-i]
                     for i in range(1,min(k,len(P)-1)+1))/k)
    return tuple(v)


def diagonal(block,rho,j):
    v=power_coeff(block,2*j-D0(rho)-2,j)
    return sum(c*v[j-i] for i,c in enumerate(tail_q(rho)) if i<=j)


def derivative(a): return tuple(i*a[i] for i in range(1,len(a)))


def add(*ps):
    out=[0]*max(map(len,ps))
    for p in ps:
        for i,x in enumerate(p):out[i]+=x
    return tuple(out)


def ode_checks():
    for d in range(3,301):
        f=fpoly(d); fp=derivative(f); fpp=derivative(fp)
        # (1+x^2) f'' - 2(d-1)x f' + d(d-1)f = 0
        assert not any(add(mul(fpp,(1,0,1)),(0,)+tuple(-2*(d-1)*x for x in fp),tuple(d*(d-1)*x for x in f)))
        if d>=4:
            assert 2*d*d>6*d+6 and 2*d*d>5*(d+2)
    return 298


def real_value(d,x):
    # 2^(d-1) f_d(x) = Im((x+i)^d), exact rational value.
    a,b=x.numerator,x.denominator
    re,im=1,0
    for _ in range(d): re,im=a*re-b*im,b*re+a*im
    return F(im,b**d)


def abs_float(d,x):
    t=atan2(1.0,x)
    return abs(sin(d*t))*exp(-d*log(sin(t)))


def lobe_witnesses():
    count=0
    for d in range(4,81):
        c=1/tan(pi/(d-1)); u=1/tan(pi/d)
        for i in range(64):
            x=F(round(c*i/64*10**8),10**8)
            v=abs(real_value(d,x)); w=abs(real_value(d-1,x))
            # Locate the equal-height point on the right branch numerically,
            # then move a little toward its maximum. Exact inequalities below
            # are the only acceptance test (no float tolerance).
            lo,hi=c,u
            for _ in range(60):
                mid=(lo+hi)/2
                if abs_float(d,mid)>float(v):lo=mid
                else:hi=mid
            z=(lo+hi)/2
            found=False
            for k in range(1,13):
                y=F.from_float(z-(z-c)*10**(-k))
                if y>x and abs(real_value(d,y))>v and abs(real_value(d-1,y))>w:
                    found=True;break
            # An x at a zero of f is also dominated by the explicit midpoint;
            # floating trig near a root is not used as a certificate.
            if not found and v==0:
                y=F.from_float(1/tan(2*pi/(2*d-1)))
                found=y>x and abs(real_value(d,y))>v and abs(real_value(d-1,y))>w
            assert found,(d,x,v,w)
            count+=1
    return count


def prime_checks():
    blocks=[p for n in range(5,14) for p in parts(n) if len(set(p))>=2]
    tails=[p for n in range(9) for p in parts(n)]
    ps=primes(400)
    heights=cong=vals=0; zeros=[]
    for block in blocks:
        D=D0(block); Q=tail_q(block); K=Q[0]*D*D; C=K*2**(D+3); amax=block.count(max(block))
        for rho in tails:
            E=D0(rho)
            if D%2==0 and E%2==0:continue
            diag=[]
            for j in range(31):
                a=diagonal(block,rho,j);diag.append(a)
                B=a*K**j
                assert B.denominator==1
                if 2*j>=E+2:
                    assert abs(B)<=2**E*C**j
                    heights+=1
                    if (amax*(2*j-E-2))%D and not a:zeros.append((block,rho,j))
            coeff=tail_q(rho)
            for b in range(1,11):
                coeff=mul(coeff,Q)
                if (E+b*D)%2!=1:continue
                n=E+b*D+2
                I=None
                if b<=3:I=sum((F(v,n-2*j) for j,v in enumerate(coeff)),F(0))/2**(n-2)
                for p in ps:
                    if p>n:break
                    if p<=max(D,n//3) or p==2:continue
                    j=(n-p)//2
                    if j>=len(diag):continue
                    assert (amax*(2*j-E-2))%D != 0
                    q=coeff[j] if j<len(coeff) else 0
                    v=pow(Q[0],b,p)*modfrac(diag[j],p)%p
                    assert q%p==v,(block,rho,b,p,j)
                    cong+=1
                    if I is not None:
                        assert vden(I.denominator,p)==int(v!=0)
                        vals+=1
    return len(blocks),heights,cong,vals,zeros


def saturation_checks():
    pairs=hits=0
    for M in range(4,22):
        profiles=list(parts(M)); cs=[Counter(p) for p in profiles]
        for i,A in enumerate(cs):
            for j,B in enumerate(cs):
                if i==j:continue
                pairs+=1
                for d,x in A.items():
                    if d<3:continue
                    s=d*(x-B[d])
                    if s>0 and s%M==0:
                        m=s//M
                        assert m==1 and A==Counter({d:M//d}) and not B[d]
                        hits+=1
    return pairs,hits


if __name__=='__main__':
    print('ODE / scalar identities PASS',ode_checks(),flush=True)
    print('Exact rational simultaneous lobe witnesses PASS',lobe_witnesses(),flush=True)
    b,h,c,v,z=prime_checks()
    print('Mixed-block diagonals PASS',b,'blocks;',h,'height checks;',c,'prime congruences;',v,'exact valuations; finite nonintegral zeros (diagnostic only)',len(z),z[:8],flush=True)
    print('Saturation PASS',saturation_checks(),flush=True)
