#!/usr/bin/env python3
"""Exact new common-lower-endpoint certificates; standard library only.

Uses the unchanged polynomial/Bernstein toolkit and dyadic cover routine
from check_scaled_pair_quintic_agent2.py (fdbe7e70a8fea043f6c58be98bfdbff94c27a317).
The k=3 zero-shift input is that script's separate certificate.
"""
from fractions import Fraction as F
from check_scaled_pair_quintic_agent2 import Poly,t,s,c,bernstein,prove_cube

def f(k,a,b,d):
    a,b,d=map(Poly,(a,b,d))
    return a**k*(a-b)*(a-d)+b**k*(b-d)*(b-a)+d**k*(d-a)*(d-b)

def determinant(k,h,z):
    h,z=Poly(h),Poly(z)
    pp=f(k,h+1,h+t,z);mm=f(k,h,h,z)
    pm=f(k,h+1,h,z);mp=f(k,h,h+t,z)
    w=t*(2-t)*((h+1)**k-h**k)
    v=(2*t-1)*((h+t)**k-h**k)
    R=2*(s*(pp+mm)+(1-s)*(pm+mp))
    X=2*(pp-mm)+(1-s)*(w+v)
    Y=2*(pm-mp)+s*(-w+v)
    return R**2-s*X**2-(1-s)*Y**2

def local_lemma(D,k):
    d0,d1,d2,d3=[D.coeff(1,i) for i in range(4)]
    assert D==d0+s*d1+s**2*d2+s**3*d3
    q=(c-1)*(c-t)
    if k==1:
        J=16*(c+1)*(c+t)
        E=4*t*(8*c**2+2*t**2-13*t+2)
        R=t*(t-1)**2*(8*t**2-9*t+8)
        assert 9**2<4*8*8
        L,M,N=58,8,3
    else:
        assert k==2
        J=16*(c**2+c+1)*(c**2+c*t+t**2)
        E=4*t*(4*c**3*t+4*c**3-4*c**2*t**2+7*c**2*t-4*c**2-c*t**2-c*t+2*t**3-13*t**2+2*t)
        R=8*t**2*(t-1)**2*(t**2-t+1)
        assert 1<4
        L,M,N=118,21,F(5,2)
    assert d0==J*q**2 and d1==q*E+R
    sub=(1-t*F(1,16),s*F(1,16),F(15,16)+c*F(1,8))
    margins=[]
    for P in [J-L,E+M,M-E,d2+s*d3-N]:
        _,a,den=bernstein(P.subst(*sub))
        assert min(a.values())>=0
        margins.append(F(min(a.values()),den))
    assert M*M<4*L*N
    print('local',k,'margins',*margins)

def main():
    for k,exps in [(1,[(20,1,19),(1,0,0),(1,0,0),(18,1,18)]),
                   (2,[(22,1,21),(1,0,0),(1,0,0),(17,1,17)])]:
        D=determinant(k,0,c)
        assert D.degree()==(k+4,3,2*(k+2))
        local_lemma(D,k)
        high=sum(D.coeff(2,i)*(1-c)**(2*(k+2)-i) for i in range(2*(k+2)+1))
        Ps=[D.subst(t,s,t*c).divide_monomial((k,0,0)),
            D.subst(t**2*c,s,t).divide_monomial((2*k,0,0)),
            D.subst(t**2*c,s,t*c).divide_monomial((2*k,0,k)),high]
        for kind,P,e in zip(['low','midA','midB','high'],Ps,exps):
            prove_cube(P,kind,e)
    count=0
    for k,powers in [(1,[1,1,2]),(2,[2,1,1,1,2]),(3,[3,2,1,1,1,1,2])]:
        D=determinant(k,c,0)
        assert D.degree()==(k+4,3,2*k)
        assert D.coeff(2,2*k)==16*(k+1)**2*t**2*(1-s)**2
        assert D==sum(c**j*D.coeff(2,j) for j in range(2*k+1))
        for j,p in enumerate(powers):
            P=D.coeff(2,j).divide_monomial((p,0,0))
            deg,a,_=bernstein(P)
            assert min(a.values())>=0
            count+=len(a)
            print('zero third',k,'h power',j,'t factor',p,'degree',deg,'signs',len(a))
    assert count==245
    print('PASS: 81 ordinary + 4 local-box leaves; 15 unbounded-shift coefficient polynomials, 245 exact Bernstein signs.')

if __name__=='__main__':main()
