"""Exact algebraic sign certificate for strong-fence third phase.
Run with Python 3 and SymPy. No floating point decisions."""
import sympy as S
E,t=S.symbols('e t')
a=1+E;c=a+2;h=(2-a)/2
r=2*t*(1-E)/(1+2*t*t);d=t*r
l=a-r+d;u=a+d;v=2-d;b=c/2;D=c-3*l
P=(4*t**3-6*t*t-5*t-2)*E**2+(8*t**5+8*t**4-12*t**3+4*t*t+6*t-2)*E+(8*t**5-24*t**4+24*t**3-14*t*t+3*t)
MA=r*r/4;MC=(a*a-l*l)/4;MB=(l*l-r*r)/4;H=(v-b)**2/2;R=MB-2*H
F=(b*b-a*a)/4+2*MA/3+MC/3+MB/4+H/2
Q={'r<l':l-r,'u<b':b-u,'D-r>=2d':D-r-2*d,'l>=D':l-D,'u>=2D':u-2*D,'v>=2l':v-2*l,'matching derivative':v-u-r,'C density positive':l*(v-u-r)-r*(v-u),'C mean support':l-(2-a),'C residual mass':MC-MA,'B residual mass':R,'Q support lower':3*c/4-2*l-r,'Q support upper':l-c/4,'Q capacity':9*(l-c/4)**2/4-R,'G volume':4/(3*c)-F}
T=S.Rational(1,10); Elo=S.Rational(1099,10000); Ehi=S.Rational(11,100)
assert P.subs({t:T,E:Elo})>0>P.subs({t:T,E:Ehi})
for name,expr in Q.items():
 q,den=S.cancel(expr).as_numer_denom()
 # Denominators only have nonzero constant factors, powers of 1+2t^2 and e+3.
 for factor,m in S.factor_list(den)[1]:
  assert factor in [E+3,2*t*t+1] or factor.is_number, (name,factor)
 res=S.Poly(S.resultant(P,q,E),t)
 assert not res.is_zero
 count=0
 for f,m in S.factor_list(res)[1]:
  if f.degree()>0 and f.as_expr()!=t:
   count+=f.count_roots(0,T)
 assert count==(1 if name=='G volume' else 0),(name,count)
 f=S.Poly(q.subs(t,T),E)
 assert f.count_roots(Elo,Ehi)==0
 val=S.sign(expr.subs({t:T,E:Ehi}))
 assert val==(-1 if name=='G volume' else 1)
 print(name,'nonzero-t resultant roots:',count,'sign at T:',val)
L=r-d
identity=3*a*L**2-2*L**3-2*r**3+6*h*d**2-4*d**3-2*E*(2*a*L-L**2-r**2)
assert S.cancel(identity+4*t*(E-1)*P/(1+2*t*t)**3)==0
assert S.cancel(r*r-2*d*(2-a-d))==0
assert S.cancel(u-r-l)==0 and S.cancel(u+v-c)==0
assert S.cancel(P.subs(E,3*t/2)-t*t*(48*t**4+116*t**3-222*t*t+75*t-38)/4)==0
assert (4/(3*c)-F).subs({E:0,t:0})==S.Rational(1,144)
print('All exact sign and identity certificates passed.')
