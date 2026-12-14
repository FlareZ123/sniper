"""Exact algebra companion for the pure-septic C5 Hopf rigidity proof."""
import sympy as s
p,v,q,u,r,t,w,f=s.symbols('p v q u r t w f')
xs=(p,v,q,u,r,t,w,f)
Ps=(w,-15*p,s.Rational(16,15)*v,-15*q,-12*u,-7*r,f,0)
Qs=(v,-15*q,u,r,t,0,-12*p,-7*w)
def R(e,tab):return s.expand(sum(s.diff(e,x)*y for x,y in zip(xs,tab)))
def D(e):return s.expand(v*R(e,Ps)-w*R(e,Qs))
e=v*v-u*w;es=[e]
for j in range(5):es.append(D(es[-1]))
Y,Z,z,delta=s.symbols('Y Z z delta')
sub={p:0,w:1,v:1,u:1,q:Y,f:Z,r:Z-45*Y,t:3*Z*Z-16-90*Y*Z+675*Y*Y}
F=Z**3-5*Z-30*Y*Z*Z+105*Y+225*Y*Y*Z
J=3*Z**4-11*Z*Z-75*Y*Z**3-28+150*Y*Z+225*Y*Y*Z*Z+4725*Y*Y+3375*Y**3*Z
assert s.expand(es[3].subs(sub)+15*F)==0
assert s.expand(es[4].subs(sub)+15*J)==0
gb=s.groebner([F,J],Y,Z,domain=s.QQ)
B1=5145*Y+198*Z**5-2176*Z**3+5782*Z
B2=(9*Z*Z-49)*(2*Z**4-20*Z*Z+49)
assert gb.reduce(B1)[1]==0 and gb.reduce(B2)[1]==0
assert s.groebner([B1,B2],Y,Z,domain=s.QQ)==gb
assert s.factor(gb.reduce(es[5].subs(sub))[1]-s.Rational(810,49)*Z*(2*Z**4-20*Z*Z+49))==0
K=Z+7*z-14*z**3-s.Rational(105,2)*Y*z**4+s.Rational(21,2)*z**5-s.Rational(7,4)*(Z-45*Y)*z**6+(3*Z*Z-16-90*Y*Z+675*Y*Y)*z**7/4
fact=-(1+s.Rational(3,2)*delta)*(z-Z*(1+2*delta)/7)**3*(z-Z*(2-3*delta)/7)**4
rem=s.expand(K.subs(Y,Z*(1+2*delta)/105)-fact)
gb2=s.groebner([delta*delta-2,Z*Z-5-delta/2],delta,Z,domain=s.QQ)
for i in range(8):assert gb2.reduce(rem.coeff(z,i))[1]==0
assert s.Rational(65,147)/s.Rational(40,441)==s.Rational(39,8)


# Explicit certificates used by the manuscript, independently of ideal construction.
A1=27225*Y*Y*Z*Z+2640*Y*Z**3+38325*Y*Z-561*Z**4+2627*Z*Z+196
B1p=1815*Y*Z-187*Z*Z+861
assert s.expand(4*B1-A1*F+Z*B1p*J)==0
A3=7425*Y*Y*Z*Z-44100*Y*Y+720*Y*Z**3+13125*Y*Z-153*Z**4-807*Z*Z+13916
B3=495*Y*Z*Z-2940*Y-51*Z**3-371*Z
assert s.expand(es[5].subs(sub)-s.Rational(810,49)*Z*(2*Z**4-20*Z*Z+49)+s.Rational(15,98)*A3*F-s.Rational(15,98)*B3*J)==0
# Exact scaling of all six zero-jet constraints.
eta=s.symbols('eta',nonzero=True)
scaled={p:0,w:1,v:eta**2,u:eta**4,q:eta**3*Y,f:Z/eta,r:eta**5*(Z-45*Y),t:eta**6*(3*Z*Z-16-90*Y*Z+675*Y*Y)}
for j in range(6):assert s.expand(es[j].subs(scaled)-eta**(4+j)*es[j].subs(sub))==0
# Direct generic holomorphic septic ladder.
z0,y0=s.symbols('z0 y0');D0=1+z0*y0;cs=s.symbols('c0:8')
H=sum(cs[j]*z0**j for j in range(8))
def lower(h,k):return s.expand(-D0*s.diff(h,z0)+s.Rational(7+k,2)*y0*h)
def raise_(h,k):return s.expand(-D0*s.diff(h,y0)+s.Rational(7-k,2)*z0*h)
qs=[H]
for k in (7,5,3,1,-1,-3,-5):qs.append(lower(qs[-1],k))
pg=qs[2]/84;vg=qs[3]/84;qg=-qs[4]/1260;ug=-qs[5]/1260;rg=-qs[6]/1260;tg=-qs[7]/1260;wg=-qs[1]/7
assert s.expand(raise_(pg,3)-wg)==0
assert s.expand(raise_(wg,5)-H)==0
assert s.expand(raise_(qg,-1)-s.Rational(16,15)*vg)==0
assert s.expand(raise_(ug,-3)+15*qg)==0
assert s.expand(raise_(rg,-5)+12*ug)==0
assert s.expand(raise_(tg,-7)+7*rg)==0
assert s.expand(lower(tg,-7))==0
# Generic root-five gauge jet, including arbitrary higher coefficients.
AA,BB,CC=s.symbols('AA BB CC',nonzero=True)
root_sub={cs[j]:0 for j in range(5)}
root_sub.update({cs[5]:AA,cs[6]:BB,cs[7]:CC})
pr=pg.subs(root_sub);vr=vg.subs(root_sub);ur=ug.subs(root_sub);wr=wg.subs(root_sub)
bjet=s.cancel((vr*vr-ur*wr)/(4*pr*ur))
assert s.simplify(bjet.subs({z0:0,y0:0}))==0
assert s.simplify(s.diff(bjet,z0).subs({z0:0,y0:0})-s.Rational(39,8))==0
assert s.simplify(s.diff(bjet,y0).subs({z0:0,y0:0}))==0
print('PASS: exact septic ladder, scaling, two elimination certificates, rational ideal equality, 3+4 factorization and root-five ratio')
