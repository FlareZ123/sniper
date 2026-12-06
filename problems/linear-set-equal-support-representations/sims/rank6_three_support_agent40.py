import sympy as S,itertools
c=S.symbols('c:6');d=S.symbols('d:6');u0,u1,v0,v1=S.symbols('u0 u1 v0 v1');u=[u0,u1,-u0-u1];v=[v0,v1,-v0-v1];y=[t for j in range(3) for t in (u[j],v[j])]
D=[d[j]*d[j+3] for j in range(3)];D0,D1,D2=D;W=[c[j]*c[(j+1)%6]*c[(j+2)%6]/(d[j]*d[(j+1)%6]) for j in range(6)];w0,w1,w2,w3,w4,w5=W;P=D0*D1*D2;C=c[0]*c[2]*c[4];Cb=c[1]*c[3]*c[5];H=(C-1)*(Cb-1)
def determinant(image=False):
 out=0;count=0
 for perm in itertools.permutations(range(6)):
  ds=[(perm[j]-j)%6 for j in range(6)]
  if any(k not in (0,2,3) for k in ds):continue
  sign=(-1)**sum(perm[i]>perm[j] for i in range(6) for j in range(i+1,6));count+=1
  out+=sign*S.prod(([-y[i],0,c[i]*y[(i+4)%6],d[i]*y[(i+4)%6]] if image else [y[(i+1)%6],0,-c[i]*y[(i+1)%6],d[i]*y[i]])[k] for i,k in enumerate(ds))
 assert count==17
 return S.expand(out)
X=u[0]*v[1];Y=u[1]*v[2];Z=u[2]*v[0];R=u[1]*v[0]
L=[-D0*(1+w2*D2),D0*D1*(1+w3),D0*D2*(1+w2),-D1*(1+w3*D0),-D2*(1+w1*D1),D1*D2*(1+w4),H+w1*D1*D2+w2*D0*D2+w0*D0*D1-P]
I=[D1*D2*(1+w4),-D2*(1+w5*D0),-D1*(1+w4*D2),D0*D2*(1+w5),D0*D1*(1+w3),-D0*(1+w0*D1),H+w1*D1*D2+w5*D0*D2+w0*D0*D1-P]
mons=[X*X*Y,X*X*Z,X*Y*Y,X*Z*Z,Y*Y*Z,Y*Z*Z,X*Y*Z]
RL=[D0*D2*(w2-w5),D0*D1*(w0-w3),D1*D2*(w4-w1)]
RI=[-RL[2],-RL[0],-RL[1]]
for image,co,rr in [(False,L,RL),(True,I,RI)]:
 assert S.cancel(determinant(image)-sum(a*b for a,b in zip(co,mons))-R*sum(a*b for a,b in zip(rr,[X*Y,X*Z,Y*Z])))==0
R0=-H+D0*D1+D0*D2+D1*D2+P
R1=-H-D0-D1-D2-sum(W[j]*D[j%3]*D[(j+1)%3] for j in range(6))+P
M0=S.Matrix([[-D0*D2*(1+w2),-R0-D0*D1*(1+w3),-D0*(1-D2)],[-D2*(1-D1),-D1*D2*(1+w4),R0-D0*D2*(1+w5)],[-D1*D2*(1+w1),-D1*(1-D0),-D0*D1*(1+w0)]])
M1=S.Matrix([[D2*(1+w1*D1),D0*(1+w2*D2),-D0*(1-D2)],[-D2*(1-D1),R1+D1*(1+w3*D0),D2*(1+w4*D1)],[D1*(1+w0*D0),-D1*(1-D0),-R1+D0*(1+w5*D2)]])
mon=[u0**i*u1**(3-i)*v0**j*v1**(3-j) for i in range(4) for j in range(4)]
def vec(poly):
 p=S.Poly(poly,u0,u1,v0,v1);return S.Matrix([p.coeff_monomial(m) for m in mon])
for shift,M,Rr in [(0,M0,R0),(1,M1,R1)]:
 aa=[u[(i+shift)%3]*v[(i+1)%3]*v[(i+2)%3] for i in range(3)]
 bb=[v[(i-(1-shift))%3]*u[(i+1)%3]*u[(i+2)%3] for i in range(3)]
 mat=S.Matrix.hstack(*[vec(a*b) for a in aa for b in bb]);piv=[1,2,4,5,6,7,8,9,10];assert abs(mat[piv,:].det())==1
 dv=vec(determinant());coeff=(mat[piv,:].inv()*dv[piv,:]).applyfunc(S.expand)
 assert all(S.cancel(coeff[3*i+j]-M[i,j])==0 for i in range(3) for j in range(3))
 res=(dv-mat*coeff).applyfunc(S.expand);assert all(S.cancel(e/Rr) in (-1,0,1) for e in res);assert any(e!=0 for e in res)
x,y,z,r=S.symbols('x y z r')
D0=r*y*y;D1=r*z*z;D2=r*x*x
A=-D0*(1+z*D2);B=D0*D1*(1+x);C=D0*D2*(1+z);E=-D2*(1+y*D1)
Ai=D1*D2*(1+y);Bi=-D2*(1+z*D0);Ci=-D1*(1+y*D2);Ei=D0*D1*(1+x)
G=B*C/A+A*E/C;Gi=Bi*Ci/Ai+Ai*Ei/Ci
rel=(3*x*y*z+2*(x*y+x*z+y*z)).subs(z,-x-y)
N,den=S.fraction(S.factor((G-Gi).subs(r,2/(x*y*z)).subs(z,-x-y)))
q=-(x+2*y)*(18*x**4+15*x**3*y+80*x**3+15*x**2*y*y+28*x*x*y+88*x*x+28*x*y*y+12*x*y+8*x+12*y*y-16)
assert S.expand((3*x+2)**2*N-32*x*(x-2)*(x+1)**3*(x+2*y)-rel*q)==0
a,X,Y,Z=S.symbols('a X Y Z');P=(a*X-Y+Z)*(X+a*Y-Z)*(-X+Y+a*Z);Q=(-X-a*Y+a*Z)*(a*X-Y-a*Z)*(-a*X+a*Y-Z)
assert S.cancel(P+Q/a-X*Y*Z*(a**4-1)/a)==0
B=S.symbols('B');P=(B+X+a*Y)*(B+a*X+(1+a)*Y)*(B+(1+a)*X+Y);Q=(B+a*X+Y)*(B+(1+a)*X+a*Y)*(B+X+(1+a)*Y)
assert S.Poly(P+Q-X*Y*(X+Y)*a*(a+1),B,X,Y,a,modulus=2).is_zero
w,D=S.symbols('w D');A=-D*(1+w*D);B=D**2*(1+w);G=(w*D-1)**2+3*w*D**2-D**3
assert S.cancel((G-B*B/A-A*A/B).subs(D,1/(w+1))+w*(w*w-2*w-1)/((w+1)**3*(2*w+1)))==0
print('PASS: determinant tables (17 terms each), integer M-space pivots, common-T obstruction, alternative cubic identities')
