#!/usr/bin/env python3
"""Exact rational identities for the mixed degree <=7 first-Hopf theorem.
SymPy only; no numerical evidence. Geometric/analytic and order arguments are
in hopf-mixed-septic-critical-divisors-agent5.md, not encoded as assertions.
"""
import sympy as S
z,y,t=S.symbols('z y t'); R=1+z*y

def zero(x):
    assert S.cancel(S.factor(x))==0, S.factor(x)

def at0(f): return f.subs({z:0,y:0})

# Affine source equation, after e=E sqrt(R), G=g/sqrt(R).
g=S.Function('g')(z,y); e=S.Function('e')(z,y); E=e/S.sqrt(R)
p=-S.sqrt(R)*S.diff(g,y)
v=S.sqrt(R)*(R*S.diff(g,z,y)-y*S.diff(g,y))
u=R**S.Rational(3,2)*S.diff(g,z,2)
w=S.sqrt(R)*(R*S.diff(g,y,2)+2*z*S.diff(g,y))
source=4*p*p*(R**2*S.diff(E,z,2)+2*R*y*S.diff(E,z))-4*p*R*(S.diff(E,z)*v+S.diff(E,y)*u)-E*(v*v-u*w)
affine=4*S.diff(g,y)**2*S.diff(e,z,2)+4*S.diff(g,y)*(S.diff(g,z,y)*S.diff(e,z)+S.diff(g,z,2)*S.diff(e,y))+(S.diff(g,y,2)*S.diff(g,z,2)-S.diff(g,z,y)**2)*e
zero(source/R**S.Rational(5,2)-affine)

# Critical value difference for a Laurent cubic derivative.
a,b,x=S.symbols('a b x'); F=-1/x+(a+b)/(2*x*x)-a*b/(3*x**3)
zero(S.diff(F,x)-(x-a)*(x-b)/x**4)
zero(F.subs(x,a)-F.subs(x,b)+(a-b)**3/(6*a*a*b*b))

# Shared irreducible (2,2) component, triple vertical root.
d,c,f,k=S.symbols('d c f k'); L=1+d*z*y+c*z*z*y+k*z*y*y+f*z*z*y*y
N=-(d+2*f+2)*z*z/6-c*z**3/6-(d/2+f)*z**3*y-c*z**4*y/2-f*z**4*y*y+k*z**4*y**3/3
g=N/R**3
zero(R**4*S.diff(g,y)-z**3*L)
star=g.xreplace({z:y,y:z,c:k,k:c})
q=S.symbols('q',nonzero=True)
zero(S.limit(S.diff(g,z,2).subs({z:t*t,y:q/t}),t,0)+(d+2*f+2)/3)
zero(S.limit(t*S.diff(star,y,2).subs({z:t*t,y:q/t}),t,0)+k*q)

# Repeated nonshared linear factor: cubic numerator, triple vertical root.
a0,a1,h0=S.symbols('a0 a1 h0',nonzero=True); L=a0+a1*z+a0*z*y
g=h0*z*L**3/R**3; h=S.cancel(S.diff(g,y)/z**3); u=S.diff(g,z,2)
zero(at0(h)/at0(u)+S.Rational(1,2))
zero(at0(S.diff(h,z,y)/h-S.diff(h,z)*S.diff(h,y)/h**2)+2)
zero(-at0(S.diff(h,z,y)/h-S.diff(h,z)*S.diff(h,y)/h**2)/4+9*at0(h)/at0(u)/4+S.Rational(5,8))

