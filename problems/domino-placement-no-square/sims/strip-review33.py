#!/usr/bin/env python3
"""Independent reconstruction of A40's strip closure; additional cap stress test.
Uses A33's exact infinite-grid successor semantics, not A40's checker.
"""
from pathlib import Path
import importlib.util
import sys
from collections import Counter,deque
spec=importlib.util.spec_from_file_location('exact33',Path(__file__).with_name('exact-small33.py'))
mod=importlib.util.module_from_spec(spec);sys.modules[spec.name]=mod;spec.loader.exec_module(mod)
State,nb,advance,initial,choices=mod.State,mod.nb,mod.advance,mod.initial,mod.choices
A=('DL','LD','RD','DR'); B=('DL','LD','LU','UL'); C=('UR','RU','RD','DR')
PER=((),B,C)
D={'D':(1,0),'U':(-1,0),'R':(0,1),'L':(0,-1)};INV={x:y for y,x in D.items()}
def step(p,d):return tuple(x+y for x,y in zip(p,D[d]))
def label(p,q):return INV[(q[0]-p[0],q[1]-p[1])]
def state(word):
 s=initial(((0,0),(0,1)));S=set(s.occ)
 for a,b in word:
  x=step(s.h,a);y=step(x,b)
  assert x not in S and y not in S and x!=y
  s=advance(s,(x,y));S.update((x,y))
 return s

def low_good(s):
 S=set(s.occ); blocked=S-{s.h};leaves=[]
 for p in {v for u in S for v in nb(u)}-S:
  deg=4-sum(x in blocked for x in nb(p))
  if not deg:return False
  if deg==1:
   leaves.append(p)
   if len(leaves)>1 or (sum(p)-sum(s.h))%2:return False
 return True

def transitions(s):
 raw=choices(s)
 return {label(s.h,x)+label(x,y) for x,y in raw if low_good(advance(s,(x,y)))}

def factor(word):
 a=0
 while word[4*a:4*a+4]==A:a+=1
 w=word[4*a:];b=0;t=0
 for j,P in enumerate(PER[1:],1):
  if w[:4]==P:
   t=j
   while w[4*b:4*b+4]==P:b+=1
   break
 T=w[4*b:];assert len(T)<=8,(a,t,b,T)
 return min(a,12),t,min(b,12),T

def expand(q,ai=0,bi=0):
 a,t,b,T=q
 return A*(a+ai)+PER[t]*(b+bi)+T

def run(stress):
 q0=factor(('DL',));done={q0};q=deque([q0]);E=0;capchecks=0
 while q:
  u=q.popleft();w=expand(u);s=state(w);assert low_good(s);ts=transitions(s)
  if stress and (u[0]==12 or u[2]==12):
   ai=5 if u[0]==12 else 0;bi=7 if u[2]==12 else 0
   sw=state(expand(u,ai,bi));assert low_good(sw);assert transitions(sw)==ts;capchecks+=1
  for e in ts:
   v=factor(w+(e,));E+=1
   if v not in done:done.add(v);q.append(v)
 assert len(done)==4805 and E==4830
 if stress: assert capchecks==729
 print('Independent CLOSED',len(done),E,'cap expanded-state tests',capchecks,'types',Counter(x[1] for x in done),flush=True)
 small=[u for u in done if u[0]==u[2]==0 and len(u[3])==7]
 assert len(small)==2
 for u in small:
  s=state(expand(u));rr,cc=zip(*s.occ);dims=max(rr)-min(rr)+1,max(cc)-min(cc)+1
  assert dims!=(4,4);print('side4',u[3],dims)
if __name__=='__main__':run('--stress' in sys.argv)
