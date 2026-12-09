from fractions import Fraction as Q
from math import comb,factorial
N=5; NV=2+2*N; ZERO=(0,)*NV
class P:
 def __init__(self,x=0):
  if isinstance(x,P): self.t=x.t.copy()
  elif isinstance(x,dict): self.t={k:Q(v) for k,v in x.items() if v}
  else: self.t={ZERO:Q(x)} if x else {}
 def __add__(self,b):
  r=self.t.copy()
  for k,v in P(b).t.items():r[k]=r.get(k,0)+v
  return P(r)
 __radd__=__add__
 def __neg__(self):return P({k:-v for k,v in self.t.items()})
 def __sub__(self,b):return self+-P(b)
 def __rsub__(self,b):return P(b)+-self
 def __mul__(self,b):
  r={}
  for k,v in self.t.items():
   for h,w in P(b).t.items():
    z=tuple(x+y for x,y in zip(k,h));r[z]=r.get(z,0)+v*w
  return P(r)
 __rmul__=__mul__
 def __truediv__(self,b):return self*Q(1,b)
 def __pow__(self,n):
  p=P(1)
  for _ in range(n):p=p*self
  return p
 def deriv(self,i):return P({k[:i]+(k[i]-1,)+k[i+1:]:v*k[i] for k,v in self.t.items() if k[i]})
 def at(self,i,z):
  r={}
  for k,v in self.t.items():
   h=k[:i]+(0,)+k[i+1:];r[h]=r.get(h,0)+v*z**k[i]
  return P(r)
 def degree(self):return max(map(sum,self.t),default=-1)
 def homogeneous(self,d):return P({k:v for k,v in self.t.items() if sum(k)==d})
 def sub(self,i,p):
  r=P()
  for k,v in self.t.items():
   h=k[:i]+(0,)+k[i+1:];r+=P({h:v})*p**k[i]
  return r
 def __repr__(self):return str(self.t)
def var(i):return P({ZERO[:i]+(1,)+ZERO[i+1:]:1})
a,j,*ell=[var(i) for i in range(NV)]
def smul(p,q):
 return [sum((p[i]*q[k-i] for i in range(k+1) if i<len(p) and k-i<len(q)),P()) for k in range(N+1)]
def logs(jj):
 # fixed integer j or variable j
 mom=[[P(1)]+[P()]*N]
 for i in range(2*N):
  inv=[(-(a+2+i))**k/3**(k+1) for k in range(N+1)]
  mom.append(smul(mom[-1],smul([P(1),jj+1+i],inv)))
 cm=[[sum((comb(k,i)*Q(2,3)**(k-i)*(-2)**i*mom[i][r] for i in range(k+1)),P()) for r in range(N+1)] for k in range(2*N+1)]
 bell=[P(1)]
 for k in range(2*N):
  bell.append(ell[0]*bell[-1]+sum((bell[-1].deriv(i+2)*ell[i+1] for i in range(2*N-1)),P()))
 pp=[sum((bell[k]*cm[k][r]/factorial(k) for k in range(2*N+1)),P()) for r in range(N+1)]
 assert pp[0].t==P(1).t
 # formal logarithm via p'=p*(log p)'
 ll=[P()]
 for k in range(1,N+1):
  ll.append(pp[k]-sum((i*ll[i]*pp[k-i] for i in range(1,k)),P())/k)
 return ll
if __name__=='__main__':
 l0=logs(P(0));lv=logs(j)
 R=[p-q for p,q in zip(lv,l0)]
 for k in range(1,N+1):
  print('variable',k,R[k].degree(),len(R[k].t),flush=True)
  assert all(t[1]>=1 for t in R[k].t)
  assert R[k].degree()<=k+1
  for jj in (1,2):
   v=R[k].at(1,jj)
   assert v.degree()<=k
   print('fixed',jj,k,v.degree(),len(v.t),flush=True)
 # leading homogeneous component at j=a=e, ell1=3e/8 (a is e)
 h=R[2].homogeneous(3).sub(1,a).sub(2,3*a/8)
 assert h.t==(3*a**3/32).t,(h,3*a**3/32)
 print('PASS: exact degrees, j divisibility and universal critical cubic')
