"""Exact scalar certificate for d>=1000, Agent59.
Uniform rational inequalities: nonnegative shifted polynomial coefficients.
Remaining endpoint inequalities: exact Fraction; all errors decrease in d.
See even-cap-effective1000-agent59.md for the analytic reductions.
"""
from fractions import Fraction as F
from math import factorial
import sympy as S
D=1000
x,d,s,y=S.symbols('x d s y');R=S.Rational
count=0

def pos(name,expr,strict=False):
    global count
    num,den=S.fraction(S.factor(S.together(expr)))
    num=S.Poly(num.subs(d,D+x),x);den=S.Poly(den.subs(d,D+x),x)
    if all(c<=0 for c in den.all_coeffs()):num=-num;den=-den
    assert all(c>=0 for c in num.all_coeffs()) and all(c>=0 for c in den.all_coeffs()) and den.eval(0)>0,(name,num,den)
    if strict:assert num.eval(0)>0,(name,num)
    count+=1

lam=(d-1)/(d-2)
def A(k):
    z=d+1-k
    return z*(z-1)/(d*k*(d+1)*(1+d*lam))+z/((z+1)*(1+(k-1)*lam))+k*(k-2)/(d*(z+1)*(d+2)*(1+(d+1)*lam))
c=(R(2,3)-1/d+A(d-2))/(d+2)
a=2/d;w0=2/(d+1);A0=R(3,2)-w0;alpha=(1-a)/2
sigma=A0/(1+a)-alpha-R(1,2)/(1+a)**2-a*a/(2*(1+a));L=(c-R(2,3)+1/d)/(d/2-1)
def cut(K):
    t=K/2
    return d*(d-2)/(2*(d-1)*t*(d-t)-d)
cut4=cut(S.Integer(4));delta=cut(d-2)-w0;W=2/(d-2)-2/d
ak=W-delta;b0=(d-4)*delta/2;v=ak-b0;rho=(ak+3*v)/(d+4)
Alow=R(1,2)-2/(d-2)-cut4+cut(d-2);zeta=R(1,2)-1/(d-1)
Cfull=d*(R(3,2)+w0*(1-d/2)-zeta)
for name,expr in [
 ('c lower',c-(R(2,3)/d-R(4,3)/d**2)),('c upper',R(2,3)/d-c),('cap score upper',1/d-A(d-2)),('M0_1 negative',(d+1)*c-A(2)-R(1,7)),('L lower',L+4/(3*d)),('L negative',-L),
 ('sigma lower',sigma-(R(1,2)-2/d)),('sigma upper',R(1,2)-sigma),('class endpoint 1',alpha+a-sigma),('class endpoint 2',2*(alpha+a)-sigma-R(1,2)/(1+a)**2),
 ('e4 upper',R(1,4)-R(168,100)/d-cut4+w0),('e4 positive',cut4-w0),('low sum lower',Alow),('low sum upper',R(1,4)-Alow),
 ('middle delta',delta),('middle a',ak),('middle rho',rho),('middle v>=rho',v-rho),('middle d*rho>=b0',d*rho-b0),('middle chain 1',d*rho-2*v+rho),('middle chain 2',(d+2)*rho-ak-v),('middle rho upper',5/d**3-rho),('middle delta upper',9/d**3-delta),
 ('low derivative bound',R(252,1000)/d-Alow/(d-4)),('S>=3 weighted W',R(34,100)/d-(4/(3*d-6)-1/(d-1))),('S=4 weighted W',R(3,1000)/d-(1/(d-3)-1/(d-1))),
 ('full R upper',R(257,1000)-d*(Alow/(d+1)+rho+R(67,10)/d**2)),
 ('leaf exponent',(d-1)/(d+1)-R(998,1000)),('full C4-zeta upper',4-R(199,100)/d-Cfull),('full C4-zeta lower',Cfull-(4-2/d)),
 ('first branch k>=100',R(2,3)-R(1,100)-2/d-R(13,20)),('first branch k<100',R(2,3)-R(1,2)-2/d-(R(2,3)*100/d+R(1,40))),('repeat branch r<5',R(1,7)-(R(2,3)*10/d+R(1,40))),('repeat branch r>=5',R(5,7)-R(13,20)),
 ('small degree h lower',R(2,3)*(1-40/d)+R(1,40)-R(13,20)),('root compensation',R(5,2)-7/d-(R(43,20)+6/d))]:pos(name,expr)
