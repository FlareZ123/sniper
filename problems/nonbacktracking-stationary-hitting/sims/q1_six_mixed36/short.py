from fractions import Fraction as F
from count import h,phi
from gate import run
from itertools import permutations, product
from collections import Counter
from functools import lru_cache

def inv(A):
 n=len(A); U=[list(row)+[F(int(i==j)) for j in range(n)] for i,row in enumerate(A)]
 for i in range(n):
  k=next(k for k in range(i,n) if U[k][i]);U[i],U[k]=U[k],U[i];p=U[i][i];U[i]=[x/p for x in U[i]]
  for k in range(n):
   if k==i or not U[k][i]:continue
   p=U[k][i];U[k]=[x-p*y for x,y in zip(U[k],U[i])]
 return [row[n:] for row in U]

@lru_cache(None)
def perms(b):
 blocks=[[i for i in range(6) if b[i]==r] for r in sorted(set(b))]
 return [tuple(i for block in p for i in block) for p in product(*(list(permutations(block)) for block in blocks))]

def canonical(b,w,l):
 key=tuple(w[i][j]*3+l[i][j] for i in range(6) for j in range(i+1,6))
 return all(key<=tuple(w[p[i]][p[j]]*3+l[p[i]][p[j]] for i in range(6) for j in range(i+1,6)) for p in perms(b))

def short_gate(d,b,w,l,M):
 a=F(1,d);R=[1-a-F(1,x) for x in b];c=[1/r for r in R];C=sum(c)
 left=[b[i]-1-sum(w[i]) for i in range(6)];s=[left[i]*h(b[i],3) for i in range(6)];S=sum(s)
 A=[[F(0) for _ in range(6)] for i in range(6)]
 for i in range(6):
  A[i][i]=c[i]+sum(w[i][j]*h(b[i],b[j]) for j in range(6) if w[i][j])+s[i]
  for j in range(6):
   if i!=j and w[i][j]:A[i][j]=-w[i][j]*h(b[i],b[j])
 if S:
  for i in range(6):
   for j in range(6):A[i][j]-=s[i]*s[j]/S
 Q=inv(A)
 lengths=6+sum(w[i][j]*l[i][j] for i in range(6) for j in range(i+1,6))+sum(left)
 emax=F(6,d*lengths)
 for i in range(6):
  emax=min(emax,(R[i]*(1-R[i])-Q[i][i])/R[i])
  for j in range(i+1,6):
   if w[i][j]:
    rij=1-F(1,b[i])-F(1,b[j]);emax=min(emax,(rij*(1-rij)-Q[i][i]-Q[j][j]+2*Q[i][j])/(rij*l[i][j]))
 if emax<=0:return False
 if M is not None:
  es=[F(1,m) for m in M if F(1,m)<=emax]
  if not es:return False
 else:es=None
 def chk(lo,hi):
  for i in range(6):
   di=R[i]*(1-R[i]-lo)-Q[i][i]
   if di<0:return False
   for j in range(i+1,6):
    if not w[i][j]:continue
    dj=R[j]*(1-R[j]-lo)-Q[j][j]
    if dj<0:return False
    rij=1-F(1,b[i])-F(1,b[j]);g=(R[i]*(1-R[i])+R[j]*(1-R[j])-rij*(1-rij))/2-Q[i][j];k=(rij*l[i][j]-R[i]-R[j])/2
    x,y=sorted((g+k*lo,g+k*hi));v=F(0) if x<=0<=y else min(abs(x),abs(y))
    if v*v>di*dj:return False
  return True
 if es is not None:return any(chk(e,e) for e in es)
 return any(chk(emax*k/8,emax*(k+1)/8) for k in range(8))

if __name__=='__main__':
 import sys
 for d in map(int,sys.argv[1:]):
  s=run(d);can=[x for x in s if canonical(*x[:3])];res=[x for x in can if short_gate(d,*x)];print('short',d,len(can),len(res),Counter(x[0] for x in res),flush=True)
  if len(res)<20:
   for x in res:print(x,flush=True)
