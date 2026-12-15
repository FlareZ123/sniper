"""Exact bounded generic minimal-fan absolute-irreducibility certificates.
Standard library only. Run: python3 check_fixed_top_fans140.py 3 4 5 [6 ...]
The enumeration is a safe overcount, not a feasibility solver.
"""
import itertools as it
from collections import Counter
from math import gcd,comb
from functools import lru_cache
import random

def dot(a,b):return sum(x*y for x,y in zip(a,b))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def det(a,b):return a[0]*b[1]-a[1]*b[0]
@lru_cache(1000000)
def rank(fs):
 p={}
 for r in fs:
  a=list(r)
  for k,b in sorted(p.items()):
   c=a[k]
   if c:
    d=b[k];a=[d*x-c*y for x,y in zip(a,b)];g=gcd(*a)
    if g:a=[x//g for x in a]
  k=next((k for k,x in enumerate(a) if x),None)
  if k is not None:p[k]=a
 return len(p)
def R(fs):return rank(tuple(sorted(fs)))
def fans(m):
 F={((1,0),(0,1))}
 for _ in range(m-2):
  F={f[:i+1]+(add(f[i],f[i+1]),)+f[i+1:] for f in F for i in range(len(f)-1)}
 return sorted(f for f in F if f<=tuple((y,x) for x,y in f[::-1]))
def sectors(P):
 Z=[(1,1)]+[(-a[1]-b[1],a[0]+b[0]) for a,b in zip(P,P[1:])]
 return Z+[mul(-1,z) for z in Z]
def model(P,ss):
 M=len(P);Z=sectors(P);idx=[j for j in ss if j!=M];signed=set(P)|{mul(-1,p)for p in P}
 for a,b in it.permutations(P,2):
  if any(det(sub(a,b),r)==0 for r in P):
   if not any(max(0,dot(a,Z[j]))>max(0,dot(b,Z[j]))for j in ss):return None
 def form(rr):return tuple(v for j in idx for v in max([(0,0)]+list(rr),key=lambda r:dot(r,Z[j])))
 wf={p:form([p])for p in P};pf={};tf={}
 for a,b in it.combinations(P,2):
  if det(a,b)!=1:continue
  if sub(a,b)not in signed:
   assert (a,b)==(P[0],P[-1]);assert add(a,b)in P;continue
  pf[a,b]=form([a,b]);r=add(a,b)
  if r in P:tf[a,b,r]=add(wf[a],wf[b])
 B=[((1,0),(0,1))]+[((-a[1],a[0]),(-b[1],b[0]))for a,b in zip(P,P[1:])]
 B=B+[(mul(-1,a),mul(-1,b))for a,b in B]
 def dominates(f,g):
  d=sub(f,g);return all(dot(d[2*l:2*l+2],z)>=0 for l,j in enumerate(idx)for z in B[j])
 forbidden=set()
 for a,b in zip(P,P[1:]):
  if any(dot(a,Z[j])>0>dot(b,Z[j])for j in ss)and any(dot(b,Z[j])>0>dot(a,Z[j])for j in ss):
   forbidden.add(add(wf[a],wf[b]))
 if any(dot(P[0],Z[j])>0 and dot(P[-1],Z[j])>0 for j in ss):
  forbidden.add(add(wf[P[0]],wf[P[-1]]))
 allf=set(wf.values())|set(pf.values())|set(tf.values());on0=set(wf.values())
 off0={f for f in allf if any(dominates(f,g)for g in forbidden)}
 if on0&off0:return None
 implied={f:{g for g in allf if dominates(f,g)}for f in allf}
 for rr,f in tf.items():implied[f]|={g for ab,g in pf.items()if set(ab)<=set(rr)}
 on0|=set().union(*(implied[f]for f in on0))
 if on0&off0:return None
 off0|={f for f in allf if implied[f]&off0}
 if on0&off0:return None
 return wf,pf,tf,allf,on0,off0,implied

def expressions(P,ss):
 model1=model(P,ss)
 if model1 is None:return
 wf,pf,tf,allf,on0,off0,imp=model1
 def rec(on,off):
  unk=allf-on-off
  if not unk:
   expr=Counter(wf.values())
   for f in pf.values():
    if f in on:expr[f]-=1
   for f in tf.values():
    if f in on:expr[f]+=1
   fs={f:c for f,c in expr.items() if c}
   if fs:yield fs,on
   return
  f=min(unk,key=lambda f:(-len(imp[f]),f))
  on1=on|imp[f]
  if not on1&off:yield from rec(on1,off)
  off1=off|{g for g in allf if f in imp[g]}
  if not off1&on:yield from rec(on,off1)
 yield from rec(on0,off0)

def criteria(fs):
 L=list(fs);r=R(L)
 for a,b in it.combinations(L,2):
  rest=[f for f in L if f not in (a,b)]
  if fs[a]==-fs[b] and R(rest+[sub(a,b)])==r-1:return 'collapse',a,b,rest
  if fs[a]==fs[b] and R(rest)==r-2:return 'pair',a,b,rest
 return 'residual',None,None,None

def classify(M,k=5):
 for P in fans(M):
  seen=set()
  for m in range(2,min(k,2*M)+1):
   for ss in it.combinations(range(2*M),m):
    if M not in ss or any(set(ss)<=set((a+j)%(2*M)for j in range(M))for a in range(2*M)):continue
    for fs,on in expressions(P,ss):
     key=(ss,tuple(sorted(fs.items())))
     if key in seen:continue
     seen.add(key)
     yield P,ss,fs

def ev(fs,z,p):return sum(c*pow(dot(f,z)%p,4,p) for f,c in fs.items())%p
def grad_nonzero(fs,z,p):
 x=[(f,c*pow(dot(f,z)%p,3,p)) for f,c in fs.items()]
 return any(sum(c*f[i] for f,c in x)%p for i in range(len(z)))
def irreducible_quartic(co,p):
 if not co[4]:return False
 z=pow(co[4],-1,p);c=[a*z%p for a in co]
 if any(sum(a*pow(i,j,p) for j,a in enumerate(c))%p==0 for i in range(p)):return False
 for b in range(1,p):
  e=c[0]*pow(b,-1,p)%p
  for a in range(p):
   d=(c[3]-a)%p
   if (b+e+a*d-c[2])%p==0 and (a*e+b*d-c[1])%p==0:return False
 return True

def cert(fs,seed=140):
 rng=random.Random(seed);d=len(next(iter(fs)))
 for p in (3,5,7,11,13,17,19,23,29,31):
  z=None
  for trial in range(100):
   v=[rng.randrange(p) for _ in range(d)]
   if ev(fs,v,p)==0 and grad_nonzero(fs,v,p):z=v;break
  if z is None:continue
  for trial in range(100):
   a=[rng.randrange(p) for _ in range(d)];b=[rng.randrange(p) for _ in range(d)]
   ab=[(dot(f,a)%p,dot(f,b)%p,c)for f,c in fs.items()]
   co=tuple(comb(4,j)*sum(c*u**j*v**(4-j)for u,v,c in ab)%p for j in range(5))
   if irreducible_quartic(co,p):return p,a,b,z,co
 return None

def zero4(fs):
 n=len(next(iter(fs))) if fs else 0
 return all(sum(c*f[i]*f[j]*f[k]*f[l] for f,c in fs.items())==0 for i,j,k,l in it.combinations_with_replacement(range(n),4))

def main():
 import sys
 for M in map(int,sys.argv[1:] or (3,4,5)):
  st=Counter();fail=[]
  for P,ss,fs in classify(M):
   cat,a,b,rest=criteria(fs);st[cat]+=1
   if cat=='collapse':
    delta=sub(a,b);i=next(i for i,v in enumerate(delta) if v)
    new={}
    for f in rest:
     g=tuple(delta[i]*f[j]-delta[j]*f[i] for j in range(len(f)) if j!=i)
     new[g]=new.get(g,0)+fs[f]
    if zero4(new):st['collapsezero']+=1;fail.append((P,ss,fs,cat))
    else:st['collapsenonzero']+=1
    continue
   if cat=='pair':
    if zero4({f:fs[f] for f in rest}):st['pairzero']+=1;fail.append((P,ss,fs,cat));continue
    st['pairnonzero']+=1;continue
   c=cert(fs)
   if c is None:fail.append((P,ss,fs,cat));st['fail']+=1
   else:st['abs']+=1
  print('M',M,st,'failure examples',fail[:8],flush=True)
  assert not fail, (M,len(fail))
  expected={3:(12,36,0),4:(287,211,6),5:(5484,2646,382)}
  if M in expected:
   assert (st['collapsenonzero'],st['pairnonzero'],st['abs'])==expected[M]
if __name__=='__main__':main()
