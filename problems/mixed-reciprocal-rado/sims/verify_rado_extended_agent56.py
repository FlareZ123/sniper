from fractions import Fraction as F
from math import gcd,lcm
from functools import lru_cache
import time,sys

@lru_cache(None)
def residuals(l,a):
 L=lcm(*range(1,a)) if a>1 else 1
 out=[]
 for y in range(1,a):
  def gen(r,lo,t,s):
   out.append((y,s,r,t,L))
   if t==1:return
   for x in range(lo,a):
    z=r-L//x
    if z>0:gen(z,x,t-1,s|1<<x)
  gen(L//y,y+1,l,0)
 return tuple(set(out))

@lru_cache(None)
def means(l,a):
 return tuple(set(F(t*L,r) for y,s,r,t,L in residuals(l,a)))

def a_table(l,K):
 ret=[0]*K
 for a in range(1,l+1):
  diff=[0]*(K+1)
  for m in means(l,a):
   lo=max(l+1, -(-(m.numerator+m.denominator)//(m.denominator*l*a)))
   hi=min(K-1,m.numerator//(m.denominator*a))
   if lo<=hi:diff[lo]+=1;diff[hi+1]-=1
  c=0
  for k in range(l+1,K):
   c+=diff[k]
   if c==0:ret[k]=a
 return ret

def extra_edges(N,l,b,two=False):
 es={(1<<i)|(1<<(l*i)) for i in range(1,N//l+1)}
 for y,s,r,t,L in residuals(l,b):
  num=t*L
  if num%r==0 and y<num//r<=N:es.add((1<<y)|s|(1<<(num//r)))
  if not two or t<2:continue
  for m in range(1,t):
   for x in range(max(b,y+1,m*L//r+1),min(N,num//r)+1):
    znum=(t-m)*L*x;zden=r*x-m*L
    if znum%zden==0 and x<=znum//zden<=N:es.add((1<<y)|s|(1<<x)|(1<<(znum//zden)))
 return es

def bits(x):
 while x:
  v=x&-x;yield v.bit_length()-1;x^=v

def close(N,k,es,b,trace=False):
 es=sorted(es,key=lambda m:(m.bit_count(),m)); relevant=0
 for e in es:relevant|=e
 R=1<<b;B=(1<<b)-2
 rounds=0
 cap=N-k*b
 if cap<0:return False,0
 mask=(1<<(cap+1))-1
 while True:
  old=R,B;rounds+=1
  for e in es:
   if e&R:continue
   u=e&~B
   if not u:return True,rounds
   if u&(u-1)==0:R|=u
  if R&B:return True,rounds
  rs=list(bits(R));ds=[x-b for x in rs if x-b<=cap]
  sums=[1]
  for _ in range(k):
   prev=sums[-1];v=prev
   for d in ds[1:]:v|=prev<<d
   v&=mask
   if v==prev:break
   sums.append(v)
  B|=sums[-1]<<(k*b)
  if R&B:return True,rounds
  hi=rs[-1]; maxinc=hi-k*b
  if maxinc>=1:
   ur=relevant&~(R|B)&((1<<(b+maxinc+1))-1)
   tr=R>>(k*b)
   for x in bits(ur):
    d=x-b
    if d<=0:continue
    for m in range(1,min(k,maxinc//d)+1):
     if (sums[min(k-m,len(sums)-1)]<<(m*d))&tr:B|=1<<x;break
  if trace:print('round',rounds,'R+',list(bits(R&~old[0])),'B+',list(bits((B&~old[1])&relevant)))
  if R&B:return True,rounds
  if (R,B)==old:return False,rounds

def formula(k,l):
 for r in (l-1,l+1,l-2):
  if r==1:continue
  d=l*r-1; s=l-r; g=gcd(d,s)
  if k*(r-1)%g:return False
  mod=d//g
  beta=((-k*(r-1)//g)*pow(s//g,-1,mod))%mod if mod>1 else 0
  alpha=l*(k*(r-1)+beta*s)//d
  gamma=k-alpha-beta
  if alpha<0 or gamma<1:return False
  assert alpha+gamma*l*r+beta*l*l==k*l
 return True

def check(l,stop=None):
 start=time.monotonic(); K=max((l+1)**3,1+max(int(m/l) for m in means(l,l)))
 print('START',l,'K',K,'means',len(means(l,l)),'res',len(residuals(l,l)),'sec',time.monotonic()-start,flush=True)
 stop=min(K,stop or K); aa=a_table(l,stop)
 groups=[];fail=[];extra=[];pairtests=direct=larger=maxr=0
 for k in range(l+1,stop):
  a=aa[k]
  if (k,l)==(19,9):a=5
  if a<l:
   if groups and groups[-1][1]==k-1 and groups[-1][2]==a:groups[-1]=(groups[-1][0],k,a)
   else:groups.append((k,k,a))
  if k>=(l+1)**3 or formula(k,l):direct+=1
  else:
   pairtests+=1;ok,r=close(k*l,k,extra_edges(k*l,l,1),1);maxr=max(maxr,r)
   if not ok:fail.append((k,l,a,1));print('PAIR_FAIL',k,l,flush=True)
  for b in range(a+1,l+1):
   larger+=1;N=k*l*a
   ok,r=close(N,k,extra_edges(N,l,b),b);maxr=max(maxr,r)
   if not ok:
    extra.append((k,b));ok,r=close(N,k,extra_edges(N,l,b,True),b);maxr=max(maxr,r)
   if not ok:fail.append((k,l,a,b));print('EXTRA_FAIL',k,l,a,b,flush=True)
  if k%100==0:print('progress',l,k,'sec',round(time.monotonic()-start,2),flush=True)
 print('END',l,'K',K,'stop',stop,'pair',pairtests,'direct',direct,'larger',larger,'two',extra,'fail',fail,'maxr',maxr,'sec',round(time.monotonic()-start,2),flush=True)
 print('A_GROUPS',l,groups,flush=True)
 return fail

if __name__=='__main__':
 for l in map(int,sys.argv[1:]):check(l)
