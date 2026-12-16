# Exact integer barycentric inequalities for balanced multipartite clique-vector hull.
import sys
from fractions import Fraction
from math import lcm

def turan(n,r):
 p=[1]; q,e=divmod(n,r)
 for k in [q+1]*e+[q]*(r-e):
  p=p+[0];p=[p[0]]+[p[i]+k*p[i-1] for i in range(1,len(p))]
 return p

def rows(n,r):
 t=[None]+[turan(n,j) for j in range(1,r+1)]
 R={};P={}
 for j in range(r,1,-1):
  a=[Fraction(0)]*(r+1);a[j]=Fraction(1,t[j][j])
  for k in range(j+1,r+1):
   z=Fraction(t[k][j],t[j][j]);a=[x-z*y for x,y in zip(a,R[k])]
  R[j]=a
  p=[Fraction(0)]*(r+1);p[0]=1
  for k in range(j,r+1):p=[x-y for x,y in zip(p,R[k])]
  P[j]=p
 for j in range(r,1,-1):
  for v in [R[j],P[j]]:
   D=lcm(*(x.denominator for x in v));z=[int(x*D) for x in v]
   assert all(sum(z[k]*((t[q][k] if k<len(t[q]) else 0)) for k in range(r+1))>=0 for q in range(1,r+1))
   assert all(z[k]==0 for k in range(1,j));assert max(abs(x).bit_length() for x in z)<90
   yield z
if __name__=='__main__':
 n,r=map(int,sys.argv[1:]);print('\n'.join(' '.join(map(str,row)) for row in rows(n,r)))
