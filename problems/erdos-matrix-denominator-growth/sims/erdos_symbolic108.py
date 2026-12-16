import sympy as s
from itertools import combinations
x,u,v,w=s.symbols('x u v w', nonzero=True); arms=[u,v,w]
a=x+1/x;beta=a-2;n=a+2;T=2*a
p=[x*(1/y-y)/(1-x*x) for y in arms]
z=[(1-x*y*y)/((1-x)*y) for y in arms]
F=[(1/y+x*y-1-x)/((1+x)*beta) for y in arms]
G=[(x/y+y-1-x)/((1+x)*beta) for y in arms]
b=[F[i]-sum(G[j] for j in range(3) if j!=i) for i in range(3)]
M=s.diag(*z)-s.ones(3,1)*s.Matrix([p])
d=s.prod(z)-sum(p[i]*s.prod(z[j] for j in range(3) if j!=i) for i in range(3))
# independently derive t_i from adjugate on arbitrary symbols; substitute explicit branch forms.
pp=s.symbols('p0:3');zz=s.symbols('z0:3');bb=s.symbols('b0:3')
mm=s.diag(*zz)-s.ones(3,1)*s.Matrix([pp]);tt=mm.adjugate()*s.Matrix(bb)
for i in range(3):
 j,k=[j for j in range(3) if j!=i]
 assert s.expand(tt[i]-(bb[i]*(zz[j]*zz[k]-pp[j]*zz[k]-pp[k]*zz[j])+bb[j]*pp[j]*zz[k]+bb[k]*pp[k]*zz[j]))==0
print('PASS independent adjugate',flush=True)
t=[y.subs(dict(zip([*pp,*zz,*bb],[*p,*z,*b])),simultaneous=True) for y in tt]
S1,S2,S3=u+v+w,u*v+u*w+v*w,u*v*w
C=s.symbols('C')
D0=1-2*x+x*x*(S1*S1+2*S1*S3-S2*S2-2*S2)+(-x**4+2*x**3)*S3*S3
V0=(2*x**3-2*x*x)*S1*S1+(-2*x**3+2*x)*S1*S2+(-2*x**4+2*x**3-2*x*x+2*x)*S1*S3+(2*x*x-2)*S1+(2*x*x-2*x)*S2*S2+(2*x**4-2*x*x)*S2*S3+(-2*x**3+2*x*x-2*x+2)*S2+(-6*x**3+6*x*x)*S3*S3+(6*x**3-6*x)*S3-6*x*x+6*x
factor=u*v*w*(1-x)**3*(1+x)
assert s.cancel(factor*d-D0)==0
print('PASS D expansion',flush=True)
assert s.cancel(factor*(beta**2*sum(F[i]*t[i] for i in range(3))-beta*d*sum(p))-V0)==0
print('PASS V expansion',flush=True)
S,c=s.symbols('S c');s1,s2,s3=s.symbols('s1 s2 s3')
D=1-2*x+x*x*(s1*s1+2*s1*s3-s2*s2-2*s2)+(-x**4+2*x**3)*s3*s3
V=(2*x**3-2*x*x)*s1*s1+(-2*x**3+2*x)*s1*s2+(-2*x**4+2*x**3-2*x*x+2*x)*s1*s3+(2*x*x-2)*s1+(2*x*x-2*x)*s2*s2+(2*x**4-2*x*x)*s2*s3+(-2*x**3+2*x*x-2*x+2)*s2+(-6*x**3+6*x*x)*s3*s3+(6*x**3-6*x)*s3-6*x*x+6*x
H=s.Poly((C*D+V).subs({s1:S+w,s2:c+w*S,s3:c*w}),S)
assert s.expand(H.nth(2)-(C*x*x*(1-w*w)-2*x*(x-w)*(w-1)*(x-1)))==0
assert s.expand(H.nth(1)+2*(1-w)*(1-x*x)*(1-c*x)*(1+w*x))==0
print('PASS balancing coefficients',flush=True)
C0=beta**2*(n+1/a+T/beta)
assert s.cancel(C0*x**3-(1-x)**2*(x**6+2*x**5+2*x**3+2*x+1)/(1+x*x))==0
assert s.expand(1+x*x-(1-x)**2*(x**6+2*x**5+2*x**3+2*x+1)-x*x*(4*(1-x)+4*x*x*(1-x)+x**4*(3-x*x)))==0
print('PASS coefficient bound identity',flush=True)
