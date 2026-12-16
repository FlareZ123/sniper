#!/usr/bin/env python3
"""Finite net-interval graph for cubic Pisot digit attractors, scaled hull [0,10]."""
from cubic_pisot import Field,parameters,D,Limit,timeout,Z
from functools import cmp_to_key,lru_cache
import json,sys,time,signal
H=(10,0,0)
def add(x,y):return tuple(a+b for a,b in zip(x,y))
def sub(x,y):return tuple(a-b for a,b in zip(x,y))
def net_graph(f,cap=100000):
 @lru_cache(maxsize=500000)
 def sign(t):return f.sign(t)
 def cmp(x,y):return sign(sub(x,y))
 key=cmp_to_key(cmp)
 digit=[(-d,d,0) for d in D]
 root=(H,(Z,))
 Q=[root];ids={root:0};R=[];gaps=[]
 for L,P in Q:
  W=f.step(L)
  starts=set(add(f.step(t),d) for t in P for d in digit)
  starts={t for t in starts if cmp(t,W)<0 and sign(add(t,H))>0}
  E={Z,W}
  for t in starts:
   if sign(t)>0:E.add(t)
   u=add(t,H)
   if cmp(u,W)<0:E.add(u)
  ep=sorted(E,key=key)
  row=[];bad=False
  start_sorted=sorted(starts,key=key); active=set();idx=0
  for u,v in zip(ep,ep[1:]):
   while idx<len(start_sorted) and cmp(start_sorted[idx],u)<=0:
    active.add(start_sorted[idx]);idx+=1
   active={t for t in active if cmp(add(t,H),v)>=0}
   if not active:bad=True;continue
   child=(sub(v,u),tuple(sorted(sub(t,u) for t in active)))
   if child not in ids:
    if len(Q)>=cap:raise Limit(('net',len(Q)))
    ids[child]=len(Q);Q.append(child)
   row.append(ids[child])
  R.append(tuple(row));gaps.append(bad)
 back=[[] for _ in Q]
 for i,row in enumerate(R):
  for j in set(row):back[j].append(i)
 bad={i for i,b in enumerate(gaps) if b};todo=list(bad)
 for j in todo:
  for i in back[j]:
   if i not in bad:bad.add(i);todo.append(i)
 return Q,R,gaps,bad

def run_one(p):
 a,b,c=p;start=time.monotonic();f=Field(a,b,c);info={'p':p}
 try:
  signal.signal(signal.SIGALRM,timeout);signal.alarm(40)
  Q,R,gaps,bad=net_graph(f)
  info.update(states=len(Q),gaps=sum(gaps),good=len(Q)-len(bad),status='cantorval' if len(bad)<len(Q) else 'null')
 except Limit as e:info.update(status='limit',why=str(e))
 except Exception as e:info.update(status='error',why=repr(e))
 finally:signal.alarm(0)
 info['sec']=round(time.monotonic()-start,3);return info

if __name__=='__main__':
 import multiprocessing as mp
 params=list(parameters());assert len(params)==452
 with mp.Pool(4) as pool:
  for r in pool.imap_unordered(run_one,params):print(json.dumps(r),flush=True)
