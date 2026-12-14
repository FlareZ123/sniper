"""Exact local compatibility identities for every k >= 3 (symbolic)."""
import sympy as s
k=s.symbols('k', real=True)
a=3+3/(k-1)
h=-3*(k+1)
t=-(k*k-1)
u=6*(k+1)
C=s.Matrix([[h+u,s.I*u,0],[s.I*u,h-u,0],[0,0,t]])
A=s.diag(1,a,1)
B=s.re(C)
checks={
 'cofactor diagonal 11':C.cofactor_matrix()[0,0]-9*(k+1)*(k*k-1),
 'cofactor diagonal 22':C.cofactor_matrix()[1,1]+3*(k+1)*(k*k-1),
 'cofactor diagonal 33':C.cofactor_matrix()[2,2]-9*(k+1)**2,
 'complex self-null':s.trace(A*C.cofactor_matrix()),
 'negative real density':s.trace(A*B.cofactor_matrix())+36*(k+1)**2,
 'normalized deficit':u*u/s.det(A)-12*(k+1)**2*(k-1)/k,
}
G,q,u0=s.symbols('G q u')
c=k-1
h0=-3*(k+1)*G
t0=-(k*k-1)*G
z=s.Matrix([1,s.I])
Ch=h0*s.eye(2)+u0*z*z.T
cross=s.I*c*q*z
C0=Ch.row_join(cross).col_join(cross.T.row_join(s.Matrix([[t0]])))
expected=(h0*t0*s.eye(2)-(t0*u0+c*c*q*q)*z*z.T).row_join(-s.I*h0*c*q*z)
expected=expected.col_join((-s.I*h0*c*q*z).T.row_join(s.Matrix([[h0*h0]])))
for i in range(3):
 for j in range(3): checks[f'general root cofactor {i}{j}']=C0.cofactor_matrix()[i,j]-expected[i,j]

# The chart derivative identities are exact for all k and all positive a.
w,wb=s.symbols('w wb', nonzero=True)
D=1+w*wb
f=-1/w+(k-1)*wb
u_over_g=-2*(k-1)*wb/w+(k-1)*(k-2)*wb**2
M=(k+1)/(k-1)*u_over_g-f*f
checks['CR coefficient M']=M-(-1/w**2-4*wb/w+(k-3)*wb**2)
E,Ew,Ewb=s.symbols('E Ew Ewb')
W=-(k+1)*D*Ew-M*D*Ewb+f*E
es,eps=s.symbols('es eps')
radial=s.cancel(W.subs({E:es,Ew:wb*eps,Ewb:w*eps})/D)
expected=(eps-es/D)/w+(3-k)*wb*D*eps+(k-1)*wb*es/D
checks['CR radial boundary expression']=radial-expected
r,a0=s.symbols('r a0', positive=True)
e=s.sqrt((1+a0*r)/(1+r))
checks['CR limiting boundary coefficient']=s.diff(e,r).subs(r,0)-e.subs(r,0)-(a0-3)/2
# At the CR simple root both Fourier equations hold for every a0 > 0.
Ccr=s.Matrix([[0,0,-s.I*(k-1)],[0,0,k-1],[-s.I*(k-1),k-1,0]])
Acr=s.diag(a0,a0,1)
checks['CR self-null root']=s.trace(Acr*Ccr.cofactor_matrix())
checks['CR negative root density']=s.trace(Acr*s.re(Ccr).cofactor_matrix())+a0*(k-1)**2
# Coordinate form of P on a section of weight -2.
W0,Wbar=s.symbols('W0 Wbar')
checks['CR divergence chart']=(-D*Wbar+w*W0)-(-D**2*(Wbar/D-W0*w/D**2))
# Global gauge as an average of two Hermitian ellipsoids: each form has determinant 1.
b=s.symbols('b', real=True)
checks['positive Hermitian form determinant']=s.det(s.Matrix([[a,b],[b,1]])).subs(b*b,a-1)-1
for name,expr in checks.items():
 assert s.cancel(s.expand(expr))==0,(name,expr)
print(f'PASS: {len(checks)} exact symbolic compatibility identities')
