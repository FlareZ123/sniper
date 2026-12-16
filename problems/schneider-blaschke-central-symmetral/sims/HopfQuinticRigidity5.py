"""Exact polynomial core of complete pure-quintic first-Hopf rigidity."""
import sympy as s
p,v,q,u,r,w=s.symbols('p v q u r w')
variables=(p,v,q,u,r,w)
Pt=(w,-8*p,s.Rational(9,8)*v,-8*q,-5*u,0)
Qt=(v,-8*q,u,r,0,-5*p)
def deriv(f,table): return s.expand(sum(s.diff(f,x)*y for x,y in zip(variables,table)))
def P(f): return deriv(f,Pt)
def Q(f): return deriv(f,Qt)
def D(f): return s.expand(v*P(f)-w*Q(f))
T=v*v-u*w
checks={
 'D annihilates p':D(p),
 'PT':P(T)-(-16*v*p+8*q*w),
 'QT':Q(T)-(-16*v*q-r*w+5*u*p),
 'DT':D(T)-(w*(24*v*q+r*w)-p*(16*v*v+5*u*w)),
 'D2 modulo p':s.expand(D(D(T))-2*w*(96*w*q*q-v**3)-29*v*w*T).subs(p,0),
}
A,B,C,D5,alpha,z,y=s.symbols('A B C D5 alpha z y')
sub={p:0,w:1,v:-2*A/5,q:-3*B/20,u:3*C/5,r:-3*D5}
checks['critical T']=T.subs(sub)-(4*A*A-15*C)/25
checks['critical DT']=D(T).subs(sub)-3*(12*A*B-25*D5)/25
checks['critical D2T']=D(D(T)).subs(sub)+6*(36*A**3-145*A*C-90*B*B)/125
checks['critical D2 after T']=D(D(T)).subs(sub).subs(C,4*A*A/15)-4*(4*A**3+135*B*B)/125
poly=1-s.Rational(15,4)*alpha**2*z**2-s.Rational(5,4)*alpha**3*z**3+s.Rational(15,4)*alpha**4*z**4+s.Rational(9,4)*alpha**5*z**5
checks['triple-double factorization']=poly-(1+alpha*z)**3*(1-s.Rational(3,2)*alpha*z)**2
# Generic holomorphic quintic in the unit lift; all ladder numerators carry D0^(-5/2).
coeff=s.symbols('c0:6')
W=sum(coeff[j]*z**j for j in range(6))
D0=1+z*y
def lower(f,weight): return s.expand(-D0*s.diff(f,z)+s.Rational(5+weight,2)*y*f)
def raise_(f,weight): return s.expand(-D0*s.diff(f,y)+s.Rational(5-weight,2)*z*f)
q1=lower(W,5);q2=lower(q1,3);q3=lower(q2,1);q4=lower(q3,-1);q5=lower(q4,-3)
p0=-q1/5;g0=q2/40;v0=-q2/5;u0=q4/40;r0=q5/40;q0=q3/40
checks['Pw holomorphic']=raise_(W,5)
checks['PG=p']=raise_(g0,1)-p0
checks['Pp=w']=raise_(p0,3)-W
checks['Qp=v']=lower(p0,3)-v0
checks['Pv=-8p']=raise_(v0,1)+8*p0
checks['Pq=9v/8']=raise_(q0,-1)-s.Rational(9,8)*v0
checks['Pu=-8q']=raise_(u0,-3)+8*q0
checks['Pr=-5u']=raise_(r0,-5)+5*u0
checks['Qr=0']=lower(r0,-5)
# The exact source identity for a pure fifth power, written in the quotient coordinate.
a,b,ss=s.symbols('a b ss')
pp=z**4;vv=-4*z**3;uu=3*z;ww=z**5
source=(vv-2*a*pp)**2-uu*(ww+4*b*pp)-4*ss*pp**2
checks['pure-power source']=source-z**5*(13*z-12*b+16*a*z*z+4*(a*a-ss)*z**3)
# The analogous degree-seven two-jet constraints do not force repeated roots.
pp,vv,qq,uu,rr,tt,ww,ff=s.symbols('p7 v7 q7 u7 r7 s7 w7 f7')
xs7=(pp,vv,qq,uu,rr,tt,ww,ff)
Ps7=(ww,-15*pp,s.Rational(16,15)*vv,-15*qq,-12*uu,-7*rr,ff,0)
Qs7=(vv,-15*qq,uu,rr,tt,0,-12*pp,-7*ww)
def R7(e,table): return s.expand(sum(s.diff(e,x)*y for x,y in zip(xs7,table)))
def D7(e): return s.expand(vv*R7(e,Ps7)-ww*R7(e,Qs7))
T7=vv*vv-uu*ww
jet7={pp:0,ww:s.Rational(1,7),vv:-s.Rational(1,14),qq:0,uu:s.Rational(1,28),rr:-s.Rational(1,8),tt:s.Rational(179,112),ff:1}
checks['septic T at p zero']=T7.subs(jet7)
checks['septic DT at p zero']=D7(T7).subs(jet7)
checks['septic D2T at p zero']=D7(D7(T7)).subs(jet7)
H7=1+z+z**3+s.Rational(3,8)*z**5+s.Rational(7,32)*z**6+s.Rational(179,448)*z**7
checks['septic has only simple roots']=s.gcd(H7,s.diff(H7,z))-1

