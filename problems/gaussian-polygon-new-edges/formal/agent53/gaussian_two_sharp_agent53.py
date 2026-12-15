#!/usr/bin/env python3
"""Integer-only upper certificates for MO 375939, two-polygon sharp constant.

All mesh calculations use outward fixed-point arithmetic on denominator Q.
The companion proof supplies the analytic Rice identity, exact (2,2) value,
quadrature error, and stochastic monotonicity. No floating-point proof inputs.
"""
from fractions import Fraction as F
from math import isqrt
import argparse

Q = 1 << 40
R = 7
PI_LO, PI_HI = F(314159,100000), F(314160,100000)
C_LO, C_HI = F(39894,100000), F(39895,100000)
ROOT_HI = F(798,1000)


def ceildiv(a, b):
    return -(-a // b)


def down(x):
    return x.numerator * Q // x.denominator


def up(x):
    return ceildiv(x.numerator * Q, x.denominator)


def mulup(a,b):
    return ceildiv(a*b,Q)


def atan_bounds(x, terms=12):
    # Even number of terms is the lower partial sum.
    assert 0 < x < 1 and terms % 2 == 0
    low = sum(((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(terms)), F(0))
    return low, low+x**(2*terms+1)/F(2*terms+1)


def constants():
    a,b=atan_bounds(F(1,5)); c,d=atan_bounds(F(1,239))
    assert PI_LO < 16*a-4*d <= 16*b-4*c < PI_HI
    assert C_LO**2 * 2 * PI_HI < 1
    assert C_HI**2 * 2 * PI_LO > 1
    assert ROOT_HI**2 * PI_LO > 2
    # (2,2) exact formula and atan x >= x-x^3/3, using sqrt(2)>7/5.
    assert F(7,5)**2 < 2
    assert 2 + F(35,36)*2*F(7,5)/PI_HI**2 > F(227,100)


def exp_bounds(i,N):
    x=F(i*i,128*N*N)   # exp(-i^2/(2*N^2)) = exp(-x)^64
    assert 0 <= x < 1
    p=F(1); term=F(1)
    for j in range(1,13):
        term=-term*x/j
        p += term
    # Even Taylor sum overestimates; one further odd term underestimates.
    low=p-term*x/13
    assert 0 < low <= p
    l,h=down(low),up(p)
    for _ in range(6):
        l=l*l//Q
        h=mulup(h,h)
    return l,min(Q,h)


def arrays(N):
    el=[];eh=[]
    for i in range(R*N+1):
        a,b=exp_bounds(i,N);el.append(a);eh.append(b)
    fl=[Q//2];fh=[Q//2]
    sl=0;sh=0
    for i in range(1,R*N+1):
        sl+=el[i-1]+el[i];sh+=eh[i-1]+eh[i]
        # Composite trapezoid absolute error <= x_i/(6*N^2)
        # since |(exp(-x^2/2))''| <= 2.
        err=ceildiv(Q*i,6*N**3)
        a=max(0,sl//(2*N)-err)
        b=ceildiv(sh,2*N)+err
        fl.append(Q//2+a*C_LO.numerator//C_LO.denominator)
        fh.append(min(Q,Q//2+ceildiv(b*C_HI.numerator,C_HI.denominator)))
    assert all(0<=a<=b<=Q for a,b in zip(fl,fh))
    den=[min(Q,isqrt((Q*N)**2//(N*N+j*j))+1) for j in range(N)]
    return el,eh,fl,fh,den


def powers(v,exps):
    return {p:[ceildiv(x**p,Q**(p-1)) for x in v] for p in exps}


def certify(N, sizes, tail=True):
    el,eh,fl,fh,den=arrays(N)
    exps=sorted(set([n-1 for n in sizes]+([9] if tail else [])))
    pp=powers(fh,exps);nn=powers([Q-x for x in fl],exps)
    ss={n:0 for n in sizes};st=0
    for i in range(R*N):
        for j in range(N):
            lo=(i*j)//N
            hi=ceildiv((i+1)*(j+1),N)
            w=mulup(mulup(eh[i],eh[lo]),den[j])
            for n in sizes:
                p=n-1
                v=mulup(pp[p][i+1],pp[p][hi])+mulup(nn[p][i],nn[p][lo])
                ss[n]+=mulup(w,v)
            if tail:
                # Absolute-magnitude bound for size 10 versus size 2.
                # Both wedges: F(r)^9+(1-F(r))^9 and F(rt)^9+(1-F(rt))^9.
                v=pp[9][i+1]+nn[9][i]+pp[9][hi]+nn[9][lo]
                st+=mulup(w,v)
    c=4*ROOT_HI/PI_LO
    for n,z in sorted(ss.items()):
        integral=F(z,Q*N*N)+F(2*eh[-1],Q*R)
        result=c*n*n*integral
        assert result < F(227,100), (n,result)
        print(f"diagonal n={n}: N={N}, integer_sum={z}, tail_exp_upper={eh[-1]}, upper={ceildiv(result.numerator*10**9,result.denominator)}/1e9")
    if tail:
        integral=F(st,Q*N*N)+F(4*eh[-1],Q*R)
        result=c*10*integral
        assert result < F(227,100), result
        print(f"size >=10: N={N}, integer_sum={st}, tail_exp_upper={eh[-1]}, upper={ceildiv(result.numerator*10**9,result.denominator)}/1e9")
    return ss, st, eh[-1]


def main():
    constants()
    # Finer mesh only for the close n=3 case. Coarse independent cells suffice otherwise.
    certify(256,[3],False)
    certify(128,[4,5,6,7,8,9],True)
    print("PASS: every non-(2,2) case is below 227/100; exact (2,2) is above it.")

if __name__ == '__main__':
    main()
