"""Exact simple-double-root certificates for the all-characteristic asymptotic.
Run with Python 3 and SymPy. Deterministic; no random search.
"""
import itertools
from math import prod
import sympy as S
class F:
 def __init__(self,p,mod=()):
  self.p=p;self.mod=mod;self.k=k=len(mod) or 1;self.q=q=p**k
  self.a=[[0]*q for _ in range(q)];self.m=[[0]*q for _ in range(q)];self.neg=[0]*q;self.iv=[0]*q
  dig=lambda n:[n//p**i%p for i in range(k)]
  enc=lambda v:sum((v[i]%p)*p**i for i in range(k))
  for i in range(q):
   x=dig(i);self.neg[i]=enc([-j for j in x])
   for j in range(q):
    y=dig(j);self.a[i][j]=enc([u+v for u,v in zip(x,y)]);z=[0]*(2*k-1)
    for u in range(k):
     for v in range(k):z[u+v]+=x[u]*y[v]
    for u in reversed(range(k,2*k-1)):
     for v in range(k):z[u-k+v]-=(z[u]%p)*mod[v]
    self.m[i][j]=enc(z[:k])
    if self.m[i][j]==1:self.iv[i]=j
  assert all(self.iv[1:]);self.sub=[[self.a[i][self.neg[j]] for j in range(q)] for i in range(q)]
 def sum(self,xs):
  z=0
  for x in xs:z=self.a[z][x]
  return z
 def mm(self,A,B):return [[self.sum(self.m[x][y] for x,y in zip(row,col)) for col in zip(*B)] for row in A]
 def inverse(self,A):
  n=len(A);B=[r[:]+[int(i==j) for j in range(n)] for i,r in enumerate(A)]
  for j in range(n):
   i=next((i for i in range(j,n) if B[i][j]),None)
   if i is None:return
   B[i],B[j]=B[j],B[i];B[j]=[self.m[v][self.iv[B[j][j]]] for v in B[j]]
   for i in range(n):
    if i!=j:
     c=B[i][j];B[i]=[self.sub[u][self.m[c][v]] for u,v in zip(B[i],B[j])]
  return [r[n:] for r in B]
 def cross(self,A,B):return [self.sub[self.m[A[(i+1)%3]][B[(i+2)%3]]][self.m[A[(i+2)%3]][B[(i+1)%3]]] for i in range(3)]
 def pmul(self,A,B):
  c=[0]*(len(A)+len(B)-1)
  for i,a in enumerate(A):
   for j,b in enumerate(B):c[i+j]=self.a[c[i+j]][self.m[a][b]]
  return c
 def padd(self,A,B):return [self.a[a][b] for a,b in itertools.zip_longest(A,B,fillvalue=0)]
 def psub(self,A,B):return self.padd(A,[self.neg[b] for b in B])
 def rem(self,A,B):
  A=A[:]
  while A and not A[-1]:A.pop()
  B=B[:]
  while B and not B[-1]:B.pop()
  assert B
  while len(A)>=len(B):
   c=self.m[A[-1]][self.iv[B[-1]]];d=len(A)-len(B)
   for j,b in enumerate(B):A[d+j]=self.sub[A[d+j]][self.m[c][b]]
   while A and not A[-1]:A.pop()
  return A
 def gcd(self,A,B):
  while B and not B[-1]:B=B[:-1]
  while B:A,B=B,self.rem(A,B)
  return A
 def tangent(self,A):
  for (a,b),(c,d),(e,f) in itertools.combinations(A,3):
   if self.m[self.sub[c][a]][self.sub[f][b]]==self.m[self.sub[e][a]][self.sub[d][b]]:return
  M=[[1]*6,[a for a,b in A],[b for a,b in A],[self.m[a][a] for a,b in A],[self.m[a][b] for a,b in A],[self.m[b][b] for a,b in A]]
  inv=self.inverse(M)
  if inv is None:return
  J=[r[3:] for r in inv];r=[[1,0,0],[0,self.neg[1],0],[0,0,1]];z=self.mm(J,r)
  v=[[self.sum(self.m[M[k][i]][j] for i,j in enumerate(co)) for co in zip(*[self.pmul([b,a],zi) for (a,b),zi in zip(A,z)])] for k in range(3,6)]
  h=[self.psub(self.pmul(r[(i+1)%3],v[(i+2)%3]),self.pmul(r[(i+2)%3],v[(i+1)%3])) for i in range(3)]
  ell=self.cross([a[0] for a in h],[a[1] for a in h]);P=self.mm([ell],h)[0]
  assert P[:2]==[0,0]
  if not(P[2] and P[5]):return
  R=P[2:];der=[self.m[R[i]][i%self.p] for i in range(1,len(R))]
  if len(self.gcd(R,der))!=1:return
  return P,ell,h

def integer_witness():
 x=S.Symbol('x');A=[(0,0),(1,0),(0,1),(-1,-1),(2,1),(4,-1)]
 ds=[(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]) for a,b,c in itertools.combinations(A,3)]
 M=S.Matrix([[1]*6,[a for a,b in A],[b for a,b in A],[a*a for a,b in A],[a*b for a,b in A],[b*b for a,b in A]])
 assert M.det()==-60
 r=S.Matrix([1,-x,x*x]);v=M[3:6,:]*S.diag(*[a*x+b for a,b in A])*M.adjugate()[:,3:6]*r
 h=r.cross(v).applyfunc(S.expand);ell=h.subs(x,0).cross(h.diff(x).subs(x,0))
 P=S.Poly(S.expand(ell.dot(h)),x);assert P.degree()==5 and P.nth(0)==P.nth(1)==0
 R=S.Poly(S.expand(P.as_expr()/x**2),x)
 assert R.as_expr()==-128000*x**3-480000*x**2-96000*x+128000
 assert R.discriminant()==2**32*3**6*5**12*7**2
 bad=abs(int(prod(ds)*M.det()*P.nth(2)*P.nth(5)*R.discriminant()))
 for p in (2,3,5,7):
  while bad%p==0:bad//=p
 assert bad==1
 print('integer witness: excludes only p=2,3,5,7; residual cubic',R.as_expr())

if __name__=='__main__':
 integer_witness()
 for p,mod,A,P in [
 (2,(1,1,0),[(4,2),(1,4),(7,3)],[0,0,1,4,7,2]),
 (3,(1,0),[(1,6),(5,6),(7,4)],[0,0,7,7,3,8]),
 (5,(2,0),[(2,16),(9,10),(4,19)],[0,0,17,9,17,17]),
 (7,(),[(6,4),(6,5),(1,1)],[0,0,3,6,5,6])]:
  f=F(p,mod);r=f.tangent([(0,0),(1,0),(0,1)]+A)
  assert r and r[0]==P
  print('p',p,'q',f.q,'mod',mod,'P',P,'PASS')
