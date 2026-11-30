from math import comb,sqrt
from fractions import Fraction as Q
from functools import lru_cache

def ceilq(x):return -(-x.numerator//x.denominator)
class K:
 def __init__(self,k,n):
  self.k,self.n,self.h=k,n,n-2*k;self.N,self.d=comb(n,k),comb(n-k,k);self.alpha,self.b=comb(n-1,k-1),comb(n-k-1,k-1);self.M=self.N-self.alpha;self.r=Q(self.b,self.d);self.g0=1-Q(k*(k-1),(n-k)*(n-k-1));self.p=Q(self.alpha+1,self.N);self.p0=Q(k,n);self.gap=self.r-Q(comb(n-k-3,k-3),self.d);self.B=(self.b-1)*(self.d-2)+2;self.R=Q(self.b*self.d,self.M)
 @lru_cache(maxsize=32)
 def kernels(self):
  # Entries of orthogonal positive cumulative projectors, multiplied by N.
  n,k=self.n,self.k;total=k*(n-k);acc=[Q(1)]*(k+1);out=[]
  for l in range(2,k+1,2):
   theta=total-l*(n-l+1);vals=[Q(1)]
   for j in range(k):
    c=j*j;b=(k-j)*(n-k-j);a=total-b-c
    vals.append(((theta-a)*vals[j]-(c*vals[j-1] if j else 0))/b)
   dim=comb(n,l)-comb(n,l-1)
   acc=[x+dim*y for x,y in zip(acc,vals)]
   out.append(sorted([(v,comb(k,j)*comb(n-k,j)) for j,v in enumerate(acc) if v>0],reverse=True))
  return out
 @lru_cache(maxsize=256)
 def sparse(self,u):
  n,k,N,d=self.n,self.k,self.N,self.d;u=min(u,N)
  if u<=0:return Q(0)
  v=comb(n-k-2,k-2);total=Q(u*(d-v));kernels=self.kernels()
  for l,ker in zip(range(2,k+1,2),kernels):
   left=u;x=Q(0)
   for w,count in ker:
    take=min(left,count);x+=w*take;left-=take
    if not left:break
   x=min(N,x)
   if x==N:
    total+=v*N
    break
   nextv=comb(n-k-l-2,k-l-2) if l+2<=k else 0;total+=(v-nextv)*x;v=nextv
  return min(Q(1),total/(N*d))
 def target(self):
  u=ceilq(Q(self.M,self.d)/(self.g0*self.p0));e=self.sparse(u)
  return u if e==1 else min(u,ceilq(Q(self.M,self.d)/(1-e)))

def up(x,bits=192):return Q(ceilq(x*(1<<bits)),1<<bits)
def eps_bound(delta,q):
 a=2*delta/q
 if a>=Q(1,4):return None
 # bisection on [0,1/2], retain upper root bound
 lo,hi=Q(0),Q(1,2)
 for _ in range(64):
  m=(lo+hi)/2
  if m*(1-m)>=a:hi=m
  else:lo=m
 return hi

def log2_up(x):
 if x<=1:return 0
 m=max(0,x.numerator.bit_length()-x.denominator.bit_length());return m+((1<<m)*x.denominator<x.numerator)
def refine(delta,D,q):
 D=min(Q(1),up(D))
 for _ in range(8):
  if not 0<D<=Q(1,2):break
  A=D*(1+Q(7*log2_up(2/D),10)/q)
  if A>=1:break
  new=up(delta/(1-A))
  if new>=D:break
  D=new
 return D

def contrast(g,m):
 # Largest possible E[f S] among Boolean f of density p, S=#chosen high indices.
 left=g.alpha+1; moment=0
 for j in range(min(m,g.k),max(0,g.k-(g.n-m))-1,-1):
  cnt=comb(m,j)*comb(g.n-m,g.k-j)
  use=min(left,cnt);moment+=j*use;left-=use
  if left==0:break
 cov=Q(moment,g.N)-g.p*Q(m*g.k,g.n)
 q=Q(g.k*(g.n-g.k),g.n*(g.n-1))
 return cov/(q*Q(m*(g.n-m),g.n))

def rounding(g,delta):
 k,n=g.k,g.n;p=g.p;p0=g.p0;q=Q(k*(n-k),n*(n-1));q2=Q(k*(k-1)*(n-k)*(n-k-1),n*(n-1)*(n-2)*(n-3));eps=eps_bound(delta,q)
 if eps is None or eps>=Q(1,2):return None,'gap'
 # Between high and low groups the difference is at least 1-eps.
 # Variance: q/n sum_{i<j}(a_i-a_j)^2; group sizes >=2 implies product>=2(n-2).
 if (1-2*eps)**2<=2*delta/q2 and any(contrast(g,m)>=1-eps for m in range(2,n-1)):return None,'two-groups'
 gamma1=Q(n,k*(n-k));gammamax=Q(n-k+1,n-k)
 ratio=max(Q(i*(n-i+1),k*(n-k))/(g.r+(-1)**i*Q(comb(n-k-i,k-i),g.d)) for i in range(2,k+1))
 edge=g.p*g.sparse(g.target()-1);base=g.p**2-g.r*g.p*(1-g.p)
 if p*(1-p)-delta<=q*n*eps**2/4 and (1-eps)*gamma1*(p*(1-p)-delta)<=eps*ratio*(edge-base):return None,'all-low' 
 if p >= (1-p0)*(1-eps):
  C=p+p0*(1-eps);rp=Q(k,n-k-1)
  if C<=Q(k,n-1) or (1-p0)*(1-g.r)*(C*C-rp*C*(1-C))<=edge:return None,'one-low' 
 D=2*p0*(1-p0)*eps+Q(1-2*p0,g.N)
 D=refine(delta,D,q)
 return D,'rounded'

def boot(g,L,loss):
 if loss>=1:return None
 k,n,h,b=g.k,g.n,g.h,g.b;ell=Q(L-1,b);best=None
 vals={Q(i,100) for i in range(1,100)};vals.update((1-loss)*Q(i,20) for i in range(1,20));vals={Q((v*10000).__floor__(),10000) for v in vals if 0<v<1-loss}
 balls=[];codes=[];ball=1
 for j in range(1,min(h+1,10)+1):
  if j>1:
   i=j-1;ball+=comb(k,i)*comb(n-1-k,i)
  balls.append(ball);codes.append(Q(comb(n-k-1-j,k-1),b) if j<=h else Q(0))
 for tau in vals:
  if tau<=0:continue
  good=1-loss/(1-tau)
  if good<=0:continue
  v=Q(ceilq(tau*b),b)
  if v>ell:return 0
  for ball,c in zip(balls,codes):
   den=v*v-ell*c
   if den<=0:continue
   m=(ell*(v-c)/den).__floor__()
   if m<1:return 0
   # Direct second moment over all good outsiders; distance counts cap near pairs.
   j=codes.index(c)+1
   extra=sum(comb(k,i)*comb(n-1-k,i)*max(Q(0),min(v,codes[i-1])-c) for i in range(1,j))
   m2=(ell*(v-c+extra)/den).__floor__()
   cap=min(m*ball,m2)
   t=ceilq(Q(g.alpha*cap,b)/(v*good))
   if best is None or t<best:best=t
 return best

def shadow(g,L,t):
 k,h,b=g.k,g.h,g.b
 if not (3*h>k and 2*h<k and b>=20):return False
 rho=Q(h,k+h-1);a=b//8
 if 2*(1+rho*b+a)>=g.d:return False
 us=ceilq(Q(b)/(g.g0*g.p0))
 if us>b+a and g.d*(b+a)*(1-g.sparse(us))<g.B:return False
 ell=Q(L-1,b);eta=min(Q(1,3),(2-rho-ell)/2-Q(1,10000))
 if eta<=0:return False
 E2=g.sparse(min(g.N,2*t));exp=2*eta*g.r/E2-1 if E2>0 else None
 if exp is not None and exp<=0:return False
 coeff=Q(6,exp) if exp is not None else Q(0)
 if coeff>=1:return False
 for s in range(1,h):
  j=h-s;a=k+s-1;lo,hi=0,k+1
  while comb(a+hi,a)<t:hi*=2
  while lo<hi:
   mid=(lo+hi)//2
   if comb(a+mid,a)>=t:hi=mid
   else:lo=mid+1
  ratio=Q(1)
  for i in range(s):ratio*=Q(lo+1+i,k+i)
  kk=max(Q(3*((k+h-f*h-s)//j),3-f) for f in range(3))*ratio
  counts=[]
  for f in range(3):
   den=Q(h*h,k+h-f*h)-s
   if den<=0:counts=None;break
   m=((h-s)/den).__floor__()
   counts.append(Q(3*m,3-f))
  direct=max(counts)/comb(k+s-1,s) if counts is not None else None
  coeff+=min(kk,direct) if direct is not None else kk
  if coeff>=1:return False
 return True

def cert(g):
 L=g.target();edge=g.p*g.sparse(L-1);base=g.p**2-g.r*g.p*(1-g.p);delta=(edge-base)/g.gap
 if delta<0:return True,'spectral'
 D,reason=rounding(g,delta)
 if D is None:return False,reason
 q=Q(g.k*(g.n-g.k),g.n*(g.n-1))
 for _ in range(8):
  loss=g.sparse(ceilq(D*g.N))/g.r
  if loss>=1:break
  new=up(edge/(g.r*(1-loss)))
  if new>=D:break
  D=refine(delta,new,q)
 U=ceilq(D*g.N);loss=g.sparse(U)/g.r
 if 1+g.b*(1-loss)>L-1:return True,'direct'
 t=(U+1)//2
 for _ in range(12):
  new=boot(g,L,loss)
  if new is None:break
  if new==0:return True,'packing-direct'
  if new>=t:break
  t=new;loss=g.sparse(2*t)/g.r
  if 1+g.b*(1-loss)>L-1:return True,'packing'
 if shadow(g,L,t):return True,'shadow'
 return False,'packing-fail'

def threshold(k):return next(n for n in range(2*k+1,5*k+1) if K(k,n).B>=K(k,n).M)
def lower(k,n0):
 for n in range(n0-1,2*k,-1):
  g=K(k,n)
  if g.R<Q(1,2):return True
  if (g.b+1)*(g.d-2)+2<g.M:continue
  if 2*g.h<k and g.B<g.M and g.b>=3:continue
  return False
 return True
if __name__=='__main__':
 from collections import Counter
 for k in range(23,46):
  n0=threshold(k);c=Counter();fail=[]
  for n in range(n0,5*k):
   b,s=cert(K(k,n));c[s]+=1
   if not b:fail.append((n,s))
  print(k,n0,lower(k,n0),dict(c),'fails',fail,flush=True)
