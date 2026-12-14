#!/usr/bin/env python3
"""Exact scalar and finite pole certificate. Run after the companion C++.
Usage: python3 cone_balanced_complete71.py survivors.tsv
SymPy is used only for integer/rational polynomial arithmetic.
"""
from fractions import Fraction as F
from math import comb, lcm, isqrt, gcd
import sys
import sympy as S

# Positivity: coefficients of D^n(1+x)^n P((L+Hx)/(D(1+x)),500+y).
def positive(poly, lo, hi):
    n, m = poly.degree_list()
    D = lcm(lo.denominator, hi.denominator)
    L, H = int(D*lo), int(D*hi)
    qt = [[D**(n-i)*sum(comb(i,j)*L**(i-j)*H**j*comb(n-i,k-j)
          for j in range(max(0,k-n+i),min(i,k)+1))
          for k in range(n+1)] for i in range(n+1)]
    ut = [[comb(i,j)*500**(i-j) if j<=i else 0 for j in range(m+1)]
          for i in range(m+1)]
    c = [[0]*(m+1) for _ in range(n+1)]
    for (i,j),v in poly.terms():
        for k,a in enumerate(qt[i]):
            for h,b in enumerate(ut[j]): c[k][h] += int(v)*a*b
    assert c[0][0]>0 and all(v>=0 for row in c for v in row)
    return (n,m,sum(v==0 for row in c for v in row))

def symbolic():
    q,u=S.symbols('q u'); X=u+4; p=q*u; v0=q*q*u
    t=1/(2*X); w=1/(u+p); v=1/(v0+p); eta=2/(u+2*p+v0)
    Gi=1/(1-t-w); Go=1/(1-t-v); ci=1/(1-2*w); co=1/(1-2*v); c=1/(1-w-v)
    assert S.cancel((p-1)*c-p)==0
    D=(1-t-w)*(w+t-2*t*eta/(1+eta)); U=(1-2*t)*t/(1+eta)+(w-t)**2
    Q=(1-t-w)*(1+w/(1-t))/2
    A=S.cancel(Q-X*U); L=S.cancel(Gi+X*ci+p)
    ds=S.cancel(1/L-A); s0=S.cancel(D-U-A-3*ci/L**2)
    K=S.cancel(c**2/((Go+p+2*v0*co)*L**2)); b=p-1
    expressions=[ds-s0/15,
      ds-S.Rational(2,15)*(s0-(1-2/X)*ds-K*b*(1-2*b/X)),
      ds-S.Rational(2,15)*(s0-(1-2/X)*ds-K*(X-b)*(2*b/X-1))]
    intervals=[(F(1,21),F(3,4)),(F(1,21),F(51,100)),(F(1,2),F(3,4))]
    expected=[((8,9,1),(10,11,0)),((13,14,0),(15,16,0)),((14,15,0),(16,17,0))]
    for expr,(lo,hi),want in zip(expressions,intervals,expected):
        n,d=S.fraction(S.factor(S.together(expr)))
        got=tuple(positive(S.Poly(f,q,u,domain=S.ZZ),lo,hi) for f in (n,d))
        assert got==want,(got,want)
        print('coefficient positivity',lo,hi,got)

    # Independent reconstruction of the ten resultant identities used in the filter.
    B=1+q; C=q*B; J=2*C*u*u+(7*C-2)*u-8; Ji=2*B*u*u+(7*B-2)*u-8; M=B*B*u+2
    Gn=2*C*u*(u+4); dc=q*u-1; dco=C*u-2; nci=B*u; dci=B*u-2
    dU=4*B**2*u**2*(u+4)**2*M; dQ=4*B**2*u**2*(u+4)*(2*u+7)
    nW=2*q*q*B**4*u**3*(u+3)+((2-C)*u+8)**2*M
    nL=u*(2*B*(u+4)*(B*u-2)+(B*B*u+1-q)*Ji)
    W=(1-2*t)*t/(1+eta)+(v-t)**2; Lam=L-3*ci
    for a,b0 in [(Go,Gn/J),(c,q*u/dc),(co,C*u/dco),(ci,nci/dci),
                 (W,nW/(q*q*dU)),(Lam,nL/(Ji*(B*u-2)))]:
        assert S.cancel(a-b0)==0
    for a,b0 in [(U,dU),(D,dU),(Q,dQ)]:
        assert S.denom(S.cancel(a*b0))==1
    T2=3*q*q+3*q+2; T3=11*q**3+26*q*q+13*q+2; V2=5*q*q+2*q+1
    P2=7*q*q+7*q-6; P5=9*q**5+58*q**4+74*q**3-36*q*q-35*q-6
    pairs=[(Gn,-128*q**3*B**3),(dc,q*q*(7*q+1)),(dco,2*q*B*T2),
           (nci,-8*B*B),(dci,2*B*P2),(dU,-32768*q*q*B**7*T3),
           (dQ,-16384*q*B**5),(nW,2048*q**4*B**4*T2*V2),(nL,-256*B**3*P5)]
    for f,h in pairs: assert S.expand(S.resultant(J,f,u)-h)==0
    print('nine distinct resultant identities (dU=dD) and scalar representatives: PASS')

