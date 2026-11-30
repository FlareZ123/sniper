"""Integer-only envelope generation and exact polynomial interval verification.
Requires Python 3 and NumPy. All verdicts use exact integer or Fraction arithmetic.
"""
import numpy as np
from fractions import Fraction as Q
from collections import defaultdict
from itertools import pairwise

def weights(t,N):
 a,b=t.denominator,t.numerator
 k,rem=divmod(N*a,b)
 w0=b*b*(b-rem);w1=b*b*rem
 i=np.arange(N,dtype=np.int64);j=(i*a)//b
 alpha=np.minimum(a,b*(j+1)-a*i)
 w2=4*a*b*alpha;w3=4*a*b*(a-alpha)
 assert j.max()+1<N
 return k,w0,w1,j,w2,w3

def gen(t,N,iters=100,scale=10**6):
 a,b=t.denominator,t.numerator;k,w0,w1,j,w2,w3=weights(t,N)
 assert 0<k<N-1
 # Each forward dilation row has total 4*a*a*b; an inverse row has
 # at most ceil(b/a)+2 contributing source cells. Bound reflection too.
 row_bound=2*(2*b**3+((b+a-1)//a+3)*4*a*a*b)*(scale+2)
 assert row_bound*2<2**63-1
 A=np.full(N,scale,dtype=np.int64)
 target=2*(a**3+b**3)
 for it in range(1,iters+1):
  z=np.zeros(N,dtype=np.int64)
  z[k:]+=w0*A[:-k];z[:-k]+=w0*A[k:]
  if w1:z[k+1:]+=w1*A[:-(k+1)];z[:-(k+1)]+=w1*A[k+1:]
  z+=w2*A[j]+w3*A[j+1]
  np.add.at(z,j,w2*A);np.add.at(z,j+1,w3*A)
  z=z+z[::-1]
  if it%100==0 or it==1:
   num=sum(int(u)*int(v) for u,v in zip(A,z));den=2*sum(int(u)**2 for u in A)
   E=Q(target*den-num,den*a**3)
   if E<0:return A.tolist(),it
  divisor=(int(z.max())+scale//2)//scale
  A=(z+divisor//2)//divisor
  assert A.max()<=scale+2 and A.min()>0
 return A.tolist(),iters

def certify(A,lo,hi):
 N=len(A);assert A==A[::-1] and lo<hi and lo>1
 A=A+[0];Y=sum(v*v for v in A);p=[0]
 for a in A:p.append(p[-1]+a)
 evts=defaultdict(lambda:[0,0]);c0=c1=0
 for j in range(1,N+1):
  d=A[j-1]-A[j]
  if not d:continue
  z=min(N,int(j*lo))
  c0+=d*(p[z]-z*A[z]);c1+=d*j*A[z]
  for i in range(z+1,min(N,(j*hi.numerator-1)//hi.denominator)+1):
   t=Q(i,j)
   if not lo<t<hi:continue
   da=A[i]-A[i-1]
   if da:
    evts[t][0]-=d*i*da;evts[t][1]+=d*j*da
 k=(N*lo.denominator-1)//lo.numerator
 kmin=int(N/hi)
 for j in range(kmin+1,k+1):
  t=Q(N,j)
  if lo<t<hi:evts[t]
 def corr(k):
  z0=sum(A[i]*A[i-k] for i in range(k,N));z1=sum(A[i]*A[i-k-1] for i in range(k+1,N))
  return (k+1)*z0-k*z1,z1-z0
 r0,r1=corr(k);worst=None
 cuts=[lo]+sorted(evts)+[hi]
 for l,r in pairwise(cuts):
  v3=2*(Y-r0);v2=-2*N*r1-8*c1;v1=-8*c0;v0=2*Y
  def ev(t):return ((v3*t+v2)*t+v1)*t+v0
  def der(t):return (3*v3*t+2*v2)*t+v1
  B=[ev(l),ev(l)+(r-l)*der(l)/3,ev(r)-(r-l)*der(r)/3,ev(r)]
  if worst is None or max(B)>worst:worst=max(B)
  if r!=hi:
   a,b=evts[r];c0+=a;c1+=b
   if r==Q(N,k):k-=1;r0,r1=corr(k)
 assert worst<0
 return len(cuts)-1,Q(worst,N)

if __name__=='__main__':
 expected=[(328,Q(-31179665944578364393,32000000000)),(2084,Q(-1833499372684556960507,8000000000000)),(8348,Q(-933266119134592714853,13107200000000))]
 for i,(N,l,r) in enumerate([(2048,'3.95','3.954'),(16384,'3.954','3.9544'),(65536,'3.9544','3.9545')]):
  A,n=gen(Q(r),N);assert n==100
  result=certify(A,Q(l),Q(r));assert result==expected[i]
  print('PASS',N,l,r,*result)
