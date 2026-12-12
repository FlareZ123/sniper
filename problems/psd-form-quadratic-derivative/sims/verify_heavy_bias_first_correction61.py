#!/usr/bin/env python3
"""Exact moment-coefficient and apolar pairing replay (requires SymPy)."""
import sympy as S
Q = S.Rational
k, B = S.symbols("k B", real=True)
e = 4 / S.sqrt(15)
x = e**2
lam = Q(32,225)
W0, a0 = 8+lam, 8+x
rho = 8
beta, g, C = 2*e/15, Q(13,15), 30/e
t = 1/lam
D = 1+Q(3,2)*k
alpha = k/(2*e)
M0 = Q(320704,16875)
bs = Q(24585225233,29884552875)*S.sqrt(15)
ks = -Q(73041993,106256188)
def check(a,b):
    assert S.simplify(a-b)==0, (a,b)
# Compute two-point moments truncated to degree two in epsilon,
# then the ratio moments from the inverse expansion.
eps = S.symbols("eps")
def trunc(p):
    return S.series(S.expand(p),eps,0,3).removeO().expand()
P=e+t*eps**2
xi=trunc(D*eps/P)
a1=alpha*eps
m=[S.Integer(1),S.Integer(0)]
for j in range(2,8):
    m.append(trunc(P*m[j-2]+xi*m[j-1]))
ratio=[trunc(m[j]/e-a1*m[j+1]/e**2+a1**2*m[j+2]/e**3) for j in range(6)]
a2=e*t+alpha*D
a=a0+a2*eps**2
W=W0+B*t*eps**2
c=k*eps
tar=[15*e,Q(5,2)*c,a+6*t*eps**2*e,
     3*eps*e+Q(9,2)*t*eps**2*c,W*e+6*t*eps**2*a+4*eps*c,
     10*eps*a+Q(5,2)*W*c]
res=[trunc(tar[j]-8*ratio[j]) for j in range(6)]
coef=lambda j,n:S.expand(res[j]).coeff(eps,n)
for j,val in [(0,rho/e),(2,x),(4,beta*x)]: check(coef(j,0),val)
delta=coef(4,2)-2*beta*coef(2,2)+beta**2*coef(0,2)-(coef(3,1)-beta*coef(1,1))**2/x
r=coef(5,1)-2*beta*coef(3,1)+beta**2*coef(1,1)
check(delta,15*S.sqrt(15)*B/8-Q(3518,45)*k*k-Q(1307,15)*k+Q(973,4))
check(r,Q(352,135)*k+Q(5696,75))
check((M0*delta-r*r).subs(k,ks),M0*15*S.sqrt(15)/8*(B-bs))
# Direct ten-variable apolar computation, independent of the moment table.
X=S.symbols("X0:10")
xx,Y=X[0],X[9]; z=xx**2; u=Y**2
ys=[v**2 for v in X[1:9]]; ss=sum(ys); p2=sum(v*v for v in ys)
q=W0*z*z+p2+u*u+6*z*ss
AA=a0*z+ss+e*u
F=z*(2*p2-ss*ss-e*u*ss)+C*u*(z-g*ss-beta*u)**2-e*u*ss*(ss-e*u)
qk=4*xx**3*Y
def pair(f,h):
    fdict=dict(S.Poly(f,*X).terms())
    return S.simplify(sum(v*fdict.get(m,0)*S.prod(S.factorial(j) for j in m)/48 for m,v in S.Poly(h,*X).terms()))
for term in [z,u,*ys,xx*Y]:check(pair(F,q*term),0)
check(pair(F,6*z*u*AA),4336*S.sqrt(15)/15)
check(pair(F,z*z*AA),30)
check(pair(F,qk*xx*Y),30*S.sqrt(15))
ag,sg,ug,vg=S.symbols("ag sg ug vg")
L=z-beta*u-g*ss
G=xx*Y*(ag*L**2+L*(sg*u+(ug-sg)*ss/e)+(vg+g*ug)*ss*(ss-e*u)/e)
check(pair(G,q*xx*Y),Q(352,135)*ag-20*S.sqrt(15)*sg/9+3*S.sqrt(15)*ug+S.sqrt(15)*vg)
check(pair(G,qk*AA),Q(5696,75)*ag-6*S.sqrt(15)*sg/5+2*S.sqrt(15)*ug)
B2=S.Matrix([[C,e/2-C*g],[e/2-C*g,C*g*g]])
hc=ag**2/(4*C); hs=beta*sg**2/(4*C)
w=S.Matrix([ug,vg]); hp=e*(w.T*B2.inv()*w)[0]/4
theta=Q(494,225)
ah=hs-hc*beta**3; bh=(hp-hc*e**3*(1-theta)**2-ah)/e
H=hc*z*(z-theta*ss)**2+u*(ah*u**2+bh*ss*u)
check(pair(H,q*AA),M0*hc+rho/e*hs+8/e*hp)
ap=S.symbols("ap")
J=S.expand(S.simplify((pair(G,qk*AA)+pair(H,q*AA)).subs(ag,S.sqrt(15)*ap)/S.sqrt(15)))
check(J,Q(160352,253125)*ap**2+Q(5696,75)*ap+Q(8,3375)*sg**2-Q(6,5)*sg+Q(169,386)*ug**2+Q(191,193)*ug*vg+2*ug+Q(225,386)*vg**2)
vals={ap:-Q(12438019125,212512376),sg:-Q(29369346525,425024752),ug:-Q(3115739997,212512376),vg:Q(2770224661,212512376)}
check(J.subs(vals),-Q(937618484139,425024752))
check(Q(4336,15)+30*bs/S.sqrt(15)+lam*J.subs(vals),0)
check((Q(352,135)*ap-Q(20,9)*sg+3*ug+vg).subs(vals),-30)
print("PASS: matching exact moment and apolar first-order threshold identities")
