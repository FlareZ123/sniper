import sympy as s
from fractions import Fraction as F
from math import factorial, comb
from sympy.polys.rings import ring
from sympy import ZZ
R,b,r=ring('b,r',ZZ)
N=14;T=lambda j:j*(j-1)//2;J=2
while T(J+1)<=N:J+=1
A=[R.one,R.one]+[sum((comb(j,k)*r**((k-1)//2) for k in range(1,j+1,2)),R.zero) for j in range(2,J+1)]
def D(n):return s.prod(A[j]**(n//T(j)) for j in range(2,J+1))
def ratio(n,k):return s.prod(A[j]**(n//T(j)-k//T(j)-(n-k)//T(j)) for j in range(2,J+1))
P=[[R.zero]*(N+1) for _ in range(J+1)]
for j in range(1,J+1):P[j][0]=R.one
B=[R.zero]*(N+1)
for n in range(1,N+1):
 for j in range(2,J+1):
  t=T(j)
  if t<=n:P[1][n]+=(-1)**j*2**t*P[j][n-t]*s.prod(A[i]**(n//T(i)-(n-t)//T(i)-(i<=j)) for i in range(2,J+1))
 for j in range(2,J+1):
  if n+T(j)<=N:P[j][n]=sum((P[1][k]*P[j-1][n-k]*ratio(n,k) for k in range(n+1)),R.zero)
 B[n]=factorial(n)*P[1][n]+sum(((b*k-n-k)*P[1][k]*B[n-k]*(factorial(n-1)//factorial(n-k))*ratio(n,k) for k in range(1,n)),R.zero)
G={}
for n in [7,11,14]:
 f=B[n].as_expr();fs=s.factor_list(f);print(n,[(str(g)[:120],e) for g,e in fs[1]],flush=True)
 assert fs[0]>0 and len(fs[1])==1 and fs[1][0][1]==1
 g=R.from_expr(fs[1][0][0]);assert fs[0]*g==B[n];G[n]=g
 print('terms',len(g),'degrees',g.degree(b),g.degree(r),'l1',sum(abs(int(x)) for x in g.values()),flush=True)

def val(g,x,y):return sum(F(int(c))*x**i*y**j for (i,j),c in g.items())
def enclosure(g,x0,x1,y0,y1):
 l=h=F(0)
 for (i,j),c in g.items():
  c=int(c);a=c*x0**i*y0**j;d=c*x1**i*y1**j;l+=min(a,d);h+=max(a,d)
 return l,h

def rr(q):return ((1-q)/(1+q))**2
x0,x1=F(74,100),F(76,100);y0,y1=rr(F(875,1000)),rr(F(870,1000))
assert val(G[7],F(3,4),y1)<0
bounds={7:(4,5),11:(12,15),14:(21,26)}
for n,g in G.items():
 assert val(g,x0,y1)<0<val(g,x1,y0)
 p=enclosure(g.diff(b),x0,x1,y0,y1);q=enclosure(g.diff(r),x0,x1,y0,y1)
 assert p[0]>0 and q[0]>0
 lo,hi=bounds[n];assert lo*p[1]<q[0] and q[1]<hi*p[0]
 print('PASS derivative bounds',n,lo,hi,flush=True)
def root_interval(n,q):
 y=rr(q);g=G[n];l,h=x0,x1
 for _ in range(40):
  m=(l+h)/2
  if val(g,m,y)<0:l=m
  else:h=m
 return l,h
for q,n,m in [(F(8723,10000),7,11),(F(8724,10000),11,7),(F(8739,10000),11,14),(F(8740,10000),14,11)]:
 assert root_interval(n,q)[0]>root_interval(m,q)[1]
 print('PASS root ordering',q,n,m,flush=True)
print('ALL PASS third and fourth finite switches',flush=True)
