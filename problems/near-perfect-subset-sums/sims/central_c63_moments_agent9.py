import sys
import numpy as np
from math import comb
q=21; p=3; r=32
N=comb(64,32)
n=np.array([4]+[3]*20)
# CRT state j has j mod21 = low quotient sum; j mod9 = sum low digits.
low=np.array([next(j for j in range(i,63,21) if j%9==i%3) for i in range(q)])
print('low labels',low, 'N/63 mod3',N//63%3)
P=np.zeros((r+1,63),dtype=np.int64);P[0,0]=1
for i in range(q):
 for _ in range(n[i]):
  P[1:] = (P[1:]+np.roll(P[:-1],low[i],axis=1))%3
Y=np.array([j%21 for j in range(63)])
carry=np.array([j%9//3 for j in range(63)])
def moments(v,k=0):
 return np.array([sum(v[Y==y]*carry[Y==y]**k) for y in range(q)],dtype=np.int64)%3
def remove(P,i):
 R=np.zeros_like(P);R[0]=P[0]
 for k in range(1,len(P)):
  R[k]=(P[k]-np.roll(R[k-1],low[i]))%3
 return R
C0=moments(P[r],1);C2=moments(P[r],2)
D1=np.zeros((q,q),dtype=np.int64);C1=D1.copy();D2=np.zeros((q,q,q),dtype=np.int64)
for i in range(q):
 R=remove(P,i); v=np.roll(R[r-1],low[i]);D1[:,i]=moments(v);C1[:,i]=moments(v,1)
 for j in range(i,q):
  S=remove(R,j);v=np.roll(S[r-2],low[i]+low[j]);D2[:,i,j]=D2[:,j,i]=moments(v)
E=(D1-np.diagonal(D2,axis1=1,axis2=2))%3
M=np.array([[int(i%3==u) for i in range(q)] for u in range(3)])
A=np.concatenate([D1,M]);B=np.concatenate([E,M]);b=np.concatenate([-C0,[0]*3])%3
rhs2=np.concatenate([(2*(N//63)-C2)%3,[2]*3])%3
def reduce(A):
 A=A.copy()%3; m,n=A.shape; L=np.eye(m,dtype=np.int64); piv=[];k=0
 for j in range(n):
  x=next((x for x in range(k,m) if A[x,j]),None)
  if x is None:continue
  A[[k,x]]=A[[x,k]];L[[k,x]]=L[[x,k]]
  a=A[k,j];A[k]=a*A[k]%3;L[k]=a*L[k]%3
  for x in range(m):
   if x!=k:
    a=A[x,j];A[x]=(A[x]-a*A[k])%3;L[x]=(L[x]-a*L[k])%3
  piv.append(j);k+=1
 return A,L,piv
R,L,piv=reduce(A);R2,L2,piv2=reduce(B);b=L@b%3
print('rank',len(piv),len(piv2),'first consistency',b[len(piv):]); print('T piv',piv,'U piv',piv2)
assert piv==piv2==list(range(12)) and not any(b[12:])
assert np.array_equal(R[:12,:12],np.eye(12,dtype=np.int64))
assert np.array_equal(R2[:12,:12],np.eye(12,dtype=np.int64))
for i in range(12):
 for j in range(12,21):
  if (i%3==0)!=(j%3==0): assert R2[i,j]==0
Q=np.einsum('xy,yij->xij',L2[:,:q],D2)%3
Lin=(-2*L2[:,:q]@C1)%3
Const=L2@rhs2%3
with open(sys.argv[1] if len(sys.argv)>1 else 'c63_data.h','w') as f:
 def arr(name,a):
  a=np.asarray(a,dtype=int)
  shape=''.join(f'[{x}]' for x in a.shape)
  data=str(a.tolist()).replace('[','{').replace(']','}')
  f.write(f'const int {name}{shape}={data};\n')
 arr('n',n);arr('low',low);arr('Tmat',R[:len(piv)]);arr('Tb',b[:len(piv)]);arr('Tp',piv);arr('Umat',R2[:len(piv2)]);arr('Up',piv2);arr('Q',Q);arr('Lin',Lin);arr('Const',Const)
