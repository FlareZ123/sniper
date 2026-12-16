#!/usr/bin/env python3
"""Exact degree-three Pisot carry automata using only real embedding tests.
Bounds at all other embeddings hold automatically for reachable differences.
"""
from collections import deque,Counter
from fractions import Fraction
import json,sys,time,signal,os
D=(0,2,3,4,5,6,7,8,10)
DELTAS=sorted({d-e for d in D for e in D})
Z=(0,0,0)

class Field:
 def __init__(self,a,b,c):
  self.a=a;self.b=b;self.c=c
  self.den=1<<64;self.lo=7*self.den;self.hi=9*self.den
  assert self.poly_at(self.lo,self.den)<0<self.poly_at(self.hi,self.den)
  self.refine()
 def poly_at(self,n,d):
  return n*n*n-self.a*n*n*d-self.b*n*d*d-self.c*d*d*d
 def refine(self):
  while self.hi-self.lo>1:
   m=(self.hi+self.lo)//2;v=self.poly_at(m,self.den)
   assert v!=0
   if v<0:self.lo=m
   else:self.hi=m
 def more(self):
  self.den*=1<<32;self.lo*=1<<32;self.hi*=1<<32;self.refine()
 def sign(self,t):
  x,y,z=t
  if x==y==z==0:return 0
  while True:
   l,h,d=self.lo,self.hi,self.den
   ll=x*d*d+y*(l if y>=0 else h)*d+z*(l*l if z>=0 else h*h)
   hh=x*d*d+y*(h if y>=0 else l)*d+z*(h*h if z>=0 else l*l)
   if ll>0:return 1
   if hh<0:return -1
   self.more()
 def step(self,t,e=0):
  x,y,z=t;return (self.c*z+e,x+self.b*z,y+self.a*z)
 def ok(self,t):
  x,y,z=t;u=self.step(t);v=(u[0]-x,u[1]-y,u[2]-z)
  return self.sign((10-v[0],-v[1],-v[2]))>=0 and self.sign((10+v[0],v[1],v[2]))>=0
 def pisot(self):
  a,b,c=self.a,self.b,self.c
  return self.sign((-abs(c),1,0))>0 and self.sign((c,1-a,1))>0 and self.sign((c,1+a,-1))>0

def parameters():
 for a in range(6,11):
  for b in range(-18,19):
   for c in range(-8,9):
    if c==0 or any(r**3-a*r*r-b*r-c==0 for r in range(-8,9) if r):continue
    if not (7**3-a*7**2-b*7-c<0<9**3-a*9**2-b*9-c):continue
    f=Field(a,b,c)
    if f.pisot():yield a,b,c

class Limit(Exception):pass

def differences(f,cap=100000):
 S=[Z];ids={Z:0};rows=[]
 for i,t in enumerate(S):
  row={}
  for e in DELTAS:
   tt=f.step(t,e)
   if tt not in ids:
    if not f.ok(tt):continue
    if len(S)>=cap:raise Limit(('difference',len(S)))
    ids[tt]=len(S);S.append(tt)
   row[e]=ids[tt]
  rows.append(row)
 back=[[] for _ in S]
 for i,row in enumerate(rows):
  for j in row.values():back[j].append(i)
 good={0};todo=[0]
 for j in todo:
  for i in back[j]:
   if i not in good:good.add(i);todo.append(i)
 remap={i:j for j,i in enumerate(sorted(good))}
 new=[{e:remap[j] for e,j in rows[i].items() if j in remap} for i in sorted(good)]
 return S,new

def automaton(f,cap=100000):
 S,rows=differences(f);n=len(rows)
 maps=[];start=[]
 for d in D:
  masks=[]
  for row in rows:
   m=0
   for e in D:
    j=row.get(d-e)
    if j is not None:m|=1<<j
   masks.append(m)
  maps.append(masks)
  m=0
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
    if len(Q)>=cap:raise Limit(('automaton',len(S),n,len(Q)))
    ids[t]=len(Q);Q.append(t)
   row.append(ids[t])
  edges.append(tuple(row))
 return len(S),n,edges

def minimize(rows):
 cls=[0]*len(rows)
 while True:
  keys=[tuple(-1 if j<0 else cls[j] for j in row) for row in rows]
  ids={};new=[ids.setdefault(k,len(ids)) for k in keys]
  if new==cls:
   R=[None]*len(ids)
   for i,k in enumerate(keys):R[new[i]]=k
   return R
  cls=new

def matvec(rows,w):
 return [sum(w[j] for j in row if j>=0) for row in rows]

def upper_cert(f,rows,cap=200):
 w=[1]*len(rows)
 for k in range(cap+1):
  u=matvec(rows,w)
  if all(y>0 and f.sign((-x,y,0))>0 for x,y in zip(u,w)):
   return k,max(Fraction(x,y) for x,y in zip(u,w))
  w=u
 return None

def brute(f,rows,nmax=4):
 p={Z};v=[1]*len(rows)
 for n in range(nmax+1):
  assert len(p)==v[0],(n,len(p),v[0])
  if n==nmax:break
  p={f.step(t,d) for t in p for d in D};v=matvec(rows,v)

def timeout(sig,frame):raise Limit('time')

def run_one(p):
 a,b,c=p;start=time.monotonic();f=Field(a,b,c)
 info={'p':p}
 try:
  signal.signal(signal.SIGALRM,timeout);signal.alarm(40)
  S,n,rows=automaton(f);info.update(S=S,live=n,states=len(rows))
  R=minimize(rows);info['min']=len(R)
  brute(f,R)
  z=upper_cert(f,R)
  if z is None:info.update(status='undecided')
  else:info.update(status='null',k=z[0],upper=float(z[1]))
 except Limit as e:info.update(status='limit',why=str(e))
 except Exception as e:info.update(status='error',why=repr(e))
 finally:signal.alarm(0)
 info['sec']=round(time.monotonic()-start,3)
 return info

if __name__=='__main__':
 import multiprocessing as mp
 params=list(parameters());assert len(params)==452,len(params)
 print('parameters',len(params),file=sys.stderr,flush=True)
 with mp.Pool(4) as pool:
  for r in pool.imap_unordered(run_one,params):print(json.dumps(r),flush=True)
