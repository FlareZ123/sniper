"""Exact symbolic regression for the fixed-shape fair triangle unfolding."""
import sympy as S

L, M, a, H2 = S.symbols('L M a H2', positive=True)
x, z, y, o, delta = S.symbols('x z y o delta')
X, Z, Y, W, d = S.symbols('X Z Y W d')
half = S.Rational(1,2)
quarter = S.Rational(1,4)
P = S.Matrix([a*x,x]); Q = S.Matrix([1+(a-1)*y,y]); O = S.Matrix([o,z])
T = delta*O+(1-delta)*Q
r = (quarter-o*x+z*P[0])/z
s = (quarter-T[0]*z+T[1]*o+z*r)/T[1]
R, U = S.Matrix([r,0]), S.Matrix([s,0])
A, B, C = S.Matrix([a,1]), S.Matrix([0,0]), S.Matrix([1,0])
variables = [x,z,y,o,delta]
base = {x:half,z:half,y:half,o:half,delta:0}
vec = S.Matrix([X,Z,Y,W,d])

def check(expr):
    assert S.factor(expr) == 0, S.factor(expr)

def area(*vs):
    return sum(v[0]*w[1]-v[1]*w[0] for v,w in zip(vs,vs[1:]+vs[:1]))/2

def grad(f):
    return S.Matrix([f]).jacobian(variables).subs(base)

def first(f):
    return S.factor((grad(f)*vec)[0])

def length_first(V,W,length0):
    D=W-V
    return S.factor((S.Matrix([[D[0].subs(base),H2*D[1].subs(base)]])*D.jacobian(variables).subs(base)*vec)[0]/length0)

Aap=area(A,P,O,Q)
check(area(B,R,O,P)-S.Rational(1,8)); check(area(R,U,T,O)-S.Rational(1,8))
check(Aap+area(B,R,O,P)+area(R,U,T,O)+area(U,C,Q,T)-half)
K=(Q[0]-P[0])*(x-z)+(o-P[0])*(y-x)
check(2*Aap-(1-x)*(1-y)-K)
check(4*first(Aap)-((a-1)*X-Z-a*Y))
check(first(r)-((a-1)*X-W)); check(first(s)-((a-1)*X-Z+(1-a)*Y+a*d/2))
check(first(T[0])-((a-1)*Y-a*d/2)); check(first(T[1])-Y)
ro=length_first(R,O,M/2); st=length_first(U,T,L/2)
check(ro-((1-a)*(W-first(r))+H2*Z)/M)
check(st-(a*(first(T[0])-first(s))+H2*Y)/L)
pA=first((1-x)*L+(1-y)*M+Q[0]-P[0])
pB=first(r+o-P[0]+x*L)+ro
pL=first(s-r+(1-delta)*(Q[0]-o))+ro+st
pR=first(1-s+y*M+delta*(Q[0]-o))+st
at={Z:(a-1)*X-a*Y,H2:L**2-a**2}
check((pL-pB).subs(at)-((2-a-L)*X+(L+a-2*a/L)*Y-a*a*d/L))
check((pR-pA).subs(at)-((L+a)*X+(2*M+L-a-2*a/L)*Y-a*a*d/L))
check(S.diff(pB-pA,W)-2*(1-a)/M)
check(first(K).subs(at)-(X+Y)/2)
D=(2-a-L)*(M-a)-(L+a-2*a/L)*(L+a-1)
Cs=L*M+L-M*M-1
check((2*L*D+(L+M-1)*(L+M+1)*Cs).subs(a,(L**2-M**2+1)/2))
check(((M-a)-(L+a-1)-(M-L)*(L+M+1)).subs(a,(L**2-M**2+1)/2))

l,k,w,eps=S.symbols('l k w eps',positive=True)
k0=1/(4*(1-l)*(2*l+1)); w0=-(2*l-1)**2*k0/4
iso={a:half,L:l,M:l,H2:l*l-quarter,X:k0,Y:-k0,Z:0,W:w0,d:1}
for eq in [first(Aap),pB-pA,pL-pA,pR-pA]: check(eq.subs(iso))
path={a:half,x:half+k*eps,y:half-k*eps,z:half,o:half+w*eps,delta:eps}
coeff=lambda f,i:S.factor(S.diff(f,eps,i).subs(eps,0)/S.factorial(i))
path_sr=(s-r).subs(path,simultaneous=True)
check(coeff(path_sr,0)-quarter); check(coeff(path_sr,1)-(-k/2+w+quarter))
check(coeff(path_sr,2)-(-2*k*k-2*k*w+k-w))
check(coeff(Aap.subs(path,simultaneous=True),2)+k*w)
# The squared length identity determines the displayed OQ Taylor coefficients.
path_oq2=((Q[0]-o)**2+(l*l-quarter)*(y-z)**2).subs(path,simultaneous=True)
oq_series=quarter+(k/2-w)*eps+2*(l*l-quarter)*k*k*eps**2
for i in range(3):check(coeff(path_oq2-oq_series**2,i))
alt=1-2*path_sr-2*(1-eps)*oq_series
check(coeff(alt,2)-((5-4*l*l)*k*k+4*k*w-k))
check(coeff(alt,2).subs({k:k0,w:w0}))
# At second order the linear area and alternating equations determine the sum S2.
S2,Z2=S.symbols('S2 Z2')
sol=S.solve([-(S2+2*Z2)/8-k0*w0,2*l*S2+2*Z2],[S2,Z2])
check(sol[S2]/2+k0*k0-2*(1-l)*k0*k0)
print('PASS: exact areas, linearized system, determinant, and isosceles quadratic sign.')
