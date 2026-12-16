from math import comb,factorial
from itertools import combinations

def Vmat(N,M,x,z,a=1,c=1):
 V=[[x**i for i in range(N+M+1)]]
 for m in range(1,M+1):
  prev=V[-1];n=len(prev)-1
  R=[0]*n
  for i in range(n):
   R[i]=prev[i+1]+(a*(i+c)*R[i-1] if i else 0)
  V.append([sum(comb(i,j)*z**(i-j)*R[j] for j in range(i+1)) for i in range(n)])
 return list(zip(*V))[:N+1]

def det(A):
 A=[list(r) for r in A];n=len(A);prev=1;sgn=1
 for k in range(n-1):
  if not A[k][k]:
   j=next((j for j in range(k+1,n) if A[j][k]),None)
   if j is None:return 0
   A[k],A[j]=A[j],A[k];sgn=-sgn
  p=A[k][k]
  for i in range(k+1,n):
   for j in range(k+1,n):
    z=A[i][j]*p-A[i][k]*A[k][j];A[i][j]=z//prev;assert z%prev==0
  prev=p
 return sgn*A[-1][-1]

def test(N=6,M=5,R=4,c=1):
 V1=Vmat(N,M,1,1,c=c);bnd=factorial(R)*max(max(v) for v in V1)**R;k=bnd.bit_length()+2
 D=R*(N+M);B=1<<k;V=Vmat(N,M,B,B**(D+1),c=c)
 for r in range(1,R+1):
  ct=0
  for I in combinations(range(N+1),r):
   for J in combinations(range(M+1),r):
    d=det([[V[i][j] for j in J] for i in I]);p=0
    while d:
     q=d&(B-1);d>>=k
     if q>=B//2:q-=B;d+=1
     if q<0:print('NEG',c,r,I,J,'x',p%(D+1),'z',p//(D+1),'coef',q);return
     p+=1
    ct+=1
  print('PASS',c,r,ct,flush=True)
if __name__=='__main__':test()
