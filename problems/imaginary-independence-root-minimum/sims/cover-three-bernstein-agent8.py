#!/usr/bin/env python3
# Exact rational Bernstein certificates for normalized imaginary-axis terms.
from math import comb
from fractions import Fraction as F

def controls(s,a,c):
 b=[]
 for k in range(a+1):
  j=2*k-s
  val=(-1)**(j+k)*comb(a,j) if 0<=j<=a else 0
  b.append(F(1)+F(c*val,comb(a,k)))
 return b

def certify(b,depth=0):
 if min(b)>=0:return (1,depth)
 assert depth<24, (depth,b)
 # exact midpoint de Casteljau subdivision
 l=[b[0]];r=[b[-1]]
 while len(b)>1:
  b=[(u+v)/2 for u,v in zip(b,b[1:])];l.append(b[0]);r.append(b[-1])
 n,d=certify(l,depth+1);m,e=certify(r[::-1],depth+1)
 return n+m,max(d,e)

def check(s,lo,hi,c):
 total=0;deep=0
 for a in range(lo,hi+1):
  n,d=certify(controls(s,a,c));total+=n;deep=max(deep,d)
 print('s=%d a=%d..%d bound=-1/%d leaves=%d maxdepth=%d'%(s,lo,hi,c,total,deep))

if __name__=='__main__':
 check(1,1,35,6);check(1,1,3,16)
 check(2,2,15,8);check(2,3,27,14)
 check(3,3,3,4);check(3,4,12,9)

def bareiss(a):
 a=[row[:] for row in a];n=len(a);sign=1;old=1
 for k in range(n-1):
  if a[k][k]==0:
   i=next((i for i in range(k+1,n) if a[i][k]),None)
   if i is None:return 0
   a[k],a[i]=a[i],a[k];sign=-sign
  pivot=a[k][k]
  for i in range(k+1,n):
   for j in range(k+1,n):
    z=a[i][j]*pivot-a[i][k]*a[k][j];assert z%old==0;a[i][j]=z//old
   a[i][k]=0
  old=pivot
 return sign*a[-1][-1]

def verify_witnesses():
 # 13-vertex witness: enumerate clique subsets of H directly.
 adj=[0]*13
 def edge(i,j):adj[i]|=1<<j;adj[j]|=1<<i
 for i in range(8):
  for j in range(i):edge(i,j)
 for i in (8,9):
  for j in (10,11,12):edge(i,j)
 for i,row in enumerate(((0,1),(2,3),(4,5),(6,7),(6,7)),8):
  for j in row:edge(i,j)
 c=[0]*14;clique=[False]*(1<<13);clique[0]=True;c[0]=1
 for m in range(1,1<<13):
  b=m&-m;i=b.bit_length()-1;rest=m-b
  clique[m]=clique[rest] and rest&adj[i]==rest
  if clique[m]:c[m.bit_count()]+=1
 while c[-1]==0:c.pop()
 assert c==[1,13,44,61,70,56,28,8,1]
 assert sum((-1)**j*v for j,v in enumerate(c[::2]))==0
 assert sum((-1)**j*v for j,v in enumerate(c[1::2]))==0
 print('13-vertex witness',c)
 # Bipartite 16-vertex instability witness: four cover vertices, twelve
 # independent core vertices with the indicated nonempty neighbor masks.
 cnt=[0,0,2,1,0,1,1,0,1,2,0,1,2,0,1];r=sum(cnt)
 p=[comb(r,k) for k in range(r+1)]
 for m in range(1,16):
  a=sum(cnt[j-1] for j in range(1,16) if j&m);k=m.bit_count();assert a>=k
  for j in range(r-a+1):p[j+k]+=comb(r-a,j)
 assert p==[1,16,92,274,541,812,928,792,495,220,66,12,1]
 q=p[::-1];H=[[q[2*j-i+1] if 0<=2*j-i+1<len(q) else 0 for j in range(r-1)]for i in range(r-1)]
 d=bareiss(H);assert d==-25461860821345344
 print('16-vertex tau=4 instability witness',p,'Hurwitz minor',d)

if __name__=='__main__':verify_witnesses()
