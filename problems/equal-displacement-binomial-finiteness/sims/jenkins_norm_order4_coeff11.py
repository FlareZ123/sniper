#!/usr/bin/env python3
"""Extend exact centered log/factor certificate from degree ten to twelve."""
from jenkins_norm_coeff11 import S,s,t,D,v,w,c,j,r,n,q,b,Sr,T,bound,bs,ss
N=12
A=[S.Integer(1),S.Integer(2),1+2*b-3*r*r,2*(b-r*r),(b-r*r)**2]+[S.Integer(0)]*(N-4)
l=[S.Integer(0)]*(N+1)
for i in range(1,N+1):
    l[i]=S.expand(A[i]-sum((k*l[k]*A[i-k] for k in range(1,i)),S.Integer(0))/i)
F=0
for i in range(1,N+1):
    h=S.expand(sum(a*Sr(k//2) for (k,),a in S.Poly(l[i],r).terms())-(-1)**(i+1)*T(i)/i)
    if i==1:assert h==0;continue
    for (k,),a in S.Poly(h,t).terms():
        assert k%2==0 and i-2-k//2>=0
        F+=a*v**(i-2)*w**(i-2-k//2)
F=S.Poly(S.expand(F),w)
from jenkins_norm_coeff11 import F0,F1,F2,F3
for i,h in enumerate([F0,F1,F2,F3]):assert S.expand(F.nth(i)-h)==0
F4=v**4*(1912940789760*D**3-1987665039360*D**2*v**2+7890880757760*D**2*v-6217057566720*D**2+504307140480*D*v**4-3513225830400*D*v**3+6160516217856*D*v**2-1614043791360*D*v-567904296960*D+35160933125*v**6-136498705200*v**5-38646653760*v**4-97013030400*v**3+861793732800*v**2+387320693760*v-344996720640)/5738822369280
assert S.expand(F.nth(4)-F4)==0
assert bound(F4,D,S.Rational(1,8),10)<S.Rational(646,1000)
assert sum(bound(F.nth(i),D,S.Rational(1,8),2*i+2) for i in range(5,F.degree()+1))<42
D4=-64*((294503323406250000*j**4-28477346592939142500*j**3+148207147801114613400*j*j+171271944374662529532*j)*c-113455684814453125*j**4-2001077454655312500*j**3-111629745517095349875*j*j+32630307092723312550*j+219336320783413732032)/21217943572998046875
P=bs[0];bs=bs+[D4]
R4=1152*c*c*F4.subs({v:1/c,D:j/24})
S4=S.cancel((R4-sum(bs[k]*ss[4-k] for k in range(1,5)))/P)
a,d=S.fraction(S4)
assert len(S.Poly(d,c,j).terms())==1 and S.degree(d,j)==0
for e,lim in zip([D4,S4,S.diff(D4,c)],[12143,130,7965]):
    assert bound(e.subs(c,1/v),j,3,8)<lim
assert S.Rational(4**7,14)*S.Rational(10000,9996)<1171
assert sum(S.Rational(19,4)**i/i for i in range(1,7))<2577
assert 1171+S.Rational(2577,2)+2+42<3000
A=[215,331,1774,12143];B=[S.Rational(5,2),6,23,130];u=S.Rational(1,10000)
extra=sum(a*b*u**(i+k-5) for i,a in enumerate(A,1) for k,b in enumerate(B,1) if i+k>=5)
assert (1152*3000+extra)*S.Rational(1000,999)<4000000
assert S.Rational(48*3*7000*43+155*7000+215*33+1774+125,24)<1900000
assert 2625*(215*1900000+1162*7000+7965*33+4000000)<2*10**12
print('PASS: degree-twelve expansion, fourth affine coefficient and all analytic guard margins')
