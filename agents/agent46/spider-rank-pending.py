from itertools import combinations
from math import gcd
import numpy as np
MOD=1000000007

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

def sub(a,b):
 c=[0]*max(len(a),len(b))
 for i,x in enumerate(a):c[i]+=x
 for i,x in enumerate(b):c[i]-=x
 return c

def prod(ps):
 a=[1]
 for p in ps:a=mul(a,p)
 return a

def cols(m,arms):
 t=sum(arms);Q=prod([[1]*(a+1) for a in arms]);R=list(range(1,m+1))+[1]
 C=[]
 for i in range(1,(m+1)//2+1):
  P=[0]+mul([1]*i,[1]*(m+1-i));C.append(mul(sub([1],Q),P))
 for h,a in enumerate(arms):
  Qout=prod([[1]*(b+1) for k,b in enumerate(arms) if k!=h])
  for j in range(1,a+1):
   H=mul([1]*j,Qout);E=[0]+mul([1]*j,[1]*(a+1-j))
   C.append(sub(E,[0]+mul(R,H)))
 return [c+[0]*(m+t+1-len(c)) for c in C]

def rank(C):
 a=np.array(C,dtype=np.int64)%MOD;n,m=a.shape;k=0
 for j in range(m):
  ix=np.flatnonzero(a[k:,j])
  if len(ix)==0:continue
  i=k+int(ix[0]);a[[i,k]]=a[[k,i]];a[k,j:]=a[k,j:]*pow(int(a[k,j]),-1,MOD)%MOD
  if k+1<n:a[k+1:,j:]=(a[k+1:,j:]-a[k+1:,j:j+1]*a[k:k+1,j:])%MOD
  k+=1
  if k==n:return k
 return k
if __name__=='__main__':
 combos=[a for k in range(1,6) for a in combinations(range(1,10),k) if sum(a)<=24 and all(gcd(i+1,j+1)<=2 for i,j in combinations(a,2))]
 n=0;bad=[]
 for arms in combos:
  for m in range(4,26):
   C=cols(m,arms);r=rank(C);n+=1
   if r!=len(C):
    bad.append((m,arms,r,len(C)));print('BAD',bad[-1],flush=True)
 assert not bad
 print('tested',n,'combos',len(combos),'bad',len(bad),'PASS')
