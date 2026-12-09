#!/usr/bin/env python3
"""Exact independent certificate for the width-three packing counterexample.
Run with ordinary Python 3 (assertions enabled). No external packages.
"""
from fractions import Fraction as F
from math import factorial,lcm
from hashlib import sha256

# P(x) = sum C[j] T_j(10*x/37 - 1), T_j the Chebyshev polynomials.
C = (-65,110,-127,111,-120,111,-111,107,-102,101,-93,91,-84,80,-74,68,
     -63,56,-51,45,-39,34,-29,24,-19,15,-11,8,-5,3,-1,0,0,0,-2,3,
     -6,8,-13,17,-22,30,-34,45,-49,60,-68,75,-90,92,-112,111,-131,
     137,-143,167,-152,193,-167,205,-197,195,-241,173,-276,169,-266,
     216,-191,311,-82,389,-34,334,-161,64,-486,-361,-859,-709,-1000,
     -711,-734,-352,-249)
R0=2
H=10**300

def integrate(pieces,newfactor):
    """Integrate piecewise polynomials, scaling by one extra factorial step.
    Local variable on interval [j,j+1] is x-j. Extend the integral constantly
    for one additional unit interval. Each exact divisibility is checked.
    """
    c=0;out=[]
    for p in pieces:
        q=[c]
        for k,a in enumerate(p,1):
            v,rem=divmod(a*newfactor,k)
            assert rem==0
            q.append(v)
        c=sum(q);out.append(q)
    out.append([c]);return out

def conv(p,q):
    """Nonnegative integer convolution by carry-free Kronecker substitution."""
    assert min(p)>=0 and min(q)>=0
    bits=max(p).bit_length()+max(q).bit_length()+min(len(p),len(q)).bit_length()+1
    b=(bits+7)//8
    x=int.from_bytes(b''.join(v.to_bytes(b,'little') for v in p),'little')
    y=int.from_bytes(b''.join(v.to_bytes(b,'little') for v in q),'little')
    n=len(p)+len(q)-1
    z=(x*y).to_bytes(n*b,'little')
    return [int.from_bytes(z[i*b:(i+1)*b],'little') for i in range(n)]

def Bseq(N):
    """B_r=volume of the ordered b,c times; leading count coefficient is 2B_r.
    f_r(x) terminal-time density for births starting at height 0;
    g_r(x) analogous density starting at height 1. Both supported on [0,r].
    f_1=1 on [0,1], g_2=1 on [0,2]. Integrate cumulatively and extend by one.
    At step r, f and h=int_0^x g_r are scaled by (r-1)!.
    B_r=int f_r(x)*(2*int_0^x g_r - int_0^r g_r) dx.
    """
    f=[[1]];g=[[1],[1]]
    out=[F(0),F(1)]
    for r in range(2,N+1):
        f=integrate(f,r-1);h=integrate(g,r-1)
        assert len(f)==r and len(h)==r+1
        L=lcm(*range(1,2*r));weights=[L//k for k in range(1,2*r)]
        z=0;M=0
        for p,q in zip(f,h):
            z+=sum(a*b for a,b in zip(conv(p,q),weights))
            M+=sum(a*b for a,b in zip(p,weights))
        z=2*z-h[-1][0]*M
        out.append(F(z,L*factorial(r-1)**2));g=h
        if r%20==0:print('moments through',r,flush=True)
    return out

def witness():
    """Integer coefficients of R(x)=37^d P(x), d=84."""
    A=37;B=5;d=len(C)-1
    out=[0]*(d+1);p=[1];q=[-A,2*B]
    for j in range(d+1):
        if j==0:v=p
        elif j==1:v=q
        else:
            z=[0]*(j+1)
            for i,a in enumerate(q):z[i]-=2*A*a;z[i+1]+=4*B*a
            for i,a in enumerate(p):z[i]-=A*A*a
            p,q=q,z;v=q
        for i,a in enumerate(v):out[i]+=C[j]*A**(d-j)*a
    assert out[-1]!=0
    return out,A**d

def run():
    d=len(C)-1;assert d==84 and max(map(abs,C))==1000
    B=Bseq(R0+2*d)
    assert B[1:6]==[F(1),F(2,3),F(61,60),F(2873,1260),F(1170469,181440)]
    r,den=witness();square=[0]*(2*d+1)
    for i,a in enumerate(r):
        for j,b in enumerate(r):square[i+j]+=a*b
    q=sum(F(a)*B[R0+k] for k,a in enumerate(square))/den**2
    assert F(-64)<q<F(-63),q
    # The leading limit for M is 2q, strictly below -126.
    # M_s(1) <= 3^(4s+7); coefficients in H nonnegative.
    # The weighted coefficient norm of P at weight 81 is bounded by
    # 85*1000*47^84, since 2*||10x/37-1||_81+1 < 47.
    assert 2*(37+810)+37<47*37
    norm=F(sum(abs(a)*81**i for i,a in enumerate(r)),den)
    assert norm<=85*1000*47**84
    E=3**(4*R0+7)*(85*1000*47**84)**2
    assert E<H
    print('degree',d,'tail',R0,'largest index',R0+2*d)
    print('exact rational certificate: -64 < Q_B < -63')
    print('Q_B numerator digits',len(str(abs(q.numerator))), 'denominator digits',len(str(q.denominator)))
    print('Q_B sha256',sha256(f'{q.numerator}/{q.denominator}'.encode()).hexdigest())
    print('H bound: 10^300, exact error bound < 1')
    print('PASS: all integer H >= 10^300 give negative ordinary shifted-tail Hankel form.')

if __name__=='__main__':run()
