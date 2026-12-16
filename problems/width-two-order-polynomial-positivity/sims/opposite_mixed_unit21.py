from math import comb, factorial
from fractions import Fraction as F
from itertools import product

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def B(a,b):return F(factorial(a-1)*factorial(b-1),factorial(a+b-1))
def formula(v,w,s,b):
 L=s+w;Q=L+v;R=Q+1;M=Q+2
 D=((v+1)*(w+v)-s*(v-1))*(L+1)+s*v*(v-1)*b
 E=s*(b+2)*(w+v)*(L+1)
 return B(M,b+1)*F(C(L+b,b)*D+C(s+b,b)*E,(L+1)*R*Q)
def rooks(v,w,s,b):
 a=1+v+w;n=a+s+b+1
 h=[C(a,k)*C(b,k)+s*C(a-1,k-1)*C(b,k-1)+(C(a,k)-C(v+1,k))*C(b,k-1)+s*(C(a-1,k-1)-C(v,k-1))*C(b,k-2) for k in range(min(a,s+b+1)+1)]
 return sum((-1)**k*hk*B(n-k,k+1) for k,hk in enumerate(h))
def S(N,p,q):
 return factorial(N-1-q)*factorial(N-1-p)//factorial(N-1-p-q)
def E(N,p,q):return -p*S(N-1,p-1,q)
def H(N,p,q):return -S(N-1,p,q)+p*q*S(N-2,p-1,q-1)
def G(N,p,q):return p*(2*S(N-2,p-1,q)-(p-1)*q*S(N-3,p-2,q-1))
def factorial_eval(v,w,s,b):
 a=1+v+w;n=a+s+b+1
 return F(S(n,a,b)+s*H(n,a-1,b)+E(n,a,b)-E(n,v+1,b)+s*(G(n,a-1,b)-G(n,v,b)),factorial(n))
def rook_dp(v,w,s,b):
 a=1+v+w;d=s+b+1;n=a+d;K=min(a,d)
 prev=[[1]+[0]*K for _ in range(d+1)]
 for i in range(1,a+1):
  row=[[1]+[0]*K]
  for j in range(1,d+1):
   ok=(i==1 and j<=s+b) or (1<i<=1+v and s<j<=s+b) or (i>1+v and j>s)
   row.append([1]+[prev[j][k]+row[-1][k]-prev[j-1][k]+ok*prev[j-1][k-1] for k in range(1,K+1)])
  prev=row
 return sum((-1)**k*h*B(n-k,k+1) for k,h in enumerate(prev[-1]))
if __name__=='__main__':
 count=0
 for v,w,s,b in product(range(2,7),range(1,7),range(1,7),range(1,7)):
  p=(v,w,s,b); assert formula(*p)==rooks(*p)==factorial_eval(*p)==rook_dp(*p);count+=1
 witnesses=[(3,71,286,52),(3,72,286,51),(3,68,287,54),(3,69,287,53),(3,70,287,52),(3,71,287,51),(3,72,287,50),(3,67,288,54),(3,68,288,53),(3,69,288,52),(3,70,288,51)]
 for p in witnesses:assert formula(*p)<0 and formula(*p)==rooks(*p)==factorial_eval(*p)
 p=witnesses[0]
 assert formula(*p)==rook_dp(*p)==F(-35691381853004077871742417202548528601387379,31751085336121313366734610498069906073064959480556350)
 assert formula(2,100,1000,200)<0 and formula(2,100,1000,200)==rooks(2,100,1000,200)
 print('four-way exact comparisons',count,'minimum witnesses',len(witnesses),'all passed')