# Degree-two first split factor, other bidegree (1,1).
A,B,C=S.symbols('A B C'); L=1+A*z+B*z*z+(S.Rational(3,2)*z+C*z*z)*y
M=2*C-3*A-3*B*z-(S.Rational(3,2)+C*z)*y; g=L**2/R**3
zero(R**4*S.diff(g,y)-z*z*L*M)
h=(2*C-3*A-3*B*z)/(S.Rational(3,2)+C*z)
D=2*A*z+2*B*z*z-2*C*z-1
f2=-(2*C*z+3)**3/(27*D)
gyy=z*z*(2*C*z+3)**5/(162*D**3)
zero(g.subs(y,h)-f2); zero(S.diff(g,y,2).subs(y,h)-gyy)
zero(S.diff(h,z)-2*(6*A*C-9*B-4*C*C)/(2*C*z+3)**2)
e0=6*A*A-6*A*C+3*B+2*C*C; e1=27*A*B+2*C**3
e2=12*A*A*C*C+54*A*B*C+24*A*C**3-243*B*B-156*B*C*C-28*C**4
Q=-45*e0+30*(C*e0-e1)*z+2*e2*z*z
zero(S.diff(f2,z,2)+S.Rational(8,5)*gyy*S.diff(h,z)**2-4*(2*C*z+3)*Q/(405*D**3))
X,Y=S.symbols('X Y'); zero((6*X*X-6*X+3*Y+2).subs(X,-2/(27*Y))-(9*Y+2)**3/(243*Y*Y))
zero(L.subs({A:C/3,B:-2*C*C/9})-(1+2*C*z/3)*(1-C*z/3+S.Rational(3,2)*z*y))
eta,d=S.symbols('eta d',real=True,nonzero=True)
sh={A:-(2*eta+1)*d/3,B:S.Rational(1,2),C:-eta*d}
zero(S.diff(g,z,2).subs(sh).subs({z:0,y:2*d/3})-(2*((2*eta+1)**2*d*d/9+1)+2*d*d/3))
zero(L.xreplace({z:y,y:z}).subs(sh).subs({z:0,y:2*d/3})-(1-4*eta*d*d/9))

# Two horizontal factors: second critical value and swapped triple-root zero.
c=S.symbols('c',nonzero=True); a=S.Function('a')(z)
g=y*y*a*(1+(z-2/c)*y/3)/R**3
zero(g.subs(y,c)-c*c*a/(3*(1+c*z)**2))
gswap=z*S.cancel(g.subs(a,(1+c*z)**2)).subs({z:1/z,y:1/y},simultaneous=True)
zero(gswap-z*(z+c)**2*(1+3*z*y-2*z/c)/(3*R**3))
zero(at0(S.diff(S.cancel(gswap),z,2)))

# Horizontal-degree-one nonshared: critical value, Euler equation and double jet.
a=S.Function('a')(z); b=S.Function('b')(z); H=S.Function('H')(z); D=b-2*z*a
G=H*y*y*(a+(b+z*a)*y/3)/R**3; h=-2*a/b
zero(G.subs(y,h)-4*H*a**3/(3*D**2))
zero(S.diff(G,y,2).subs(y,h)+2*H*a/(1+z*h)**4)
K=S.diff(a,z)*b-a*S.diff(b,z)
zero(S.diff(G,y,2).subs(y,h)*S.diff(h,z)**2+8*H*a*K*K/D**4)
F=H*a**3
zero(D**4*S.diff(F/D**2,z,2)-(D*D*S.diff(F,z,2)-4*D*S.diff(D,z)*S.diff(F,z)+(6*S.diff(D,z)**2-2*D*S.diff(D,z,2))*F))
b,c,cb=S.symbols('b c cb',nonzero=True)
G=z*((c-1)+b*z)**2*(c+z*(y+b))/R**3
h=S.factor(S.diff(G,y)/z**2); u=S.diff(G,z,2)
h0=at0(h);u0=at0(u); hy=at0(S.diff(h,y));hz=at0(S.diff(h,z));hzy=at0(S.diff(h,z,y));uz=at0(S.diff(u,z))
l_y=S.factor(-hy/(4*h0)+h0/u0)
ell=-S.Rational(1,4)*(hzy/h0-hy*hz/h0**2)+2*hz/u0-h0*uz/u0**2-(2*h0/u0)*l_y.xreplace({c:cb})
zero(ell+(b*b+(c-1)*(cb-1))/(2*b*b))

# Shared horizontal-degree-one: exact critical value difference and ratio.
A,D=S.symbols('A D',nonzero=True); H=S.Function('H')(z); q=(D-1)/D; c=1-A*z
primitive=H*D/z**2*(-1/R+(c+q)/(2*R**2)-c*q/(3*R**3))
zero(S.diff(primitive,y)-H*(y+A)*(1+D*z*y)/R**4)
f2=-H*(D*A*z-1)**3/(6*(D-1)**2*z*z*(1-A*z)**2)
zero(primitive.subs(y,-1/(D*z))-primitive.subs(y,-A)-f2)
zero(S.diff(primitive,y,2).subs(y,-1/(D*z))-H*(D*A*z-1)/q**4)

