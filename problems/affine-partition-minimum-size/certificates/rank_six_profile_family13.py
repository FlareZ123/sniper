"""Exact necessary profile-family census for the rank-six ten-block frontier.
No surviving abstract family is claimed to be geometrically realizable.
"""
from itertools import product, combinations
from collections import Counter
from functools import lru_cache
W=(32,16,8,4,2,1)
CAP=(0,1,2,4,5,7,10)
ALL=(1<<10)-1

def comps(k,n):
 if k==1:yield (n,);return
 for a in range(n+1):
  for b in comps(k-1,n-a):yield (a,)+b

def wt(v):return sum(a*b for a,b in zip(v,W))
def maxdim(v):return max(i+1 for i,a in enumerate(v) if a)
def old_admissible(v):
 if wt(v)<96:return False
 ps=[p for p in product(*(range(a+1) for a in v)) if wt(p)==64 and 4<=sum(p)<=9]
 return bool(ps) and all(a==0 or (any(p[i]>0 for p in ps) and any(p[i]<a for p in ps)) for i,a in enumerate(v))
def residual():
 old=[v for v in comps(6,10) if old_admissible(v) and v[0]<=2 and maxdim(v)>=3 and not (v[maxdim(v)-1] in (2,3) and v[maxdim(v)-2]==1) and not (maxdim(v)==5 and v[4]==4 and v[3]==0 and v[2]==1)]
 assert len(old)==94
 old=[v[:4] for v in old if maxdim(v)<=4 and not (maxdim(v)==3 and v[2]==2) and not (maxdim(v)==4 and v[3]==2 and 2<=v[2]<=4)]
 assert len(old)==61
 return old

