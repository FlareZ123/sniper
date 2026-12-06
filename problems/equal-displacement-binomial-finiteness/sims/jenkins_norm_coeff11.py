#!/usr/bin/env python3
"""Exact rational algebra certificate for centered-norm cutoff (SymPy)."""
import sympy as S
s,t,D,v,w,c,j,r,n = S.symbols('s t D v w c j r n')
q = S.symbols('q', integer=True)
N=10
b=-5*(t*t-1)/S.Integer(24)+D
A=[S.Integer(1),S.Integer(2),1+2*b-3*r*r,2*(b-r*r),(b-r*r)**2]+[S.Integer(0)]*6
l=[S.Integer(0)]*(N+1)
for i in range(1,N+1):
    l[i]=S.expand(A[i]-sum((k*l[k]*A[i-k] for k in range(1,i)),S.Integer(0))/i)
Sr=lambda k:S.expand(S.summation((q-(t-1)/2)**(2*k),(q,0,t-1))/(2*t))
T=lambda k:S.expand(S.summation(q**k,(q,1-t,t))/t)
F=0
for i in range(1,N+1):
    h=S.expand(sum(a*Sr(k//2) for (k,),a in S.Poly(l[i],r).terms())-(-1)**(i+1)*T(i)/i)
    if i==1:
        assert h==0;continue
    for (k,),a in S.Poly(h,t).terms():
        assert k%2==0 and i-2-k//2>=0
        F+=a*v**(i-2)*w**(i-2-k//2)
F=S.Poly(S.expand(F),w)
F0=D+v/24+25*v*v/1152
F1=v*(68040*D*v-181440*D+2875*v**3-1323*v**2-11655*v-7560)/181440
F2=v**2*(-4644864*D**2+1790208*D*v**2-7741440*D*v+5806080*D+102425*v**4-187296*v**3-373632*v**2-96768*v+395136)/9289728
F3=v**3*(-14515200*D**2*v+34836480*D**2+4274280*D*v**3-24131520*D*v**2+31570560*D*v-5806080*D+279625*v**5-809415*v**4-717735*v**3-391608*v**2+2943360*v+616896)/34836480
for i,h in enumerate([F0,F1,F2,F3]):assert S.expand(F.nth(i)-h)==0

def bound(expr,variable,scale,degree):
    total=0
    for term in S.Add.make_args(S.expand(expr)):
        a=int(term.as_powers_dict().get(variable,0)); k=int(term.as_powers_dict().get(v,0))
        assert a>=0 and 2*a+k<=degree
        total+=abs(term/(variable**a*v**k))*scale**a
    return total
for i,L in enumerate([S.Rational(301,1000),S.Rational(339,1000),S.Rational(424,1000)],1):assert bound(F.nth(i),D,S.Rational(1,8),2*i+2)<L
assert sum(bound(F.nth(i),D,S.Rational(1,8),2*i+2) for i in range(4,F.degree()+1))<7
P=48*j*c*c+48*c+25
B=2*((46488*j-63000)*c-22375*j+12363)/2625
C=(-(361152000*j*j-11225021184*j)*c+717265625*j*j+2774051550*j+5295736809)/172265625
D3=64*((247166812500*j**3-13517875105200*j*j+25608725359308*j)*c-150244140625*j**3-1247756915625*j*j-26245638698850*j+14098693871808)/11304931640625
bs=[P,B,C,D3]; ss=[S.Integer(1)]
for i in range(1,4):
    Ri=1152*c*c*F.nth(i).subs({v:1/c,D:j/24})
    si=S.cancel((Ri-sum(bs[k]*ss[i-k] for k in range(1,i+1)))/P)
    a,d=S.fraction(si)
    assert len(S.Poly(d,c,j).terms())==1 and S.degree(d,j)==0
    ss.append(si)
for i,limits in enumerate([(215,S.Rational(5,2),155),(331,6,215),(1774,23,1162)],1):
    for expr,lim in zip([bs[i],ss[i],S.diff(bs[i],c)],limits):
        assert bound(expr.subs(c,1/v),j,3,2*i)<lim
jn=-3*(n*n-4)/25;rn=25/(12*(n-2))
assert S.cancel(P.subs({j:jn,c:rn}))==0
b0=S.cancel((-B/S.diff(P,c)).subs({j:jn,c:rn}))
assert S.cancel(b0-(895*n**3-5664*n*n+541*n-29336)/(10500*n*(n-2)))==0
R=S.cancel((48*j*b0*b0+S.diff(B,c)*b0+C).subs({j:jn,c:rn}))
assert S.cancel(R-8*(n-2)*(43325*n**5-63830*n**4-2310601*n**3-42995050*n*n-26893778*n-53787556)/(19140625*n*n))==0
assert sum(S.Rational(a,23**i) for i,a in enumerate([63830,2310601,42995050,26893778,53787556],1))<10782<43325
assert sum(S.Rational(19,4)**i/i for i in range(1,6))<663
print('PASS: log coefficients through degree ten, all coefficient majorants, affine factorization, rational-root residual')
