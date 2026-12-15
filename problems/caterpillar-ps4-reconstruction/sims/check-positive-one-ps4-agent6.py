"""Exact coefficient identities for unique-one and >=2 boundary separation."""
from pathlib import Path
import runpy
import sympy as s
p=runpy.run_path(str(Path(__file__).with_name('check-positive-sparse-ps4-agent6.py')))
A,B,C,D,E=p['V'];V=(A,B,C,D,E);X=A+E;Y=B+D;S=X+Y+C;P=A*E;Q=B*D;W=A*D+B*E
def main():
 ret=p['cases'](False,1);N=0;M=0
 for (Z,vs),r in ret.items():
  f=lambda j:r[4][j]-r[3][j]+r[2][j]
  if all(v>=2 for v in vs):
   assert f(7)==0 and f(8)==(2 if not Z else 0)
   N+=1
  if vs.count(1)>1 or any(v==2 for v in vs):continue
  # r7,r8,f8,f9,f10. f10 is only needed in the center-one scope.
  want=[0]*5
  if not Z:want=[1,Y+1,2,2*Y+12,Y*Y+8*Y+10*(X+C)+C+14]
  elif len(Z)==1:
   i=Z[0];v=vs[0]
   if i in (0,4):
    if v==1:
     near=V[1 if i==0 else 3];far=V[3 if i==0 else 1];end=V[4-i]
     want[:4]=[2,near+C+far+end+2,6,2*near+4*C+4*far+2*end+14]
   elif i==2:
    if v==1:want=[4,2*(X+Y)+4,8,4*(X+Y)+20,2*(X*X+Y*Y-P-Q+W+10*(X+Y)+14)]
   else:
    other=V[4-i];near=V[0 if i==1 else 4];far=V[4 if i==1 else 0]
    if v==1:want[:4]=[other+4,2*(X+C)+other**2/2+5*other/2+3,10,4*near+6*C+10*other+6*far+18]
    if v==3:want[1]=1
  elif len(Z)==2 and sum(vs)==4:
   if Z==(1,3):want[0]=2;want[1]=7
   elif Z in ((0,2),(2,4),(0,3),(1,4)):want[1]=2
   elif Z==(0,4):want[1]=1
  elif Z==(1,3) and sum(vs)==5:want[1]=2
  got=[r[3][7],r[3][8],f(8),f(9),f(10)]
  # r8 inner-one identity is not used; the expected pair terms do still match.
  valid10=all(v==1 if i==2 else v>=4 for i,v in zip(Z,vs))
  for j in range(5):
   if j==4 and not valid10:continue
   assert s.expand(got[j]-want[j])==0,(Z,vs,j,got[j],want[j])
  M+=1
 print('PASS',N,'all>=2 boundary cases and',M,'unique-one coefficient cases')
if __name__=='__main__':main()
