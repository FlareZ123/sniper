#!/usr/bin/env python3
"""Relaxed automata: discard competitors not on sufficiently short exact-overlap paths.
Every lex-minimal word is still accepted, so a strict spectral bound is rigorous.
"""
from cubic_pisot import *

def graph_short(f):
 _,r=differences(f);n=len(r)
 dist=[10**9]*n;dist[0]=0;todo=[0];back=[[] for _ in r]
 for i,row in enumerate(r):
  for j in row.values():back[j].append(i)
 for i in todo:
  for j in r[i].values():
   if dist[j]>dist[i]+1:dist[j]=dist[i]+1;todo.append(j)
 rev=[10**9]*n;rev[0]=0;todo=[0]
 for j in todo:
  for i in back[j]:
   if rev[i]>rev[j]+1:rev[i]=rev[j]+1;todo.append(i)
 return r,[x+y for x,y in zip(dist,rev)]

def restrict(r,dist,L):
 keep=[i for i,x in enumerate(dist) if x<=L];ix={i:j for j,i in enumerate(keep)}
 return [{e:ix[j] for e,j in r[i].items() if j in ix} for i in keep]

def dfa(rows,cap=30000):
 maps=[];start=[]
 for d in D:
  masks=[]
  for row in rows:
   m=0
   for e in D:
    j=row.get(d-e)
    if j is not None:m|=1<<j
   masks.append(m)
  maps.append(masks);m=0
  for e in D:
   if e<d:
    j=rows[0].get(d-e)
    if j is not None:m|=1<<j
  start.append(m)
 Q=[0];ids={0:0};edges=[]
 for s in Q:
  bits=[];z=s
  while z:
   x=z&-z;bits.append(x.bit_length()-1);z^=x
  row=[]
  for d,ms in enumerate(maps):
   t=start[d]
   for i in bits:t|=ms[i]
   if t&1:row.append(-1);continue
   if t not in ids:
    if len(Q)>=cap:raise Limit(('relaxed automaton',len(Q)))
    ids[t]=len(Q);Q.append(t)
   row.append(ids[t])
  edges.append(tuple(row))
 return edges

def run_one(p):
 t0=time.monotonic();f=Field(*p);result={'p':p,'status':'unresolved','trials':[]}
 try:
  signal.signal(signal.SIGALRM,timeout);signal.alarm(80)
  r,dist=graph_short(f);n0=-1
  for L in range(4,21):
   rows=restrict(r,dist,L);n=len(rows)
   if n==n0:continue
   n0=n
   try:R0=dfa(rows,50000)
   except Limit:break
   R=minimize(R0)
   z=upper_cert(f,R,cap=150)
   result['trials'].append((L,n,len(R0),len(R)))
   if z is not None:
    result.update(status='null',L=L,k=z[0],upper=float(z[1]));break
   if n==len(r):break
 except Limit as e:result.update(why=str(e))
 except Exception as e:result.update(status='error',why=repr(e))
 finally:signal.alarm(0)
 result['sec']=round(time.monotonic()-t0,3);return result
if __name__=='__main__':
 import multiprocessing as mp
 params=json.load(open('cubic_unresolved.json'))
 with mp.Pool(3,maxtasksperchild=4) as pool:
  for r in pool.imap_unordered(run_one,params):print(json.dumps(r),flush=True)