# Canonical bead endpoint and worst length slope.
n=d+1;k=1/(n*(n-2));sw2=(n-2)*(n-3)*w0*w0/2+2*(n-2)*(w0+k)**2;grad=2*(n-2)*k*k+4/n*((n-1)/n+2*k)
bead0=3*n*(1/d+c)-(3-A0)-R(3,2)*(sw2+grad)+w0+1/(n-2)
pos('bead endpoint',bead0-alpha,True)
kappa=2/(d-1)*((d-3)*(3*d+5)/(2*(d-1)*(d+1))+2/(d-1)/(4*(d-1)*(1+a)))
pos('bead kappa bound',4/d-kappa,True)
pos('bead g3',R(1,6)/(1+a)**2-kappa/(1+a),True)
# Low-cut saturation: delta_K/W_K >= 1/3 for s<=d/3.
P=3*d*(d-2)*(d-2*s-1)-2*(d-1)*(d-s)*(d-s-1)
assert all(c>=0 for c in S.Poly(P.subs(d,3*s+y).subs(s,x+9),x,y).coeffs())
for j in range(2,9):pos('low cut saturation '+str(j),P.subs(s,j),True)
print('PASS',count,'shifted univariate polynomial inequalities + one bivariate saturation inequality')
# High Lipschitz bound, exact harmonic majorant.
assert sum(F(1,i) for i in range(1,D+1))<8
assert F(32,1)/F(149,100)**2<15
assert F(40,1)/F(199,100)**2<11
assert F(22,D-12)<1
assert F(252,1000)+F(6,D)+(F(119,4)*8+F(41,2))/D<F(52,100)
assert F(1,D-4)+F(10,D*D)+F(10,D)<F(14,D)
y=F(998,1000);assert sum(y**i/factorial(i) for i in range(9))>F(10000,3687)
# Full and nonfull vertex charges before the saturation loss L(t).
Ad=F(6313,10000)-F(201,100*D);A0upper=1+F(2,D)
assert Ad>F(257,1000) and Ad>F(6292,10000)
assert F(75,1000)-F(8,D)-A0upper/D>F(65,1000)
assert F(2,10)-F(18,D)-A0upper/D>F(18,100)
assert F(315,1000)-F(4,D)-F(2,40)-A0upper/D>F(65,1000)
# Dimension-free order caps; margins increase in d.
L2=F(435,100*D)+F(10,D*D);V=F(1,4)+F(336,100*D);Vfull=F(1,4)-F(632,1000*D)
assert F(199,100)*Ad-L2-(1-F(2,D)+Vfull)>0
assert F(19,10)*Ad-L2+F(65,1000)-(1-F(2,D)+V)>0
assert F(19,10)*Ad-L2>F(1156,1000)
assert F(168,100)-2*F(52,100)-F(8,D)>=F(632,1000)
# Refined failing profiles.
A=F(6292,10000);g=F(65,1000);lo=F(18,100);eta=F(24464,100000);pp=F(24264,100000)
single=F(11564,10000);split=F(15044,10000)
assert L2<F(44,10000)
assert 24*g>split and 7*pp>split and eta>=pp
X=A*(1-F(5,D))
assert X+9*g>single and X+3*eta>single
assert X+10*g+pp>split and X+4*pp>split
X=A*(1-F(2,D))
assert X+3*lo>single and X+4*lo+pp>split and X+5*lo>split
# Bulk graph, Schur deletion and per-eigenvalue trace bound.
assert F(1,10)*D-13>=F(D,12)
assert F(95,100)*D*(F(5,100)*D-11)>=D-12
assert (1+F(12,D))*D/(D-12)<F(1025,1000)
assert F(D,12)-9>=F(D,14)
a=28;f=D-11;k=9;tau=F(1,100)
Pf=F(1,D-12)*(1+F(12,D));E=F(12,D)*F(k*k,f*f*a);O=F(k,f*f*a)
assert D*((1+tau)*Pf+(1+1/tau)*E+O)<F(104,100)
assert 1+(1+tau)*F(12,D)+D*((1+1/tau)*E+O)<F(1017,1000)
assert F(5,2)+F(38,10)*D/(D-12)+F(18,a)<7
assert F(19,10)*(42+224+F(224*441,D))<700
assert F(120*D*D,(D+1)*(D-3))<121
E0=F(28,D)+F(2500,D*D);low=F(45,100)-F(728,100)*F(38,D)
assert low>F(173,1000)
# For a deleted-set correction, charge each retained exception separately.
def cost(a,zs):return F(3,a+1)+F(12,a*a)+F(7119,1000)*zs/a
for bmin,hmin in [(40,F(1875,1000)),(D//10,F(1075,1000)),(D//2,F(275,1000)),(9*D//10,F(75,1000))]:
    assert hmin-cost(bmin-12,4)>F(39,1000)
# If no deletion, only spectral charge and virtual adjustment.
for bmin,hmin in [(40,F(1075,1000)),(D//2,F(275,1000)),(9*D//10,F(75,1000))]:
    a=bmin-12
    assert hmin-F(3,a+1)-F(12,a*a)-F(3,4*a)>F(7,100)
# All nonboundary cases. The bulk correction is <=13.325*s/d with deletion,
# <=1.025*p/d without deletion. We use 13.325*s/d when convenient.
B=F(1,2)-F(4,D)-E0
assert B-F(13325,1000)*3/D>F(4,1000) # p>=2
assert B-F(13325,1000)*3/D+F(498,1000)>F(656,1000) # any q>=1
assert B-F(13325,1000)/D+low>F(1,2) # p=1,q=0 with deletion
assert B-F(1025,1000)/D+F(7,100)>F(1,2) # retained defect, no deletion
# p=q=0 root. Low root cancels its own h_b in req_b.
assert F(425,1000)-F(828,100)*F(38,D)-F(3,D)-E0>0
assert F(925,1000)-cost(28,2)-E0>0
assert F(125,1000)-cost(D//2-12,4)-E0>0
assert -F(2,D)-cost(9*D//10-12,4)-E0+low>0
ar=9*D//10-12;assert -F(2,D)-F(3,ar+1)-F(12,ar*ar)-E0+F(7,100)>0
# Same exact near-clique estimates as the 10000 proof.
assert F(1,4)-F(25,2*D)-F(207,2*D**2)>0
assert 1-F(66,D)-F(61506,D**2)>0
assert F(2,3)-F(4,3*D)-F(53,D)>0
assert F(1,3)-F(4,D)-F(30621,D**2)>0
print('PASS harmonic Lipschitz, saturation loss, order/defect caps, per-eigenvalue trace, direct flow and all core margins')
