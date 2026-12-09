#!/usr/bin/env python3
"""Exact arithmetic companion for unit-circle-boundary-agent16.md.
Requires SymPy; no numerical root evaluations or finite parameter extrapolation.
"""
import sympy as S
from fractions import Fraction

x, p, u = S.symbols('x p u')

def check(test, name):
    if not test:
        raise AssertionError(name)

def ident(lhs, rhs, name):
    check(S.cancel(lhs-rhs)==0, name)

def positive_coeff(expr, var, name):
    coeff = S.Poly(S.expand(expr), var).all_coeffs()
    check(all(c>0 for c in coeff), name)
    return len(coeff)-1, min(coeff), coeff[-1]

def seq(t, nmax):
    m=len(t); c=tuple(t[1:-1])+(t[0],); d=m-1
    P=[]; Q=[]
    for n in range(nmax+1):
        P.append(S.expand(int(n<m)+sum(t[j-1]*P[n-j] for j in range(1,min(n,m)+1))))
        Q.append(S.expand(sum(c[(j-1)%d]*P[n-j] for j in range(1,n+1))))
    return P,Q

f4=x**4-p*x**3-(p-1)*x**2-x-3
j4=x**3-(p+1)*x**2+2*x-3
ident(f4,(x+1)*j4,'quartic factor')
den=(p+1)*(p*p+2*p+13)
K=[(p**3+4*p*p+15*p-4)/den,(p**3+p*p+19*p+3)/den,(2*p**3+3*p*p+18*p+1)/den]
for i,rhs in enumerate([3*p,3*p-1,2*p+1]):
    ident((p+3)*K[(i-1)%3]+(p-1)*K[(i-2)%3],rhs,'cyclic K')
for expression,name in [(2*den*K[1]-den,'K1>1/2'),(den*(K[0]-K[1]),'K0>K1'),(den*(K[2]-K[1]),'K2>K1'),(den*(1-2*(K[0]-K[1])),'K0-K1<1/2')]:
    positive_coeff(S.cancel(expression).subs(p,u+4),u,name)
ident(j4.subs({p:4,x:S.Rational(14,3)}),-S.Rational(25,27),'p4 beta lower bound')
Vnum=(p-1)*x*x+x+p
ident(S.rem(p*(x**3-1)-(p+1)*Vnum,j4,x),(p+1)*x*x-(3*p+1)*x-p*p+p,'V upper bound')
f5=x**5-p*x**4-(p-1)*x**3-x*x-(p-1)*x-(p-4)
g5=x**4-(p+1)*x**3+2*x*x-3*x+4-p
ident(f5,(x+1)*g5,'quintic factor')
ident(g5.subs(x,-1),11,'simple -1')
ident(g5.subs(p,4),x*j4.subs(p,4),'base homotopy')
ident(f5,x**5+x**3-x*x+x+4-p*(x+1)*(x**3+1),'unit circle identity')
unit=4*u*u-8*u-1
ident(S.rem(4*u**3+8*u*u-u-5,unit,u),32*u-1,'unit circle numerator')
ident(S.rem(4*u*u+2*u-2,unit,u),10*u-1,'unit circle denominator')
for pp,k,a,expected in [(5,13,16,(5958464997,7918485021,1994567793,17714605467)),(6,9,12,(24520636,31481602,7467754,143080328)),(7,9,10,(88471203,110519310,7612200,264054666))]:
    P,Q=seq((pp,pp-1,1,pp-1,pp-4),a+4)
    num,dd=Q[k],P[k]; W=[num*v-dd*w for v,w in zip(P,Q)]
    check(W[k]==0,'finite attaining depth')
    pref=min(W[i] for i in range(a) if i!=k)
    tail=min(w-2*dd for w in W[a:a+5])
    check(pref>0 and tail>0 and (num,dd,pref,tail)==expected,'finite certificate')
    print('finite',pp,k,a,tuple(map(int,expected)),Fraction(int(num),int(dd)))
P,Q=seq((u+8,u+7,1,u+7,u+4),10)
num,dd=Q[5],P[5]
ident(num,(p**5+3*p**4-p**3+5*p*p-1).subs(p,u+8),'Q5')
ident(dd,(p**5+5*p**4+3*p**3+5*p-6).subs(p,u+8),'P5')
check(S.expand(num*P[5]-dd*Q[5])==0,'uniform attaining depth')
for n in range(11):
    if n==5: continue
    row=positive_coeff(num*P[n]-dd*Q[n]-(2*dd if n>5 else 0),u,f'uniform W{n}')
    print('uniform',n,*row)
positive_coeff((4*p-11).subs(p,u+5),u,'invariant margin')
print('PASS: exact factorization, cyclic slacks, homotopy identities, 3 finite certificates, 10 uniform polynomial certificates')
