"""Exact identity replay for absent-mixed-agent106.md. Requires SymPy.
This verifies polynomial/rational identities, not an end-to-end formal proof.
All denominators are justified nonzero in the manuscript before use.
"""
import sympy as sp
u,v,l,m,s=sp.symbols('u v l m s')
U,V,L,M=sp.symbols('U V L M')
F0=sp.Matrix([[-l*m*(s+1),m*s,v*v-u*u], [0,v*m/(1-u*u),v*s],[0,0,-u*s]])
F1=sp.Matrix([[0,-v*s,-v*m],[l*(v*v+s),-v*v,-m*s],[-l*u*v,u*v,0]])
F2=sp.Matrix([[u*s,0,0],[-u*v,-u**3*v/(l*(1-u*u)),0],[u*u,-l*(s+1)-u*u/l,l*m*(s+1)]])
a=sp.Matrix([-m/(s*v),-m/s,m*(s*s-v*v)/(u*v*s)])
b=sp.Matrix([1,(1-u*u)/v,-u])
c0=-u*(s-1)/(l*v*(s+1))
c1=u*(l*(s+1)+(s-1)/(l*(s+1)))/s
c2=((s+v*v)*c1-u*(s-1)/l)/(u*v)
c=sp.Matrix([c0,c1,c2]); J=sp.Matrix.hstack(a,b,c)
checks=0
def eq(x,y):
 global checks
 assert sp.cancel(x-y)==0,(x,y)
 checks+=1

# All symmetry equations before reducing the three remaining conditions.
G=[sp.Matrix([list(f.col(j)) for f in (F0,F1,F2)])*J for j in range(3)]
for j,i,k in [(0,0,1),(0,0,2),(0,1,2),(1,0,1),(1,1,2),(2,1,2)]:
 eq(G[j][i,k]-G[j][k,i],0)
eq(G[2][0,1]-G[2][1,0],(s*(s+v*v-u*u)-m*m*(s+1))/s)
F=L*(s+1)**2*(s*s*(U-1)+V*(1-2*U))+2*U*(s*s*(U-1)+V)
fs=F.subs({U:u*u,V:v*v,L:l*l})
eq(G[1][0,2]-G[1][2,0],m*fs/(s*l*u*v*(s+1)*(u*u-1)))
# D_A(2) annihilation, with its scalar factor before reduction.
r2=sp.Matrix([u*u/l,u*u-1,-m]);r3=sp.Matrix([0,m,1]);r1=sp.Matrix([1,l,0])
eq((b.T*F0*r1)[0],0)
eq((b.T*F2*r3)[0],0)
eq((c.T*F1*r3)[0],0)
eq((c.T*F0*r2)[0],-m*u*(v*v-s*s)*(l*l*(s+1)**2-(s-1)**2)/(s*l*v*(s+1)))
# Reduced symmetry equation (10b): multiply by its known denominator,
# strip even exponents, substitute V and M via (8),(12).
f=sp.cancel((G[2][0,2]-G[2][2,0])*s*l*u*v*(s+1))
p=sp.Poly(f,u,v,l,m,s)
assert all(all(i%2==0 for i in mon[:4]) for mon,_ in p.terms())
num=sum(co*U**(mon[0]//2)*V**(mon[1]//2)*L**(mon[2]//2)*M**(mon[3]//2)*s**mon[4] for mon,co in p.terms())
H=L*(s+1)**2+U*((3-L)*s+1-L)
red={V:U-s+M*(s+1)/s}
eq(num.subs(red).subs(M,1-(L-1)*U/L), (-(s+1)*(s*s-M)*H/s).subs(M,1-(L-1)*U/L))
# Final two case substitutions.
case1={L:(3*s-1)/s,U:(3*s-1)*(s+1)**2/(s-1),V:s*s}
eq(F.subs(case1,simultaneous=True),s*(s+1)**5*(3*s-1)**2/(s-1)**2)
case2={L:(s-1)**2/(s+1)**2,U:-(s-1)**2*(s+1)/(2*s*(s+3)),V:-(3*s+1)*(s*s+2*s-1)/(2*s*(s+3))}
eq(F.subs(case2,simultaneous=True),-(s-1)**2*(s+1)**4*(s*s+2*s-1)/(2*s*(s+3)**2))
eq((V-1-U/L).subs(case2,simultaneous=True),-(s+1)*(s*s+2*s-1)/(s*(s+3)))
print('PASS',checks,'exact symbolic identities')
