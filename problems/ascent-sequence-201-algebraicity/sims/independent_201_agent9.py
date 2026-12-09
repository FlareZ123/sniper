#!/usr/bin/env python3
"""Independent exact checks of the 201 kernel identities, asymptotics and marks.
Requires SymPy. Neither finite word enumeration nor numerical fitting is used
as a premise of the accompanying analytic proofs.
"""
from collections import Counter
from itertools import product
import sympy as s

t,x,y,v,z,u,w=s.symbols('t x y v z u w')
a=1-t; d=t*t-3*t+1
K=(y-x)*(a*(1-a*x)+t*t*x*y)-t*x*y*(1-x)
R=a*x*x-x/t+1/(a*(x-1)**2)-d/(t*a*(x-1))
L=R+1/(1-a*x)-a*x-(t*t-3*t+2)/t-(t*t-t+1)/(t*t*x)+a/(t*t*x*x)
F=s.QQ.frac_field(t,y)
kp=s.Poly(K,x,domain=F)
X=s.Poly(x,x,domain=F)
# Vieta involution, degree-one representative.
X2=s.Poly(-kp.nth(1)/kp.nth(2)-x,x,domain=F)
def eval_at(expr,X0):
    p,q=s.fraction(s.cancel(expr));p=s.Poly(p,x,domain=F);q=s.Poly(q,x,domain=F)
    def horner(poly):
        ans=s.Poly(0,x,domain=F)
        for c in poly.all_coeffs(): ans=(ans*X0+c).rem(kp)
        return ans
    return (horner(p)*s.invert(horner(q),kp)).rem(kp)
for E in [(1-a*x)*(a+t*y)*(y-x)/(y*(1-x)),
          (1-a*x)*(y-x)/x-R,L]:
    assert eval_at(E,X)==eval_at(E,X2)
print('PASS: three rational kernel invariants',flush=True)
J=s.cancel(-R+a/t+L)
assert s.cancel(R.subs(x,0)-a/t)==0
assert s.cancel(s.diff(R,x).subs(x,0)-t/a)==0
assert s.cancel(R.subs(x,1/a)-a/t)==0
assert s.cancel(J.subs(x,1))==0
assert s.cancel(s.diff(J,x).subs(x,1)-t)==0
assert s.diff(K,x).subs({x:1,y:1}).expand()==0
assert s.cancel(s.diff(K,y).subs({x:1,y:1})-t)==0
# Exact leading Laurent terms by polynomial valuations, not a series guess.
def leading(expr):
    E=s.cancel(expr.subs({t:u*u,x:1/(1-u*u)+u**3*w},simultaneous=True))
    p,q=map(lambda f:s.Poly(f,u),s.fraction(E))
    i=min(m[0] for m,c in p.terms());j=min(m[0] for m,c in q.terms())
    return i-j,s.cancel(p.nth(i)/q.nth(j))
for E,f in [(-R+a/t,w),(2*(-R+a/t)+L,w-1/w),(L,-w-1/w)]:
    k,c=leading(E);assert k==-3 and s.cancel(c-f)==0
print('PASS: local pole cancellations and two Puiseux leading terms',flush=True)
# Independently eliminate the critical values of L.
Ccrit=(4*t**5*a*a*z**3+t**3*(11*t**5-49*t**4+83*t**3-63*t*t+17*t+1)*z*z
 +(10*t**9-50*t**8+64*t**7-38*t**6-2*t**5+16*t**4+16*t**3-16*t*t)*z
 +3*t**10-13*t**9+13*t**8+9*t**7+32*t**6+20*t**5-92*t**4-76*t**3+184*t*t-72*t-4)
p,q=s.fraction(s.cancel(L))
dnum=s.fraction(s.cancel(s.diff(L,x)))[0]
fac=s.factor_list(dnum,x)[1]
assert sum(s.degree(f,x)*m for f,m in fac)==9
assert sorted((s.degree(f,x),m) for f,m in fac)==[(3,1)]*3
for f,_ in fac:
    res=s.Poly(s.resultant(f,p-z*q,x),z,domain=s.QQ.frac_field(t)).monic()
    assert res==s.Poly(Ccrit,z,domain=s.QQ.frac_field(t)).monic()
print('PASS: three exact critical-value resultants',flush=True)
P=(64*t**6*a*a*v**3+(-16*t**8-400*t**7+1136*t**6-1008*t**5+272*t**4+16*t**3)*v*v
 +(t**8+148*t**7+226*t**6-1952*t**5+2819*t**4-1512*t**3+298*t*t-28*t+1)*v
 -4*t**7-335*t**6+1419*t**5-2082*t**4+1249*t**3-272*t*t+27*t-1)
