import sympy as s
from math import comb
z=s.symbols('z'); B=1+3*z; C=1+z; A=1+5*z+2*z*z; K=1+6*z+3*z*z; U=B**2+z*C**2
r=C/B; W=U/B**2; p=z*C**2/U; p0=z*C/(B*(1+2*z)+z*C)
u=B/C**2; v=B**2/C**3; R=K**3*B**8/U**6
a=B/(1+2*z); kap=(1+2*z/(a+z))/(a+2*z/(a+z))
E0=1+p*p*(u-1); E1=(1-p)**2+2*p*(1-p)*u+p*p*v
F1=1+p*(u-1); F2=(1-p)*u+p*v
L1=(E0-1)/E0+p0*(E1-E0)/E1
L2=p0*(F1-1)/F1+p0*p0*(F2-F1)/F2
T=225*z/(15+13*z)**2

def cert(name,expr):
    n,d=s.fraction(s.cancel(expr)); pol=s.Poly(n,z); de=s.Poly(d,z)
    if de.eval(0)<0: pol=-pol; de=-de
    def transform(P):
        n=P.degree(); a=[int(P.nth(i)) for i in range(n+1)]; return [sum(a[i]*comb(n-i,j-i) for i in range(j+1)) for j in range(n+1)]
    c=transform(pol); dd=transform(de)
    print(name, 'deg',pol.degree(),de.degree(), 'num transform negative', [(i,x) for i,x in enumerate(c) if x<0], 'den transform negative',[(i,x) for i,x in enumerate(dd) if x<0], 'min positive',min((x for x in c if x>0),default=0),'at1',pol.eval(1))
    print('num',s.factor(pol.as_expr()) if pol.degree()<12 else '')
    assert min(c)>=0 and min(dd)>=0 and dd[0]>0
    return pol,de

cert('kappa',kap-s.Rational(39,46))
cert('beta lower',z+a*(1+s.Rational(13,15)*z)-(1+s.Rational(13,15)*z)**2)
cert('alpha positive',R-1)
cert('delta domination',1-1/R-4*(s.Rational(121,100)*T**5+14*T**7))
cert('one singleton',L1-(R-1)/6)
cert('two singleton',L2-(R-1)/12)
cert('zero singleton', (B**4+3*z*C**2*B**2+3*z*z*C**2*B+z**3*C**3)**4-K**3*U**6)
print('all pass')
