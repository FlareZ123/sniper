#!/usr/bin/env python3
"""Exact symbolic checks for the defect-three Newton proof (requires SymPy)."""
from collections import defaultdict
from functools import lru_cache
from math import comb
import sympy as S
A,B,C,E,Q,H,P,k,u,n,i=S.symbols('A B C E Q H P k u n i')

def binom(n,j):
    return S.prod(n-h for h in range(j))/S.factorial(j)
shape={C:1+A+B, E:1+A+3*B+A*B,
 Q:4*A*A*B+3*A*A+4*A*B*B+12*A*B+5*A+9*B*B+5*B+2,
 H:3*A*A*B+2*A*A+3*A*B*B+11*A*B+4*A+8*B*B+6*B+2,
 P:18*A**3*B+12*A**3+30*A*A*B*B+68*A*A*B+29*A*A+18*A*B**3+76*A*B*B+71*A*B+23*A+36*B**3+29*B*B+25*B+6}
# Logarithm from original product, not from central table.
f=[S.Integer(1)]+[(1+A-B)*binom(i,j)+B*binom(n,j) for j in range(1,5)]
log=[S.Integer(0)]; L={}
for j in range(1,5):
    log.append(S.expand(f[j]-sum(S.Rational(h,j)*log[h]*f[j-h] for h in range(1,j))))
    g=S.expand(S.summation(log[j]-(-1)**(j-1)*shape[C]**j*i**j/S.Integer(j),(i,1,n-1)))
    for h in range(j+1,-1,-1):
        c=S.expand(g).coeff(n,h)*S.factorial(h)
        L[j,h]=S.expand(c);g=S.expand(g-c*binom(n,h))
    assert g==0
expected={(2,3):E,(2,2):B,(3,4):-Q,(3,3):-H,(4,5):P}
for (j,h),a in L.items():
    if 2*j-h<=3: assert S.expand(a-expected.get((j,h),S.Integer(0)).subs(shape))==0
print('Log defect <=3: PASS')
@lru_cache(None)
def union(p,q):
    return [(v,comb(v,p)*comb(p,p+q-v)) for v in range(max(p,q),p+q+1)]
def mul(d1,d2):
    out=defaultdict(lambda:0)
    for (j,p,q),a in d1.items():
        for (h,x,y),b in d2.items():
            for v,c in union(p,x):
                for w,e in union(q,y):
                    if 2*(j+h)-v-w<=3: out[j+h,v,w]+=a*b*c*e
    return out
cross={}
for (j,h),a in expected.items():
    for p in range(1,h): cross[j,p,h-p]=a
ex={(0,0,0):S.Integer(1)}; t=ex.copy()
for j in range(1,4):
    t=mul(t,cross)
    for key,a in t.items(): ex[key]=ex.get(key,0)+a/S.factorial(j)
M={}
for delta in range(4):
    out=defaultdict(lambda:0)
    for (j,p,q),a in ex.items():
        for h in range(min(q,p-delta)+1):
            degree=j-h;defect=2*degree-delta
            if defect>3:continue
            ratio=S.cancel(binom(k+delta,p)*binom(k,q)*comb(p,h+delta)*comb(q,h)/(C**h*S.prod(k-i for i in range(h))))
            out[degree]+=a*ratio
            if defect+2<=3 and h:
                out[degree+1]+=a*ratio*C*(h*k-S.Rational(h*(h+1),2))
    M[delta]={j:S.factor(a) for j,a in out.items()}