def cover():
    a=[100000,93343,80694,66313,52502,40356,30256,22188,15942,11231,7758,
       5251,3477,2248,1413,859,501,276,141,63,23,5]
    n=[1]+[3*2**j for j in range(len(a)-1)]
    N=sum(x*y*y for x,y in zip(n,a)); S0=sum(x*y for x,y in zip(n,a))
    E=3*N-2*sum(n[j]*a[j-1]*a[j] for j in range(1,len(a)))
    assert (N,S0,E)==(1099536543175,441157117,215697296109)
    assert N>5*E and S0*S0<10000000*(N-5*E)
    print('cover constants',N,S0,E,'cutoff',F(S0*S0,N-5*E))

def val(x,ell):
    x=F(x); a,b=abs(x.numerator),x.denominator; assert a>0
    k=0
    while a%ell==0: a//=ell; k+=1
    while b%ell==0: b//=ell; k-=1
    return k

def prime(ell):
    return ell>=2 and all(ell%p for p in range(2,isqrt(ell)+1))

# (r,s,z,prime,diagonal gate instead of W gate)
CASES=[(22,9,2,5,0),(25,3,209,7,0),(27,7,579,13,0),(27,20,2,2,0),
 (32,7,5,7,0),(33,7,502,2,1),(34,23,2,3,0),(36,19,4568,2,0),
 (37,3,142,1229,0),(39,23,76,3,0),(46,7,107,5,0),(49,17,25,2,0),
 (59,27,1,2,0),(83,31,1,41,0),(93,5,1,2,1),(94,43,8,2,0),
 (111,29,1,37,0),(222,107,8,2,0),(275,199,43,11,0),(411,251,1,2,0),
 (445,83,3,5,0),(445,288,3,5,0),(473,255,2,5,0),(599,274,1,2,0),
 (647,169,1,5,0),(822,605,8,2,0),(899,564,1,3,0),(953,582,1,2,0),(1039,171,1,3,0)]

def finite(path):
    rows=[tuple(map(int,l.split())) for l in open(path) if l.strip()]
    assert [row[:3] for row in rows]==[x[:3] for x in CASES]
    for (r,s,z,u,p,v0,J),(_,_,_,ell,diag) in zip(rows,CASES):
        k=1 if r%2==0 else 2; X=u+4; a=p-1
        assert (u,p,v0)==(k*r*r*z,k*r*s*z,k*s*s*z)
        assert gcd(r,s)==1 and r>s>0 and z>0 and r>=21 and u<10000000
        assert 21*a>X and 4*a<3*X and a>=13 and prime(ell)
        d=u+p; e=v0+p; assert J==e*(2*u+7)-2*u-8 and J%ell==0
        t=F(1,2*X); w=F(1,d); v=F(1,e); eta=F(2,d+e)
        Gi=1/(1-t-w); Go=1/(1-t-v); ci=1/(1-2*w); co=1/(1-2*v); c=1/(1-w-v)
        assert a*c==p
        D=(1-t-w)*(w+t-2*t*eta/(1+eta)); U=(1-2*t)*t/(1+eta)+(w-t)**2
        W=(1-2*t)*t/(1+eta)+(v-t)**2; Q=(1-t-w)*(1+w/(1-t))/2
        Lam=Gi+(u+1)*ci+p; go=Go+p+v0*co; gi=Lam-ci
        V=lambda x:val(x,ell)
        z0=V(go); rr=V(co); gamma=V(c); alpha=V(ci); lam=V(Lam)
        m=min(V(D),V(U),V(Q)); ex=2*gamma-z0; C=max(alpha+(ell==2),lam)
        assert z0<rr
        if diag:
            j=-V(gi); assert V(gi)<min(alpha,ex) and V(D)<j
            print(r,s,z,ell,'D',V(D),'<',j)
        else:
            j=m+alpha-C; lower=-2*z0+min(rr,2*gamma+j)
            assert ex>C and V(W)<lower
            print(r,s,z,ell,'W',V(W),'<',lower)
    print('29/29 exact pole rejections; no residual')

if __name__=='__main__':
    symbolic(); cover(); finite(sys.argv[1])
