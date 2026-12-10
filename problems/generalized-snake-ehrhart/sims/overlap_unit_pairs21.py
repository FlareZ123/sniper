from math import comb, factorial
from fractions import Fraction as F
from itertools import product
from functools import lru_cache

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def B(a,b):return F(factorial(a-1)*factorial(b-1),factorial(a+b-1))
def beta(u,v,w,s,b,z):
 M=u+v+w+s+z
 return sum((-1)**(h+l)*C(s+j-1,j)*C(z+b-j-1,b-j)*C(s,h)*C(u+j,u-h)*C(z,l)*C(w+b-j,w-l)*B(M-h-l,b+h+l+1) for j in range(b+1) for h in range(min(s,u)+1) for l in range(min(z,w)+1))
def rook(u,v,w,s,b,z):
 a=u+v+w;d=s+b+z;n=a+d;K=min(a,d)
 prev=[[1]+[0]*K for _ in range(d+1)]
 for i in range(1,a+1):
  row=[[1]+[0]*K]
  for j in range(1,d+1):
   ok=(i<=u and j<=s+b) or (u<i<=u+v and s<j<=s+b) or (i>u+v and j>s)
   row.append([1]+[prev[j][k]+row[-1][k]-prev[j-1][k]+ok*prev[j-1][k-1] for k in range(1,K+1)])
  prev=row
 return sum((-1)**k*h*B(n-k,k+1) for k,h in enumerate(prev[-1]))
def arms1(v,s,b,z):
 S=s+z;M=S+v+2
 D=S*(S+1)*(S+v)*(S+v+1)
 A=(b+1)*(v+1)*S*(S+1)*(S+v)+s*z*((v*v-v)*b*b-v*(4*S+v+3)*b+2*S*(S+1))
 return F(A,D)*C(S+b-1,b)*B(M,b+1)
def ends1(u,v,w,b):
 L=u+w;Q=L+v;R=Q+1;M=Q+2
 A00=C(L+b+1,b)
 return B(M,b+1)*(F(A00*v*(v-1),R*Q)+F(b+1,R)*(C(u+b+1,b+1)*F(Q-u,Q)+C(w+b+1,b+1)*F(Q-w,Q)))
if __name__=='__main__':
 count=[0,0]
 for v,s,b,z in product(range(1,7),range(1,7),range(7),range(1,7)):
  a=arms1(v,s,b,z);assert a>0 and a==beta(1,v,1,s,b,z)==rook(1,v,1,s,b,z);count[0]+=1
 for u,v,w,b in product(range(1,7),range(1,7),range(1,7),range(7)):
  a=ends1(u,v,w,b);assert a>0 and a==beta(u,v,w,1,b,1)==rook(u,v,w,1,b,1);count[1]+=1
 print('Exact closed-form / beta / independent rook comparisons:',count)