a=k*(k+1)*E/(2*C)
b=k*(k+1)*(k+2)*(12*C*C*E-4*C*Q+3*(k-1)*E*E)/(24*C*C)
c=k*(k+1)*(k+2)*(k+3)*(-8*C**3*Q+(12*k-6)*C*C*E*E+2*C*C*P-4*(k-1)*C*E*Q+(k-1)*(k-2)*E**3)/(48*C**3)
d=k*(4*B*C*C+(k-1)*(8*C*C*E-C*Q-E*E))/(4*C**3)
f=k*(k+1)*(12*B*C**4-6*B*C*C*E+(24*k-12)*C**4*E-6*C**3*H-12*(k-1)*C**3*Q-15*(k-1)*C*C*E*E+(k-1)*C*C*P+4*(k-1)*C*E*Q+3*(k-1)*E**3)/(12*C**4)
assert S.cancel(M[0][1]-a.subs(k,k-1)**2/(k*C)-d)==0
assert S.cancel(M[1][1]-a)==0
assert S.cancel(M[2][2]-b)==0
assert S.cancel(M[3][3]-c)==0
assert S.cancel(M[1][2]-b.subs(k,k-1)*a.subs(k,k-1)/(k*C)-a*d-f)==0
print('Central LDL coefficients: PASS')
a1=a.subs(k,k+1);a2=a.subs(k,k+2);b1=b.subs(k,k+1)
c10=a*b1-c;c01=b*a2-c;c11=a*a1*a2-a*b1-b*a2+c
checks={
 'Q<=4EC':4*E*C-Q, 'H<=3EC':3*E*C-H,
 'D':d*4*C**3/k,
 'jump2 occupied':(a*a1-b)*24*C*C/(k*(k+1)*(k+2)),
 'jump3 occupied twice':c11*48*C**3/(k*(k+1)*(k+2)*(k+3)),
 'jump2 bound':(b+(k+2)*C*a/3)*24*C*C/(k*(k+1)*(k+2)),
 'jump3 00 bound':(c+k*(k+2)*(k+3)*C*C*a/16)*48*C**3/(k*(k+1)*(k+2)*(k+3)),
 'jump3 10 bound':(c10+3*(k+1)*(k+3)*C*C*a1/16)*48*C**3/((k+1)*(k+2)*(k+3)),
 'jump3 01 bound':(c01+(k+2)*(k+3)*C*C*a/4)*48*C**3/(k*(k+1)*(k+2)*(k+3)),
 'adjacent correction bound':(f+S.Rational(29,24)*k*C*a)*12*C**4/(k*(k+1)),
}
for name,v in checks.items():
    v=S.cancel(v).subs(shape).subs(k,u+1)
    pol=S.Poly(S.expand(v),A,B,u)
    assert all(x>=0 for x in pol.coeffs()),(name,pol)
    print(name,len(pol.terms()),'PASS')
# Refined class budgets at m=4 (all bounds decrease with m).
assert S.Rational(29,56)+S.Rational(1,3)==S.Rational(143,168)<1
assert S.Rational(4,9)+max(S.Rational(1,6),S.Rational(2,9))+S.Rational(1,6)==S.Rational(5,6)<1
print('m=4 class budgets 143/168, 5/6: PASS')

# Order-three special coefficients and minimal pivot list K=(0,1,2).
special={
 'c00 k=2':(c+S.Rational(1,44)*k*(k+2)*(k+3)*C*C*a)*48*C**3/(k*(k+1)*(k+2)*(k+3)),
 'c10 k=1':(c10+S.Rational(3,32)*(k+1)*(k+3)*C*C*a1)*48*C**3/((k+1)*(k+2)*(k+3)),
 'minimal pivot combined f':(f+(d.subs(k,1)+d.subs(k,2))*a+S.Rational(29,24)*k*C*a)*C**3,
}
for name,form in special.items():
    kk=1 if name=='c10 k=1' else 2
    pol=S.Poly(S.cancel(form).subs(k,kk).cancel().subs(shape).expand(),A,B)
    assert all(x>=0 for x in pol.coeffs()),(name,pol)
    print(name,len(pol.terms()),'PASS')
assert S.Rational(2,3)+S.Rational(29,156)<1
assert S.Rational(1,3)+S.Rational(29,48)<1
assert S.Rational(29,36)<1
assert S.Rational(2,3)+S.Rational(9,64)+S.Rational(27,176)<1
assert S.Rational(2,3)+S.Rational(2,33)+S.Rational(1,8)<1
assert S.Rational(2,3)+S.Rational(1,12)<1
print('m=3 budgets and minimum-pivot C^3 clearing: PASS')

# Order two: raw central coefficients, no triangular-elimination denominator.
rawf=M[1][2]; rawd=M[0][1]
for name,form in {
 'rawf universal':(rawf+k*C*a)*48*C**4/(k*(k+1)),
 'rawd universal':rawd*4*C**3/k,
}.items():
    pol=S.Poly(S.cancel(form).subs(shape).subs(k,u+1).expand(),A,B,u)
    assert all(x>=0 for x in pol.coeffs()),(name,pol)
    print(name,len(pol.terms()),'PASS')
for kk in range(1,4):
    for name,form in [('rawf',rawf+k*C*a),('rawd',rawd),
                      ('b',b+(k+2)*C*a/3),
                      ('c',c+k*(k+2)*(k+3)*C*C*a/16)]:
        pol=S.Poly(S.cancel(form.subs(k,kk)*C**kk).subs(shape).expand(),A,B)
        assert all(x>=0 for x in pol.coeffs()),(kk,name,pol)
        print('small pivot',kk,name,len(pol.terms()),'PASS')
assert S.Rational(4,6)+S.Rational(3,24)==S.Rational(19,24)<1
assert S.Rational(2,3)+S.Rational(3,16)==S.Rational(41,48)<1
assert S.Rational(2,2)==1
print('m=2 raw-kernel inequalities and budgets: PASS')
