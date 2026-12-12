"""Exact scalar certificate for explicit even-degree threshold proof.
Every rational inequality is checked after d=10^6+x by nonnegative
coefficients of numerator and denominator polynomials. No floating point.
"""
import sympy as S
from fractions import Fraction as F
x,d=S.symbols('x d');N=10**6
count=0

def pos(name,expr,strict=False):
 global count
 num,den=S.fraction(S.factor(S.together(expr)))
 num=S.Poly(num.subs(d,N+x),x);den=S.Poly(den.subs(d,N+x),x)
 if all(c<=0 for c in den.all_coeffs()):num=-num;den=-den
 assert all(c>=0 for c in num.all_coeffs()) and all(c>=0 for c in den.all_coeffs()) and den.eval(0)>0,(name,num,den)
 if strict:assert num.eval(0)>0,(name,num)
 count+=1
 print(name,'degrees',num.degree(),den.degree(),'PASS')

R=S.Rational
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
cut4=cut(S.Integer(4));delta=cut(d-2)-w0;W=2/(d-2)-2/d;aa=W-delta;b0=(d-4)*delta/2;v=aa-b0;rho=(aa+3*v)/(d+4)
Alow=R(1,2)-2/(d-2)-cut4+cut(d-2)
for name,expr in [
 ('c lower',c-(R(2,3)/d-R(4,3)/d**2)),('c upper',R(2,3)/d-c),('cap score upper',1/d-A(d-2)),('M0_1 negative', (d+1)*c-A(2)-R(1,7)),('L lower',L+2/(d-2)),('L negative',-L),('sigma lower',sigma-(R(1,2)-6/d)),
 ('cut4 upper',R(1,4)+1/d-cut4),('e4 upper',R(1,4)-cut4+w0),('e4 positive',cut4-w0),('low sum lower',Alow-(R(1,4)-1/d)),('low sum upper',R(1,4)+1/d-Alow),
 ('middle delta',delta),('middle a',aa),('middle rho',rho),('middle v>=rho',v-rho),('middle d*rho>=b0',d*rho-b0),('middle chain 1',d*rho-2*v+rho),('middle chain 2',(d+1)*rho-aa-v+rho),('middle rho upper',5/d**3-rho),('middle delta upper',9/d**3-delta),
 ('low derivative bound',R(251,1000)/d-Alow/(d-4)),('low value excess',3/d-(Alow*d/(d-4)-R(1,4))),('full R upper',R(2501,10000)-d*(Alow/(d+1)+rho+10/d**2)),
 ('early delta/W bound',(d-2)*(d-2001)/(2*d*(d-1))-R(1,3)),('early cut floor',cut(S.Integer(2002))-R(1,2002)),('early A sum',R(1,2)-R(1,1001)-cut4+cut(S.Integer(2002))-R(2494,10000)),('D lower factor',R(2494,10000)*d/(d+1)-R(249,1000)),
 ('leaf exponent',(d-1)/(d+1)-R(99999,100000)),('full budget',R(5)-7/d-(4+2/d)-R(368,1000)-R(2501,10000)-R(381,1000)),
 ('low b h linear lower',R(2,3)*(1-100/d)+R(1,40)-2/d-R(13,20)),('first branch k>=100',R(2,3)-R(1,100)-2/d-R(13,20)),('first branch k<100',R(2,3)-R(1,2)-2/d-(R(2,3)*100/d+R(1,40))),('repeat branch r<5',R(1,7)-(R(2,3)*10/d+R(1,40))),('repeat branch r>=5',R(5,7)-R(13,20)),('nonfull G large b',R(55,1000)-26/d-R(1,20)),('nonfull G small b',R(1,5)-20/d-R(1,20)),('uniform full defect margin',R(1,20)-R(381,1000)/d-R(49,1000)),('V bound',R(2501,10000)-(R(1,4)+26/d)),('eta bound',R(1,4)-28/d-R(2499,10000)),('sigp bound',R(1,2)-6/d-R(1,20)-R(4499,10000)),('root req bound',R(651,1000)-(R(65,100)+6/d)),
 ('bead charge bound',R(1,20)-2/d),('root compensation',R(12,5)-7/d-(R(43,20)+6/d))]:pos(name,expr,True)
