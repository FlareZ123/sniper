#!/usr/bin/env python3
"""Exact replay of critical endpoint PGFs and moments, independent of counts."""
import sympy as s
from collections import defaultdict
x,y,t,U=s.symbols('x y t U');a=1-t;d=t*t-3*t+1;g=t**3+5*t*t-8*t+1
red=lambda f:s.rem(s.Poly(f,t,domain=s.QQ),s.Poly(g,t,domain=s.QQ)).as_expr()
def rat(f):
 p,q=s.fraction(s.cancel(f));return red(red(p)*s.invert(red(q),g,t))
def eqmod(expr,z):
 p=s.fraction(s.cancel(expr))[0];return all(red(c)==0 for c in s.Poly(p,z).all_coeffs())
R=a*x*x-x/t+1/(a*(x-1)**2)-d/(t*a*(x-1))
L=R+1/(1-a*x)-a*x-(t*t-3*t+2)/t-(t*t-t+1)/(t*t*x)+a/(t*t*x*x)
K=(y-x)*(a*(1-a*x)+t*t*x*y)-t*x*y*(1-x)
T=(1-a*x)*(a+t*y)*(y-x)/(y*(1-x))
FF=s.QQ.frac_field(t,y);kp=s.Poly(K,x,domain=FF)
def quotient(expr):
 p,q=s.fraction(s.cancel(expr));pr=s.Poly(p,x,domain=FF);qr=s.Poly(q,x,domain=FF);v=(pr*s.invert(qr,kp)).rem(kp);assert v.degree()==0;return s.factor(v.as_expr())
assert quotient(T)==t*y
Ly=quotient(L)
U0=s.Rational(11,8)-5*t/4-t*t/4;e=47*t*t+242*t-339
c=t*(U0-1);J=t*(U0-e)
Bx=[(110-15*t*t-78*t)/7,(-23+34*t+6*t*t)/7,(17-2*t*t-9*t)/14,(12-8*t*t-50*t)/7,(15-3*t*t-17*t)/7]
Ay=[(643-88*t*t-452*t)/7,(-176+122*t+24*t*t)/7,(-15+3*t*t+17*t)/7,(12-t*t-8*t)/14,(39-5*t*t-26*t)/7]
u=(8-17*t-3*t*t)/7;D=u*u+3*u+1
assert red(u**3+2*u*u-u-1)==0
assert rat(D/(u*(u+2))-Bx[-1])==0
assert rat(D/u-Ay[-1])==0
for name,z,roots,lz,pre in [('diagonal',x,Bx,L,t/(2*(1-a*x))),('surplus',y,Ay,Ly,1/(2*y*y))]:
 big,b1,b2,b3,q=roots
 # (L-c-J)/(L-c+J) is the square of the claimed signed radical.
 # Use monic factors instead of reciprocals, then check normalization at z=0.
 num=(z-big)*((z-b1)*(z-b2)*(z-b3))**2;den=(z-q)**7
 assert eqmod((lz-c-J)*den-(lz-c+J)*num,z)
 assert rat((num-den).subs(z,0))==0
 assert rat(((num-den).subs(z,1)))==0
 ld=sum(1/(z-b) for b in [b1,b2,b3])+1/(2*(z-big))-s.Rational(7,2)/(z-q)
 ld0=rat(ld.subs(z,0));ld1=rat(ld.subs(z,1));ld2=rat(s.diff(ld,z).subs(z,1))
 assert ld0==0
 # root intervals certify the signed radical at 1 is -1.
 lo=s.Rational(13706333,100000000);hi=s.Rational(13706334,100000000)
 def in_interval(poly,l,h):
  vals=[poly.subs(t,lo),poly.subs(t,hi)]
  assert all(l<v<h for v in vals)
  dp=s.diff(poly,t);assert dp.subs(t,lo)*dp.subs(t,hi)>0 or dp==0
 if name=='diagonal':
  for p,l,h in zip(roots,[14,-3,1,s.Rational(7,10),s.Rational(18,10)],[15,-2,s.Rational(12,10),s.Rational(8,10),2]):in_interval(p,l,h)
 else:
  for p,l,h in zip(roots,[82,-23,-2,s.Rational(7,10),5],[83,-22,-1,s.Rational(8,10),6]):in_interval(p,l,h)
 P1=rat(2*s.diff(pre,z).subs(z,1)+pre.subs(z,1)*ld1)
 P2=rat(2*s.diff(pre,z,2).subs(z,1)+2*s.diff(pre,z).subs(z,1)*ld1+pre.subs(z,1)*(ld1**2+ld2));var=rat(P2+P1-P1**2)
 if name=='diagonal':
  assert P1==-t*t-5*t+7
  assert var==-21*t*t/8-57*t/8+s.Rational(43,4)
 else:
  assert P1==-21*t*t/16-35*t/8+s.Rational(3,2)
  assert var==-371*t*t/256+707*t/256+s.Rational(189,256)
  assert rat(-s.diff(ld,z).subs(z,0)/4)==7*t*t/2+301*t/16-s.Rational(35,16)
 print('PASS:',name,'critical radical factorization, normalization and moments',flush=True)
# State count via exact generating tree, literal run-inflation identity.
from math import comb
from collections import Counter
full=Counter({(0,1,0):1});primitive=full.copy();hist=[]
for n in range(1,16):
 hist.append(primitive.copy());out=Counter()
 for k in range(1,n+1):
  for state,count in hist[k-1].items():out[state]+=count*comb(n-1,k-1)
 assert out==full
 def nxt(old,allowrepeat):
  new=Counter()
  for (k,b,L),v in old.items():
   for j in range(1,k+1):
    if allowrepeat or not (L and j==k):new[j,b,1]+=v
   if allowrepeat or L:new[k,b+L,0]+=v
   for d0 in range(1,b+1):new[k+d0,b+1-d0,0]+=v
  return new
 full=nxt(full,True);primitive=nxt(primitive,False)
print('PASS: joint-state run inflation through n=15',flush=True)
