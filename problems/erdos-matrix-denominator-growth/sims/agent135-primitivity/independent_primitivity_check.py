#!/usr/bin/env python3
"""Independent exact reconstruction of A36 Sections 1, 2 and 6.
Recreated after the ephemeral executor reset on 2026-12-14.
This is a finite diagnostic of an accompanying unbounded mathematical review,
not a replacement for the all-prime proof or the all-orders theorem.
"""
from functools import reduce
from itertools import combinations
from math import gcd
from fractions import Fraction
import sympy as sp

x,u,v,w,c,S,C = sp.symbols("x u v w c S C")
a=x+1/x
beta=a-2
variables=(u,v,w)
ps=[x*(1/z-z)/(1-x*x) for z in variables]
zs=[(1-x*z*z)/((1-x)*z) for z in variables]
fs=[(1/z+x*z-1-x)/((1+x)*beta) for z in variables]
gs=[(x/z+z-1-x)/((1+x)*beta) for z in variables]
bs=sp.Matrix([fs[i]-sum(gs[j] for j in range(3) if j!=i) for i in range(3)])
M=sp.diag(*zs)-sp.ones(3,1)*sp.Matrix([ps])
detM=sp.factor(M.det())
tv=M.adjugate()*bs
normalizer=u*v*w*(1-x)**3*(1+x)
s1=u+v+w; s2=u*v+u*w+v*w; s3=u*v*w
D=1-2*x+x*x*(s1*s1+2*s1*s3-s2*s2-2*s2)+(-x**4+2*x**3)*s3*s3
V=(2*x**3-2*x*x)*s1*s1+(-2*x**3+2*x)*s1*s2+(-2*x**4+2*x**3-2*x*x+2*x)*s1*s3+(2*x*x-2)*s1+(2*x*x-2*x)*s2*s2+(2*x**4-2*x*x)*s2*s3+(-2*x**3+2*x*x-2*x+2)*s2+(-6*x**3+6*x*x)*s3*s3+(6*x**3-6*x)*s3-6*x*x+6*x
assert sp.cancel(normalizer*detM-D)==0
remainder=normalizer*beta**2*(sum(fs[i]*tv[i] for i in range(3))-detM*sum(ps)/beta)
assert sp.cancel(remainder-V)==0
print("PASS symbolic determinant normalization and full C0*D+V identity",flush=True)

# Work directly in the elementary symmetric sums for a balancing pair.
e1,e2,e3=sp.symbols("e1 e2 e3")
D0=1-2*x+x*x*(e1*e1+2*e1*e3-e2*e2-2*e2)+(-x**4+2*x**3)*e3*e3
V0=(2*x**3-2*x*x)*e1*e1+(-2*x**3+2*x)*e1*e2+(-2*x**4+2*x**3-2*x*x+2*x)*e1*e3+(2*x*x-2)*e1+(2*x*x-2*x)*e2*e2+(2*x**4-2*x*x)*e2*e3+(-2*x**3+2*x*x-2*x+2)*e2+(-6*x**3+6*x*x)*e3*e3+(6*x**3-6*x)*e3-6*x*x+6*x
pair=sp.Poly(sp.expand((C*D0+V0).subs({e1:S+w,e2:c+w*S,e3:c*w})),S)
A0=C*x*x*(1-w*w)-2*x*(x-w)*(w-1)*(x-1)
B0=-2*(1-w)*(1-x*x)*(1-c*x)*(1+w*x)
assert sp.factor(pair.coeff_monomial(S**2)-A0)==0
assert sp.factor(pair.coeff_monomial(S)-B0)==0
C0=beta**2*(a+2+1/a+2*a/beta)
numer=(1-x)**2*(x**6+2*x**5+2*x**3+2*x+1)
assert sp.factor(C0*x**3-numer/(1+x*x))==0
assert sp.expand(1+x*x-numer-x*x*(4*(1-x)+4*x*x*(1-x)+x**4*(3-x*x)))==0
assert sp.expand(s1*s1+2*s1*s3-s2*s2-2*s2-(u*u+v*v+w*w-u*u*v*v-u*u*w*w-v*v*w*w))==0
xx=Fraction(1,10)
rem=6*xx**3+6*xx**3+(2*xx+2*xx**3)*xx**3+6*xx**4+2*xx**6+2*xx
assert rem < Fraction(1,4)
assert 2*(1-xx*xx)-1-rem > Fraction(73,100)
assert 2+rem < Fraction(9,4)
assert Fraction(3,1)*xx*(1+xx+xx*xx) < Fraction(1,2)
assert (1+Fraction(1,5))**3 < 2*(1-Fraction(1,5)**2)*(1-Fraction(1,5)**5)
print(f"PASS balancing coefficients, C0*x^3<1 numerator, and lex remainder {rem}; margin {Fraction(1,4)-rem}",flush=True)

