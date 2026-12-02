"""Exact independent certificate for mu(5,5)=126 from Coulter--Kosick's presemifield."""
from itertools import product
P=5;N=5;Q=P**N
B=[P**i for i in range(N)]
D=[tuple(a//b%P for b in B) for a in range(Q)]
def enc(v):return sum((int(c)%P)*b for c,b in zip(v,B))
def add(a,b):return enc(x+y for x,y in zip(D[a],D[b]))
def scale(a,c):return enc(c*x for x in D[a])
def mul(a,b):
 c=[0]*9
 for i,j in product(range(5),repeat=2):c[i+j]+=D[a][i]*D[b][j]
 for i in range(8,4,-1):
  c[i-4]+=c[i];c[i-5]-=c[i]
 return enc(c[:5])
def power(a,e):
 r=1
 while e:
  if e&1:r=mul(r,a)
  a=mul(a,a);e//=2
 return r
def rank(rows):
 A=[list(v) for v in rows];r=0
 for j in range(len(A[0])):
  k=next((k for k in range(r,len(A)) if A[k][j]%5),None)
  if k is None:continue
  A[r],A[k]=A[k],A[r];v=pow(A[r][j]%5,-1,5);A[r]=[v*x%5 for x in A[r]]
  for i in range(r+1,len(A)):
   v=A[i][j];A[i]=[(a-v*b)%5 for a,b in zip(A[i],A[r])]
  r+=1
 return r
assert all(power(a,Q-1)==1 for a in range(1,Q))
t=[add(power(a,5),scale(a,-1)) for a in range(Q)]
L=[add(add(power(a,125),power(a,25)),add(scale(power(a,5),2),scale(a,3))) for a in range(Q)]
def star(a,b):return add(mul(a,b),scale(L[mul(t[a],t[b])],2))
for a in range(1,Q):assert rank([D[star(a,b)] for b in B])==5, a
C=(5,28); D0=(238,686); E=(2307,2535)
for U in (C,D0,E):assert rank([D[u] for u in U])==2
spanE={add(scale(E[0],x),scale(E[1],y)):(x,y) for x,y in product(range(5),repeat=2)}
assert len(spanE)==25
for a,b in product(C,D0):
 c=star(a,b);assert c in spanE;print('product',a,b,c,'coords',spanE[c])
span=lambda U:[add(scale(U[0],x),scale(U[1],y)) for x,y in product(range(5),repeat=2)]
for a in span(C):
 for b in span(D0):assert star(a,b) in spanE and (star(a,b)!=0)==bool(a and b)
print('PASS: 3124 nonsingular matrices, C*D0 contained in 2-space E; mu(5,5)=126')
