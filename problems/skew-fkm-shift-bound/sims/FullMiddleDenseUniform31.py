"""Universal (unbounded u) polynomial certificates for A31 dense overlap.
Run: python3 FullMiddleDenseUniform31.py
SymPy sparse integer ring, no floating-point arithmetic.
"""
from sympy.polys.rings import ring
from sympy import ZZ
from math import factorial, prod
from fractions import Fraction
R,Q,U,V=ring('Q,U,V',ZZ)
u=U+31;v=u+V;q=u+1+Q
p=q+u;r=q+v;a=q+u+v;A=a-1;s=u+v-1
B=(p+1)*(r+1);den=A*a*(a+1)*(a+2);num=B*p*r
b2=B-q*(p+r+2)+q*(q-1)
b1=B-2*q*(q-1);b0=q*(p+r+2)+q*(q-1)
P0=b2*A*A-b1*A+b0;P1=b1*A-2*b0;P2=b0
R0=(A+1)*(A+2)*s
R1=q*(A+1)*(A+2)-(3*A+4)*s
R2=-(3*A+4)*q+2*s;R3=2*q
checks={
 'P0 lower':P0-(u-1)*(v-1)*q*q,
 'P1 lower':P1+q**3+q*q,
 'R1 positive':R1,
 'P1+tau R1':den*P1+num*R1,
 'P2+tau R2':den*P2+num*R2,
 'central coordinate':q*r*(den*P0+num*R0)+u*v*A*P1*den,
}
for name,g in checks.items():
 assert g.get((0,0,0),0)>0 and all(c>0 for c in g.values()),name
 print(name, len(g), g.get((0,0,0)))
assert Fraction(30,31)**2-Fraction(3,4)*Fraction(33,32)>Fraction(1,8)
assert 94**20>factorial(32)
print('PASS universal coefficient inequalities',sum(len(g) for g in checks.values()))

def mul(f,g):
 h=[0]*(len(f)+len(g)-1)
 for i,c in enumerate(f):
  for j,d in enumerate(g):h[i+j]+=c*d
 return h

def sample(u,q,v):
 p=q+u;r=q+v;a=q+u+v;A=a-1;s=u+v-1;d=u+3;N=a+2*q
 B=(p+1)*(r+1);D=factorial(N)//(factorial(p)*factorial(q)*factorial(r))
 K=prod(range(r+1,r+u+3));M=q*prod(range(q+1,q+u+1))
 b2=B-q*(p+r+2)+q*(q-1);b1=B-2*q*(q-1);b0=q*(p+r+2)+q*(q-1)
 P=[b2*A*A-b1*A+b0,b1*A-2*b0,b0]
 R=[(A+1)*(A+2)*s,q*(A+1)*(A+2)-(3*A+4)*s,-(3*A+4)*q+2*s,2*q]
 L=J=[1]
 for j in range(u):
  L=mul(L,[s-j,q+j]);J=mul(J,[j,A-j])
 h=mul(L,P)+[0];k=mul(J,R)
 for i,(l,m) in enumerate(zip(h,k)):
  assert D*(K*A*l+B*M*m)>=B*K*A**d*(d*(A-1) if i<d else 1),(u,q,v,i)
 return d+1
if __name__=='__main__':
 cases=[(u,q,v) for u in [31,32,40,64,100] for q in [u+1,2*u+1,5*u+3,20*u+1] for v in [u,2*u,8*u+1]]
 print('PASS',len(cases),'exact endpoint sample shapes;',sum(sample(*x) for x in cases),'coordinates')
