from fractions import Fraction as Q
from math import comb,factorial,cos,pi,sin,log,exp
from functools import lru_cache
import sys
k=int(sys.argv[1]) if len(sys.argv)>1 else 8
# rigorous bounds, from 3.14<pi<22/7 and alternating Taylor
pl,pu=Q(157,50),Q(22,7)
def coslo(x): return 1-x*x/2+x**4/24-x**6/720
def coshi(x): return 1-x*x/2+x**4/24-x**6/720+x**8/40320
def sinhi(x): return x-x**3/6+x**5/120
c0=Q((10000*coslo(pu/k)).__floor__(),10000)
c3=Q((10000*coshi(3*pl/k)).__ceil__(),10000)
s0=Q((10000*sinhi(pu/k)).__ceil__(),10000)
cs=[Q(-1),Q(0),Q(1,2)]+[Q((10000*coshi(pl/a)).__ceil__(),10000) for a in range(4,k)]
U=[Q(1,80),Q(1,40),Q(1,20),Q(1,10),Q(3,20),Q(1,5),Q(3,10),Q(2,5),Q(1,2),Q(3,4),Q(1)]
def mul(p,q):
 r=[Q(0)]*(len(p)+len(q)-1)
 for i,x in enumerate(p):
  for j,y in enumerate(q):r[i+j]+=x*y
 return r
def sub(p,q):
 r=p+[Q(0)]*max(0,len(q)-len(p))
 for i,y in enumerate(q):r[i]-=y
 return r
def bern_positive(p,u):
 d=len(p)-1
 q=[p[j]*u**j/Q(comb(d,j)) for j in range(d+1)]
 return all(sum((q[j]*comb(i,j) for j in range(i+1)),Q(0))>=0 for i in range(d+1))
def ceil_root(x,a,D):
 lo=0;hi=D
 while Q(hi,D)**a<x:hi*=2
 while lo<hi:
  m=(lo+hi)//2
  if Q(m,D)**a>=x:hi=m
  else:lo=m+1
 return Q(lo,D)
def search_h(fn):
 lo,hi=0,1000
 while hi-lo>1:
  m=(lo+hi)//2
  if fn(Q(m,1000)):lo=m
  else:hi=m
 assert fn(Q(lo,1000))
 return Q(lo,1000)
def ratio(a,h,u):
 p=[Q(0)]*(2*k+1);p[0]=p[-1]=1;p[k]=-2*cs[a-1]
 q=[Q(0)]*(2*a+1);q[0]=1;q[a]=-2*h;q[-1]=h*h
 r=[Q(0)]*(2*a+1);r[0]=r[-1]=1;r[a]=-2*c0
 return bern_positive(sub(mul(p,q),r),ceil_root(u,a,10**6))
def baseh(h):return bern_positive(sub(mul([1,-2*c3,1],[1,-2*h,h*h]),[1,-2*c0,1]),Q(1))
base=search_h(baseh);lam=[[search_h(lambda h:ratio(a,h,u)) for a in range(1,k)] for u in U]
print('k',k,'cos lower',c0,'cos 3 upper',c3,'sin upper',s0,'base lambda',base,'cos upper',cs)
for u,row in zip(U,lam):print(u, [int(h*1000) for h in row])
# approximate tail first, then exact bound as needed
M=512
def bounds(N,exact=False):
 zmin=(pl-pu**3/(6*N*N))/(s0+pu/N)
 if exact: baseerr=Q(k-2,k)/(1+base*zmin/M)**M
 else: baseerr=(k-2)/k/(1+float(base*zmin/M))**M
 L=Q(0);maxcor=0;out=[]
 for u,row in zip(U,lam):
  z0=max(N*L,zmin);best=[]
  for j in range(1,k):
   vals=[]
   for s in range(j,k):
    a=k-s;h=row[a-1];p=Q(k*j,a);z=max(z0,M*p/(h*(M-p)))
    if exact:
     pa=Q(N)**(a*j-k*j)*z**(k*j)/(factorial(j)**a*(1+h*z/M)**(M*a)); val=ceil_root(pa,a,10**10)
    else:
     z=float(z);p=float(p);h=float(h);val=exp((j-p)*log(N)+p*log(z)-log(factorial(j))-M*log(1+h*z/M))
    vals.append(val)
   best.append(max(vals))
  c=sum(best);maxcor=max(maxcor,c);out.append(c);L=u
 return baseerr+maxcor,baseerr,out
for N in [100,200,300,400,500,600,800,1000,1500,2000,3000,5000]:
 val,be,out=bounds(N);print(N,val,be,max(out),out.index(max(out)))
lo=2*k;hi=10000
while hi-lo>1:
 mid=(hi+lo)//2
 if bounds(mid)[0]<2/k:hi=mid
 else:lo=mid
print('min proposed N',hi)
N=int(sys.argv[2]) if len(sys.argv)>2 else hi+10
val,be,out=bounds(N,True); print('exact',N,float(val),float(be),list(map(float,out)));assert val<Q(2,k)