# A stronger septic boundary model has a globally positive gauge and its full source two-jet.
Hpos=z-4*z**3+6*z**5-s.Rational(32,7)*z**7
checks['positive septic simple roots']=s.gcd(Hpos,s.diff(Hpos,z))-1
checks['positive septic discriminant']=s.discriminant(Hpos,z)-s.Rational(11175723008,16807)
jetpos={pp:0,ww:s.Rational(1,7),vv:s.Rational(2,7),qq:0,uu:s.Rational(4,7),rr:0,tt:-s.Rational(128,7),ff:0}
checks['positive septic T']=T7.subs(jetpos)
checks['positive septic DT']=D7(T7).subs(jetpos)
checks['positive septic D2T']=D7(D7(T7)).subs(jetpos)
checks['positive septic Hermitian determinant']=s.det(s.Matrix([[s.Rational(9,2),2],[2,1]]))-s.Rational(1,2)
def trunc(e,degree):
 return s.Add(*(c*z**a*y**b for (a,b),c in s.Poly(s.expand(e),z,y).terms() if a+b<=degree))
Dpos=1+z*y
def lower7(f,weight): return s.expand(-Dpos*s.diff(f,z)+s.Rational(7+weight,2)*y*f)
h1=lower7(Hpos,7);h2=lower7(h1,5);h3=lower7(h2,3);h4=lower7(h3,1);h5=lower7(h4,-1)
p_pos=h2/84;v_pos=h3/84;u_pos=-h5/1260;w_pos=-h1/7
# Expand the actual average of two ellipsoid supports, not an arbitrary formal gauge.
AA=s.Rational(9,2)*z*y;BB=2*(z+y)
Epos=trunc(sum(s.binomial(s.Rational(1,2),j)*((AA+BB)**j+(AA-BB)**j)/2 for j in range(5))*(1-s.Rational(1,2)*z*y+s.Rational(3,8)*(z*y)**2),4)
Lpos=trunc((Epos-1)-(Epos-1)**2/2,4)
a_pos=trunc(-Dpos*s.diff(Lpos,z),3);b_pos=trunc(-Dpos*s.diff(Lpos,y),3)
s_pos=trunc(-Dpos*s.diff(a_pos,z)-y*a_pos+2*a_pos*a_pos,2)
checks['positive septic logarithmic gauge jet']=trunc(Lpos,2)-(-(z*z+y*y)/2+s.Rational(3,4)*z*y)
sourcepos=trunc((v_pos-2*a_pos*p_pos)**2-u_pos*(w_pos+4*b_pos*p_pos)-4*s_pos*p_pos*p_pos,4)
checks['positive septic full source two-jet']=trunc(sourcepos,2)
quartic=(35*y**4+52*y**3*z+51*y*y*z*z+276*y*z**3+484*z**4)/49
checks['positive septic nonzero quartic residual']=sourcepos-quartic
Cpos=s.Matrix([[s.Rational(9,7),3*s.I/7,0],[3*s.I/7,-s.Rational(1,7),0],[0,0,0]])
Apos=s.diag(s.Rational(1,2),s.Rational(9,2),1)
checks['positive septic negative fiber defect']=s.trace(Apos*s.re(Cpos).cofactor_matrix())+s.Rational(9,49)
for name,expr in checks.items():
 assert s.cancel(s.expand(expr))==0,(name,expr)
print(f'PASS: {len(checks)} exact quintic-rigidity identities')
