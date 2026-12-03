#!/usr/bin/env python3
"""Exact rational certificate for the critical conjugate-pair radial inequality."""
import sympy as S
from math import comb
R=S.Rational
h,r,u,v,w=S.symbols('h r u v w')
x=R(1,4);s=x*x+h
root=192512*h**3-1497856*h**2+270288*h-3321
lo,hi=R(1325955,100000000),R(1325956,100000000)
assert root.subs(h,lo)<0<root.subs(h,hi)
assert 270288-2*1497856*hi>0
D0=(15-16*h)/(16*h+9)
D2=24*(16*h-15)*(80*h-3)/(16*h+9)**3
D2num=24*(16*h-15)*(80*h-3)
D0num=(15-16*h)*(16*h+9)**2
den=(16*h+9)**3
A=r*r+s-2*r*x*(1-2*u)
B=1+s*r*r-2*r*x*(1-2*u)
Da=A*A-16*r*r*h*u*(1-u)
Db=B*B-16*r*r*h*u*(1-u)
P=((4*D2num*((1-r)*(1+r)**4+4*r*u*(1+r)**2+8*r*r*u*u)-2*D0num*(1+r)**4)*Da*Db+den*(1+r)**4*((r*r-s)*A*Db+(1-s*r*r)*B*Da))
# Reduce exactly at the isolated algebraic root before Bernstein conversion.
P=S.Poly(S.expand(P),h).rem(S.Poly(root,h)).as_expr()
P=S.Poly(S.expand(P.subs(r,R(3,10)+R(7,10)*v)),v,u)
assert P.degree_list()==(13,6)
n,m=P.degree_list()
coef={(a,b):S.Poly(c,h) for (a,b),c in P.terms()}
zero=S.Poly(0,h)
B=[]
for i in range(n+1):
 row=[]
 for j in range(m+1):
  p=sum((coef.get((a,b),zero)*R(comb(i,a),comb(n,a))*R(comb(j,b),comb(m,b)) for a in range(i+1) for b in range(j+1)),zero)
  row.append(p)
 B.append(row)
# Exact lower bound for each algebraic coefficient by a Bernstein interval.
def bern_interval(poly):
 if poly.is_zero:return (R(0),R(0))
 p=S.Poly(poly.as_expr().subs(h,lo+(hi-lo)*w),w)
 d=p.degree()
 b=[sum(p.nth(a)*R(comb(k,a),comb(d,a)) for a in range(k+1)) for k in range(d+1)]
 return min(b),max(b)
bl=[]
for row in B:
 bl.append([bern_interval(p)[0] for p in row])
zeros=[(i,j)for i in range(n+1) for j in range(m+1) if B[i][j].is_zero]
assert zeros==[(13,0),(13,1),(13,2)]
assert all(bl[i][j]>0 for i in range(n+1) for j in range(m+1) if (i,j) not in zeros)
assert min(bl[n][3:])>0
print('98 Bernstein coefficients; 95 strict, zeros',zeros)
# P >= (1-v)/100 and last row gives strict u^3 gap.
eps=R(1,100)
for i in range(n+1):
 for j in range(m+1):bl[i][j]-=eps*(1-R(i,n))
assert min(min(row)for row in bl)>=0
print('Radial margin P >= (1-v)/100: PASS')
print('Boundary u^3 gap: PASS')
D4=24*(16*h-15)*(86016*h**3-760064*h**2+132336*h-1539)/(16*h+9)**5
assert S.cancel(D4+D2/2)==S.cancel(12*(16*h-15)*root/(16*h+9)**5)
D2lo=24*(15-16*hi)*(3-80*hi)/(16*hi+9)**3
D2hi=24*(15-16*lo)*(3-80*lo)/(16*lo+9)**3
wlo,whi=1/(4*D2hi),1/(4*D2lo)
D0hi=(15-16*lo)/(16*lo+9)
log2lo=2*sum(R(1,(2*k+1)*3**(2*k+1)) for k in range(5))
assert wlo>R(283,1000) and whi<R(285,1000)
assert log2lo-whi*D0hi>R(237,1000)
assert x*x+hi < R(276,1000)**2
assert x*x+hi < R(76,1000)
assert (1-R(3,10)*R(276,1000))**2>R(84,100)
atanh=lambda a,n:2*sum(a**(2*k+1)/(2*k+1) for k in range(n))
assert atanh((R(100,27)-1)/(R(100,27)+1),10)>R(13,10)
assert atanh((R(210,19)-1)/(R(210,19)+1),20)>R(23,10)
base0=(R(22,7)**2)/6-2*R(237,1000)*R(23,10)
base3=base0+(-2+2*R(237,1000)/R(27,100))*R(3,10)+R(3,10)**2/2
term=-R(283,1000)*R(23,10)+max(0,R(285,1000)*R(3,10)/R(76,1000)-2*R(7,13))
assert max(base0,base3)+term < -R(4,100)
print('Inner disk S<-0.04: PASS')
print('All exact certificate checks PASS.')