def run(v):
 c=[i+1 for i,n in enumerate(v) for _ in range(n)]
 H=(1<<v[0])-1
 levels=[sum(1<<i for i,x in enumerate(c) if x==j) for j in range(1,5)]
 S=[s for s in range(1,ALL) if 4<=s.bit_count()<=9 and sum(W[c[i]-1] for i in range(10) if s>>i&1)==64 and (s&H).bit_count()<=1 and (s.bit_count()!=9 or ((ALL^s)&H and v[0]==1))]
 n0=len(S)
 @lru_cache(None)
 def ranklo(s):
  if not s:return 0
  return max(max(c[i] for i in range(10) if s>>i&1),next(r for r,a in enumerate(CAP) if a>=s.bit_count()))
 @lru_cache(None)
 def consistent(ps):
  # Strict rank deficiency along every profile-cover sequence.
  # DP on unions, rank increase at most number of new indices minus one.
  steps={0:0}
  for size in range(11):
   for u in [w for w in steps if w.bit_count()==size]:
    if ranklo(u)>u.bit_count()-steps[u]:return False
    for p in ps:
     w=u|p
     if w!=u:steps[w]=max(steps.get(w,0),steps[u]+1)
  X=[u for u in steps if u and u.bit_count()-steps[u]<6]
  R=[u.bit_count()-steps[u] for u in X]
  # Add singleton normal spans: a profile covering all but one index forces
  # the omitted normal to be a line contained in all other normals.
  for i in range(10):
   X.append(1<<i);R.append(c[i])
  singleton=any(p.bit_count()==9 for p in ps)
  while True:
   old=tuple(X)
   for i,x in enumerate(X):
    if R[i]==6:continue
    if singleton and x&~H:x|=H
    for p in ps:
     if p&x:x|=p&H
     if (p&~x).bit_count()==1:x|=p
     for level in reversed(levels):
      rem=p&level&~x
      if rem:
       if rem.bit_count()==1:x|=rem
       else:break
    # For f outside span(x), all highest surviving terms of each profile have even parity.
    rows=[]
    for p in ps:
     for level in reversed(levels):
      rem=p&level&~x
      if rem:rows.append(rem);break
    basis={}
    for row in rows:
     while row:
      k=row.bit_length()-1
      if k in basis:row^=basis[k]
      else:basis[k]=row;break
    for k in sorted(basis):
     for j in basis:
      if j>k and basis[j]>>k&1:basis[j]^=basis[k]
    for row in basis.values():
     if row.bit_count()==1:x|=row
    X[i]=x
    if ranklo(x)>R[i]:return False
   for i,x in enumerate(X):
    for j in range(i):
     y=X[j]; lo=ranklo(x&y); hi=min(6,R[i]+R[j]-lo)
     if ranklo(x|y)>hi:return False
     # If the intersection has rank >= the smaller space's upper bound,
     # that space lies inside the other (even if actual ranks below bounds).
     if lo==R[j] and R[i]<6:X[i]|=y
     if lo==R[i] and R[j]<6:X[j]|=x
   if tuple(X)==old:return True
 def pair(s,t):return consistent(tuple(sorted((s,t))))
 compat={s:{t for t in S if pair(s,t)} for s in S}
 while True:
  new=[];ss=set(S)
  for s in S:
   U=0;I=ALL
   for t in compat[s]&ss:U|=t;I&=t
   if U==ALL and not I:new.append(s)
  if len(new)==len(S):break
  S=new
 n1=len(S)
 if not S:return n0,n1,0,[]
 groups=[sum(1<<i for i,x in enumerate(c) if x==j) for j in range(1,5)]
 roots={}
 for s in S:
  if s&1:roots.setdefault(tuple((s&g).bit_count() for g in groups),s)
 calls=0
 @lru_cache(None)
 def search(ps):
  nonlocal calls;calls+=1
  U=0;I=ALL;cs=set(S)
  for s in ps:U|=s;I&=s;cs&=compat[s]
  # Each required triple-sum profile must occur in the actual family.
  options=[]
  for i in range(10):
   if not (U>>i&1):options.append([s for s in cs if s>>i&1])
   if I>>i&1:options.append([s for s in cs if not(s>>i&1)])
  for a,b,d in combinations(ps,3):
   common=a&b&d
   if not common:continue
   exactly2=((a&b)|(b&d)|(d&a))&~common
   def ok(t):return (t&common)==common and not(t&exactly2)
   if not any(ok(t) for t in ps):options.append([t for t in cs if ok(t)])
  # The actual coactivity graph is connected by localized deficiency equality.
  if U==ALL:
   part=1
   while True:
    old=part
    for p in ps:
     if p&part:part|=p
    if part==old:break
   if part!=ALL:options.append([t for t in cs if t&part and t&~part])
  if not options:return ps
  best=min(options,key=len)
  best.sort(key=lambda s: -((s&~U).bit_count()+((~s)&I).bit_count()))
  for s in best:
   qs=tuple(sorted((*ps,s)))
   if consistent(qs):
    r=search(qs)
    if r:return r
  return ()
 for r in roots.values():
  ans=search((r,))
  if ans:return n0,n1,calls,ans
 return n0,n1,calls,[]

if __name__=='__main__':
 import time
 vs=residual();print('start',len(vs),flush=True)
 out=[]
 for v in vs:
  start=time.monotonic();z=run(v);out.append((v,z));print(v,*z[:3], 'PASS' if z[3] else 'NO',f'{time.monotonic()-start:.3f}s',flush=True)
 print('initial empty',sum(not z[0] for _,z in out),'arc excluded',sum(not z[1] for _,z in out),'deep excluded',sum(not z[3] for _,z in out),'residual by max',Counter(maxdim(v) for v,z in out if z[3]),flush=True)

 assert sum(not z[0] for _,z in out)==0
 assert sum(not z[1] for _,z in out)==12
 assert sum(not z[3] for _,z in out)==27
 assert Counter(maxdim(v) for v,z in out if z[3])=={3:11,4:23}
 print('PASS: 27 additional necessary weight vectors excluded; 34 remain')
