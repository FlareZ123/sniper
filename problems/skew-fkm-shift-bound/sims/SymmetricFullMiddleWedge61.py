#!/usr/bin/env python3
"""Exact scalar and algebra checks for r>=2, m>=320r, overlaps(r,m,r).

SymPy is used only for the three generic cleared polynomial identities.
All root, coefficient-vector, factorial and scalar checks are exact.
"""
from collections import Counter
from fractions import Fraction as F
from math import factorial,prod,comb
import sympy as S
from GeneralFourEndpoint61 import endpoints,PERMS
from DenseFourComplete61 import mul
from DenseOuterPairs61 import literal


def generic_kernels():
    m,r,t,s=S.symbols('m r t s')
    n=2*m-r+2
    u=m*m-2*m*r+4*m+r*r-3*r+3
    v=3*m*m-m*r+5*m-r*r+2
    p=m*m-2*m*r+3*m+r*r-4*r+3
    q=2*m*m-2*m*r+4*m-r*r+1
    qb=u*t*t+v*t*s+2*m*(m+1)*s*s
    qd=p*t*t+q*t*s+m*(m+1)*s*s
    assert S.expand(n*(m+1)*t*(t+s)-m*(m+1)*(t+s)*(t-2*s)
      +(r-1)*(m+1)*t*(t-2*s)-(r-1)*n*t*(t-s)-qb)==0
    assert S.expand(m*(m+1)*(t+s)**2-2*(r-1)*(m+1)*t*(t+s)
      +(r-1)**2*t*(t-s)-qd)==0
    assert S.expand(n*(t+s)-(r-1)*(t-2*s)
      -((2*m-2*r+3)*t+(2*m+r)*s))==0
    A=3*m-2*r-1
    r1=q*A-2*m*(m+1)
    assert S.expand(6*r1-(11*A+18)*m*(m+1)
      -(A*(m*m-12*m*r+13*m-6*r*r+6)-30*m*(m+1)))==0
    k=S.symbols('k')
    assert S.expand(6*k*k*(k+1)-(k+1)**2*(k+2)
      -(k+1)*(k-1)*(5*k+2))==0


def scalar_checks():
    delta=F(1,320);A=1915;c=F(641,640)
    assert F(958,64)-1>12
    assert F(127,1915)<F(1,10)
    assert (F(39,10)**2-2)/2>5
    assert 1000*1916**2<2*6**127 and F(9,4)<6**63
    assert 2/(2-delta)**3<F(13,50)
    assert c*F(13,50)**2/4<F(9,500)
    assert 1/(3-2*delta)**4<F(3,200)
    assert 1/(3-2*delta-F(1,640))<F(8,23)
    assert 1+F(1,640**2)+2*c/A**2<F(101,100)
    assert 3*c<F(31,10) and 2*c<F(21,10)
    assert 2+delta<F(21,10)
    assert 1-2*delta-3*c/A>0
    assert 3-delta-delta**2-4*c/A>0
    assert 1-delta-delta**2-6*c/A>F(9,10)
    assert 1-2*delta-F(2,A)>F(9,10)
    assert 1+c/A**2<F(101,100) and c<F(21,20)
    assert 2-2*delta-delta**2-2*c/A>0
    assert 2-2*delta-(2+delta)/A>0
    assert 5-8*delta-F(3,640)>0
    assert 1-12*delta-6*delta**2-30*c/A>0
    assert F(9,500)*2*3*F(21,10)<F(3,10)
    assert F(1,2)-F(1,3200)-F(17,150)>F(1,3)
    assert F(15,23)-F(7,25)*F(8,23)/1000>F(3,5)
    assert 1-F(7,125)-F(83,300)>F(3,5)
    assert F(9,40)-(F(4,25)+F(19,100))/3>F(1,10)
    assert F(256,81)>3
    assert 3**40>=360*40**4*161**3 and F(41,40)**7<3


def root_boundary(r):
    A=958*r-1;hs=[1]+list(range(r,64*r));N=len(hs)
    raw=[1]
    for i in hs:raw=mul(raw,[A-i,i])
    den=prod(hs)
    assert min(F(A-i,i) for i in hs)>=12
    assert raw[N-1]>=3*A*den and raw[N-2]>=5*A*A*den
    assert 1000*A*A*2**(N-1)*den<raw[0]
    assert all(raw[j]>=3*A*comb(N-1,j)*2**(N-1-j)*den for j in range(N))
    assert all(raw[j-1]>=5*A*A*comb(N-1,j)*2**(N-1-j)*den for j in range(1,N))
    return 2*N-1


