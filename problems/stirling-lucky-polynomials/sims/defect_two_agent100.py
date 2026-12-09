#!/usr/bin/env python3
"""Exact rational GF algebra and independent compressed Dyck-history diagnostic.
Requires SymPy. The unbounded result follows from the manuscript's formal
power series identities and integer inequality, not the finite replay."""
from collections import defaultdict
from fractions import Fraction
from math import comb
import sympy as S

def gf_check():
    y,u,v,x,a,m,D,n=S.symbols('y u v x a m D n')
    c=1+y; d=1-y; z=y/c**2
    w=u*v; r=x*w
    K=lambda p:p/(1-p)**2-p
    t1=(x**2*w**2+w*K(r))/(1-x)**2-x**2*(w**2+2*w**3)
    t2=r*K(r)/((1-x)*(1-x*v))
    h3=w*K(r)/(1-x*v)-2*w**3*x**2
    t3=(1+2*y/d)*x*S.diff(h3,x)-(1+4*y/d)*h3
    G=z**2*w**2+z**3*(w**2+4*w**3)+z/c**2*(t1+t2+t3).subs(x,y/c)
    H=S.factor(G.subs(v,1)); J=S.factor(G.subs(u,1))
    h0=S.factor(H.subs(u,c))
    assert S.cancel(c*h0-y**2*(1+y*y)/d**4)==0
    dz=lambda f:y*c/d*S.diff(f,y)
    du=lambda f:u*S.diff(f,u)
    dv=lambda f:v*S.diff(f,v)
    adj=S.factor(z*c**2*(2*dz(J).subs(v,c)-dv(J).subs(v,c)+(J.subs(v,c)-h0)/y))
    N1=y*a+1
    N2=y*a*(a-1)/2+c*a
    N3=y*a*(a-1)*(a-2)/6+c*a*(a-1)/2
    r0=N1/d
    r1=N2/d+y*N1/d**2
    r2=2*(N3/d+y*N2/d**2+y**2*N1/d**3)+r1
    j=y/d*(a*(r1+r0)+c*S.diff(r1+r0,y)-(r2+r1))
    f2=S.Poly(S.cancel(c**3*((2*m+1+1/y)*r0+(2*m+1/y)*r1-r2+2*j)-c**4/y**2*r0+c**4/y**2),a,m)
    sep=0
    for (i,k),co in f2.terms():
        t=H
        for _ in range(i): t=S.factor(du(t))
        for _ in range(k): t=S.factor(dz(t))
        sep+=co*S.factor(t.subs(u,c))
    sep=S.factor(z**2*sep)
    ans=y**3*(2+10*y+41*y**2+107*y**3+89*y**4+94*y**5-3*y**6+17*y**7-5*y**8)/(d**9*c**2)
    assert S.cancel(adj+sep-ans)==0
    delta=S.Rational(13,256)*D**2-S.Rational(35,128)*D+S.Rational(165,256)-S.Rational(127,128)/D+S.Rational(71,64)/D**2-S.Rational(103,128)/D**3+S.Rational(31,64)/D**4-S.Rational(83,128)/D**5+S.Rational(159,256)/D**6+S.Rational(3,64)/D**7-S.Rational(105,256)/D**8+S.Rational(11,64)/D**9
    assert S.cancel(ans.subs(y,(1-D)/(1+D))-delta)==0
    p=q=0
    for term in S.Add.make_args(S.expand(delta)):
        co,power=term.as_coeff_exponent(D); exponent=-int(power)
        if exponent<=0: continue
        if exponent%2==0:
            j=exponent//2
            p+=co*S.prod(n+i for i in range(1,j))/S.factorial(j-1)
        else:
            j=(exponent-1)//2
            q+=co*S.prod((2*n+2*i-1)/S.Integer(2*i-1) for i in range(1,j+1))
    q+=S.Rational(35,128)/(2*n-1)
    assert S.cancel(p+(35*n**3+51*n**2-340*n-924)/512)==0
    assert S.cancel(q-(88*n**5+744*n**4-1029*n**3-8481*n**2-3082*n+4200)/(1680*(2*n-1)))==0
    a0=840*(n+3)**2*(n+1)*(2*n-1)
    b0=105*(2*n-1)*(29*n**3+269*n**2+788*n+1116)
    c0=32*(88*n**5-96*n**4-3129*n**3-9741*n**2-2662*n+4620)
    e=(3*n+1)*a0-c0
    r=S.symbols('r')
    f=((n+3)/8-(n+1)*r/2)**2-r*(p+q*r)/(n+1)
    assert S.cancel(53760*(n+1)*(2*n-1)*f-(a0-b0*r-c0*r*r))==0
    for expr in (c0,e,e**2-(3*n+1)*b0**2):
        assert all(co>0 for co in S.Poly(expr.subs(n,n+8),n).all_coeffs())
    assert S.expand(4*(n+1)**2*(3*n+1)-(3*n+4)*(2*n+1)**2)==n
    print('Exact GF, extraction and positivity identities PASS')

def formula(n):
    if n==0: return 1,0,0
    B=comb(2*n,n); A=4**n
    f0=B//(n+1)
    f1=((n+3)*A-4*(n+1)*B)//8
    if n<2: return f0,f1,0
    p=Fraction(-35*n**3-51*n**2+340*n+924,512)
    q=Fraction(88*n**5+744*n**4-1029*n**3-8481*n**2-3082*n+4200,1680*(2*n-1))
    f2=p*A+q*B
    assert f2.denominator==1
    return f0,f1,int(f2)

def replay(N):
    states={(2,()):1}
    for m in range(N+1):
        counts=[0,0,0]
        for (r,hs),v in states.items(): counts[2-r]+=v
        assert tuple(counts)==formula(m),(m,counts,formula(m))
        if m>=2: assert counts[1]**2>counts[0]*counts[2]
        assert (3*m+1)*comb(2*m,m)**2<=16**m
        if m==N: break
        nxt=defaultdict(int)
        for (r,hs),v in states.items():
            h=hs[0] if hs else 2*m+1
            for g in range(0,h):
                nh=((g+2,)+tuple(p+2 for p in hs))[:r+1]
                nxt[r,nh]+=v
            if r:
                for g in range(h,2*m+1):
                    nh=tuple(sorted([g+1,g+2]+[p+2 if p>g else p for p in hs[1:]]))[:r]
                    nxt[r-1,nh]+=v
        states=nxt
    print(f'Independent prefix histories n=0..{N} PASS; final states={len(states)}')
    print('defect-two n=3..10:',[formula(n)[2] for n in range(3,11)])

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser(); p.add_argument('--max-n',type=int,default=32)
    a=p.parse_args(); gf_check(); replay(a.max_n)