# Two split (1,1) factors, triple root; explicit primitive.
D,E,B,C=S.symbols('D E B C'); a=1-D+B*z; b=1-E+C*z
G=z*z*(-D*E/R-(D*b+E*a)/(2*R**2)-a*b/(3*R**3))
zero(R**4*S.diff(G,y)-z**3*(1+B*z+D*z*y)*(1+C*z+E*z*y))
crit=-(1+B*z)/(D*z)
f=G.subs(y,crit)
zero(f-z*z*D*D*(-D*b+3*E*a)/(6*a*a))
zero(S.diff(G,y,2).subs(y,crit)*S.diff(crit,z)**2-D*D*(D*b-E*a)/a**4)
# The last equality holds because crit' = 1/(D z^2).
F0=lambda d,e:2*d*e+d-3*e
F1=lambda d,e:5*F0(d,e)*(d-1)**2-24*(d-e)
zero(S.diff(f,z,2).subs(z,0)+D*D*F0(D,E)/(3*(D-1)**2))
zero(S.cancel(S.diff(f,z,2)+S.Rational(8,5)*S.diff(G,y,2).subs(y,crit)*S.diff(crit,z)**2).subs(z,0)+D*D*F1(D,E)/(15*(D-1)**4))
zero(F1(E,D).subs(E,D/(3-2*D))-24*D*(D-1)*(7*D*D-6*D-3)/(3-2*D)**3)
ell4=4-D-E-27/(2+D+E+2*D*E)
zero(ell4.subs(E,D/(3-2*D))-(32*D*D-84*D+57)/(2*(2*D-3)))
U,V=S.symbols('U V'); p=5*U*U+10*U*V-10*U-40*V-28; q=-10*U*V+18*U-20*V*V+100*V
zero(F1(D,E)-F1(E,D)-(D-E)*p.subs({U:D+E,V:D*E}))
zero(F1(D,E)+F1(E,D)-((D+E)*p.subs({U:D+E,V:D*E})+q.subs({U:D+E,V:D*E})))
V0=-(5*U*U-10*U-28)/(10*(U-4))
zero(q.subs(V,V0)+6*(35*U**3-170*U*U-140*U+1064)/(5*(U-4)**2))
zero(4-U-27/(2+U+2*V0)-S.Rational(41,4)*(U-4))
zero(F1(E,1)-3*(E-1)*(5*E*E-10*E-3))
zero(ell4.subs(D,1)+(E*E-2*E+6)/(E+1))
# Self-shared D, B=0, compare critical ratio at 0 and infinity.
W=S.factor((S.diff(f,z,2)/(S.diff(G,y,2).subs(y,crit)*S.diff(crit,z)**2)).subs(B,0))
zero(W-(D-1)**2*((3*E-D-2*D*E)/3-D*C*z)/(D-E+D*C*z))

# Difference of the two affine PDEs for a torus Fourier mode e=z^m H(r).
# Formal r jets suffice: every term is polynomial in these jets and m.
r,m,P,P1,P2,H0,H1,H2=S.symbols('r m P P1 P2 H0 H1 H2')
gzz=2*P+4*r*P1+r*r*P2; gzy=3*P1+r*P2; det=2*(P-r*P1)*P2-9*P1*P1
Lz=4*P1*P1*(m*(m-1)*H0+2*m*r*H1+r*r*H2)+4*P1*gzy*(m*H0+r*H1)+4*P1*gzz*H1+det*H0
Ly=4*r*r*P1*P1*H2+4*r*P1*gzy*H1+4*P1*gzz*(m*H0/r+H1)+det*H0
zero(Lz-Ly-4*m*P1*(2*r*P1*H1+((m-2)*P1-2*P/r)*H0))
print('PASS: affine source, branch differences, all split-case algebra, shared ratios, gauge jets, torus Fourier subtraction.')