# Canonical bead endpoint from A59's formula.
n=d+1;k=1/(n*(n-2));sw2=(n-2)*(n-3)*w0*w0/2+2*(n-2)*(w0+k)**2;grad=2*(n-2)*k*k+4/n*((n-1)/n+2*k)
bead0=3*n*(1/d+c)-(3-A0)-R(3,2)*(sw2+grad)+w0+1/(n-2)
pos('bead endpoint',bead0-alpha,True)
kappa=2/(d-1)*((d-3)*(3*d+5)/(2*(d-1)*(d+1))+2/(d-1)/(4*(d-1)*(1+a)))
pos('bead kappa bound',4/d-kappa,True)
pos('bead g3',R(1,6)/(1+a)**2-kappa/(1+a),True)
# Exact exp upper via finite Taylor lower for exp(0.99999).
y=F(99999,100000);from math import factorial
assert sum(y**i/factorial(i) for i in range(9))>F(1000,368)
# Finite constant margins for bounded-defect reduction.
assert F(381,1000)*F(199,100)+F(249,1000)*F(199,100)+F(1998,10000)>F(14499,10000)
assert F(381,1000)*F(199,100)+F(249,1000)*F(199,100)>F(1151,1000)
assert 31*F(49,1000)>F(14499,10000) and 6*F(2499,10000)>F(14499,10000) and 8*F(1998,10000)>F(14499,10000)
print('PASS',count,'shifted rational polynomial inequalities and finite margins')
# Refined dense-bulk constants (D0=10^6, low cutoff b=4000).
D=N;B=4000;amin=B-16;r=12;s=4
assert 2*(D-15)-F(199,100)*D>=F(D,101) # complement gap
assert F(199,200)*D*(D-15-F(199,200)*D)>=D-16 # full cut minimum
assert (1+F(101,D))*D/(D-16)<=F(1001,1000) # diagonal estimate
assert F(401,100)+F(r*D,(D-15)*amin)<5 # H diagonal for full vertices
assert F(D,101)-r>=F(amin,2)
assert F(199,100)*D*15/(D-15)<=31
assert 20806+64+F(20806*256,D)<=21000
assert F(381+249,1000)*(1-F(11,D))+13*F(49,1000)+F(1998,10000)>F(14499,10000)
assert F(381+249,1000)*(1-F(11,D))+5*F(1998,10000)>F(14499,10000)
assert F(381+249,1000)*(1-F(11,D))+11*F(49,1000)>F(1151,1000)
assert F(381+249,1000)*(1-F(11,D))+3*F(2499,10000)>F(1151,1000)
Rmax=F(2,amin)+F(5,D)
assert F(5*B,D)+60*(F(1,amin)+F(5,D))<F(36,1000)
assert 2*F(199,100)*D/(D-16)<4
assert (F(13,2)+F(24,amin))*F(36,1000)+12*Rmax<F(242,1000)
U=F(2,D)+F(21000,D**2)+F(12,(amin//2)**2)
assert F(163,D)+F(36,amin+1)+3*U+Rmax<F(1,100)
assert F(2,3)*(1-F(B,D))+F(1,40)-F(2,D)>F(13,20)
assert F(13,20)*3-F(3,2)-F(2,D)>F(449,1000)
assert F(1,2)-F(2,D)>F(499,1000)
assert F(1,40)-F(2,D)>F(249,10000)
assert F(1,2)-F(6,D)-F(1,100)+F(207,1000)>F(651,1000)
assert F(1,2)-F(6,D)-F(1,100)+3*F(249,10000)>F(1,2)
assert -F(8,D)-F(1,100)+3*F(249,10000)>0
assert F(115,1000)-F(12,D)>0
# Two boundary reserves; inequalities used as monotone endpoint bounds.
assert F(1,4)-F(25,2*D)-F(207,2*D**2)>0
assert 1-F(60059,D)-F(6,D**2)>0
assert F(2,3)-F(4,3*D)-F(53,D)>0
assert F(1,3)-F(20002,D)-F(20,D**2)>0
print('PASS refined defect, dense-bulk, and near-clique endpoint margins')
