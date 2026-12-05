#!/usr/bin/env python3
"""Exact arithmetic for the degree-eight zero-slack family; no numerical roots."""
import sympy as S
from fractions import Fraction
p,y,v,x=S.symbols('p y v x')
t=(p,p-3,p-1,p-3,p-3,p-1,p-2,1)
c=t[:-1];d=7;C=sum(c)
K=list(map(S.Rational,['1/2','2','1','0','3/2','2','1']))
def check(a,name):
    if not a: raise AssertionError(name)
def ident(a,b,name): check(S.expand(a-b)==0,name)
for i in range(d):
    ident(sum(t[j-1]*K[(i-j)%d] for j in range(1,9))-K[i],C+c[i],'periodic K')
g=S.expand((1+y)**8-sum(tj*(1+y)**(8-j)*(1-y)**j for j,tj in enumerate(t,1)))
ident(g,(p+1)*y**8+40*y**7+(20*p-16)*y**6+120*y**5+(14*p-22)*y**4+88*y**3+(24-28*p)*y*y+8*y+13-7*p,'Cayley')
re=sum(S.Poly(g,y).nth(2*j)*(-v)**j for j in range(5))
im_over_x=sum(S.Poly(g,y).nth(2*j+1)*(-v)**j for j in range(4))
ident(im_over_x,-8*(v-1)*(5*v*v-10*v+1),'imaginary factor')
ident(re.subs(v,1),16*(p-1),'real at v1')
ident(re.subs(v,0),13-7*p,'real at v0')
ident(S.rem(re,5*v*v-10*v+1,v),(-64*p*v/5-64*p/25+S.Rational(256,25)),'real at other roots')
a=S.Poly(g.subs(p,4),y).all_coeffs();k=5
R=[a[::2],a[1::2]+[0]]
while len(R)<9:
    r1,r2=R[-2:];R.append([S.cancel((r2[0]*r1[j+1]-r1[0]*r2[j+1])/r2[0]) for j in range(k-1)]+[0])
check([r[0] for r in R]==[5,40,49,S.Rational(4960,49),-S.Rational(8489,155),-S.Rational(14336,653),-S.Rational(561,7),-S.Rational(8192,2431),-15],'Routh column')
for pp,depth,a in [(4,87,91),(5,115,117)]:
    tt=tuple(int(z.subs(p,pp)) if hasattr(z,'subs') else z for z in t); cc=tt[1:-1]+(tt[0],)
    P=[];Q=[]
    for n in range(a+8):
        P.append(int(n<8)+sum(tt[j-1]*P[n-j] for j in range(1,min(n,8)+1)))
        Q.append(sum(cc[(j-1)%7]*P[n-j] for j in range(1,n+1)))
    num,den=Q[depth],P[depth];W=[num*f-den*g for f,g in zip(P,Q)]
    check(W[depth]==0 and all(W[i]>0 for i in range(a) if i!=depth),'exact unique prefix max')
    check(min(W[a:a+8])>=2*den,'closure window')
    print('exact',pp,'depth',depth,'closure',a,'ratio',Fraction(num,den))
print('PASS: all-parameter K, Cayley boundary exclusion, base Routh, 2 exact global maxima')