S=-s.Poly(Ccrit,z).nth(2)/s.Poly(Ccrit,z).nth(3)
assert s.cancel(Ccrit.subs(z,S-2*t*(v-1))+t*t*P/2)==0
Y=12*t**3*v-(t**4+26*t**3-45*t*t+18*t+1)/(t-1)
Q=4*(t-1)**3*z**3-3*(t-1)*(t*t-t+1)*(t**6-235*t**5+1430*t**4-1695*t**3+270*t*t+229*t+1)*z+t**12+510*t**11-14631*t**10+80090*t**9-218058*t**8+316290*t**7-253239*t**6+131562*t**5-70998*t**4+37950*t**3-8955*t*t-522*t+1
assert s.cancel(Q.subs(z,Y)-108*t**3*(t-1)*P)==0
# Differentiate implicitly and clear denominators; use polynomial pseudo-remainder.
Pt=s.diff(P,t);Pv=s.diff(P,v)
N2=-(s.diff(P,t,2)*Pv**2-2*s.diff(P,t,v)*Pt*Pv+s.diff(P,v,2)*Pt**2)
g=t**3+5*t*t-8*t+1
E2=2*(t-1)**2*g; E1=(t-1)*(t**4+34*t**3-93*t*t+64*t-11)
E0=21*t**4-90*t**3+117*t*t-64*t+15;rhs=4*t**4-30*t**3+48*t*t-36*t+15
numer=(E0*v-rhs)*Pv**3-(E2+E1)*t*Pt*Pv**2+E2*t*t*N2
assert s.prem(numer,P,v)==0
print('PASS: cubic, source affine relation and all-order ODE',flush=True)
# Independent discriminant/field calculation for coefficient asymptotics.
A,B,C,D=s.Poly(P,v).all_coeffs()
assert s.factor(s.discriminant(P,v))== -16384*t**7*(t-1)**3*g**7
assert s.Poly(g,t).is_irreducible
red=lambda f:s.rem(s.Poly(f,t,domain=s.QQ),s.Poly(g,t,domain=s.QQ)).as_expr()
def rat(f):
    p,q=s.fraction(s.cancel(f));return red(red(p)*s.invert(red(q),g,t))
doub=rat((9*A*D-B*C)/(2*(B*B-3*A*C)))
e=rat(-B/A-2*doub)
assert doub==-t*t/4-5*t/4+s.Rational(11,8)
assert e==47*t*t+242*t-339
# Also verify factorization directly in the quotient field.
assert all(red(c)==0 for c in s.Poly(P-A*(v-doub)**2*(v-e),v).all_coeffs())
G=-t*s.diff(g,t);Pe=red(Pv.subs(v,e))
amp2=rat(4096*t**7*a**3*G**7/(A*A*Pe*Pe))
assert amp2==176*t*t+1086*t-139
assert red(amp2**3-1369*amp2**2+17839*amp2+1)==0
lo=s.Rational(137,1000);hi=s.Rational(138,1000)
assert g.subs(t,lo)>0>g.subs(t,hi)
assert (doub-e).subs(t,hi)>0 and 13<amp2.subs(t,lo)<amp2.subs(t,hi)<15
# Refine the positive amplitude root bracket to distinguish all roots.
lo=s.Rational(13706333,100000000);hi=s.Rational(13706334,100000000)
assert g.subs(t,lo)>0>g.subs(t,hi)
assert 13<amp2.subs(t,lo)<amp2.subs(t,hi)<14
eslope=rat(-red(Pt.subs(v,e))/Pe)
ld=rat(s.Rational(7,2)/t-s.Rational(3,2)/a+s.Rational(7,4)*s.diff(g,t,2)/s.diff(g,t)-s.diff(A,t)/A-rat((red(s.diff(Pv,t).subs(v,e))+eslope*red(s.diff(Pv,v).subs(v,e)))/Pe))
assert ld==33*t*t/14+145*t/14-s.Rational(389,14)
cor=rat(s.Rational(63,8)+s.Rational(9,2)*t*ld)
assert cor==-45*t*t/7-1125*t/28-s.Rational(153,56)
print('PASS: seventh-order discriminant, exact amplitude and 1/n term',flush=True)
# Independently check stationary PF equations for all positive product marks.
D0=u*u+3*u+1; lam=(u+1)*D0; mark=u**3*(u+2)**2/D0
xs=D0/(u*(u+2));ys=w*D0/u; vv=mark/w
Sx=x/(x-1); Ry=v*w*x*y/(y-w*x)
T=(lam-1+v*y)/lam
F=Ry+T*Sx-(lam-1)
sub={x:xs,y:ys,v:vv}
assert all(s.cancel(E.subs(sub,simultaneous=True))==0 for E in [F,s.diff(F,x),s.diff(F,y)])
assert s.factor(s.diff(mark,u))==u*u*(u+1)*(u+2)*(u+3)*(3*u+2)/D0**2
assert s.factor(s.diff(lam,u)/lam/(s.diff(mark,u)/mark))==u*(u+2)**2/((u+1)**2*(u+3))
assert s.factor(mark-1)==(u+1)**2*(u**3+2*u*u-u-1)/D0
print('PASS: marked stationary point and exact logarithmic derivatives',flush=True)
# Literal 201 enumeration, jointly by maximum and ascents; independent tree.
words=[(0,)]; state=Counter({(0,0,0,0):1}) # k,b-1,type(L=1),m
for n in range(1,10):
    actual=Counter((max(q),sum(a<b for a,b in zip(q,q[1:]))) for q in words)
    tree=Counter()
    for (k,h,Ltype,m),mult in state.items():tree[m,m+h]+=mult
    assert actual==tree,(n,actual,tree)
    if n==9:break
    new=[]
    for q in words:
        asc=sum(a<b for a,b in zip(q,q[1:]))
        for j in range(asc+2):
            if not any(a>j>b for i,a in enumerate(q) for b in q[i+1:]):new.append(q+(j,))
    words=new
    ns=Counter()
    for (k,h,Ltype,m),mult in state.items():
        for j in range(1,k+1):ns[j,h,1,m]+=mult
        ns[k,h+Ltype,0,m]+=mult
        for dd in range(1,h+2):ns[k+dd,h+1-dd,0,m+dd]+=mult
    state=ns
print('PASS: independent literal joint-mark census through n=9',flush=True)
