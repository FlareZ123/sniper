"""Exact univariate affine frontier for three projected values, Agent44."""
import numpy as np
from collections import Counter
from functools import lru_cache
from math import gcd,lcm
from fractions import Fraction as F
from mass_p1_three_exceptions_agent44 import ES,modbad,dual,primes
from mass_p1_multi_value44 import grid,comps,symmetries
from mass_p1_any_profile44 import grid_any

DESC=[]
for r in range(3):
 for a in range(r+1):
  DESC.append((a,r-a,1-r%2,(r+1)//2,-1,r,r))
for m in range(5):
 for r in range(m+1,2*m+2):
  c=2*m+1-r;A=c//2
  for a in range(r+1):
   b=r-a;d=min(m,2*m+1-max(c,a,b))
   if d<=2:DESC.append((a,b,c%2,A,A,m,d))
DESC=tuple(sorted(set(DESC)))

def descs(n,B,D):
 if n==0:yield ();return
 for d in DESC:
  if d[-2]>B or d[-1]>D:continue
  for ds in descs(n-1,B-d[-2],D-d[-1]):yield(d,)+ds

def cases(E,rmin=5,rmax=11):
 seen=set();P=symmetries(E)
 for ds in descs(4,4,2):
  R1=sum(d[0]for d in ds);R2=sum(d[1]for d in ds);R=R1+R2
  if not rmin<=R<=rmax or R1<R2 or R2==0:continue
  q=sum((d[0]+d[1])//2 for d in ds)
  if not any(d[4]<0 for d in ds):continue
  sw=tuple((d[1],d[0],*d[2:])for d in ds)
  for g in range(4):
   gl=(12-q+3)//4
   if ds[g][4]>=0 and ds[g][4]<gl:continue
   base=tuple(max(d[3],gl*(i==g))for i,d in enumerate(ds))
   need=max(0,3-q+(ds[g][0]+ds[g][1])//2-sum(base[i]for i in range(4)if i!=g))
   for extra in comps(need,4):
    if extra[g]:continue
    cap=tuple(a+b for a,b in zip(base,extra))
    if any(d[4]>=0 and cap[i]>d[4]for i,d in enumerate(ds)):continue
    if sum(cap[i]for i in range(4)if i!=g):capcases=[(cap,False)]
    else:
     capcases=[(cap,True)]
     for h in range(4):
      if h==g or ds[h][4]>=0:continue
      cc=list(cap);cc[h]=1;capcases.append((tuple(cc),False))
    for cap,sole in capcases:
     key=(ds,g if sole else -1,cap,sole)
     if key in seen:continue
     alt=min((tuple(dd[pi.index(i)]for i in range(4)),pi[g] if sole else -1,tuple(cap[pi.index(i)]for i in range(4)),sole)for pi in P for dd in ((ds,sw)if R1==R2 else (ds,)))
     if key!=alt:continue
     seen.add(key);yield ds,g,cap,sole

def specs(E,ds,g,cap,sole,cmax=4):
 q=sum((d[0]+d[1])//2 for d in ds)
 if sole:
  cc=2*q-2-ds[g][2]
  if cc>=1:
   ns=tuple(0 if i==g else d[2] for i,d in enumerate(ds))+tuple(d[0]for d in ds)+tuple(d[1]for d in ds);assert sum(ns)==cc+6
   yield ns,(1+cc)%2,E[g],tuple(range(1,cc))
 for C in range(max(1,q-1),cmax+1):
  for s in comps(C+1-q,4):
   if any(x>y for x,y in zip(s,cap)):continue
   ns=tuple(d[2]+2*s[i] for i,d in enumerate(ds))+tuple(d[0]for d in ds)+tuple(d[1]for d in ds);assert sum(ns)==2*C+6
   yield ns,1,None,tuple(2*h for h in range(1,C))

def cert_dual(M,p=0):
 rows=M.tolist();d=M.shape[1];piv={}
 for i,row in enumerate(rows):
  v=[F(x)for x in row]+[F(1)]if not p else [x%p for x in row]+[1]
  cert={i:F(1)if not p else 1}
  for j in range(d):
   a=v[j]
   if not a:continue
   if j not in piv:
    inv=1/a if not p else pow(a,-1,p)
    if not p:piv[j]=([x*inv for x in v],{k:x*inv for k,x in cert.items()})
    else:piv[j]=([x*inv%p for x in v],{k:x*inv%p for k,x in cert.items()})
    break
   w,c=piv[j]
   if not p:
    v=[x-a*y for x,y in zip(v,w)]
    for k,b in c.items():cert[k]=cert.get(k,0)-a*b
   else:
    v=[(x-a*y)%p for x,y in zip(v,w)]
    for k,b in c.items():cert[k]=(cert.get(k,0)-a*b)%p
  else:
   if not v[-1]:continue
   if not p:
    D=lcm(*(x.denominator for x in cert.values()));c={k:int(x*D)for k,x in cert.items()if x}
    G=gcd(*c.values());c={k:x//G for k,x in c.items()}
    assert all(sum(x*rows[k][j]for k,x in c.items())==0 for j in range(d));rhs=sum(c.values());assert rhs
   else:
    c={k:x for k,x in cert.items()if x};assert all(sum(x*rows[k][j]for k,x in c.items())%p==0 for j in range(d));rhs=sum(c.values())%p;assert rhs
   return rhs,c
 return None

@lru_cache(None)
def pf(n):return tuple(p for p in primes(abs(n))if p>=11)

def solve(E,ds,g,cap,sole,cmax=4,allQ=False,collect=False):
 R1=sum(d[0]for d in ds);R2=sum(d[1]for d in ds);R=R1+R2
 f=np.array([(R2,0)]*4+[(0,R2)]*4+[(R-6,-R1)]*4,dtype=np.int64);ts=E*3
 forb={(-R2,R2),(R-6-R2,-R1),(6-R,R)}
 for i,d in enumerate(ds):
  a,b=d[:2]
  if a>=2:forb.add((0,R2))
  if b>=2:forb.add((R-6,-R1))
  if a and b:forb.add((R-6,R2-R1))
  if d[2] or cap[i]:
   if a:forb.add((R2,R2))
   if b:forb.add((R-6+R2,-R1))
 ss=list(specs(E,ds,g,cap,sole,cmax));data={};exceptional=set();stats=Counter()
 def record(*n):
  for v in n:
   if v:exceptional.update(pf(int(v)))
 def get(k):
  if k not in data:
   ns,par,hit,targets=ss[k];X,As=(grid_any if allQ else grid)(E,ns,ts,par,hit);L=X@f
   eqs=tuple(tuple((int(a)-h*R2,int(b))for h in targets)for a,b in L)
   data[k]=(eqs,As)
  return data[k]
 def missing(eqs,x,p=0):
  if x is None:
   if p:return tuple(i for i,es in enumerate(eqs)if any(a%p==0 and b%p==0 for a,b in es))
   return tuple(i for i,es in enumerate(eqs)if any(a==0 and b==0 for a,b in es))
  if p:return tuple(i for i,es in enumerate(eqs)if any((a+b*x)%p==0 for a,b in es))
  return tuple(i for i,es in enumerate(eqs)if any(a*x.denominator+b*x.numerator==0 for a,b in es))
 def badroot(x,p=0):
  if x is None:return any((a%p==0 and b%p==0 if p else a==0 and b==0)for a,b in forb)
  if p:return any((a+b*x)%p==0 for a,b in forb)
  return any(a*x.denominator+b*x.numerator==0 for a,b in forb)
 def generic(p=0):
  if badroot(None,p):return set()
  best=None
  for k in range(len(ss)):
   eqs,As=get(k);inds=missing(eqs,None,p)
   assert 0 not in inds
   opts=[]
   for es in eqs:
    if p:opts.append(set((-a*pow(b,-1,p))%p for a,b in es if b%p))
    else:opts.append(set(F(-a,b)for a,b in es if b))
   wts=np.array([len(v)for v in opts],dtype=np.int64)
   for Q,A in As:
    M=A[:,inds];direct=np.flatnonzero(np.all(M%p==0,axis=1)if p else np.all(M==0,axis=1))
    if len(direct):
     S=A[direct];S=S%p if p else S
     rank=(S!=0)@wts
     for ii in np.argsort(rank,kind='stable')[:8]:
      alpha=S[ii];ids=np.flatnonzero(alpha);roots=set().union(*(opts[i]for i in ids if i));roots={x for x in roots if not badroot(x,p)}
      if best is None or len(roots)<len(best[0]):best=(roots,k,ids,1)
    elif modbad(M,p or 65537):
     ans=cert_dual(M,p)
     if ans:
      rhs,c=ans;alpha=sum((int(v)*A[j].astype(object)for j,v in c.items()),np.zeros(A.shape[1],dtype=object));alpha=alpha%p if p else alpha
      ids=np.flatnonzero(alpha);roots=set().union(*(opts[i]for i in ids if i));roots={x for x in roots if not badroot(x,p)}
      if best is None or len(roots)<len(best[0]):best=(roots,k,ids,rhs)
    if best is not None and not best[0]:break
   if best is not None and len(best[0])<=1:break
  if best is None:return None
  roots,k,ids,rhs=best
  if not p:
   record(rhs)
   eqs,As=get(k)
   for i in ids:
    if i:
     for a,b in eqs[i]:record(b if b else a)
   for x in roots:record(x.denominator)
  stats['generic']+=1
  return roots
 def point(x,p=0):
  if badroot(x,p):return True
  for k in range(len(ss)):
   eqs,As=get(k);inds=missing(eqs,x,p)
   for Q,A in As:
    M=A[:,inds]
    if np.any(np.all(M%p==0,axis=1)if p else np.all(M==0,axis=1)):rhs=1
    elif modbad(M,p or 65537):
     ans=dual(M,p if p else None)
     if ans is None:continue
     rhs=ans[0]
    else:continue
    if not p:
     record(rhs,x.denominator)
     for es in eqs:
      for a,b in es:record(a*x.denominator+b*x.numerator)
    stats['points']+=1;return True
  return False
 roots=generic()
 if roots is None:return False,('generic',),stats,exceptional
 bad=[]
 for x in roots:
  if not point(x):
   if not collect:return False,('point',x),stats,exceptional
   bad.append(('point',x))
 for p in sorted(exceptional):
  assert R2%p
  roots=generic(p)
  if roots is None:
   if not collect:return False,('modgeneric',p),stats,exceptional
   bad.append(('modgeneric',p));continue
  for x in roots:
   if not point(x,p):
    if not collect:return False,('modpoint',p,x),stats,exceptional
    bad.append(('modpoint',p,x))
 return not bad,bad if bad else None,stats,exceptional

def replay(shape,R):
 E=ES[shape];arr=list(cases(E,R,R));stats=Counter();ex=Counter();bad=[]
 expected={5:(161,120,477,240),6:(232,173,688,346)}
 assert len(arr)==expected[R][shape]
 for i,(ds,g,cap,sole)in enumerate(arr):
  ok,why,s,p=solve(E,ds,g,cap,sole,2)
  if not ok:ok,why,s,p=solve(E,ds,g,cap,sole,3)
  if not ok:ok,why,s,p=solve(E,ds,g,cap,sole,4)
  if not ok and R==5:ok,why,s,p=solve(E,ds,g,cap,sole,2,True)
  if not ok and R==6:
   ok,why,s,p=solve(E,ds,g,cap,sole,4,collect=True)
   assert shape==0 and i==122 and not ok
   assert set(why)=={('point',F(-1,2)),('point',F(1,2))} and not p
  stats.update(s);ex.update(p)
  if not ok:
   bad.append((i,why,ds,g,cap,sole));print("UNRESOLVED",bad[-1],flush=True)
 print("DONE",shape,R,len(arr),"unresolved",len(bad),"stats",stats,"exceptional",ex,flush=True)
 if R==5:assert not bad
 if R==6:assert len(bad)==int(shape==0)
 return bad
if __name__=="__main__":
 import argparse
 p=argparse.ArgumentParser();p.add_argument("--shape",type=int,required=True);p.add_argument("--R",type=int,default=5,choices=(5,6));a=p.parse_args()
 replay(a.shape,a.R)
