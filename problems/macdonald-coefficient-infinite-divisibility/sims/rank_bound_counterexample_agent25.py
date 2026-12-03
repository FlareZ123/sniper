"""Two exact Gaussian-integer certificates for the rank-four degree-ten counterexample."""
from collections import defaultdict
from math import factorial
from fractions import Fraction
from itertools import permutations

V=[[[642,-13],[641,13],[623,-40],[655,26],[631,-44],[642,46],[648,-38],[630,34],[644,-38],[621,46]],[[537,-3],[431,316],[163,512],[-171,527],[-429,328],[-540,-7],[-439,-316],[-160,-517],[167,-538],[447,-318]],[[442,9],[144,424],[-383,249],[-368,-235],[172,-416],[448,-24],[107,429],[-339,284],[-337,-268],[119,-428]],[[322,15],[-81,311],[-245,-231],[186,-193],[19,325],[-296,68],[161,-255],[308,135],[-249,141],[-150,-304]]]

def add(a,b):return (a[0]+b[0],a[1]+b[1])
def mul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def conj(a):return (a[0],-a[1])
def gsum(xs):
 a=(0,0)
 for b in xs:a=add(a,b)
 return a

def certificate(V):
 r=len(V);n=len(V[0]);assert all(len(row)==n for row in V)
 K=[[gsum(mul(conj(V[a][i]),V[a][j]) for a in range(r)) for j in range(n)] for i in range(n)]
 det=(0,0)
 for p in permutations(range(r)):
  sign=(-1)**sum(p[i]>p[j] for i in range(r) for j in range(i+1,r));x=(sign,0)
  for i,j in enumerate(p):x=mul(x,V[i][j])
  det=add(det,x)
 assert det!=(0,0),det
 C={};low={};up={};num=defaultdict(int);worst={}
 for root in range(n):
  m=n-root-1;D={}; C[1<<root]=K[root][root][0];assert C[1<<root]>0
  for S in range(1,1<<m):
   q=(0,0)
   for j in range(m):
    if not (S>>j)&1:continue
    T=S^(1<<j)
    if not T:x=K[root][root+j+1]
    else:x=gsum(mul(D[T,i],K[root+i+1][root+j+1]) for i in range(m) if T>>i&1)
    D[S,j]=x;q=add(q,mul(x,K[root+j+1][root]))
   assert q[1]==0
   U=(S<<(root+1))|(1<<root);C[U]=q[0]
   if U<(1<<n)-1: assert q[0]>0,(U,q)
   else: assert q[0]<0,(U,q)
 assert len(C)==(1<<n)-1
 for U,c in C.items():
  k=U.bit_count();den=factorial(k-1)
  for j in range(n):
   if U>>j&1:den*=K[j][j][0]
  v=Fraction(c,den);num[k]+=1
  if k not in low or v<low[k]:low[k]=v;worst[k]=U
  up[k]=max(up.get(k,v),v)
 print('r=',r,'n=',n,'rank_minor=',det)
 D=10**30
 for k in sorted(low):print('degree',k,'count',num[k],'min_lower',low[k].numerator*D//low[k].denominator,'max_upper',-((-up[k].numerator*D)//up[k].denominator),'worst',worst[k],'/10^30')
 print('full raw cycle sum',C[(1<<n)-1]);print('PASS proper',len(C)-1,'full negative')
 # Independent signed-principal-minor recurrence.
 P=[0]*(1<<n);P[0]=1
 for s in range(1,1<<n):
  J=[i for i in range(n) if s>>i&1];k=len(J)
  if k>r:continue
  d=(0,0)
  for p in permutations(J):
   x=((-1)**sum(p[i]>p[j] for i in range(k) for j in range(i+1,k)),0)
   for i,j in zip(J,p):x=mul(x,K[i][j])
   d=add(d,x)
  assert d[1]==0 and d[0]>=0
  P[s]=(-1)**k*d[0]
 Q=[0]*(1<<n)
 for s in range(1,1<<n):
  v=s&-s;t=(s-1)&s;c=-P[s]
  while t:
   if t&v:c-=Q[t]*P[s^t]
   t=(t-1)&s
  Q[s]=c
  assert c==C[s],(s,c,C[s])
 print('PASS independent minor recurrence: all',len(C),'exact sums agree')
 return C

if __name__=='__main__':certificate(V)
