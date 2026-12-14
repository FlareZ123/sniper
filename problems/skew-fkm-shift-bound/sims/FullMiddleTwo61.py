#!/usr/bin/env python3
"""Exact certificates for the non-Hessenberg full-middle family (2,m,2)."""
from collections import Counter
from fractions import Fraction as F
from math import factorial, prod, comb
from GeneralFourEndpoint61 import endpoints, PERMS
from DenseFourComplete61 import mul, carry
from DenseOuterPairs61 import literal


def factors(lo,hi,t,s0,s1):
    out=[1]
    for h in range(lo,hi+1):
        out=mul(out,[t+h*s0,h*s1])
    return out


def quotient(m,t,s0,s1):
    la,mu=endpoints(m,(2,m,2))
    common=Counter({0:1,**{h:2 for h in range(1,m)}})
    fs=[factorial(i) for i in range(4*m+1)]
    d=2*m+1;out=[0]*(d+1);term_count=0
    for p,sgn in PERMS:
        bs=[la[i]-mu[p[i]]-i+p[i] for i in range(4)]
        if min(bs)<0:continue
        assert sum(bs)==4*m
        hs=Counter(h for i in range(4) for h in range(i-p[i],la[i]-mu[p[i]]))
        assert all(hs[h]>=n for h,n in common.items())
        hs.subtract(common)
        den=prod(fs[b] for b in bs)
        assert fs[4*m]%den==0
        q=[sgn*(fs[4*m]//den)]
        for h,n in hs.items():
            for _ in range(n):q=mul(q,[t+h*s0,h*s1])
        assert len(q)==d+1
        out=[a+b for a,b in zip(out,q)];term_count+=1
    assert term_count==18
    return out


def four_terms(m,t,s0,s1):
    h=factors(1,m-1,t,s0,s1)
    big=factors(1,2*m-3,t,s0,s1)
    hh=factors(m,2*m-3,t,s0,s1)
    ii=factors(m,3*m-5,t,s0,s1)
    ss=[s0,s1];squared=mul(ss,ss)
    qb=[(m*m+1)*t*t,0,0]
    qd=[(m*m-m-1)*t*t,0,0]
    for j in range(2):
        qb[j]+=(3*m*m+3*m-2)*t*ss[j]
        qd[j]+=(2*m*m-3)*t*ss[j]
    for j in range(3):
        qb[j]+=2*m*(m+1)*squared[j]
        qd[j]+=m*(m+1)*squared[j]
    lin=[(2*m-1)*t+(2*m+2)*s0,(2*m+2)*s1]
    n=factorial(4*m)
    coefficients=[F(n,(m+1)*factorial(m)**4),
                  -F(n,m*(m+1)*factorial(m)**2*factorial(2*m-1)),
                  F(n,4*m*m*factorial(2*m-1)**2),
                  -F(n,(m+1)*factorial(m)*factorial(3*m-1))]
    polys=[mul([t*t],mul([t+m*s0,m*s1],mul(h,h))),
           mul([t],mul([t-s0,-s1],mul(qb,big))),
           mul([t],mul(mul([t-s0,-s1],[t-s0,-s1]),mul(mul(lin,lin),mul(hh,hh)))),
           mul(mul(mul([t-s0,-s1],[t-2*s0,-2*s1]),[t-3*s0,-3*s1]),mul(qd,ii))]
    out=[F(0)]*(2*m+2)
    for c,p in zip(coefficients,polys):
        assert len(p)<=len(out)
        for j,a in enumerate(p):out[j]+=c*a
    assert all(v.denominator==1 for v in out)
    return [int(v) for v in out]


def small(m,cap=None):
    A=3*m-5 if cap is None else cap
    d=2*m+1
    c=quotient(m,1,-1,1)
    assert c==four_terms(m,1,-1,1)
    terms,ok=carry(c,A)
    # Independently expand the actual integer shift-word certificate in
    # w=t+s at t=1: w^b(1-A+Aw)^j. Compare every coefficient, not
    # merely evaluations. Homogeneity then gives the full identity.
    powers=[[1]]
    for j in range(1,d+1):powers.append(mul(powers[-1],[1-A,A]))
    reconstructed=[0]*(d+1)
    for (b,j),n in terms.items():
        assert b>=0 and j>=0 and b+j<=d
        for k,v in enumerate(powers[j]):reconstructed[b+k]+=n*v
    assert reconstructed==c
    assert ok==all(n>=0 for n in terms.values())
    for t in (2,4):
        val=sum(c*t**(d-b-j)*(t+1)**b*(t+A)**j for (b,j),c in terms.items())
        common=t*prod(range(t+1,t+m))**2
        assert common*val==literal(m,2,m,2,t),(m,t)
    return ok


def scalar_checks():
    A=115;raw=[1]
    for i in range(1,25):raw=mul(raw,[A-i,i])
    den=factorial(24)
    assert 1000*A*A*2**23*den<raw[0]
    assert all(raw[j]>=3*A*comb(23,j)*2**(23-j)*den for j in range(24))
    assert all(raw[j-1]>=5*A*A*comb(23,j)*2**(23-j)*den for j in range(1,24))
    # Normalized multipliers, m>=40 and 115<=A=3m-5<3m.
    assert F(40**2,78*79)<F(13,50)
    assert F(13,50)**2*F(41,40)/4<F(9,500)
    assert F(40,116)**4<F(3,200)
    assert F(116,115)<F(101,100)
    # Quadratic-kernel endpoint coefficients.
    assert 1+F(1,1600)+2*F(41,40)/A**2<F(101,100)
    assert 3*F(41,40)<F(31,10)
    assert 2*F(41,40)<F(21,10)
    assert 1-F(2,1600)-6*F(41,40)/A>F(9,10)
    assert 1-3*F(41,40)/A>0
    assert 3-F(2,1600)-4*F(41,40)/A>0
    assert 2-F(3,1600)-2*F(41,40)/A>0
    assert 2-F(1,40)-2*F(41,40)/A>0
    assert 1-F(1,40)-F(1,1600)-F(2,A)>F(9,10)
    assert 1+F(41,40)/A**2<F(101,100)
    assert F(41,40)<F(21,20)
    assert F(118,115)**3<F(11,10)
    assert 11+F(18,A)<F(45,4)
    assert 6*F(9,10)-F(11,10)*2>0
    assert 3+F(41,10)*F(8,23)<F(9,2)
    # Debt upper bounds in the manuscript.
    assert F(13,50)*F(116,115)*F(101,100)<F(27,100)
    assert F(13,50)*F(116,115)*F(31,10)<F(83,100)
    assert F(9,500)*2*F(101,100)*2*F(21,10)<F(4,25)
    assert F(9,500)*2*F(21,10)*F(9,2)<F(7,20)
    assert F(3,200)*(F(45,4)*F(101,100)+F(11,10)*F(21,20))<F(19,100)
    assert F(3,200)*F(45,4)*2<F(17,50)
    assert F(3,200)*F(11,10)*F(101,100)/3<F(3,500)
    assert F(27,100)+F(3,500)<F(7,25)
    # Positive residues.
    assert F(15,23)-F(7,25)*F(8,23)/1000>F(3,5)
    assert 1-F(7,125)-F(83,300)>F(3,5)
    assert F(9,40)-(F(4,25)+F(19,100))/3>F(1,10)
    assert F(1,2)-F(7,20)-F(17,150)>F(1,30)
    # Quartic d-kernel: translate 3m^3-68m^2-29m+90 at m=40.
    assert min(3,9*40-68,9*40**2-136*40-29,
               3*40**3-68*40**2-29*40+90)>0
    assert F(256,81)>3
    assert 3**40>=360*40**4*161**3 and F(41,40)**7<3


if __name__=='__main__':
    scalar_checks();print('PASS exact roots, kernel debts, reserves, mass tail',flush=True)
    good=[];bad=[]
    for m in range(3,40):
        (good if small(m) else bad).append(m)
    print('small pass',len(good),'fail',bad,flush=True)
    assert not bad
    cases=coordinates=0
    for m in (40,41,60,100,200):
        A=3*m-5;d=2*m+1
        f=quotient(m,A,-1,1)
        assert f==four_terms(m,A,-1,1)
        n0=factorial(4*m)//factorial(m)**4;mu=factorial(m-1)**2
        assert all(60*c>=n0*mu*A for c in f[:-1]) and f[-1]>=0
        assert all(c>=d*(A-1)*A**d for c in f[:-1])
        cases+=1;coordinates+=len(f)
    # At m=2 the {0,1,4} conductor is insufficient. Use the actual
    # straight-rectangle word: 14*t*(t+1)^2*(t+2)^2*(t+3)^2*(t+4).
    c=[14]
    for h in (2,2,3,3,4):c=mul(c,[1-h,h])
    assert quotient(2,1,-1,1)==four_terms(2,1,-1,1)==c
    for t in (2,4):
        assert 14*t*(t+1)**2*(t+2)**2*(t+3)**2*(t+4)==literal(2,2,2,2,t)
    # The full 4-by-2 rectangle vanishes at -4, excluding every cap<=3.
    assert quotient(2,-4,1,0)[0]==0
    print('PASS analytic diagnostics',cases,'shapes;',coordinates,'endpoint coordinates',flush=True)
    print('PASS complete coefficient identities',len(good)+cases+1,
          'literal determinant evaluations',2*(len(good)+1),flush=True)
    print('PASS complete carry certificate reconstructions',len(good),
          'explicit rectangle certificate',1,flush=True)
