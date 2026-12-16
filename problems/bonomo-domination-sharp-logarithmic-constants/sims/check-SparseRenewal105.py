from fractions import Fraction as F
from math import factorial, comb
from pathlib import Path
import sys
import numpy as np
nb,N,bn,bd=map(int,sys.argv[1:5]) if len(sys.argv)>=5 else (16,9,13,20)
M=int(sys.argv[5]) if len(sys.argv)>=6 else 200
D=10**9;Q=nb*bd;B=F(bn,bd);q=1-B
path=Path(f'early-{nb}-{N}-{bn}-{bd}.bin')
count,nk=map(int,np.fromfile(path,dtype='<u8',count=2))
assert count==comb(nb+N-1,N)
kernels=np.fromfile(path,dtype='<i4',offset=16,count=3*nk).reshape(nk,3)
assert path.stat().st_size==16+12*nk+4*count*nk
f=np.memmap(path,dtype='<u4',offset=16+12*nk,mode='r',shape=(nk,count))
x=f.astype('int64'); assert x.min()>=0 and x.max()<=D
idx={(int(n),int(k),int(a)):i for i,(n,k,a) in enumerate(kernels)}
assert all(np.all(x[idx[n,0,0]]<=x[idx[n,1,0]]) for n in range(2,N+1))
cuts=sorted({int(a) for n,k,a in kernels if k==2})
assert all((n,2,a) in idx for a in cuts for n in range(2,min(N,5)+1))
def ceil(z):return -((-z.numerator)//z.denominator)
def lower_exp_minus(z):
 # Odd Taylor polynomial below exp(-z) for z>=0 by integral remainder.
 assert z>=0
 return max(F(0),sum((-z)**j/F(factorial(j)) for j in range(12)))
def tail_upper(c):
 # 1/(1+x) = sum_{j=0}^{k-1} (1-x)^j/2^(j+1)
 # + (1-x)^k/[2^k(1+x)], bounded above by replacing 1/(1+x) by 1.
 k=6
 z=F(0)
 for j in range(k+1):
  a=F(1,2**(j+1)) if j<k else F(1,2**k)
  z+=a*sum((-1)**i*comb(j,i)*c**(N+i+1)/F(N+i+1) for i in range(j+1))
 return z

def linear(cs,arrays):
 assert sum(abs(c) for c in cs)*D<2**63
 v=np.zeros(count,dtype='int64')
 for c,j in zip(cs,arrays):v+=c*x[j]
 return v

def compute():
 env=[];raw=[];mx=0;which=[]
 for i in range(M):
  c0,c1=F(i,M),F(i+1,M)
  cs=[ceil(D*(-1)**n*(c1 if n%2==0 else c0)**n/n) for n in range(2,N+1)]
  arr=[idx[n,int(cs[n-2]>=0),0] for n in range(2,N+1)]
  assert sum(abs(c) for c in cs)*D<2**63
  base=np.zeros(count,dtype='int64')
  # For each fixed multiset, exact degree-elevated P_n increase in n
  # via nested uniform submultisets. Coefficient of P_even >= |P_odd|.
  for n in range(2,N,2):
   pos,neg=cs[n-2:n]; assert pos>=-neg>=0
   hi=x[idx[n,1,0]];lo=x[idx[n+1,0,0]]
   base+=pos*hi+neg*np.maximum(hi,lo)
  best=(int(base.max()),'none')
  for a in cuts:
   att=lower_exp_minus(c1*q/F(a,Q))
   ec=[ceil(-D*att*c0**n) for n in range(2,min(N,5)+1)]
   assert (sum(abs(c) for c in cs)+sum(abs(c) for c in ec))*D<2**63
   v=base+linear(ec,[idx[n,2,a] for n in range(2,min(N,5)+1)])
   cur=int(v.max())
   if cur<best[0]:best=(cur,a)
  # A111 pair cancellation is a separate valid bound for q>=1/3.
  if q>=F(1,3):
   R=(q/(2*B-1))**2
   b=lambda c:c*c/2-R*(c*c/2-c**3/3)
   # b has at most an interior minimum when R>=1.
   cb=ceil(D*max(b(c0),b(c1)))
   # First corrected coefficient may be negative or smaller than
   # the next negative coefficient; use independent bounds there.
   hi=x[idx[2,1,0]]; lo=x[idx[3,0,0]]
   old=cs[0]*hi+cs[1]*np.maximum(hi,lo)
   first=cb*x[idx[2,int(cb>=0),0]]+cs[1]*lo
   if cb>=-cs[1]:first=np.minimum(first,cb*hi+cs[1]*np.maximum(hi,lo))
   assert (sum(abs(c) for c in cs)+abs(cb)+abs(cs[0])+2*abs(cs[1]))*D<2**63
   v=base-old+first
   cur=int(v.max())
   if cur<best[0]:best=(cur,'pair')
  tail=ceil(D*tail_upper(c1));delta=(best[0]+D-1)//D+tail
  raw.append(delta);which.append(best[1]);mx=max(mx,delta);env.append(mx)
  if i%50==49 or i==M-1:print('bracket',i+1,'raw',delta,'env',mx,'credit',best[1],flush=True)
 np.savez(f'env-pair-{nb}-{N}-{bn}-{bd}-{M}.npz',env=np.array(env,dtype='int64'),raw=np.array(raw,dtype='int64'))
 return env

def log_bounds(x,terms=60):
 assert x>0
 if x<1:
  lo,hi=log_bounds(1/x,terms);return -hi,-lo
 z=(x-1)/(x+1);assert 0<=z<1
 lo=2*sum(z**(2*k+1)/F(2*k+1) for k in range(terms))
 hi=lo+2*z**(2*terms+1)/(F(2*terms+1)*(1-z*z))
 return lo,hi

def certify(env,a,target):
 # Use the lower numerator and upper denominator. All arithmetic here is rational.
 Llo,Lhi=log_bounds(1/q)
 den=1+a*(Lhi-1+q); assert den>0
 low=None;worst=None
 for i,d in enumerate(env):
  ml,mh=1+F(i,M),1+F(i+1,M);p=max(ml,min(a,mh))
  lo=p-a*log_bounds(p)[1]+a*(Llo-F(d,D))
  assert lo>target*den,(i,float(lo/den))
  if low is None or lo<low:low,worst=lo,i
 assert a<2
 m=max(F(2),1+2*a*(a-1))
 # A'(c)<=2/(1+sqrt(1+2c)). The minimum for m>=2 occurs at
 # m=2 or m=1+2*a*(a-1), where sqrt(2*m-1)=2*a-1.
 integ=F(0)
 if m>2:
  u=2*a-1; s3=F(1732050807568877,10**15);assert 0<s3 and s3*s3<3 and u*u==2*m-1
  integ=2*(u-s3)-2*log_bounds((1+u)/(1+s3))[0]
 lo=m+a*(Llo-log_bounds(F(2))[1]-F(env[-1],D)-integ)
 assert lo>target*den,('large',float(lo/den))
 print('EXACT scalar PASS',str(target),'a',a,'q',q,'least bracket',float(low/den),worst,'large mass',float(lo/den))

if __name__=='__main__':
 env=compute();print('end',env[-1], 'of',D)
 if len(sys.argv)>=8: certify(env,F(sys.argv[6]),F(sys.argv[7]))
 else:certify(env,F(707,500),F(7693,5000))
