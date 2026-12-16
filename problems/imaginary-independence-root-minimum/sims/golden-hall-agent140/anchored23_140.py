#!/usr/bin/env python3
"""A140 exact Hall anchor, disjoint union transport, and graph-level certificate generation."""
import argparse, itertools as it, collections as co, json, gzip, time, sys
import transport78 as a78
C=a78.C; mult=a78.mult; ge=a78.ge; sub=a78.sub; plus=a78.plus; vectors=a78.vectors

def build(r,counts,edges,mode='z',switch=True,anchor=True,union=True,minimum=9):
 M,c=a78.build(r,counts,edges,mode,False)
 d=len(counts).bit_length()-1
 groups=[i for i,v in enumerate(counts) if v]+[len(counts)+i for i in range(d)]
 cap=tuple(counts[i] if i<len(counts) else 1 for i in groups);st=list(vectors(cap));zero=tuple(0 for _ in cap)
 z={(name[1],name[2]):i for i,name in enumerate(M.names) if name[0]=='z'}
 w={(name[1],name[2]):i for i,name in enumerate(M.names) if name[0]=='w'}
 om={p:r-max(k for a,k in z if a==p) for p in st}
 ranks={p:sum(p) for p in st};cl=[p for p in st if ranks[p] and ranks[p]==om[p]]
 if anchor:
  maximal=[R for R in cl if not any(R!=S and ge(S,R) for S in cl)]
  for t in st:
   if t==zero:continue
   best=[C(r,j) for j in range(r+1)]
   for R in maximal:
    poly=[C(r-ranks[R],j) for j in range(r+1)]
    for i,rr in enumerate(R):
     if not rr:continue
     lim=min(rr,cap[i]-t[i]);old=poly
     poly=[sum(C(rr,k)*old[j-k] for k in range(min(lim,j)+1)) for j in range(r+1)]
    best=[min(a,b) for a,b in zip(best,poly)]
   for j in range(1,r+1):
    terms=[(w[j,b],1) for b in st if (j,b) in w and ge(b,t)]
    if terms and best[j]<C(r,j):M.row(terms,best[j])
 if union:
  for ai,A in enumerate(cl):
   s=ranks[A]
   for B in cl[ai:]:
    t=ranks[B];D=plus(A,B)
    if s+t<minimum or not ge(cap,D):continue
    ka,kb,kd=r-s,r-t,r-om[D]
    ma,mb,md=mult(sub(cap,A),B),mult(sub(cap,B),A),mult(D,A)
    pa=co.defaultdict(list);pb=co.defaultdict(list);pd=co.defaultdict(list)
    for i in range(ka+1):
     for j in range(kb+1):
      for k in range(max(0,i+j-r),min(i,j,kd)+1):
       # CONDITIONAL: only use switch when every maximum-clique exterior has clique number <=8.
       if switch and (i==ka and j-k>8-t or j==kb and i-k>8-s):continue
       u=min(ma*M.hi[z[A,i]],mb*M.hi[z[B,j]],md*M.hi[z[D,k]])
       if not u:continue
       h=M.var(('union',A,B,i,j,k),0,u);pa[i].append((h,1));pb[j].append((h,1));pd[k].append((h,1))
    for i in range(ka+1):M.row(pa[i]+[(z[A,i],-ma)],0,True)
    for j in range(kb+1):M.row(pb[j]+[(z[B,j],-mb)],0,True)
    for k in range(kd+1):M.row(pd[k]+[(z[D,k],-md)],0,True)
 return M,c

def run(r,counts,edges,mode,limit,rounds,switch,minimum,path=None,check=False):
 start=time.monotonic();M,c=build(r,counts,edges,mode,switch,True,True,minimum);trace=[]
 args=[r,list(counts),[list(e) for e in edges],mode,switch,minimum]
 print('model',len(M.names),len(M.rows),'build',round(time.monotonic()-start,2),flush=True)
 if check:
  data=json.load(gzip.open(path,'rt'));assert data['args']==args
 for rep in range(rounds):
  if not a78.refine(M,c,r):status='bound contradiction';break
  if check:
   if rep>=len(data['trace']):status='open';break
   for d,D,V,ys,zs in data['trace'][rep]:
    d={int(i):v for i,v in d.items()};assert D>0 and M.cert(d,ys,zs,D)==V
    if not d:assert V<0;status='dual contradiction';break
    assert len(d)==1;i,v=next(iter(d.items()));assert v in (-1,1)
    if v==1:M.hi[i]=min(M.hi[i],V//D)
    else:M.lo[i]=max(M.lo[i],-(V//D))
   else:continue
   break
  M.prepare();logs=[];trace.append(logs);b,stat,val=M.optimize({},True,limit)
  if b and b[1]<0:
   logs.append(({},*b));status='dual contradiction';print('exact phase',b[1],b[0],flush=True);break
  print('round',rep,'phase',stat,val,[(M.lo[i],M.hi[i]) for i in c[2:]],flush=True)
  num=0
  for h in range(r,1,-1):
   i=c[h]
   for s in (1,-1):
    if M.lo[i]==M.hi[i]:continue
    d={i:s};b,stat,val=M.optimize(d,False,limit)
    if b is None:continue
    V=b[1]//b[0]
    if (s==1 and V<M.hi[i]) or (s==-1 and -V>M.lo[i]):
     logs.append((d,*b));num+=1
     if s==1:M.hi[i]=V
     else:M.lo[i]=-V
     print('bound',h,s,V,'time',round(time.monotonic()-start,1),flush=True)
  if num==0:status='open';break
 else:status='open'
 print('RESULT',r,counts,edges,mode,status,'secs',round(time.monotonic()-start,1),flush=True)
 if check:assert data['status']==status
 elif path:
  with gzip.open(path,'wt') as f:json.dump({'args':args,'trace':trace,'status':status},f,separators=(',',':'))
 return status

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--r',type=int,default=13);p.add_argument('--counts',nargs='+',type=int,required=True);p.add_argument('--edges',default='');p.add_argument('--mode',choices=['base','w','z','both','full'],default='z');p.add_argument('--limit',type=float,default=20);p.add_argument('--rounds',type=int,default=5);p.add_argument('--no-switch',action='store_true');p.add_argument('--minimum',type=int,default=9);p.add_argument('--record');p.add_argument('--check',action='store_true');a=p.parse_args();edges=tuple(tuple(map(int,x)) for x in a.edges.split(',') if x)
 run(a.r,tuple(a.counts),edges,a.mode,a.limit,a.rounds,not a.no_switch,a.minimum,a.record,a.check)
