import sympy as s
from math import comb
r,t,y,x,z,e,h,v=s.symbols('r t y x z e h v')
mod=r**3+5*r*r-8*r+1
R=s.Poly(mod,r,domain=s.QQ)
def red(f):
 return s.rem(s.Poly(f,r,domain=s.QQ.poly_ring(h)),s.Poly(mod,r,domain=s.QQ.poly_ring(h))).as_expr()
def ratred(f):
 n,d=s.fraction(s.cancel(f)); assert not d.has(h)
 inv=s.invert(s.Poly(red(d),r,domain=s.QQ),R).as_expr()
 return red(red(n)*inv)
q=(39-5*r*r-26*r)/7
a=1-t;d=t*t-3*t+1
ker=(y-x)*(a*(1-a*x)+t*t*x*y)-t*x*y*(1-x)
Rfun=a*x*x-x/t+1/(a*(x-1)**2)-d/(t*a*(x-1))
L=Rfun+1/(1-a*x)-a*x-(t*t-3*t+2)/t-(t*t-t+1)/(t*t*x)+a/(t*t*x*x)
field=s.QQ.frac_field(t,y); k=s.Poly(ker,x,domain=field)
def quotient(f):
 n,d=s.fraction(s.cancel(f));return s.factor((s.Poly(n,x,domain=field)*s.invert(s.Poly(d,x,domain=field),k)%k).as_expr())
Ly=quotient(L); assert not Ly.has(x)
print("Ly passed",flush=True)
b0=(y-x)/x; r0=(a+t*y)*(y-x)/(y*(1-x))
assert quotient((1-a*x)*r0)==t*y
J=quotient((1-a*x)*b0-Rfun+a/t);assert not J.has(x)
S=-(11*t**4-38*t**3+45*t*t-18*t-1)/(4*t*t*(t-1))
P=64*t**6*(1-t)**2*v**3+(-16*t**8-400*t**7+1136*t**6-1008*t**5+272*t**4+16*t**3)*v*v+(t**8+148*t**7+226*t**6-1952*t**5+2819*t**4-1512*t**3+298*t*t-28*t+1)*v-4*t**7-335*t**6+1419*t**5-2082*t**4+1249*t**3-272*t*t+27*t-1
pp=s.Poly(P,v); A,B,C,D=pp.all_coeffs()
assert s.cancel(S-t*(-B/A-3))==0
Vx=1+(S-L)/(2*t)
px=s.factor(P.subs(v,Vx)).as_numer_denom()[0]
Dx=s.factor(s.diff(L,x)).as_numer_denom()[0]
assert not s.cancel(px/Dx**2).as_numer_denom()[1].has(x)
print("divisibility passed",flush=True)
assert s.factor(s.discriminant(P,v))==-16384*t**7*(t-1)**3*(t**3+5*t*t-8*t+1)**7
# Verify ODE by reduction after clearing denominators.
Pt=s.diff(P,t); Pv=s.diff(P,v)
# Direct multivariate polynomial pseudo-remainder; no rational coefficient expansion.
g=t**3+5*t*t-8*t+1
vp3=-Pt*Pv**2
vpp3=-s.diff(P,t,2)*Pv**2+2*s.diff(P,t,v)*Pt*Pv-s.diff(P,v,2)*Pt**2
ode=s.Poly(2*(t-1)**2*g*(t*vp3+t*t*vpp3)+(t-1)*(t**4+34*t**3-93*t*t+64*t-11)*t*vp3+((21*t**4-90*t**3+117*t*t-64*t+15)*v-(4*t**4-30*t**3+48*t*t-36*t+15))*Pv**3,v)
assert s.prem(ode,s.Poly(P,v)).is_zero
print('ODE passed',flush=True)
# Pole removals.
assert s.cancel(Rfun.subs(x,0)-a/t)==0
assert s.cancel(s.diff(Rfun,x).subs(x,0)-t/a)==0
assert s.cancel(Rfun.subs(x,1/a)-a/t)==0
V=s.cancel(1+(S-Ly)/(2*t))
factors=[t*t*y**3-t*t*y*y-t*y*y+t*y-t+1, 2*t*t*y**3-5*t*t*y*y+4*t*t*y-t*t+5*t*y*y-6*t*y+2*t-y*y+2*y-1,t**3*y**3-2*t**3*y*y+t**3*y+2*t*t*y*y-4*t*t*y+2*t*t+4*t*y-4*t-y+2,t**4*y**3-t**4*y*y+2*t**3*y*y-2*t**3*y-2*t*t*y*y+7*t*t*y-t*t-6*t*y+2*t+y-1]
assert s.factor(P.subs(v,V)) == s.factor(2*factors[0]**2*factors[1]**2*factors[2]**2*factors[3]/(t**3*y**6*(t-1)*(y-1)**3*(t*y-t+1)**6))
print("factorization passed",flush=True)
for f in factors:
 for ff in [f,s.diff(f,y)]: assert red(ff.subs({t:r,y:q}))==0
U0=s.Rational(11,8)-5*r/4-r*r/4; e0=47*r*r+242*r-339
assert ratred(V.subs({t:r,y:q})-U0)==0
assert all(red(co)==0 for co in s.Poly((P-A*(v-U0)**2*(v-e0)).subs(t,r),v).all_coeffs())
# Taylor coefficients at (r,q), with weighted degree 2 in t-r, 1 in y-q.
num,den=s.fraction(V); N=8
def expand(f):
 co=[0]*N
 for (i,j),c in s.Poly(f,t,y).terms():
  base=red(c*r**i*q**j)
  for u in range(min(i,(N-1)//2)+1):
   for vv in range(min(j,N-1-2*u)+1):
    co[2*u+vv]+=base*(-1)**u*comb(i,u)*comb(j,vv)*h**vv
 return [red(a) for a in co]
nn,dd=expand(num),expand(den); inv=ratred(1/dd[0]);c=[]
for j in range(N): c.append(red(inv*(nn[j]-sum(dd[i]*c[j-i] for i in range(1,j+1)))))
f=h*(-h**6+(r*r+8*r+9)*h**4-(10*r*r+66*r+20)*h*h+17*r*r+108*r+6)/2
expected=[U0,0,-3*r*(r+6)/8,0,-(8*r*r+48*r-9)/8,0,-(3*r*r+19*r+7)/8,f]
assert all(red(z-w)==0 for z,w in zip(c,expected))
k2=(5-r-r*r)/28; h02=176*r*r+1086*r-139
f1=s.Poly(f,h).coeff_monomial(h)
assert red(f1**2-49*h02*k2)==0
assert red(f-f1*h*(1-8*k2*h*h+16*k2**2*h**4-s.Rational(64,7)*k2**3*h**6))==0
print('PASS: kernel quotients, critical polynomial divisibility, ODE, discriminant, double zeros, weighted degree seven, sine factor')
