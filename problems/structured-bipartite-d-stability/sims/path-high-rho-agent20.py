#!/usr/bin/env python3
"""Exact rational and polynomial certificate for Agent20 high-rho path."""
import sympy as s
import itertools as it
from math import comb

r,q,A,t,z = s.symbols("r q A t z")
c,h,K=1-r,1-r*r,(1-r)*(1+2*r)
B=s.Matrix([[1,r,q,q,0],[r,1,0,1,1],[A,0,1,r,r],[z,z,r,1,r],[0,t,r,r,1]])
sets=[S for k in range(1,6) for S in it.combinations(range(5),k)]
M={S:s.factor(B.extract(S,S).det()) for S in sets}
subs={A:h*h/(q+r*r),z:K/q-h*h/(q+r*r),t:0}
m={S:s.factor(v.subs(subs,simultaneous=True)) for S,v in M.items()}
def eq(a,b):
    assert s.cancel(a-b)==0
F=(1+r)*q*q-r*q-r*r*(2*r+1)
G=(2*r*r+5*r+2)*q*q-(2*r**3+6*r*r+2*r)*q-r*(2*r+1)
P=4*r**4+8*r**3-4*r*r-3*r+1
eq(m[0,1,2,4],0); eq(m[0,2,3,4],0)
eq(h-subs[z],c*F/(q*(q+r*r)))
eq(m[0,1,2,3,4],r**3*(q+1)*(q-r)*c**3*(2*r+1-q)/(q*(q+r*r)**2))
eq(m[0,2]*m[0,1,2,3,4]-m[0,2,4]*m[0,1,2,3],
   -r**4*(q+1)*c**3*G/(q*(q+r*r)**2))
eq(s.resultant(F,G,q),r*r*(r+1)**3*(2*r+1)*P)
eq(M[0,1,2,3].subs(t,0),h*h-(r*r+c*q)*A-(c+c*c*q)*z+q*A*z)
eq((r*q*subs[A]-(c+c*c*q-q*subs[A])*h),
   c*h*(q-r)*(r-c*q)/(q+r*r))
def coeff(minors,d):
    return [s.Integer(1)]+[s.factor(sum(v*s.prod(d[i] for i in S)
                       for S,v in minors.items() if len(S)==k)) for k in range(1,6)]
def hur(a):
    H2=a[1]*a[2]-a[3]
    H3=a[3]*H2-a[1]**2*a[4]+a[1]*a[5]
    H4=a[4]*H3-a[5]*(a[1]*a[2]**2-a[2]*a[3]-a[1]*a[4]+a[5])
    return H2,H3,H4
U,V=s.symbols("U V")
a=coeff(m,[1]*5)
den=[q*(q+r*r),q**2*(q+r*r)**2,q**3*(q+r*r)**4]
expected=[(5,2,s.Rational(12537,512)),
          (10,4,s.Rational(16102791,262144)),
          (18,7,s.Rational(3032038458092457,1953125000000000))]
for H,d,(en,em,emin) in zip(hur(a),den,expected):
    p=s.Poly(s.cancel(H*d).subs({r:s.Rational(1,2)+U/10,q:s.Rational(3,4)+V/4}),U,V)
    n,k=p.degree_list()
    b=[sum(v*s.Rational(comb(i,x)*comb(j,y),comb(n,x)*comb(k,y))
           for (x,y),v in p.as_dict().items() if x<=i and y<=j)
       for i in range(n+1) for j in range(k+1)]
    assert (n,k,min(b))==(en,em,emin) and min(b)>0
    print("Bernstein",n,k,len(b),min(b))
W={r:s.Rational(1,2),q:s.Rational(7,9),A:s.Rational(342,625),
   t:s.Rational(1,100000),z:s.Rational(7383,10000)}
exact={S:s.factor(v.subs(W)) for S,v in M.items()}
mins=[min(v for S,v in exact.items() if len(S)==k) for k in range(1,6)]
assert mins==[1,s.Rational(2617,10000),s.Rational(117,10000),s.Rational(1,12000),s.Rational(103373501,9000000000)]
assert min(mins)>0
H=hur(coeff(exact,[1]*5)); assert min(H)>0
assert H==(s.Rational(261987,8000),s.Rational(531673886851,4800000000),
           s.Rational(1688336978235963344083,72000000000000000000))
H=hur(coeff(exact,[10000,1,10000,1,10]))
assert H[0]>0 and H[1]>0 and H[2]==-s.Rational(297933939018407454865398440140221323753,7200000000000)
print("strict rational witness",mins,H)
print("PASS: identities, 225 exact positive Bernstein coefficients, 31 positive minors, strict instability.")
