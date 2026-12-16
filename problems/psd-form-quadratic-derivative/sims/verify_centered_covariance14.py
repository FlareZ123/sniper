#!/usr/bin/env python3
"""Exact apolar replay and radical interval gates for the centered-grid bound."""
from collections import defaultdict
from fractions import Fraction as F
from math import factorial, isqrt
from random import Random

D=10

def mono(powers):
    z=[0]*D
    for i,k in powers.items(): z[i]=k
    return tuple(z)


def add(a,b,scale=1):
    out=defaultdict(F,a)
    for k,v in b.items(): out[k]+=scale*v
    return {k:v for k,v in out.items() if v}


def mul(a,b):
    out=defaultdict(F)
    for k,v in a.items():
        for l,w in b.items(): out[tuple(i+j for i,j in zip(k,l))]+=v*w
    return {k:v for k,v in out.items() if v}


def M(P,e):
    # P = q*A; moment of 15*P evaluated on sextic exponent e.
    return F(15, factorial(6))*prod(factorial(k) for k in e)*P.get(e,0)


def prod(it):
    out=1
    for x in it: out*=x
    return out


def check_instance(rng):
    # Arbitrary centered parameters; include all odd coefficients and all
    # off-diagonal multiplier entries, not just an arrowhead ansatz.
    u=[F(rng.randrange(1,7),rng.randrange(1,5)) for _ in range(9)]
    be=[F(rng.randrange(-4,5),rng.randrange(1,5)) for _ in range(9)]
    K=[-x*y for x,y in zip(u,be)]
    W=sum(x*x+y*y*x for x,y in zip(u,be))
    q={mono({0:4}):W}
    for i,(t,k) in enumerate(zip(u,K),1):
        q[mono({i:4})]=1
        q[mono({0:2,i:2})]=6*t
        q[mono({0:3,i:1})]=4*k
    A={}; mat=[[F(0)]*D for _ in range(D)]
    # Random full PSD Gram, not necessary for identities but checks signs.
    G=[[rng.randrange(-3,4) for _ in range(D)] for _ in range(D)]
    for i in range(D):
        for j in range(i,D):
            mat[i][j]=mat[j][i]=F(sum(row[i]*row[j] for row in G),7)
            A[mono({i:2}) if i==j else mono({i:1,j:1})]=mat[i][j]*(1 if i==j else 2)
    P=mul(q,A);a=mat[0][0];b=[mat[i][i] for i in range(1,10)];T=sum(x*y for x,y in zip(u[:8],b[:8]));S=sum(u[:8]);B=sum(b[:8]);d=u[8];r=b[8]
    count=0
    for i in range(1,10):
        assert M(P,mono({i:6}))==15*b[i-1]
        assert M(P,mono({0:2,i:4}))==a+6*u[i-1]*b[i-1]
        assert M(P,mono({0:4,i:2}))==W*b[i-1]+6*u[i-1]*a+8*K[i-1]*mat[0][i]
        count+=3
        for j in range(1,10):
            if i==j: continue
            assert M(P,mono({i:4,j:2}))==b[j-1]
            assert M(P,mono({0:2,i:2,j:2}))==u[i-1]*b[j-1]+u[j-1]*b[i-1]
            count+=2
    for i in range(1,10):
        for j in range(i+1,10):
            for k in range(j+1,10):
                assert M(P,mono({i:2,j:2,k:2}))==0
                count+=1
    g={mono({0:2}):F(1)}
    for i,t in enumerate(u[:8],1):g[mono({i:2})]=-t
    e=mul(mul(g,g),{mono({9:2}):F(1)})
    j=mul(g,{mono({9:4}):F(1)})
    check=lambda f:sum(v*M(P,k) for k,v in f.items())
    assert check(e)==r*(W-sum(t*t for t in u[:8]))+6*d*a-2*d*T+8*K[8]*mat[0][9]
    assert check(j)==a+6*d*r-T
    f={}
    for i in range(1,9):
        f[mono({0:2,i:4})]=F(1)
        for k in range(i+1,9):f[mono({0:2,i:2,k:2})]=-2
    assert check(f)==8*a+8*T-2*S*B
    return count+3


def rad(p):
    scale=10**7
    a=isqrt(((p+7)*scale**2)//p)
    lo=F(a,scale);hi=F(a+1,scale)
    assert lo*lo<=F(p+7,p)<hi*hi
    return lo,hi


def G(R,p,rho):
    q=8-p
    return 2*p*q*(R-1)*(rho-1)-R*p/rho-q


def gates():
    # At rho_p, G is monotone in rho. The upper endpoint verifies all
    # margins, lower endpoint verifies the unique critical p=2 bracket.
    for R,margin in [(F(5,4),F(2,5)),(F(6,5),F(17,10)),(F(1),F(59,10))]:
        for p in range(1,8):
            lo,hi=rad(p)
            assert G(R,p,hi)<-margin,(R,p,G(R,p,hi),margin)
    for p in range(1,8):
        lo,hi=rad(p)
        assert G(F(12673,10000),p,hi)<0
        if p==2: assert G(F(12674,10000),p,lo)>0
        else: assert G(F(12674,10000),p,hi)<0
    # Rectangular gates: p_bound and m_bound refer to centered rare
    # parameters sqrt(tau_9), |beta_9|sqrt(tau_9).
    for eta,p,m,margin in [(F(1,10000),F(1,1400),F(1,2000000),F(4,15)),(F(1,1000),F(1,440),F(1,200000),F(17,15)),(F(1,1000),F(1,500),F(1,500),F(17,15)),(F(1,10000),F(1,1500),F(1,3000),F(4,15))]:
        assert eta<=F(1,100) and p<=F(1,100) and m<=F(1,100)
        assert 252*eta+315*p+63*m<margin
    assert F(1,2000000)<F(1,1400)**2
    assert F(1,200000)<F(1,440)**2
    assert F(32)*(F(127,100)**2)/(1-F(1,100)**2)<52
    assert 45*(156*F(1,100)**2+3*(F(1,100)**4+F(1,100)**2))<F(16,20)
    assert F(1,20)+F(27,1000)+F(36,1000)<F(1,4)
    assert 780<=28**2 and 1200+45*F(1,100)**2<=35**2 and 480<=2*35*7 and 15<=7**2
    assert 252+175+63<500
    return 21+14+4+8


def main():
    rng=Random(141249)
    count=sum(check_instance(rng) for _ in range(80))
    print('Exact apolar coefficient identities:',count)
    print('Exact radical and scalar gates:',gates())
    print('PASS')

if __name__=='__main__':main()