def rec(n,lengths):
    aa=n-2
    P=[0,1]
    for _ in range(max(lengths)):
        P.append(aa*P[-1]-P[-2])
    F=[0]
    for q in P[1:]:
        F.append(F[-1]+q)
    p=[P[l] for l in lengths]
    z=[P[l]+P[l+1] for l in lengths]
    b=[F[lengths[i]]-sum(F[lengths[j]-1] for j in range(3) if j!=i) for i in range(3)]
    d=reduce(lambda q,r:q*r,z,1)-sum(p[i]*z[(i+1)%3]*z[(i+2)%3] for i in range(3))
    ts=[]
    for i in range(3):
        j,k=[q for q in range(3) if q!=i]
        ts.append(b[i]*(z[j]*z[k]-p[j]*z[k]-p[k]*z[j])+b[j]*p[j]*z[k]+b[k]*p[k]*z[j])
    wt=[]
    for i,l in enumerate(lengths):
        wt.extend(P[j]*ts[i]-d*F[j-1] for j in range(1,l+1))
    h=(aa*n+1)*d+aa*sum(wt)
    return d,ts,wt,h

def primitive(n,l):
    T=2*n-4
    return (all(gcd(q,T+1)==1 for q in l)
      and all(gcd(2*l[i]+1,2*l[j]+1)==1 for i,j in combinations(range(3),2))
      and not(n%2==1 and all(q%3==2 for q in l)))

def triples(n):
    T=2*n-4
    for r in range(1,T//3+1):
        for s in range(r,(T-r)//2+1):
            t=T-r-s
            if s<=t:
                yield r,s,t

profiles=0
for n in range(8,31):
    for l in triples(n):
        d,ts,wt,h=rec(n,l)
        g=reduce(gcd,[d,*ts])
        assert (g==1)==primitive(n,l),(n,l,g)
        assert gcd(d,n-2)==1
        assert reduce(gcd,wt)==g
        profiles+=1
print(f"PASS exact gcd iff and recurrence gcd: {profiles} nondecreasing triples for n=8..30",flush=True)

# Independent dense line-graph determinant and cofactor-vector checks.
direct=0
for n in range(8,15):
    ls=list(triples(n))
    choices=[ls[i*(len(ls)-1)//6] for i in range(7)]
    for l in choices:
        d,ts,wt,h=rec(n,l)
        E=[];ends=[];counter=0
        for L in l:
            prior=0
            branch=[]
            for _ in range(L):
                counter+=1
                E.append((prior,counter))
                branch.append(len(E)-1)
                prior=counter
            ends.append(list(reversed(branch)))
        # rec() labels each arm from its leaf, while E is built center-first.
        order=sum(ends,[])
        E=[E[i] for i in order]
        K=sp.zeros(len(E))
        for i in range(len(E)):
            K[i,i]=n-2
            for j in range(i):
                if set(E[i]) & set(E[j]):
                    K[i,j]=K[j,i]=-1
        dd=int(K.det(method="domain-ge"))
        assert dd==d
        assert K*sp.Matrix(wt)==sp.ones(len(E),1)*d
        assert h==(n*(n-2)+1)*dd+(n-2)*sum(wt)
        direct+=1
print(f"PASS {direct} independently constructed exact line-graph matrices",flush=True)

pairs=[(1,2),(1,3),(2,3),(3,4),(2,5),(4,5)]
def forbidden(n,j):
    return [
      n%3==1 or n%5==2,
      n%3==0 or n%5==4 or n%7==2,
      n%3==0 or n%5==3 or n%7==6,
      n%3==0 or n%7==0,
      n%5==4 or n%6==5 or n%11==8,
      n%3==1 or n%5==4 or n%11==9,
    ][j]
for residue in range(2310):
    n=residue+2310
    passed=[]
    for j,(r,s) in enumerate(pairs):
        l=(r,s,2*n-4-r-s)
        good=primitive(n,l)
        assert good != forbidden(n,j),(residue,j)
        passed.append(good)
    assert any(passed),residue
for n in range(8,20):
    assert any(primitive(n,(r,s,2*n-4-r-s)) and 2*n-4-r-s>0 for r,s in pairs)
print("PASS all 2310 residue classes: exact six forbidden unions and complete cover",flush=True)
print("ALL CHECKS PASS. These checks do not formalize the unbounded all-prime argument.")
