#!/usr/bin/env python3
"""Integer-only replay for weighted-clique golden-root exclusion, with a retained clique.
Usage: python verify_joint11.py cert27.b64 [cert28.b64 ...]
Certificate transport is base64(gzip(JSON)); directions are literal integers.
No external libraries, LP, floating arithmetic, or graph enumeration needed.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb
import base64,gzip,json,sys
I=(1,0,0,0);Y=(1,1,0,0);Z=(0,0,0,0)
def mul(a,b):
 c=[0]*7
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 for j in (6,5,4):c[j-4]-=c[j];c[j-2]-=3*c[j]
 return tuple(c[:4])
@lru_cache(None)
def yp(k):
 assert k>=0
 return I if k==0 else mul(yp(k-1),Y)
@lru_cache(None)
def partitions(n,lo=1):
 if n==0:return ((),)
 return tuple((a,)+p for a in range(lo,n+1) for p in partitions(n-a,a))
@lru_cache(None)
def unit(u,pp):
 assert sum(pp)<=u
 z=yp(u-len(pp))
 for s in pp:z=mul(z,(1,s+1,0,0))
 return z
@lru_cache(None)
def subs(pp):
 c=sorted(Counter(pp).items())
 return tuple(tuple(s for (s,n),t in zip(c,ts) for _ in range(t)) for ts in product(*(range(n+1) for s,n in c)))
@lru_cache(None)
def subunit(u,q):
 return tuple(set(unit(u,pp) for v in range(u+1) for pp in partitions(v) if len(pp)<=q))
def factors(m,ws):
 u=ws.count(1);c=sorted(Counter(ws[u:]).items())
 for ts in product(*(range(n+1) for w,n in c)):
  W=sum(w*t for (w,n),t in zip(c,ts));K=sum(ts);f=yp(m-W-u);b=1
  for (w,n),t in zip(c,ts):
   b*=comb(n,t);v=list(yp(w));v[0]-=1
   for _ in range(t):f=mul(f,v)
  yield K,b,f
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def edge(pp):return sum(s*t for i,s in enumerate(pp) for t in pp[i+1:])
def min_group(S,k,fac,z):
 # Move multiplication by fac to the dual direction; much faster, identical integers.
 d=tuple(dot(z,mul(fac,tuple(int(i==j) for i in range(4)))) for j in range(4))
 v=min(dot(d,s) for s in S)
 return min(0,v) if k>=2 else v
def lower(m,ws,q,z,joint):
 assert len(z)==5 and all(type(a)==int for a in z) and z[4]<=0
 u=ws.count(1);F=list(factors(m,ws));cap=u if q is None else q
 assert F[0][:2]==(0,1)
 if q is None:assert z[4]==0
 def base(pp):return dot(z[:4],mul(F[0][2],unit(u,pp)))+z[4]*(edge(pp)-comb(cap,2))
 P=[pp for pp in partitions(u) if len(pp)<=cap]
 if not joint:
  S=subunit(u,cap)
  return min(base(pp) for pp in P)+sum(b*min_group(S,k,f,z[:4]) for k,b,f in F[1:])
 return min(base(pp)+sum(b*min_group([unit(u,p) for p in subs(pp)],k,f,z[:4]) for k,b,f in F[1:]) for pp in P)
@lru_cache(None)
def power(v,k):
 return I if k==0 else mul(power(v,k-1),v)
def anchored(m,ws,q,z):
 assert len(z)==5 and all(type(a)==int for a in z) and z[4]<=0
 u=ws.count(1);a=u-q;heavy=sorted(Counter(ws[u:]).items())
 terms=[];X=(0,1,0,0);H=(1,2,0,0)
 for ts in product(*(range(c+1) for w,c in heavy)):
  W=sum(w*t for (w,c),t in zip(heavy,ts));K=sum(ts);fac=I;mult=1
  for (w,c),t in zip(heavy,ts):
   mult*=comb(c,t);v=list(yp(w));v[0]-=1
   for _ in range(t):fac=mul(fac,v)
  for k in range(min(a,q)+1):
   if K==0 and k==0:continue
   v=min(dot(z[:4],mul(mul(mul(yp(m-W-k-t),power(X,k)),power(H,t)),fac))+(z[4]*t if K==0 and k==1 else 0) for t in range(q-k+1))
   if K>=2 or (K>=1 and k>=1):v=min(v,0)
   terms.append((k,mult*v))
 base=dot(z[:4],mul(yp(m-q),power(H,q)))
 ans=None
 for pp in partitions(a):
  if len(pp)>q:continue
  c=[1]+[0]*len(pp)
  for s in pp:
   for k in range(len(pp),0,-1):c[k]+=s*c[k-1]
  v=base+z[4]*edge(pp)+sum(c[k]*w for k,w in terms if k<len(c))
  ans=v if ans is None else min(ans,v)
 assert ans is not None
 return ans
def verify(path):
 D=json.loads(gzip.decompress(base64.b64decode(open(path,'rb').read())))
 m=D['m'];B=D['b'];C=D['c'];A=D['a'];R=D['r'];ps=sorted(partitions(m),key=lambda p:(len(p)-p.count(1),-p.count(1),p))
 assert len(A)==len(ps) and len(R)==A.count(-1)
 assert all(len(z)==5 and all(type(x)==int for x in z) and z[4]==0 for z in B)
 assert all(len(z)==5 and all(type(x)==int for x in z) and z[4]<=0 for z in C)
 stats=Counter();worst=None;fail=[];it=iter(R)
 for i,(ws,a) in enumerate(zip(ps,A)):
  if a>=0:
   assert a<len(B);v=lower(m,ws,None,B[a],False);stats['global']+=1
   assert v>0,(ws,v)
   worst=v if worst is None else min(worst,v)
  else:
   assert a==-1;row=next(it);u=ws.count(1);q0=1 if u else 0
   assert len(row)==u-q0+1;stats['conditioned']+=1
   for q,j in enumerate(row,q0):
    if j==0:fail.append((ws,q));continue
    if j>100000:
     assert j-100000<=len(C);v=anchored(m,ws,q,C[j-100001]);kind='anchor'
    else:
     assert 1<=abs(j)<=len(C);v=lower(m,ws,q,C[abs(j)-1],j<0);kind='joint' if j<0 else 'simple'
    assert v>0,(ws,q,v);stats[kind]+=1;worst=min(worst,v) if worst is not None else v
 assert next(it,None) is None
 print('PASS',m,'partitions',len(ps),'directions',len(B),len(C),'stats',dict(stats),'fail',len(fail),'minimum margin',worst)
 for ws,q in fail:print('OPEN',ws,q)
 assert len(fail)==D['f']
 return fail
if __name__=='__main__':
 for p in sys.argv[1:]:verify(p)
