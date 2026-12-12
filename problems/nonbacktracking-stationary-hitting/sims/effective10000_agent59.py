"""Exact scalar certificate for the Agent59 degree >=10000 threshold.
No sampling. Uniform rational inequalities use shifted polynomial positivity;
all remaining decreasing-error endpoint inequalities use Fraction.
Analytic dependencies and monotonicity arguments are in the manuscript.
"""
from fractions import Fraction as F
from math import factorial
import sympy as S
D=10000
x,d=S.symbols('x d'); R=S.Rational
count=0

def pos(name,expr,strict=False):
    global count
    num,den=S.fraction(S.factor(S.together(expr)))
    num=S.Poly(num.subs(d,D+x),x); den=S.Poly(den.subs(d,D+x),x)
    if all(c<=0 for c in den.all_coeffs()): num=-num;den=-den
    assert all(c>=0 for c in num.all_coeffs()) and all(c>=0 for c in den.all_coeffs()) and den.eval(0)>0,(name,num,den)
    if strict: assert num.eval(0)>0,(name,num)
    count+=1

lam=(d-1)/(d-2)
def A(k):
    z=d+1-k
    return z*(z-1)/(d*k*(d+1)*(1+d*lam))+z/((z+1)*(1+(k-1)*lam))+k*(k-2)/(d*(z+1)*(d+2)*(1+(d+1)*lam))
c=(R(2,3)-1/d+A(d-2))/(d+2)
a=2/d;w0=2/(d+1);A0=R(3,2)-w0;alpha=(1-a)/2
sigma=A0/(1+a)-alpha-R(1,2)/(1+a)**2-a*a/(2*(1+a))
L=(c-R(2,3)+1/d)/(d/2-1)
def cut(K):
    s=K/2
    return d*(d-2)/(2*(d-1)*s*(d-s)-d)
cut4=cut(S.Integer(4));delta=cut(d-2)-w0;W=2/(d-2)-2/d
ak=W-delta;b0=(d-4)*delta/2;v=ak-b0;rho=(ak+3*v)/(d+4)
Alow=R(1,2)-2/(d-2)-cut4+cut(d-2)
beta=1/(d-1);zeta=R(1,2)-beta
for name,expr in [
 ('c lower',c-(R(2,3)/d-R(4,3)/d**2)),('c upper',R(2,3)/d-c),('cap score upper',1/d-A(d-2)),('M0_1 negative',(d+1)*c-A(2)-R(1,7)),('L lower',L+2/(d-2)),('L negative',-L),
 ('sigma lower',sigma-(R(1,2)-6/d)),('sigma upper',R(1,2)-sigma),('class endpoint 1',alpha+a-sigma),('class endpoint 2',2*(alpha+a)-sigma-R(1,2)/(1+a)**2),
 ('e4 upper',R(1,4)-cut4+w0),('e4 positive',cut4-w0),('low sum lower',Alow-(R(1,4)-1/d)),('low sum upper',R(1,4)+1/d-Alow),
 ('middle delta',delta),('middle a',ak),('middle rho',rho),('middle v>=rho',v-rho),('middle d*rho>=b0',d*rho-b0),('middle chain 1',d*rho-2*v+rho),('middle chain 2',(d+2)*rho-ak-v),('middle rho upper',5/d**3-rho),('middle delta upper',9/d**3-delta),
 ('low derivative bound',R(251,1000)/d-Alow/(d-4)),('low value excess',3/d-(Alow*d/(d-4)-R(1,4))),('full R upper',R(251,1000)-d*(Alow/(d+1)+rho+10/d**2)),
 ('early delta/W bound',(d-2)*(d-2001)/(2*d*(d-1))-R(1,3)),('early A sum',R(1,2)-R(1,1001)-cut4+cut(S.Integer(2002))-R(2494,10000)),('D lower factor',R(2494,10000)*d/(d+1)-R(2493,10000)),
 ('leaf exponent',(d-1)/(d+1)-R(9998,10000)),('full C4-zeta',4-d*(R(3,2)+w0*(1-d/2)-zeta)),('full budget',5-4/d-4-R(368,1000)-R(251,1000)-R(3805,10000)),
 ('small degree h linear lower',R(2,3)*(1-300/d)+R(1,40)-2/d-R(13,20)),('first branch k>=100',R(2,3)-R(1,100)-2/d-R(13,20)),('first branch k<100',R(2,3)-R(1,2)-2/d-(R(2,3)*100/d+R(1,40))),('repeat branch r<5',R(1,7)-(R(2,3)*10/d+R(1,40))),('repeat branch r>=5',R(5,7)-R(13,20)),('nonfull G large b',R(55,1000)-26/d-R(1,20)),('nonfull G small b',R(1,5)-20/d-R(1,20)),('uniform full defect margin',R(1,20)-R(3805,10000)/d-R(499,10000)),
 ('V bound',R(2505,10000)-(R(1,4)+R(19,4)/d)),('eta bound',R(1,4)-R(27,4)/d-R(2493,10000)),('sigp bound',R(1,2)-8/d-R(4992,10000)),('root req bound',R(6506,10000)-(R(65,100)+6/d)),('root compensation',R(5,2)-11/d-(R(43,20)+6/d))]:
    pos(name,expr)