def quotient(m,r,t,s0,s1):
    la,mu=endpoints(m,(r,m,r));d=2*m-2*r+5
    common=Counter({0:1,**{h:2 for h in range(1,m)}})
    common.update({h:2 for h in range(2,r)})
    fs=[factorial(i) for i in range(4*m+1)];out=[0]*(d+1);count=0
    for pi,sgn in PERMS:
        bs=[la[i]-mu[pi[i]]-i+pi[i] for i in range(4)]
        if min(bs)<0:continue
        hs=Counter(h for i in range(4) for h in range(i-pi[i],la[i]-mu[pi[i]]))
        assert all(hs[h]>=n for h,n in common.items())
        hs.subtract(common);den=prod(fs[b] for b in bs)
        assert sum(bs)==4*m and fs[4*m]%den==0
        z=[sgn*(fs[4*m]//den)]
        for h,n in hs.items():
            for _ in range(n):z=mul(z,[t+h*s0,h*s1])
        assert len(z)==d+1
        out=[a+b for a,b in zip(out,z)];count+=1
    assert count==18
    return out


def four_terms(m,r,t,s0,s1):
    def word(hs):
        z=[1]
        for h in hs:z=mul(z,[t+h*s0,h*s1])
        return z
    def quadratic(a,b,c):
        return [a*t*t+b*t*s0+c*s0*s0,b*t*s1+2*c*s0*s1,c*s1*s1]
    fine=word([1]+list(range(r,m)))
    big=word([1]+list(range(r,2*m-r)))
    high=word(range(m,2*m-r));long=word(range(m,3*m-2*r))
    qb=quadratic(m*m-2*m*r+4*m+r*r-3*r+3,
      3*m*m-m*r+5*m-r*r+2,2*m*(m+1))
    qd=quadratic(m*m-2*m*r+3*m+r*r-4*r+3,
      2*m*m-2*m*r+4*m-r*r+1,m*(m+1))
    ell=[(2*m-2*r+3)*t+(2*m+r)*s0,(2*m+r)*s1]
    n=factorial(4*m);u=2*m-r+2
    cs=[F(n,(m+1)*factorial(m)**4),
        -F(2*n,factorial(m)**2*factorial(2*m-r+1)*factorial(r-1)*(m+1)*u),
        F(n,factorial(2*m-r+1)**2*factorial(r-1)**2*u*u),
        -F(n,(m+1)*factorial(m)*factorial(3*m-2*r+3)*factorial(r-1)**2)]
    ps=[mul([t*t],mul([t+m*s0,m*s1],mul(fine,fine))),
        mul([t],mul([t-s0,-s1],mul(qb,big))),
        mul([t],mul(mul([t-s0,-s1],[t-s0,-s1]),mul(mul(ell,ell),mul(high,high)))),
        mul(mul(mul([t-s0,-s1],[t-2*s0,-2*s1]),[t-3*s0,-3*s1]),mul(qd,long))]
    out=[F(0)]*(2*m-2*r+6)
    for c,p in zip(cs,ps):
        for j,a in enumerate(p):out[j]+=c*a
    assert all(v.denominator==1 for v in out)
    return list(map(int,out))


if __name__=='__main__':
    generic_kernels();scalar_checks()
    print('PASS five generic polynomial identities and every new scalar margin',flush=True)
    print('PASS root comparisons at r=4 boundary',root_boundary(4),flush=True)
    count=0
    for m,r in ((10,4),(20,5),(30,7),(40,11)):
        p=quotient(m,r,1,-1,1)
        assert p==four_terms(m,r,1,-1,1)
        d=2*m-2*r+5
        for t in (2,4):
            common=t*prod(range(t+1,t+m))**2*prod(range(t+2,t+r))**2
            assert common*sum(c*t**(d-j)*(t+1)**j for j,c in enumerate(p))==literal(m,r,m,r,t)
        count+=1
    print('PASS general complete quotient identities',count,'literal evaluations',2*count,flush=True)
