"""Exact polynomial signs for the full strong-fence area regime.
Python 3 + SymPy. No floating point decisions."""
import sympy as S
E,t=S.symbols('e t');a=1+E;c=a+2;h=(2-a)/2
r=2*t*(1-E)/(1+2*t*t);d=t*r;l=a-r+d;u=a+d;v=2-d;b=c/2
P=(4*t**3-6*t*t-5*t-2)*E**2+(8*t**5+8*t**4-12*t**3+4*t*t+6*t-2)*E+(8*t**5-24*t**4+24*t**3-14*t*t+3*t)
MA=r*r/4;MC=(a*a-l*l)/4;MB=(l*l-r*r)/4;H=(v-b)**2/2;R=MB-2*H
F=(b*b-a*a)/4+2*MA/3+MC/3+MB/4+H/2;X=12*(F-4/(3*c));s=c/3-r;s0=3*c/4-2*l
Q={'r<l':l-r,'u<b':b-u,'match':v-u-r,'C positive':l*(v-u-r)-r*(v-u),'C support':l-(2-a),'C residual':MC-MA,'C after X':MC-MA-X,'R-X':R-X,'s-r':s-r,'l-s':l-s,'B prefix capacity':r*(s-r)/2-X,'Q support lower':s0-r,'Q support upper':l-c/4,'pure Q cap':(l-s0)**2/4-(R-X),'mixed width C upper':a+l+2*s-c,'mixed width C lower':c-(a+l+2*r),'mixed width B lower':c-(2*l+c/3),'volume X':X,'e monotonic':S.diff(P,t)}
T0=S.Rational(9,100);T1=S.Rational(21,100)
E0lo=S.Rational(1020,10000); E0hi=S.Rational(1021,10000)
E1lo=S.Rational(1615,10000); E1hi=S.Rational(1616,10000)
assert P.subs({t:T0,E:E0lo})>0>P.subs({t:T0,E:E0hi})
assert P.subs({t:T1,E:E1lo})>0>P.subs({t:T1,E:E1hi})
assert E1lo>S.Rational(4,25)
for name,expr in Q.items():
 q,den=S.cancel(expr).as_numer_denom()
 for factor,mul in S.factor_list(den)[1]:
  assert factor in [E+3,2*t*t+1] or factor.is_number,(name,factor)
 res=S.Poly(S.resultant(P,q,E),t); assert not res.is_zero
 count=res.count_roots(T0,T1)
 expected=1 if name in ['R-X','s-r','volume X'] else 0
 assert count==expected,(name,count)
 for T,Elo,Ehi in [(T0,E0lo,E0hi),(T1,E1lo,E1hi)]:
  f=S.Poly(q.subs(t,T),E);assert f.count_roots(Elo,Ehi)==0
  val=S.sign(expr.subs({t:T,E:Ehi}));assert val==(-1 if name=='volume X' and T==T0 else 1),(name,val)
 if expected:assert S.gcd(res,res.diff()).count_roots(T0,T1)==0
 print('mixed:',name,'possible simple zeros',count)
# On a simple analytic root branch a simple resultant root forces a sign change
# if the expression vanishes. R-X and s-r stay positive; X has exactly one zero t_*.
a=S.symbols('a');c=a+2;h=(2-a)/2;L=2*h;m=c/4
G=a-1;M=a**3/6-(2-a)**2*(5*a+2)/48;RT=S.factor(12*M/c-3*G);kc=2*RT/(a-L)**2
assert S.cancel(RT-(3*a**3+6*a*a-24*a+16)/(4*c))==0

def positive_inside(name,expr,lo,hi):
 expr=S.cancel(expr);num,den=expr.as_numer_denom()
 for p in (num,den):
  f=S.Poly(p,a);assert not f.is_zero,(name,p)
  for x in (lo,hi):
   while f.eval(x)==0:f=f.exquo(S.Poly(a-x,a))
  assert f.count_roots(lo,hi)==0,(name,p)
 assert expr.subs(a,(lo+hi)/2)>0,(name,expr)
 print(name,'strictly positive inside',lo,hi)

lo=S.Rational(29,25);hi=S.Rational(6,5)
p=S.Rational(1,2)-4*h*h/(a*(a+h));q=S.Rational(1,2)+4*h*h/(a*(a-h));s0=3*m-2
for name,expr in {'tent p':p,'tent L>=m':L-m,'tent m>=s0':m-s0,'tent s0>0':s0,'tent a>L':a-L,'tent p allowance':p*(L-s0)-(kc-q)*(a-L),'tent RT':RT,'tent quadmass':G-RT}.items():positive_inside(name,expr,lo,hi)
lo=S.Rational(6,5);hi=S.Rational(31,25)
Sxpos=h/(2*(4*h-a));Sxneg=-h/(2*(a-2*h));Sypos=h/(3*(a-2*h));Syneg=-h/(3*(5*h-a))
for name,expr in {'bridge 4h>a':4*h-a,'bridge a>=3h':a-3*h,'bridge RT':RT,'bridge quadmass':G-RT,'bridge slope 1':S.Rational(1,2)-Sypos,'bridge slope 2':S.Rational(1,2)-Sxpos-Syneg,'bridge slope 3':S.Rational(1,2)-kc-Sxneg-Syneg,'bridge slope 4':S.Rational(1,2)-kc-Sxneg}.items():positive_inside(name,expr,lo,hi)
lo=S.Rational(31,25);hi=S.Rational(2)
q0=3*M/G-2*a;k=2*G/(a-q0)**2
for name,expr in {'high q0':q0,'high L>q0':L-q0,'high k<=1/2':S.Rational(1,2)-k,'high RT':RT,'high quadmass':G-RT,'high residual top':k*(a-q0)-kc*(a-L)}.items():positive_inside(name,expr,lo,hi)
print('All exact certificates passed.')
