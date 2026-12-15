"""Exact coefficient and integer certificates extending five-spine PS4 to all counts >=2."""
from itertools import product
from pathlib import Path
import runpy
import sympy as s
pc=runpy.run_path(str(Path(__file__).with_name('check-positive-sparse-ps4-agent6.py')))
A,B,C,D,E=pc['V'];V=(A,B,C,D,E);X=A+E;Y=B+D;S=X+Y+C

def expected(Z,vs):
 if not Z:return (1,Y+1,2*Y+12,Y*Y+8*Y+10*(X+C)+C+14)
 r7=r8=f9=f10=0
 if len(Z)==1:
  i=Z[0];v=vs[0]
  if i in (0,4):
   if v==2:r8=2;f9=6;f10=2*V[4-i]+4*C+2*V[1 if i==0 else 3]+4*V[3 if i==0 else 1]+22
   if v==3:f10=6
  elif i==2:
   if v==2:r8=4;f9=8;f10=4*(S-C)+32
   if v==3:f10=8
  else:
   other=V[4-i];near=V[0 if i==1 else 4];far=V[4 if i==1 else 0]
   if v==2:r7=1;r8=other+5;f9=12;f10=4*near+6*C+12*other+6*far+31
   if v==3:r8=1;f10=14
 elif len(Z)==2:
  if Z==(1,3):
   if sum(vs)==4:r7=2;r8=7;f10=42
   if sum(vs)==5:r8=2
  elif sum(vs)==4:
   if Z==(0,4):r8=1;f10=14
   elif Z in ((0,2),(2,4),(0,3),(1,4)):r8=2;f10=22
 elif Z==(0,2,4) and sum(vs)==6:r8=2
 return r7,r8,f9,f10

def check_coeff():
 ret=pc['cases'](False);N=0
 for (Z,vs),r in ret.items():
  f=lambda j:r[4][j]-r[3][j]+r[2][j]
  got=(r[3][7],r[3][8],f(9),f(10));want=expected(Z,vs);z={V[i]:v for i,v in zip(Z,vs)}
  assert all(s.expand((u-v).subs(z))==0 for u,v in zip(got,want)),(Z,vs,got,want)
  N+=1
 assert N==108
 r=ret[((0,2),(2,2))]
 assert s.expand(r[3][9]-(D+E+12))==0
 print('PASS',N,'zero-position/count patterns for four full identities and additional r9 term')

def patterns():
 def opt(Y,i):
  if i==0:return [2] if Y==6 else [1] if Y==7 else [0,1] if Y>=8 else []
  if i==1:return [int(Y==5)] if Y>=5 else []
 def ks(e,i):return [0] if not i or e==0 else [1] if e==2 else [0,1]
 def possible(o,e,c):return o>=9-e-c and (o==6 if e==2 and c==1 else True)
 def r(Y,i,j,e,c,k):return Y+1+2*e+4*c+i*(Y+3)+j*(1+2*i)+2*c*e+2*k+(e==2)+2*c*(e==2)
 got={0:set(),1:set()}
 for i in (0,1):
  for e,c,f,g in product(range(3),range(2),range(3),range(2)):
   t=3*(e-f)+4*(c-g)
   if t<=0:continue
   for Y in range(5,11):
    if not possible(Y+t+1,e,c) or not possible(Y+1,f,g):continue
    for k,l,j,jp in product(ks(e,i),ks(f,i),opt(Y,i),opt(Y+t,i)):
     if r(Y,i,j,e,c,k)!=r(Y+t,i,jp,f,g,l):continue
     got[i].add((e,c,k,f,g,l,t,j,jp))
 expected0={(0,1,0,0,0,0,4,0,0),(0,1,0,0,0,0,4,1,1),(0,1,0,1,0,0,1,0,1),(1,0,0,0,0,0,3,1,0),(1,1,0,0,0,0,7,0,1),(1,1,0,0,1,0,3,0,1),(2,0,0,0,0,0,6,1,0),(2,0,0,0,1,0,2,1,0),(2,0,0,1,0,0,3,0,0),(2,0,0,1,0,0,3,1,1)}
 expected1={(0,1,0,1,0,0,1,0,0),(1,1,1,0,1,0,3,0,0),(1,1,1,1,0,0,4,0,0)}
 assert got[0]==expected0 and got[1]==expected1
 print('PASS all swapped type/flag patterns')

def residuals():
 cand=[]
 for Y in range(7,14):
  for cp in range(3,Y-3):
   ep=Y-1-cp
   if 4*Y+3*cp-64+6*(ep==3)+8*(cp==3):continue
   cand.append((Y,cp,ep));n=2*(ep-Y-1)
   if n%6:continue
   h=n//6
   assert -5*h+cp-2-(cp*(ep+2)-2*(Y+3))!=8
 assert cand==[(10,6,3),(13,4,8)]
 raw=0
 for b in range(19,32):
  for cp in range(3,32):
   L=2*b-cp-2;N=-b*b+cp*cp+5*cp+2
   assert N
   for Y in range(max(b+4,8),abs(N)):
    if N%(Y+1):continue
    ap=L+N//(Y+1);ep=Y+1-cp-ap
    if min(ap,ep)<3:continue
    E3p=(ap==3)+(ep==3);C3p=(cp==3);I4=(b==4)+(Y-b==4)
    if b-29+2*E3p+4*C3p-I4:continue
    if 2*b+cp-69+6*E3p+8*C3p:continue
    raw+=1;H5=(b-cp-1)*Y-b*b+cp*cp-2
    if H5%5:continue
    h=H5//5
    assert ap*ep-2*(Y+4)!=6*h
 assert raw==3
 print('PASS two residual integer enumerations (2 and 3 candidates)')
if __name__=='__main__':check_coeff();patterns();residuals()
