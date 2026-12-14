#!/usr/bin/env python3
"""Joint Hall-compressed shadow patterns for colored parent cliques."""
import argparse, itertools as it, collections as co, json, gzip, time, functools as ft
import transport78 as a78
import anchored23_140 as anc
C=a78.C;mult=a78.mult;ge=a78.ge;sub=a78.sub;vectors=a78.vectors
@ft.lru_cache(None)
def parts(s,extra):
 if s==0:return ((),) if extra==0 else ()
 def rec(left,k,lower):
  if k==1:
   if left>=lower:yield (left,)
   return
  for x in range(lower,left//k+1):
   for tail in rec(left-x,k-1,x):yield (x,)+tail
 return tuple(rec(s+extra,s,1))
@ft.lru_cache(None)
def alloc(a,D):
 def rec(i,left):
  if i==len(a):
   if left==0:yield ()
   return
  if a[i]==0:
   for p in rec(i+1,left):yield ((),)+p
  else:
   for e in range(left+1):
    for pat in parts(a[i],e):
     for tail in rec(i+1,left-e):yield (pat,)+tail
 return tuple(rec(0,D-sum(a)))
@ft.lru_cache(None)
def local_hist(pat,b):
 h=[1]
 for p,t in zip(pat,b):
  if not t:continue
  q=co.Counter(sum(S) for S in it.combinations(p,t));new=[0]*(len(h)+max(q))
  for i,v in enumerate(h):
   if v:
    for j,w in q.items():new[i+j]+=v*w
  h=new
 return tuple(it.accumulate(h))
def build(r,counts,edges,mode,minimum,childmin,union,sw):
 M,c=anc.build(r,counts,edges,mode,sw,True,union,9)
 d=len(counts).bit_length()-1;groups=[i for i,v in enumerate(counts) if v]+[len(counts)+i for i in range(d)];cap=tuple(counts[i] if i<len(counts) else 1 for i in groups)
 z={(name[1],name[2]):i for i,name in enumerate(M.names) if name[0]=='z'};st=list(vectors(cap));om={a:r-max(k for a0,k in z if a0==a) for a in st};cl=[a for a in st if sum(a)==om[a]]
 for a in cl:
  s=sum(a)
  if s<minimum:continue
  hs=[]
  for k in range(r-s+1):
   vv=[]
   for pat in alloc(a,r-k):
    i=M.var(('hallpat',a,k,pat),0,M.hi[z[a,k]]);vv.append((i,1));hs.append((i,pat,k))
   M.row(vv+[(z[a,k],-1)],0,True)
  for b in vectors(a):
   t=sum(b)
   if not childmin<=t<s:continue
   factor=mult(sub(cap,b),sub(a,b));assert factor>0
   P=[(i,local_hist(p,b)) for i,p,k in hs]
   for h in range(1,r-t+1):
    terms=[(z[b,k],factor) for k in range(h,r-t+1)]
    for i,hh in P:
     x=hh[min(len(hh)-1,r-h)]
     if x:terms.append((i,-x))
    M.row(terms,0)
 return M,c

def run(a):
 start=time.monotonic();counts=tuple(a.counts);edges=tuple(tuple(map(int,x)) for x in a.edges.split(',') if x);args=[a.r,list(counts),[list(x) for x in edges],a.mode,a.minimum,a.childmin,a.union,not a.no_switch];M,c=build(a.r,counts,edges,a.mode,a.minimum,a.childmin,a.union,not a.no_switch)
 print('model',len(M.names),len(M.rows),'build',round(time.monotonic()-start,2),flush=True)
 if a.check:
  data=json.load(gzip.open(a.record,'rt'));assert data['args']==args
 trace=[];r=a.r
 for rep in range(a.rounds):
  if not a78.refine(M,c,r):status='bound contradiction';break
  if a.check:
   if rep>=len(data['trace']):status='open';break
   for d,D,V,ys,zs in data['trace'][rep]:
    d={int(i):v for i,v in d.items()};assert D>0 and M.cert(d,ys,zs,D)==V
    if not d:assert V<0;status='dual contradiction';break
    assert len(d)==1;i,v=next(iter(d.items()));assert v in (-1,1)
    if v==1:M.hi[i]=min(M.hi[i],V//D)
    else:M.lo[i]=max(M.lo[i],-(V//D))
   else:continue
   break
  M.prepare();logs=[];trace.append(logs);b,stat,val=M.optimize({},True,a.limit)
  if b and b[1]<0:
   logs.append(({},*b));status='dual contradiction';print('exact phase',b[1],b[0],flush=True);break
  print('round',rep,'phase',stat,val,[(M.lo[i],M.hi[i]) for i in c[2:]],flush=True)
  num=0
  for h in [r,r-1,2]+list(range(r-2,2,-1)):
   i=c[h]
   for s in (1,-1):
    if M.lo[i]==M.hi[i]:continue
    d={i:s};b,stat,val=M.optimize(d,False,a.limit)
    if b is None:continue
    V=b[1]//b[0]
    if (s==1 and V<M.hi[i]) or (s==-1 and -V>M.lo[i]):
     logs.append((d,*b));num+=1
     if s==1:M.hi[i]=V
     else:M.lo[i]=-V
     print('bound',h,s,V,'time',round(time.monotonic()-start,1),flush=True)
  if num==0:status='open';break
 else:status='open'
 print('RESULT',r,counts,edges,a.mode,status,'secs',round(time.monotonic()-start,1),flush=True)
 if a.check:assert data['status']==status
 elif a.record:
  with gzip.open(a.record,'wt') as f:json.dump({'args':args,'trace':trace,'status':status},f,separators=(',',':'))
 return status
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--r',type=int,default=13);p.add_argument('--counts',nargs='+',type=int,required=True);p.add_argument('--edges',default='');p.add_argument('--mode',choices=['base','w','z','both','full'],default='z');p.add_argument('--limit',type=float,default=20);p.add_argument('--rounds',type=int,default=5);p.add_argument('--no-switch',action='store_true');p.add_argument('--union',action='store_true');p.add_argument('--minimum',type=int,default=6);p.add_argument('--childmin',type=int,default=1);p.add_argument('--record');p.add_argument('--check',action='store_true');run(p.parse_args())
