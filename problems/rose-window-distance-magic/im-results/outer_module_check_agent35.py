"""Finite modular diagnostics for the outer signed-cover theorem; no floating point."""
from itertools import product
from math import gcd,lcm
from random import Random
import numpy as np
H1=((-1,-1,1,-1),(1,-1,1,1),(-1,-1,-1,1),(1,-1,-1,-1))
H2=((-1,1,-1,1),(-1,-1,-1,-1),(1,1,-1,-1),(-1,1,1,-1))
def frames(u):
 return (tuple(2*x for x in u),)+tuple(tuple(sum(a*b for a,b in zip(row,u)) for row in H) for H in (H1,H2))
def valid(u,s):
 return sum(x%2 for x in u)==1+2*s and any(u[i]%2==u[i+1]%2==s for i in [0,2]) and all(len(set(map(abs,f)))==4 and min(map(abs,f))>0 for f in frames(u))
def Jval(u,v):
 def pairs(w):
  if w[0]%2!=w[1]%2:w=w[2:]+w[:2]
  return w
 a,b,c,d=pairs(u);e,f,g,h=pairs(v)
 q=[]
 for s,t in product((-1,1),repeat=2):
  x=gcd(c,d,g,h,a+s*b,e+t*f)
  while x%2==0:x//=2
  q.append(x)
 return lcm(*q)
def column_matrix(u,v,P,h):
 F=frames(u)+frames(v); A=np.zeros((2*P+6,12*P),dtype=np.int64)
 for t,f in enumerate(F):
  p=f[0]%2
  for b in range(P):
   for o in range(2):
    col=2*(t*P+b)+o
    A[2*P+t,col]=1
    for i,a in enumerate(f):
     for s in (-1,1):A[P*((i//2)^o)+(b+(s*a-p)//2)%P,col]+=1
 target=np.zeros(2*P+6,dtype=np.int64)
 for j in range(24*h):target[j%P]+=1;target[P+j%P]+=1
 target[-6:]=h
 return A,target
def membership(A,b,mod):
 A=A.copy()%mod;b=b.copy()%mod
 while len(b):
  piv=None
  p=1
  while p<mod:
   idx=np.argwhere((A%(2*p))==p)
   if len(idx):piv=tuple(idx[0]);break
   p*=2
  if piv is None:return not np.any(b)
  i,j=piv
  if i:A[[0,i]]=A[[i,0]];b[[0,i]]=b[[i,0]]
  if j:A[:,[0,j]]=A[:,[j,0]]
  u=pow(int(A[0,0]//p),-1,mod)
  A[0]=A[0]*u%mod;b[0]=b[0]*u%mod
  assert A[0,0]==p and np.all(A%p==0)
  if b[0]%p:return False
  m=A[1:,0]//p
  A=(A[1:,1:]-m[:,None]*A[0,1:])%mod
  b=(b[1:]-m*b[0])%mod
 return True
def mod_test():
 R=Random(35);pairs=[]
 while len(pairs)<48:
  u=tuple(R.randint(-24,24) for _ in range(4));v=tuple(R.randint(-24,24) for _ in range(4))
  if valid(u,0) and valid(v,1) and gcd(*u,*v)==1 and Jval(u,v)==1:pairs.append((u,v))
 for j in (3,5,7):
  for off in (0,2,4,6):
   u=(2,2+2*j+off*j,6*j,11*j);v=(1,1+4*j,8*j,15*j)
   if valid(u,0) and valid(v,1) and gcd(*u,*v)==1 and Jval(u,v)>1:pairs.append((u,v))
 checks=0;badnorm=0;badJ=0;pos=0
 for u,v in pairs:
  J=Jval(u,v);nrm=sum(x*x for x in u+v)%8==0
  P=8*J
  for h in (1,3,5):
   A,b=column_matrix(u,v,P,h)
   yes=membership(A,b,64)
   pred=nrm and 3*h%J==0
   assert yes==pred,(u,v,J,nrm,h,yes,pred)
   checks+=1;pos+=pred;badnorm+=not nrm;badJ+=3*h%J!=0
 print('mod64 periodic tests',checks,'positive',pos,'bad norm',badnorm,'bad J',badJ)
def weight_test():
 W=((9,0,13,8,9,8,13,0),(5,8,1,8,5,0,1,0))
 n=0
 for u in product(range(16),repeat=4):
  if sum(x%2 for x in u) not in (1,3):continue
  k=sum(W[i//2][((sign*a-f[0]%2)//2)%8] for f in frames(u) for i,a in enumerate(f) for sign in (-1,1))%16
  assert k==(2*sum(x*x for x in u)+12)%16
  n+=1
 print('folded weight simplification',n)
def outer_graph(u,v):
 moves=[]
 for f in frames(u)+frames(v):
  D=max(map(abs,f))
  for o in range(2):
   moves.append(sum(1<<(2*((D+s*a)//2)+(i//2^o)) for i,a in enumerate(f) for s in (-1,1)))
 seen={0};todo=[0];edges=returns=0
 while todo:
  x=todo.pop();p=1 if x&1 else 0
  for y in moves:
   if y&(1<<p) and not x&y:
    z=x|y
    while z&3==3:z>>=2
    edges+=1;returns+=z==0
    if z not in seen:seen.add(z);todo.append(z)
 return len(seen),edges,returns
def hole_test():
 u=(-10,8,3,-6);v=(-7,10,-1,3)
 assert valid(u,0) and valid(v,1) and gcd(*u,*v)==1 and Jval(u,v)==1 and sum(x*x for x in u+v)%8==0
 q=outer_graph(u,v)
 assert q==(35,34,0)
 print('norm-compatible hole',u,v,'D',max(abs(x) for f in frames(u)+frames(v) for x in f),'graph',q)
if __name__=='__main__':
 mod_test();weight_test();hole_test();print('PASS')
