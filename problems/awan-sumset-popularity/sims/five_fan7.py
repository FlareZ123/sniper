#!/usr/bin/env python3
"""Five active rays: exact exhaustive overcount and modular certificates.
Run: python five_fan7.py (Python 3 + SymPy).
Random choices only search for exact, reproducible certificates.
"""
import itertools as it
from collections import Counter
from math import gcd, comb
from functools import lru_cache
import random
import sympy as sp

def dot(a,b):return sum(x*y for x,y in zip(a,b))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def det(a,b):return a[0]*b[1]-a[1]*b[0]
def prim(a):
 g=gcd(*a)
 return tuple(x//g for x in a) if g else a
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

def hull(points):
 pts=sorted(set(points));L=[];U=[]
 for p in pts:
  while len(L)>1 and det(sub(L[-1],L[-2]),sub(p,L[-1]))<=0:L.pop()
  L.append(p)
 for p in pts[::-1]:
  while len(U)>1 and det(sub(U[-1],U[-2]),sub(p,U[-1]))<=0:U.pop()
  U.append(p)
 return L[:-1]+U[:-1]

def feasible_fan(P):
 S=set(P)|{mul(-1,p) for p in P};H=hull(S)
 X=max(abs(p[0]) for p in P);Y=max(abs(p[1]) for p in P)
 for x in range(-X,X+1):
  for y in range(-Y,Y+1):
   p=(x,y)
   if gcd(x,y)!=1 or p in S:continue
   if all(det(sub(b,a),sub(p,a))>=0 for a,b in zip(H,H[1:]+H[:1])):return False
 return True

def model(P,ss):
 M=len(P);Z=sectors(P);idx=[j for j in ss if j!=M];signed=set(P)|{mul(-1,p) for p in P}
 def form(rr):return tuple(v for j in idx for v in max([(0,0)]+list(rr),key=lambda r:dot(r,Z[j])))
 wf={p:form([p]) for p in P};pf={};tf={}
 for a,b in it.combinations(P,2):
  if abs(det(a,b))!=1 or sub(a,b) not in signed:continue
  pf[a,b]=form([a,b]);r=add(a,b)
  if r in P:tf[a,b,r]=add(wf[a],wf[b])
 B=[((1,0),(0,1))]+[((-a[1],a[0]),(-b[1],b[0]))for a,b in zip(P,P[1:])]
 B=B+[(mul(-1,a),mul(-1,b))for a,b in B]
 def dominates(f,g):
  d=sub(f,g)
  return all(dot(d[2*l:2*l+2],z)>=0 for l,j in enumerate(idx) for z in B[j])
 forbidden=set()
 for a,b in it.combinations(P,2):
  if prim(add(a,b)) not in signed or prim(sub(a,b)) not in signed:
   forbidden.add(add(wf[a],wf[b]))
 allf=set(wf.values())|set(pf.values())|set(tf.values());on0=set(wf.values())
 off0={f for f in allf if any(dominates(f,g)for g in forbidden)}
 if on0&off0:return None
 implied={f:{g for g in allf if dominates(f,g)} for f in allf}
 for rr,f in tf.items():
  implied[f]|={g for ab,g in pf.items() if set(ab)<=set(rr)}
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
  f=min(unk,key=lambda f:-len(imp[f]))
  on1=on|imp[f]
  if not on1&off:yield from rec(on1,off)
  off1=off|{g for g in allf if f in imp[g]}
  if not off1&on:yield from rec(on,off1)
 yield from rec(on0,off0)

def criterion(fs):
 L=list(fs);r=R(L)
 for a,b in it.combinations(L,2):
  rest=[f for f in L if f not in (a,b)]
  if fs[a]==-fs[b] and R(rest+[sub(a,b)])==r-1:return 'collapse'
  if fs[a]==fs[b] and R(rest)==r-2:return 'pair'
 return None

def classify(M=5,k=100):
 stats=Counter();bad=[]
 for pi,P in enumerate(fans(M)):
  if not feasible_fan(P):continue
  fsct=Counter();seen=set()
  for m in range(2,min(k,2*M)+1):
   for ss in it.combinations(range(2*M),m):
    if M not in ss or any(set(ss)<=set((a+j)%(2*M)for j in range(M))for a in range(2*M)):continue
    for fs,on in expressions(P,ss):
     cat=criterion(fs)
     if cat:fsct[cat]+=1;continue
     key=(ss,tuple(sorted(fs.items())))
     if key in seen:continue
     seen.add(key);fsct['bad']+=1;bad.append((P,ss,fs,on))
  stats.update(fsct);print('fan',pi,P,'stats',fsct,flush=True)
 return bad,stats

X=sp.Symbol('x')
@lru_cache(500000)
def factor_mask(co,p):
 n=len(co)-1
 fs=sp.factor_list(sp.Poly.from_list(list(co[::-1]),X,modulus=p))[1]
 mask=1
 for f,m in fs:
  for _ in range(m):mask |= mask<<f.degree()
 return mask & ((1<<n)-2)

def irreducibility(fs,n,max_trials=80,seed=711):
 rng=random.Random(seed);d=len(next(iter(fs)))
 mask=(1<<n)-2;cert=[]
 for trial in range(max_trials):
  p=(3,5,7,11,13,17,19,23,29,31,37,41,43)[trial%13]
  a=[rng.randrange(p) for _ in range(d)];b=[rng.randrange(p) for _ in range(d)]
  ab=[(dot(f,a)%p,dot(f,b)%p,c)for f,c in fs.items()]
  co=tuple(comb(n,j)*sum(c*u**j*v**(n-j)for u,v,c in ab)%p for j in range(n+1))
  if not co[-1]:continue
  m=factor_mask(co,p)
  if mask&m!=mask:
   cert.append((p,a,b,co,m));mask &= m
   if not mask:return cert
 return None

def grad_rank(fs,n):
 d=len(next(iter(fs)));rng=random.Random(2317);G=[]
 for i in range(10):
  z=[rng.randrange(-3,4)for _ in range(d)]
  G.append(tuple(sum(c*dot(f,z)**(n-1)*f[j] for f,c in fs.items())for j in range(d)))
  if R(G)>=3:return True
 return False

if __name__=='__main__':
 bad,stats=classify()
 print('CLASSIFY',stats,flush=True)
 assert stats['collapse']==32435 and stats['pair']==27896 and len(bad)==444
 for n in range(4,21):
  for i,(P,ss,fs,on) in enumerate(bad):
   assert grad_rank(fs,n),(n,i,'gradient')
   assert irreducibility(fs,n),(n,i,'irreducibility')
  print('DEGREE',n,'CERTIFIED',len(bad),flush=True)
