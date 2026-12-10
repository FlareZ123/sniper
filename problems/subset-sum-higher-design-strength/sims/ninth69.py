from mixed69 import *
from math import lcm,prod

def ninthvec(r,t,high):
 v=[0]*9
 for i in [1,2,4,5,7,8]:
  if (i>r)!=high:continue
  u=(r-i)%9
  if u==8:continue
  for j in range(u+1):v[(pow(i,-1,9)*(t-j))%9]+=1
 return tuple(v[i]-v[i%3+6] for i in range(6))

def gen9():
 for m in range(5,4096,2):
  n=9*m
  if len(factor(n))<2:continue
  for k in range(20,(n-3)//2+1,3):
   if m>=256 and k//9>=8:continue
   yield m,k

def low9(m,k):
 s,r=divmod(k,9)
 A=C(m-2,s);B=C(m-2,s-1)
 return A+B if r in [2,5] else 3*A

def scalar9(m,k):
 n=9*m
 elist=[q for q in divisors(n) if q>=45 and q%9==0]
 K=max(sum(coeff(n,q,k-i) for i in range(1,min(q-1,k)+1) if gcd(i,q)==1) for q in elist)
 Q=[q for q in divisors(n) if q>9 and q%9==0 and q//9<=k]
 J=(n-1)*max((coeff(n,q,k-q//9) for q in Q),default=0)
 return J,K

def exact9(n,k,G):
 E=lcm(*G)
 K=sum(coeff(n,E,k-i) for i in range(1,min(E-1,k)+1) if gcd(i,E)==1)
 X=[z for z in G if z%3==0];Y=[z for z in G if z%3!=0]
 assert len(X)==1 and X[0]>=9
 E3=X[0];f=E//E3;A={}
 for d in divisors(f):
  m=prod(gcd(d,z) for z in Y)
  A[d]=m-sum(v for e,v in A.items() if d%e==0)
 J=0
 q3=9
 while q3<=E3:
  R=q3//9
  for d,t in A.items():
   q=q3*d
   if q>9 and t:
    J+=R*t*sum(coeff(n,q,k-u*q//9) for u in [1,2,4,5,7,8])
  q3*=3
 return J,K

def fail9(m,k,j,c):return 3*low9(m,k)**2<=4*(j+2*c)**2
if __name__=='__main__':
 assert ninthvec(8,1,False)==(3,-3,0,0,0,0)
 assert ninthvec(8,4,False)==(0,0,0,0,0,0)
 assert ninthvec(8,7,False)==(-3,3,0,0,0,0)
 c=0;bad=[];bad2=[]
 for m,k in gen9():
  c+=1;j,K=scalar9(m,k)
  if fail9(m,k,j,K):
   bad.append((m,k))
   for G in structures(m*9):
    if len([z for z in G if z%3==0])!=1:continue
    j,K=exact9(9*m,k,G)
    if fail9(m,k,j,K):bad2.append((G,k))
 assert (c,len(bad),len(bad2))==(57761,460,79)
 print(c,len(bad),len(bad2),'max',max(prod(G) for G,k in bad2),flush=True)
