from math import factorial, comb
from fractions import Fraction as Q
q,c,Y,K=15,3,118,60

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def hstar(s,b,c):return [C(s,k)*C(b,k)-C(s+c-1,k-1)*C(b-c+1,k+1) for k in range(b+1)]

def defect(b,q,c,p,d):
 a=hstar(b+q,b,c)
 v=a[0];u=w=0;Qd=1
 for co in a[1:]:
  w=-p*w+2*u;u=-p*u+v;Qd*=d;v=-p*v+co*Qd
 return u*u-v*w

def prodlin(offsets):
 p=[1]
 for a in offsets:
  z=p+[0]
  for i,v in enumerate(p):z[i+1]+=a*v
  p=z
 return p

def add_scaled(a,p,scale):
 if len(a)<len(p):a.extend([Q(0)]*(len(p)-len(a)))
 for i,v in enumerate(p):a[i]+=v*scale

def jets():
 S=[[],[],[]]
 for k in range(K+1):
  p1=prodlin(list(range(1-k,q+1))+list(range(1-k,1)))
  p2=prodlin(list(range(-k,q+c))+list(range(2-k,2-c))) if k>=c else []
  for j in range(min(2,k)+1):
   z=Q(factorial(q)*factorial(k)*(-Y)**(k-j),factorial(k-j))
   add_scaled(S[j],p1,z/Q(factorial(k)*factorial(q+k)))
   if p2:add_scaled(S[j],p2,-z/Q(factorial(k-c)*factorial(q+c+k)))
 return S

def mul(a,b):
 z=[Q(0)]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):z[i+j]+=x*y
 return z

def interval(a,B):
 lo=hi=a[0]
 for i,v in enumerate(a[1:],1):
  w=v/Q(B**i)
  if w>0:hi+=w
  else:lo+=w
 return lo,hi

def check():
 assert defect(141,25,3,1,86)<0
 print('Exact c=3 witness at (s,b,c)=(166,141,3)')
 S=jets();D=mul(S[1],S[1]);add_scaled(D,mul(S[0],S[2]),-1)
 assert all(-1<lo<=hi<1 for lo,hi in (interval(s,700) for s in S))
 assert interval(D,700)[1]<-Q(1,10**13)
 eps=Q(1,10**50)
 for j in range(3):
  assert Q(Y,(K+2-j)*(q+K+2))<Q(1,2)
  assert 2**(q+1)*Q(factorial(q)*Y**(K+1-j),factorial(K+1-j)*factorial(q+K+1))<eps
 assert -Q(1,10**13)+4*eps+2*eps*eps<0
 print('Exact interval certificate for every b>=700')
 for b in range(608,700):assert defect(b,15,3,118,b*b)<0
 print('Exact finite bridge: all b=608..699')
if __name__=='__main__':check()
