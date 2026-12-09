from fractions import Fraction as F
from math import comb, factorial
T=('A','B0','B1','X','Y')
C=dict(zip(T,(2,1,4,1,1)))
E={('A','A'),('A','X'),('X','B0'),('B0','B1'),('B0','Y'),('B1','B0'),('Y','A')}

def a(d,s):return F(1,comb(d*s+d-1,d-1))
def step(v,d,s):
 return {y:sum(v[x] for x in T if (x,y) in E)*F(C[y],2)*(a(d,s) if y in ('X','Y') else 1) for y in T}

def bounds(d,L,parity):
 r=(parity-(L+1))%2
 v={'A':F(1),'B0':F(1) if r==0 else F(1,2),'B1':F(1) if r==0 else F(2),'X':F(0),'Y':F(0)}
 u={x:v[x] if x=='A' else F(0) for x in T}
 for s in range(L,-1,-1):v=step(v,d,s);u=step(u,d,s)
 W=sum(v.values());U=sum(u.values())
 q=d-1
 S=F(factorial(q),d**q)*(1+F(1,q-1))
 tail=F(factorial(q),d**q*(q-1)*L**(q-1))
 err=20/(1-4*S)*4*tail/(1-4*tail)
 return U/(W+err),(U+err)/W,W,U,err

if __name__=='__main__':
 for d in (5,6,9,17):
  print('d',d)
  for p in (0,1):print(p,*(float(x) for x in bounds(d,20,p)))
 b0,b1=bounds(5,20,0),bounds(5,20,1)
 assert b0[0]>F(3999,10000) and b0[1]<F(2,5)
 assert b1[0]>F(3335,10000) and b1[1]<F(3336,10000)
 assert b0[-1]==b1[-1]==F(12500,77655753)
 print('separated')
