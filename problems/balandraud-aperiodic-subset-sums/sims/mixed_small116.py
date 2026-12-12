"""Exact certificate for the mixed exponent 2p, 7<=p<=31, frontier.
Run alongside mixed_profile116.py and mixed_adapt11.py. SciPy only proposes
LP duals; all inequalities used to exclude rows are checked exactly.
"""
from math import isqrt, comb, prod, factorial
from collections import Counter, defaultdict
from fractions import Fraction as R
from functools import lru_cache
from mixed_profile116 import F, cs, cap, exp_neg_upper
import numpy as np
from scipy.optimize import linprog
P=[7,11,13,17,19,23,29,31]
SCALE=10**6
S=10**10

# Machin identity pi=16 atan(1/5)-4 atan(1/239), alternating bounds.
def atan_sum(q,n):
 return sum((R((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(n)),R(0))
assert 16*atan_sum(5,8)-4*atan_sum(239,5)>R(314159,100000)
assert 2*sum((R(1,(2*j+1)*3**(2*j+1)) for j in range(8)),R(0))>R(693147,10**6)

def rows():
 for p in P:
  d=2
  while p**d<F(7*(p-1)*d-1):
   D=(p-1)*d;u=1
   while ((1<<u)-1)*p**d<F(7*D-1):
    M=(1<<u)*p**d
    lo=cs(4*((1<<u)-1)*p**d)-1
    while F(lo)<=((1<<u)-1)*p**d:lo+=1
    hi=min(7*D-1,isqrt(4*M-1))
    while F(hi-1)>=M:hi-=1
    for m in range(lo,hi+1):
     assert F(m)>M-p**d and F(m-1)<M
     yield p,u,d,m
    u+=1
   d+=1

@lru_cache(None)
def dimensions(p,d):
 arr=[1]
 for _ in range(d):
  b=[0]*(len(arr)+p-1)
  for i,t in enumerate(arr):
   for j in range(p):b[i+j]+=t
  arr=b
 for i in range(1,len(arr)):arr[i]+=arr[i-1]
 return arr

def graded(p,u,d,m):
 M=(1<<u)*p**d;D=(p-1)*d;A=cap(m,2,M);B=[0]+[cap(m,p**(d-s),M) for s in range(1,d)]
 if m-D>=B[-1] and m-A>2*D:return 'dist'
 if m<D:return None
 # First check all D to get full support with a single contraction bound.
 def lo(j):
  if j==D:return (1-R(prod(max(0,B[1]-i) for i in range(1,p)),prod(m-i for i in range(1,p))))*prod(R(max(0,m-k-B[k//(p-1)]),m-k) for k in range(p,D))
  return prod(R(max(0,m-k-B[(D-j+k)//(p-1)]),m-k) for k in range(j))
 @lru_cache(None)
 def upper(j):
  if m-A>2*j:return R(0)
  return R(((1<<u)-1)*max(sum(comb(w,k)*comb(m-w,j-k) for k in range((w+1)//2,min(j,w)+1) if j-k<=m-w) for w in range(m-A,min(2*j,m)+1)),comb(m,j))
 if lo(D)>upper(D):return 'top'
 if F(m)>M:return None
 k=next(i for i,h in enumerate(dimensions(p,d)) if (1<<u)*h>=F(m))
 # check largest degree first for efficiency; then all required.
 if lo(k)>upper(k) and all(lo(j)>upper(j) for j in range(1,k)):return 'dim'
 return None

def layer(c,ell):
 t,s=divmod(c,ell);return 1+(ell-s)*(F(t)-1)+s*(F(t+1)-1)

def interval_ok(p,u,d,m,L,t):
 M=(1<<u)*p**d
 a=next((k for k in range(t//2+1) if k*(t-k)>=p-1),None)
 if a is None:return False
 j=t-2*a+1
 for r in range(1,d+1):
  for v in range(u+1):
   h=(1<<v)*p**r
   if h==M:continue
   ah=cap(m,M//h,M);ell=h//p*L
   # If x in P, all t terms are already part of the origin occupancy.
   if t<=ah and h*layer(m-ah,ell)<min(F(m),M):return False
   # If x not in P, J projects to an arithmetic progression in G/P.
   # If j reaches the order, it has a period; excluded by P's definition.
   ordmax=(2 if v<u else 1)*(p if r<d else 1)
   if j<ordmax:
    c=max(0,m-t-ah)
    if h*(layer(c,ell)+j-1)<min(F(m),M):return False
 return True

def affinecap2(p,u,d,m):
 B=cs(4*(p-1))
 for L in range(p,B-1,-1):
  if not any(interval_ok(p,u,d,m,L,t) for t in range(B,L+1)):return L
 return B-1

@lru_cache(None)
def logcost(q,i):
 r=min(i%q,(-i)%q)
 if 2*r==q:return 100*SCALE # true coefficient vanishes, any finite cost is valid
 x=R(314159,100000)*r/q
 c=sum(((-1)**j*x**(2*j)/factorial(2*j) for j in range(7)),R(0))
 assert 0<c<=1
 v=1/(c*c);k=max(0,v.numerator.bit_length()-v.denominator.bit_length())
 while v<2**k:k-=1
 while v>=2**(k+1):k+=1
 y=v/(2**k);z=(y-1)/(y+1)
 lo=k*R(693147,10**6)+2*sum((z**(2*j+1)/(2*j+1) for j in range(8)),R(0))
 return int(lo*SCALE)

def dynreq(p,u,m,L,reserve=True):
 N=1<<u;M=N*p*p;n=m-u if reserve else m
 ur=u if reserve else 0
 A=[cap(m,M//((1<<v)*p),M) for v in range(u+1)]
 A2=cap(m,2,M)
 req=[[None]*(L+1) for _ in range(n+1)]
 for B in range(n+1):
  for k in range(1,L+1):
   if not reserve and B>=m-A2:continue
   best=0
   for v,a in enumerate(A):
    t=1<<v;ell=min(t*L,t*k+ur)
    c=max(0,m-B-min(a,ell));cu=max(0,n-B-min(a,t*k))
    zz=max(layer(c,ell),layer(cu,t*k))
    if zz<M//(t*p):best=max(best,(min(F(m),M)+t*zz-1)//(t*zz))
   if best<p:
    best=max(best,(p*min(F(m),M)+M-1)//M)
   if best<=p and B<m:req[B][k]=max(1,best-1)
 return req

def min_cost(n,L,req,costs):
 costs=sorted(costs);prefix=[0]
 for c in costs:prefix.append(prefix[-1]+c)
 Bmax=max((B for B,vs in enumerate(req) if any(v is not None for v in vs)),default=0)
 infinity=n*max(costs)+1
 def rest(rem,i,k):
  x,y=divmod(rem,k)
  if i+x+bool(y)>len(costs):return infinity
  return k*(prefix[i+x]-prefix[i])+(y*costs[i+x] if y else 0)
 @lru_cache(None)
 def dp(k,i,P,W):
  if P==n:return 0
  if i>=len(costs) or n-P>k*(len(costs)-i):return infinity
  if P>Bmax:return rest(n-P,i,k)
  best=infinity
  for x in range(1,min(k,n-P)+1):
   if req[P][x] is not None and W>=req[P][x]:continue
   if any(req[P+j][x] is not None and W+j*j//4>=req[P+j][x] for j in range(1,x+1)):continue
   best=min(best,x*costs[i]+dp(x,i+1,P+x,W+x*x//4))
  return best
 ans=dp(L,0,0,0);nodes=dp.cache_info().currsize;dp.cache_clear();return (None if ans>=infinity else ans),nodes

def orbit(p,u,m,L,reserve=True):
 N=1<<u;M=N*p*p;n=m-u if reserve else m;req=dynreq(p,u,m,L,reserve)
 # cost common denominator is exact integer lower bound on negative log t.
 # Pure, mixed singles and every same-direction pair type.
 def cost(l,z,a=1):return logcost(2*p,(2*a*z+p*l)%(2*p))
 def calculate(kind,a=1):
  # actual binary labels indexed by b; for independent nonzero functionals use low two bits
  cs=[]
  for b in range(N):
   for z in range(p):
    if kind=='p':c=cost(0,z)
    elif kind=='m':c=cost(b&1,z)
    elif kind=='pp':c=cost(0,z)+cost(0,z,a)
    elif kind=='mm':c=cost(b&1,z)+cost(b&1,z,a)
    elif kind=='pm':c=cost(0,z)+cost(b&1,z,a)
    elif kind=='mn':c=cost(b&1,z)+cost((b>>1)&1,z,a)
    else:raise ValueError(kind)
    cs.append(c)
  return min_cost(n,L,req,cs)[0]
 e0=calculate('p');e1=calculate('m')
 if e0 is None or e1 is None:return 'no-profile',0
 need=R(M,min(F(m)-1,M-1))-1
 def bounds(power):
  T0=exp_neg_upper(R(e0,power*SCALE));T1=exp_neg_upper(R(e1,power*SCALE))
  return T0,T1,(p*p-1)*(T0+(N-1)*T1)
 T0,T1,simple=bounds(1)
 if simple<need:return 'logsingle',float(simple/need)
 _,_,inv=bounds(2)
 if inv<1:return 'loginv',float(inv)
 pmin=min(calculate('pp',a) for a in range(2,(p+1)//2));mmin=min(calculate('mm',a) for a in range(2,(p+1)//2));jmin=min(calculate('pm',a) for a in range(1,(p+1)//2))
 nmin=min(calculate('mn',a) for a in range(1,(p+1)//2)) if u>=2 else None
 def orb(power):
  T0,T1,simple=bounds(power)
  Z0=exp_neg_upper(R(pmin,2*power*SCALE));Z1=exp_neg_upper(R(mmin,2*power*SCALE));Zj=exp_neg_upper(R(jmin,2*power*SCALE));h=(p-1)//2
  separate=2*(p+1)*(T0+(h-1)*Z0+(N-1)*(T1+(h-1)*Z1))
  z=max(Z0,Z1,Zj)
  if nmin is not None:z=max(z,exp_neg_upper(R(nmin,2*power*SCALE)))
  together=2*(p+1)*(max(T0,T1)+(N*h-1)*z)
  return min(simple,separate,together)
 upper=orb(1);inv=orb(2);ratio=min(upper/need,inv)
 return ('logorbit' if ratio<1 else None),float(ratio)

def profiles(p,u,m,L,reserve=True):
 N=1<<u;M=N*p*p;n=m-u if reserve else m;ur=u if reserve else 0
 A=[cap(m,M//((1<<v)*p),M) for v in range(u+1)]
 A2=cap(m,2,M);target=min(F(m),M);req=dynreq(p,u,m,L,reserve)
 # Prefix extraction with a sharper quotient multiplicity profile. Reserve contributes
 # at most u to any prefix sum of grouped multiplicities.
 def impossible(B,W,rem):
  b=min(p,W+1)
  if b<2 or B>=m or (not reserve and B>=m-A2):return False
  if b<p and b*M<p*target:return False
  for v,a in enumerate(A):
   t=1<<v
   # grouped capacities majorize any multiplicities (including reserve)
   counts=[sum(rem[i:i+t]) for i in range(0,len(rem),t)]
   if counts:counts[0]+=ur
   elif ur:counts=[ur]
   if not counts:zz=1
   else:
    c=m-B-min(a,counts[0]);zz=1
    for i,x in enumerate(counts):
     take=min(x,c);zz+=((i+2)//2)*take;c-=take
     if c==0:break
    assert c==0
   if zz<M//(t*p) and b*t*zz<target:return False
  return True
 def strong_ok(x):
  P=W=0
  for i,t in enumerate(x):
   for j in range(1,t+1):
    rem=sorted([t-j]+x[i+1:],reverse=True) if j<t else x[i+1:]
    if impossible(P+j,W+j*j//4,rem):return False
   P+=t;W+=t*t//4
  return True
 def rec(k,P,W,x):
  if P==n:
   if strong_ok(x):yield x
   return
  if len(x)>=N*p or n-P>k*(N*p-len(x)):return
  for t in range(1,min(k,n-P)+1):
   if req[P][t] is not None and W>=req[P][t]:continue
   if any(req[P+j][t] is not None and W+j*j//4>=req[P+j][t] for j in range(1,t+1)):continue
   yield from rec(t,P+t,W+t*t//4,x+[t])
 yield from rec(L,0,0,[])

def splits(x,p):
 c=sorted(Counter(x).items(),reverse=True)
 def rec(i,a,b):
  if i==len(c):
   if len(a)<=p and len(b)<=p:yield tuple(a),tuple(b)
   return
  k,n=c[i]
  for j in range(n+1):
   if len(a)+j<=p and len(b)+n-j<=p:yield from rec(i+1,a+[k]*j,b+[k]*(n-j))
 yield from rec(0,[],[])

@lru_cache(None)
def costs(p,kind,a,label):
 def c(b,z):return logcost(2*p,(2*z+p*b)%(2*p))
 def v(z):
  if kind=='p':return c(0,z)
  if kind=='m':return c(label,z)
  if kind=='pp':return c(0,z)+c(0,a*z)
  if kind=='mm':return c(label,z)+c(label,a*z)
  if kind=='pm':return c(0,z)+c(label,a*z)
  raise ValueError(kind)
 return v(0),tuple(sorted(v(z) for z in range(1,p)))

@lru_cache(None)
def energies(p,x,a,label):
 # x = nonzero-residue profile, a=origin occupancy
 out=[]
 for kind in ('p','m','pp','mm','pm'):
  ks=(1,) if kind in ('p','m') else range(2 if kind in ('pp','mm') else 1,(p+1)//2)
  for k in ks:
   v0,vs=costs(p,kind,k,label);out.append(a*v0+sum(i*j for i,j in zip(x,vs)))
 return tuple(out)

@lru_cache(None)
def ex(e,power):
 P=10**18;t=z=P
 for k in range(1,65):t=t*e//(power*SCALE*k);z+=t
 return (S*P+z-1)//z

def ub(p,e0,e1,mixedzero):
 v=tuple(a+b for a,b in zip(e0,e1));h=(p-1)//2
 sp,sm=v[:2];pp=min(v[2:2+h-1]);mm=min(v[2+h-1:2+2*(h-1)]);pm=min(v[2+2*(h-1):]);out=[]
 for power in (1,2):
  T0=ex(sp,power);Z0=ex(pp,2*power)
  pure=min(h*T0,T0+(h-1)*Z0)
  if mixedzero:out.append(2*pure);continue
  T1=ex(sm,power);Z1=ex(mm,2*power);Zj=ex(pm,2*power)
  mixed=min(h*T1,T1+(h-1)*Z1)
  together=max(T0,T1)+(2*h-1)*max(Z0,Z1,Zj)
  out.append(2*min(pure+mixed,together))
 return out

def originchoices(x,p):
 if len(x)<p:yield 0,x
 for a in set(x):
  i=x.index(a);yield a,x[:i]+x[i+1:]

def dual(points,objs,rhs):
 # Exact upper bound from any proposed bounded dual. All columns checked.
 A=np.asarray([(1,)+z for z in points],dtype=float);obj=np.asarray(objs,dtype=float)/S
 r=linprog(np.asarray(rhs,dtype=float),A_ub=-A,b_ub=-obj,bounds=[(-1000,1000)]*len(rhs),method='highs')
 if not r.success:return max(objs)*rhs[0]
 y=[int(round(x*S)) for x in r.x];deficit=max(c-y[0]-sum(a*b for a,b in zip(y[1:],z)) for z,c in zip(points,objs));y[0]+=max(0,deficit)
 assert all(y[0]+sum(a*b for a,b in zip(y[1:],z))>=c for z,c in zip(points,objs))
 return sum(a*b for a,b in zip(y,rhs))

@lru_cache(None)
def prefix_options(x):
 out=[];P=W=0
 for i,t in enumerate(x):
  for j in range(t):
   rem=tuple(sorted(((t-j),)+x[i+1:],reverse=True));out.append((W+j*j//4,rem))
  P+=t;W+=t*t//4
 out.append((W,()))
 # same rem can only arise with same total and often same growth; maximize growth.
 d={}
 for w,r in out:d[r]=max(d.get(r,-1),w)
 return tuple((w,r,sum(((i+2)//2)*v for i,v in enumerate(r))) for r,w in d.items())

def weighted(x):return sum(((i+2)//2)*v for i,v in enumerate(x))

@lru_cache(None)
def extract(p,m,a0,a1,y,z,reserve=True):
 # origin-aware extraction in C2 x Fp^2; all selected pure-origin terms are free
 # for the proper quotient support. The reserve is a binary-one term.
 M=2*p*p;target=min(F(m),M);b0=F(a0)
 for w0,r0,q0 in prefix_options(y):
  for w1,r1,q1 in prefix_options(z):
   Q1=1+q0+q1
   # minimal needed b from full-group and odd quotient lift
   need=min(p,(target+2*p-1)//(2*p)) # actually full group: ceil(target/(2p))
   if Q1<p:need=max(need,(target+2*Q1-1)//(2*Q1))
   if need>p:continue
   for x1 in range(a1+1):
    b=min(p,b0+w0+w1+x1*x1//4)
    if b<need:continue
    # quotient by pure K, distinct bins across labels, origin0 excluded
    rr=tuple(sorted(r0+r1+((a1-x1,) if a1>x1 else ()),reverse=True))
    Q0=1+weighted(rr)+(1 if reserve else 0)
    if Q0>=2*p or b*Q0>=target:return True
 return False

def test2(p,m,L):
 N=2;M=N*p*p;n=m-1;A0=cap(m,2*p,M);A=cap(m,p,M);A2=cap(m,2,M)
 data=defaultdict(dict);profiles_count=0;cases=0;excluded=0
 for x in profiles(p,1,m,L,True):
  profiles_count+=1;C=sum(t*(t-1) for t in x)
  for a,b in splits(x,p):
   n0=sum(a);n1=n-n0
   if n0>A2:continue
   for a0,y in originchoices(a,p):
    if a0>A0:continue
    for a1,z in originchoices(b,p):
     if a0+a1>A:continue
     if extract(p,m,a0,a1,y,z):excluded+=1;continue
     u=ub(p,energies(p,y,a0,0),energies(p,z,a1,1),a1>0);cases+=1
     key=(a0,a1,C);old=data[n0].get(key,[0,0]);data[n0][key]=[max(old[i],u[i]) for i in range(2)]
 worst=R(0);left=[];need=R(M,min(F(m)-1,M-1))-1
 for n0 in range(min(n,A2)+1):
  n1=n-n0;d=data.get(n0,{})
  if not d:continue
  pts=list(d);rhs=(p+1,n0,n1,n0*(n0-1)+n1*(n1-1))
  B=[dual(pts,[d[z][i] for z in pts],rhs) for i in range(2)]
  ratio=min(R(B[0],S)/need,R(B[1],S));worst=max(worst,ratio)
  if ratio>=1:left.append((n0,float(ratio)))
 print('origin',p,m,'profiles',profiles_count,'excluded',excluded,'surviving',cases,'worst',float(worst),'left',left,flush=True)
 extract.cache_clear();return not left,left

if __name__=='__main__':
 import json
 cnt=Counter();res=[]
 for p,u,d,m in rows():
  t=graded(p,u,d,m)
  if t is not None:cnt[p,t]+=1;continue
  cnt[p,'graded-residual']+=1
  L=affinecap2(p,u,d,m)
  if d==2:
   t,ratio=orbit(p,u,m,L)
   if t is None:t,ratio=orbit(p,u,m,L,False)
   if t is not None:cnt[p,t]+=1;continue
   if u==1:
    ok,left=test2(p,m,L)
    if ok:cnt[p,'projective']+=1;continue
  res.append((p,u,d,m,L));cnt[p,'residual']+=1
  print('RESIDUAL',res[-1],flush=True)
 print('COUNTS',cnt,flush=True)
 print('RESIDUALS',res,flush=True)
 expected=[(7,1,2,m) for m in (13,14,15,16,18)]+[(7,2,2,m) for m in range(24,28)]+[(7,3,2,m) for m in range(37,40)]+[(7,1,3,m) for m in (38,39,*range(45,53))]+[(11,2,2,m) for m in (41,42)]+[(11,3,2,m) for m in range(58,62)]
 assert sum(v for (p,t),v in cnt.items() if t=='graded-residual')==291
 assert set(x[:4] for x in res)<=set(expected)
 print('VERIFIED: p>=13, remaining rows:',len(res),flush=True)
