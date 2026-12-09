from functools import lru_cache
import check20 as kk
C=kk.C
@lru_cache(None)
def tur(n,k,r):
 if k<0 or k>r or k>n:return 0
 if k==0:return 1
 q,s=divmod(n,r)
 return sum(C(s,j)*C(r-s,k-j)*(q+1)**j*q**(k-j) for j in range(max(0,k-r+s),min(k,s)+1))

def ffk(a,i,d):
 k=0
 while a:
  lo=i;hi=max(i+1,2*i)
  while tur(hi,i,d)<=a:hi*=2
  while hi-lo>1:
   m=(hi+lo)//2
   if tur(m,i,d)<=a:lo=m
   else:hi=m
  a-=tur(lo,i,d);k+=tur(lo,i+1,d);i-=1;d-=1
 return k

@lru_cache(None)
def tight_bound(d,i,a):
 A,E,F=C(d-1,i),C(d-1,i+1),C(d-1,i-1)
 S=1<<24
 lo=S;hi=2*S
 def ok(x):return A*x**i+F*S*x**(i-1)>=a*S**i
 while not ok(hi):hi*=2
 while hi-lo>1:
  m=(hi+lo)//2
  if ok(m):hi=m
  else:lo=m
 return (E*hi**(i+1)+A*S*hi**i)//S**(i+1)

def pairs(d,i,T):
 B,D=C(d,i),C(d,i+1);BB=B**(i+1);DD=D**i
 A,E,F=C(d-1,i),C(d-1,i+1),C(d-1,i-1);AA=A**(i+1);EE=E**i
 amin,bmin=kk.min_coeff(d,i,T),kk.min_coeff(d,i+1,T)
 def f(a,b):return DD*a**(i+1)>=BB*b**i
 def trace_ok(a,b):return d*a**i*D**(i-1)>=T*B**i*b**(i-1)
 def coarse(a,b):return b<=a or (b-a)**i*AA<=EE*a**(i+1)
 def emit(a,k):
  b=max(k+1,bmin)
  if a<amin or not f(a,b) or not trace_ok(a,b) or not coarse(a,b):return
  top=tight_bound(d,i,a)
  while b<=top and f(a,b) and trace_ok(a,b):
   yield (a,b);b+=1
 def branch(a0,k0,j,r,m):
  a1=a0+tur(m+1,j,r)-1;b=max(k0+1,bmin)
  if a1<amin or not f(a1,b) or not trace_ok(a1,b) or not coarse(a1,b) or tight_bound(d,i,a1)<b:return
  yield from emit(a0,k0)
  for n in range(j,m+1):
   x=a0+tur(n,j,r);y=k0+tur(n,j+1,r)
   if j==1:yield from emit(x,y)
   else:yield from branch(x,y,j-1,r-1,n-n//r-1)
 q=1
 while coarse(B*(q+1)**i,D*q**(i+1)):q+=1
 print('cutoff',d,i,q,flush=True)
 for n in range(d,d*q):
  yield from branch(tur(n,i,d),tur(n,i+1,d),i-1,d-1,n-n//d-1)

def prefix_bounds(d,seq,lo,hi):
 if hi<lo:return lo,hi
 j=len(seq);ss=kk.scales(d,0,j)
 Q=[x*y for x,y in zip(seq,ss)]+[0];scale=ss[-1]
 G=[(j-k)*c for k,c in enumerate(Q[:-1])]
 S=1<<24;intervals=kk.root_brackets(G,S)
 if intervals is None:return lo,hi
 for k,(l,u) in enumerate(intervals,1):
  a,b,den=kk.interval_eval_scaled(Q,l,u,S)
  if (j-k)%2:hi=min(hi,(-a-1)//(den*scale))
  else:lo=max(lo,(-b)//(den*scale)+1)
 return lo,hi

def check(d):
 T=(17719*d)//10000+1 if d>=5 else d
 stats=[0,0,0,0,0]
 los=[kk.min_coeff(d,j,T) if d>=5 else C(d,j) for j in range(d+1)]
 def lo(j):return los[j]
 def complete(seq):
  j=len(seq)-1;stats[2]+=1
  if j==d:
   if not kk.squaretrace(d,seq[-2],seq[-2]**2-2*seq[-1]*seq[-3]):return None
   if seq[-1]==1 and seq[-2]<T:return None
   stats[3]+=1;return seq
  u=min(kk.upper_next(d,j,*seq[-2:]),tight_bound(d,j,seq[-1]));l=lo(j+1)
  l,u=prefix_bounds(d,seq,l,u)
  for v in range(l,u+1):
   A,B=C(d,j),C(d,j+1)
   if v**(d-j)*A**(d-j-1)<seq[-1]**(d-j-1)*B**(d-j):continue
   arr=seq+(v,)
   if kk.strictly_real(kk.window(d,0,arr)):
    r=complete(arr)
    if r:return r
  return None
 def prefix(j,seq):
  if j==0:
   if not kk.squaretrace(d,seq[1],seq[1]**2-2*seq[2]):return None
   stats[1]+=1
   return complete(seq)
  u=kk.upper_prev(d,j,*seq[:2]);l=lo(j-1) if j>=2 else 1
  if j==1:u=min(u,1)
  if u<l:return None
  if j>1 and tight_bound(d,j-1,u)<seq[0]:return None
  for v in range(l,u+1):
   if j>1:
    if tight_bound(d,j-1,v)<seq[0]:continue
    A,B=C(d,j-1),C(d,j)
    if d*v**(j-1)*B**(j-2)<T*A**(j-1)*seq[0]**(j-2):continue
   arr=(v,)+seq
   if kk.strictly_real(kk.window(d,j-1,arr)):
    r=prefix(j-1,arr)
    if r:return r
  return None
 for i in range(2,d):
  for a,b in pairs(d,i,T):
   assert b>ffk(a,i,d)
   stats[0]+=1
   r=prefix(i,(a,b))
   if r:return i,r,stats
  print('index',i,'stats',stats,flush=True)
 return stats

if __name__=='__main__':
 import sys,time
 for d in range(int(sys.argv[1]),int(sys.argv[2])+1):
  t=time.time();result=check(d);print(d,result,time.time()-t,flush=True)
  if isinstance(result,tuple):raise SystemExit(1)