# Canonical bead endpoint and worst length slope, from the exact polynomial.
n=d+1;k=1/(n*(n-2));sw2=(n-2)*(n-3)*w0*w0/2+2*(n-2)*(w0+k)**2;grad=2*(n-2)*k*k+4/n*((n-1)/n+2*k)
bead0=3*n*(1/d+c)-(3-A0)-R(3,2)*(sw2+grad)+w0+1/(n-2)
pos('bead endpoint',bead0-alpha,True)
kappa=2/(d-1)*((d-3)*(3*d+5)/(2*(d-1)*(d+1))+2/(d-1)/(4*(d-1)*(1+a)))
pos('bead kappa bound',4/d-kappa,True)
pos('bead g3',R(1,6)/(1+a)**2-kappa/(1+a),True)
print('PASS',count,'shifted rational polynomial inequalities')
# High-threshold Lipschitz: H_D<=15 via dyadic blocks; H_d/d decreases.
assert D<2**14
assert F(251,1000)+F(6,D)+F(80*15,D)<F(375,1000)
# Exponential upper via Taylor lower.
y=F(9998,10000)
assert sum(y**i/factorial(i) for i in range(9))>F(1000,368)
# All-order failure budgets.
req=F(6506,10000); G=F(3805,10000); g=F(499,10000); q=F(2493,10000); p=F(2487,10000)
assert 31*g>F(3,2) and 7*p>F(3,2)
assert (G+q)*F(199,100)>req+F(1,2)
assert (G+q)*F(199,100)+p>F(3,2)
X=(G+q)*(1-F(5,D))
assert X+13*g+p>F(3,2) and X+4*p>F(3,2)
assert X+11*g>req+F(1,2) and X+3*q>req+F(1,2)
# Full unit bulk. All error estimates below decrease for d>=D.
assert F(1,100)*D-28>=F(D,140)
assert F(199,200)*D*(F(1,200)*D-14)>=D-15
assert 2*F(199,100)*D/(D-15)<4
assert (1+F(140,D))*D/(D-15)<F(1016,1000)
assert F(199,100)*D*14/(D-14)<29
assert 39760+60+F(39760*225,D)<41000
assert F(D,140)-12>=59
# Direct resistance diagonal via explicit bulk flows.
a=285; f=D-14; tau=F(1,100); k=12
Pf=F(1,D-15)*(1+F(140,D))
E=F(140,D)*F(k*k,f*f*a); outside=F(k,f*f*a)
full=(1+tau)*Pf+(1+1/tau)*E+outside
highfactor=1+(1+tau)*F(140,D)+D*((1+1/tau)*E+outside)
assert full*D<F(103,100) and highfactor<F(1016,1000)
Rdel=F(2,285)+F(407,100*D); Rkeep=F(2,35)+F(407,100*D)
E0=F(163,D)+F(123000,D*D)
# Adaptive deletion: exact finite list of low-vertex credits, no graph enumeration.
credits={}
for single in (False,True):
    r=10 if single else 12; s=0 if single else 3
    vals=[]
    for z in range(1,r+1):
        delta=F(103,100)*F(50+(z-1)*300,D)+F(1016,1000)*F((r-z)*z+s,a)
        loss=(F(13,2)+F(2*r,a))*delta+3*s*Rdel
        vals.append(F(4498,10000)*z-loss)
    credits[single]=min(vals)
assert credits[False]>F(204,10000) and credits[True]>F(205,1000)
# Retained high vertex spectral credits and all nonboundary cases.
Cbig=F(3,D//2-14)+F(3,1)/F(35,2)**2
Csmall=F(3,36)+F(3,1)/F(35,2)**2
assert Cbig<F(105,10000) and Csmall<F(94,1000)
assert 3*(F(1,40)-F(2,D))-Cbig>F(639,10000)
assert 3*F(35,100)-Csmall>F(95,100)
B=F(1,2)-F(4,D)-E0
assert B-3*Rkeep/4>F(1,2)-F(4992,10000) # p>=2
assert B-Rkeep/4+F(639,10000)>F(1,2) # p=1, some retained exceptional vertex
assert B-Rdel/4+F(204,10000)>F(1,2) # p=1, deletion
assert B-F(1,2)*0+F(4998,10000)>req # p=0,q>=1
assert F(1,2)-E0+F(205,1000)>req # p=q=0, low entrance
assert F(125,1000)-F(6,D)-E0-F(94,1000)>0 # b<=.9d
assert -F(2,D)-E0-F(105,10000)+F(639,10000)>0 # other retained defect
assert -F(2,D)-E0-F(105,10000)+F(205,1000)>0 # some deletion
# The two near-clique boundary families.
assert F(1,4)-F(25,2*D)-F(207,2*D**2)>0
assert 1-F(66,D)-F(61506,D**2)>0
assert F(2,3)-F(4,3*D)-F(53,D)>0
assert F(1,3)-F(4,D)-F(30621,D**2)>0
print('PASS quotient, 22 adaptive deletion credits, direct flow diagonals, spectral and boundary margins')
print('minimum deletion credits:',credits)
