from fractions import Fraction as F
from math import comb,factorial,lcm
import json
J=9
N=319
def A(r):
 return [F(factorial(r+1),factorial(r+1-2*j)*factorial(j)) if 2*j<=r+1 else F(0) for j in range(J)]
def D(r):
 a=A(r-1);return [sum(a[k]*2**k*comb(k,j-k) for k in range((j+1)//2,j+1)) for j in range(J)]
def Eprev(a,n):return [F(1)]+[n*a[i-1]/i for i in range(1,J)]
E6=Eprev(A(5),72);E7=Eprev(D(6),126);E8=Eprev(E7,240)
def logcol(a,r):
 l=[F(0)]*J;l[0]=F(r)
 for i in range(1,J):l[i]=i*a[i]-sum(l[j]*a[i-j] for j in range(1,i))
 return l
def invert(a):
 a=[row[:]+[F(i==j) for j in range(J)] for i,row in enumerate(a)]
 for i in range(J):
  k=next(k for k in range(i,J) if a[k][i]);a[k],a[i]=a[i],a[k];t=a[i][i];a[i]=[x/t for x in a[i]]
  for k in range(J):
   if k!=i:
    t=a[k][i];a[k]=[x-t*y for x,y in zip(a[k],a[i])]
 return [r[J:] for r in a]
piv=[logcol(A(r),r) for r in range(1,J+1)]
P=invert([[piv[j][i] for j in range(J)] for i in range(J)])
T=[[sum(comb(j+1,i+1)*P[j][k] for j in range(J)) for k in range(J)] for i in range(J)]
def transform(a,r):
 x=logcol(a,r);return [sum(t*v for t,v in zip(row,x)) for row in T]
cols=[]
for r in range(1,N+1):
 a=transform(A(r),r);assert a==[comb(r,j) for j in range(1,J+1)];cols.append((r,'A',r,a))
 if r>=4:cols.append((2*r-3,'D',r,transform(D(r),r)))
for h,r,a in [(11,6,E6),(17,7,E7),(29,8,E8)]:cols.append((h,'E',r,transform(a,r)))
cols.sort(key=lambda t:(t[0],t[1],t[2]));L=lcm(*(x.denominator for h,f,r,c in cols for x in c));assert L==5624532213300
assert len(cols)==638
print('scale',L)
json.dump([[h,f,r,[int(x*L) for x in c]] for h,f,r,c in cols],open('columns.json','w'))
