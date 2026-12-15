"""Exact all-order coefficient and integer certificates for sparse-small five-spine PS4."""
import sympy as s
from itertools import product,combinations
from functools import lru_cache
from math import isqrt
A,B,C,D,E=s.symbols('a b c d e', nonnegative=True, integer=True)
V=(A,B,C,D,E);M=11
X=A+E;Y=B+D;S=X+Y+C;P=A*E;Q=B*D;R=A*B+D*E;W=A*D+B*E
G=(21*X**2-24*P+30*R+42*W+30*X*C+99*X+2*Y**3+27*Y**2-12*Q+36*C*Y+79*Y+24*C*C+108*C+72)/6
J=2*(X**2+Y**2-P-Q+W+13*(X+Y)+32)
K=A**2+4*A*D+27*A+2*C**2+4*C*D+2*C*E+28*C+7*D**2+4*D*E+26*D+2*E**2+28*E+62

def mul(P,Q,m):return [s.expand(sum(P[i]*Q[k-i] for i in range(k+1))) for k in range(m+1)]
@lru_cache(None)
def power(v,base,m):
 p=[s.Integer(0)]*(m+1);p[0]=s.Integer(1)
 for k in range(1,m+1):
  p[k]=s.expand(sum(((v+1)*j-k)*base[j]*p[k-j] for j in range(1,k+1) if j<len(base))/k)
 return tuple(p)

def cases(sparse=True, minimum=2):
 ret={}
 for k in (2,3,4):
  for palette in combinations(range(4),k):
   if 0 not in palette:continue
   for c in product(palette,repeat=5):
    if any(c[i]==c[i+1] for i in range(4)):continue
    Z=tuple(i for i in range(5) if c[i]==0)
    sp=sum(c);mins=[min(x for x in palette if x!=c[i]) for i in Z]
    for vs in product(*(range(minimum,(M-sp)//m+1) for m in mins)):
     if sparse and vs.count(2)>1:continue
     d=sp+sum(m*v for m,v in zip(mins,vs))
     if d>M:continue
     z=dict(zip(Z,vs));p=[s.Integer(1)]+[s.Integer(0)]*(M-d)
     for i in range(5):
      t=min(x for x in palette if x!=c[i]);base=tuple(int(j+t in palette and j+t!=c[i]) for j in range(4-t));p=mul(p,power(z.get(i,V[i]),base,M-d),M-d)
     r=ret.setdefault((Z,vs),{j:[s.Integer(0)]*(M+1) for j in (2,3,4)})
     for j,x in enumerate(p):r[k][d+j]+=x
 return ret

def expected(Z,vs):
 if not Z:return (1,Y+1,2*(X+C)+Y*(Y-1)/2+1,2*Y+12,Y*Y+8*Y+10*(X+C)+C+14,G)
 r7=r8=r9=f9=f10=f11=0
 if len(Z)==1:
  i=Z[0];v=vs[0]
  if i in (0,4):
   if v==2:
    r8=2;r9=S-V[i]+4;f9=6;f10=2*V[4-i]+4*C+2*V[1 if i==0 else 3]+4*V[3 if i==0 else 1]+22
   if v==3:r9=2;f10=6
   if v==4:f11=6
  elif i==2:
   if v==2:r8=4;r9=2*(S-C)+8;f9=8;f10=4*(S-C)+32;f11=J
   if v==3:r9=4;f10=8;f11=4*(X+Y)+44
   if v==4:f11=8
  else:
   other=V[4-i];near=V[0 if i==1 else 4];far=V[4 if i==1 else 0]
   if v==2:
    r7=1;r8=other+5;r9=2*(X+C)+other**2/2+7*other/2+6;f9=12;f10=4*near+6*C+12*other+6*far+31
    f11=K if i==1 else K.xreplace({A:E,B:D,D:B,E:A})
   if v==3:r8=1;r9=other+6;f10=14
   if v==4:r9=1
 elif len(Z)==2:
  if Z==(1,3):
   if sum(vs)==5:r8=2;r9=8
   if sum(vs)==6:r9=2
  elif Z in ((0,2),(2,4),(0,3),(1,4)) and sum(vs)==5:r9=2
  elif Z==(0,4) and sum(vs)==5:r9=1
 return r7,r8,r9,f9,f10,f11

def f11_valid(Z,vs):
 if all(v>=(4 if i in (0,4) else 5 if i in (1,3) else 2) for i,v in zip(Z,vs)):return True
 return all(v==2 if i==1 else v>=4 if i==0 else v==8 if i==3 else v>=7 if i==2 else v>=12 for i,v in zip(Z,vs))

def main():
 ret=cases();checked=[0]*6
 for (Z,vs),r in ret.items():
  f=lambda j:r[4][j]-r[3][j]+r[2][j]
  got=(r[3][7],r[3][8],r[3][9],f(9),f(10),f(11));want=expected(Z,vs);z={V[i]:v for i,v in zip(Z,vs)}
  for j in range(6):
   if j==5 and not f11_valid(Z,vs):continue
   assert s.expand((got[j]-want[j]).subs(z))==0,(Z,vs,j,got[j],want[j]);checked[j]+=1
 print('PASS',len(ret),'zero-position/count cases; identities',checked)
 u=s.symbols('u',integer=True,positive=True)
 x={B:2,D:8,E:3*(A+u),C:4*A+u-1};y={A:A+u,B:2,D:8,E:3*A,C:4*A+3*u-1}
 assert s.expand((G+K).subs(y,simultaneous=True)-(G+K).subs(x,simultaneous=True)+3*u*(2*A+u-6))==0
 m,H=s.symbols('m H');y=3*m+2;p=6*H+2*m+4;q=2*m*m+8*m-5-5*H;w=3*m*m+4*m+8+5*H
 F=s.expand(((y*y-2*w)**2-(y*y-4*p)*(y*y-4*q))/4)
 disc=729*m**4-2930*m**3+5797*m**2-5460*m+1764
 assert s.expand(s.discriminant(F,H)-4*disc)==0
 L=27*m*m-s.Rational(1465,27)*m+s.Rational(1039894,19683)
 assert s.expand(disc-L*L-1160*(91264239*m-343077404)/387420489)==0
 assert 1039894%729==340 and 274*19683<26*300000
 for v in range(3,300000):
  n=729*v**4-2930*v**3+5797*v*v-5460*v+1764
  assert n>0 and isqrt(n)**2!=n,(v,n)
 print('PASS inner-2 symbolic residual and nonsquare discriminant through 299999; analytic tail applies')
if __name__=='__main__':main()
