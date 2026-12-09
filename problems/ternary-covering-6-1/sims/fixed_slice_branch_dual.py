"""Proof-producing integer multicover relaxation with deficit + odd cycles.
LP discovers branches and weights. Integer-only replay validates every node.
"""
import argparse,concurrent.futures,json,pathlib,sys,time
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import lil_matrix,csc_matrix
from fixed_slice_cycle_dual import classes,cyclecuts
from fixed_slice_neighborhood import X,B,ALL,mask,points,cover
from fixed_slice_cycle_check import row as checked_row

def rows(a,u):
 T=ALL^(a|u)
 R=[('d'+str(x),B[x],x,2-(B[x]&u).bit_count()) for x in points(T) if (B[x]&u).bit_count()<2]
 R += [('c'+','.join(map(str,ws)),q,-1,1) for q,ws in cyclecuts(a,u)]
 return R

def leaf(R,l,h,s,w):
 b=s-sum(l)
 if b<0:return True
 c=[0]*243;val=0
 for i,v in w:
  assert 0<=i<len(R) and v>=0
  _,q,x,d=R[i];D=max(0,d-sum(l[y] for y in points(q))-(l[x] if x>=0 else 0));val+=D*v
  for y in points(q):c[y]+=v
  if x>=0:c[x]+=v
 return val>sum(sorted([c[y] for y in X for _ in range(h[y]-l[y])],reverse=True)[:b])

def replay(a,s,R,P):
 u=ALL^cover(a);assert s==72-a.bit_count()-u.bit_count()
 for k,q,x,d in R:assert (q,x,d)==checked_row(a,u,k)
 n=0
 def rec(p,l,h):
  nonlocal n
  n+=1
  if p[0]=='budget':assert sum(l)>s;return
  if p[0]=='dual':assert leaf(R,l,h,s,p[1]);return
  assert p[0]=='branch';_,i,c,L,H=p;assert 0<=i<243 and l[i]<=c<h[i]
  h1=h.copy();h1[i]=c;rec(L,l,h1);l1=l.copy();l1[i]=c+1;rec(H,l1,h)
 rec(P,[0]*243,[1 if u>>y&1 else 2 for y in X])
 return n

def solve(arg):
 ids,a,limit,seconds,folder=arg;u=ALL^cover(a);s=72-a.bit_count()-u.bit_count();R=rows(a,u);N=len(R)
 M=lil_matrix((N,243),dtype=np.int64);D=np.array([r[3] for r in R])
 for i,(_,q,x,d) in enumerate(R):
  for y in points(q):M[i,y]=1
  if x>=0:M[i,x]=2
 M=csc_matrix(M);l0=np.zeros(243,dtype=np.int64);h0=np.array([1 if u>>y&1 else 2 for y in X],dtype=np.int64)
 nodes=0;lpcount=0;leaves=0;t=time.monotonic();last=None
 def rec(l,h,parentw=None):
  nonlocal nodes,lpcount,leaves,last
  nodes+=1
  if nodes>limit or time.monotonic()-t>seconds:raise TimeoutError()
  b=s-int(l.sum());ll=l.tolist();hh=h.tolist()
  if b<0:leaves+=1;return ['budget']
  if parentw and leaf(R,ll,hh,s,parentw):leaves+=1;return ['dual',parentw]
  residual=np.maximum(0,D-M@l);caps=h-l
  impossible=np.flatnonzero(M@caps<residual)
  if len(impossible):
   i=int(impossible[0]);w=[(i,1)];assert leaf(R,ll,hh,s,w);leaves+=1;return ['dual',w]
  r=linprog(np.ones(243),A_ub=-M,b_ub=-residual,bounds=list(zip(np.zeros(243),caps)),method='highs');lpcount+=1
  if not r.success:raise RuntimeError(r.message)
  if r.fun>b+1e-8:
   w=-r.ineqlin.marginals
   for den in [2,3,4,6,12,24,48,100,1000,10000,100000,1000000,10000000]:
    z=[(i,max(0,int(round(x*den)))) for i,x in enumerate(w) if round(x*den)>0]
    if leaf(R,ll,hh,s,z):leaves+=1;return ['dual',z]
  else:
   w=-r.ineqlin.marginals
   z=[(i,max(0,int(round(x*1000)))) for i,x in enumerate(w) if round(x*1000)>0]
  v=r.x+l;frac=np.abs(v-np.rint(v));f=[i for i in X if frac[i]>1e-7 and l[i]<h[i]]
  if not f:
   p=np.rint(v).astype(np.int64)
   if np.all(M@p>=D) and p.sum()<=s:last=p.tolist();return None
   f=[i for i in X if l[i]<h[i]]
   if not f:raise RuntimeError('No valid leaf')
  i=max(f,key=lambda i:(frac[i],M.indptr[i+1]-M.indptr[i],-i));cut=int(np.floor(v[i]));cut=max(int(l[i]),min(int(h[i])-1,cut))
  if nodes%100==0:print(ids.split(',')[0], 'nodes',nodes,'lp',lpcount,'leaves',leaves, 'time',round(time.monotonic()-t,1),file=sys.stderr,flush=True)
  h1=h.copy();h1[i]=cut;L=rec(l,h1,z)
  if L is None:return None
  l1=l.copy();l1[i]=cut+1;H=rec(l1,h,z)
  if H is None:return None
  return ['branch',i,cut,L,H]
 try:
  P=rec(l0,h0);status='UNSAT' if P is not None else 'SAT_RELAXATION'
 except TimeoutError:P=None;status='UNKNOWN'
 if status=='UNSAT':
  assert replay(a,s,R,P)==nodes
  # Retain only rows actually used by the proof.
  used=set()
  def collect(p):
   if p[0]=='dual':used.update(i for i,w in p[1])
   elif p[0]=='branch':collect(p[3]);collect(p[4])
  collect(P);ix={i:j for j,i in enumerate(sorted(used))}
  def rewrite(p):
   if p[0]=='dual':p[1]=[(ix[i],w) for i,w in p[1]]
   elif p[0]=='branch':rewrite(p[3]);rewrite(p[4])
  rewrite(P);R1=[R[i] for i in sorted(used)];assert replay(a,s,R1,P)==nodes
  path=pathlib.Path(folder)/(ids.split(',')[0]+'.json');path.write_text(json.dumps({'A':list(points(a)),'s':s,'rows':[k for k,q,x,d in R1],'proof':P},separators=(',',':'))+'\n')
 return dict(ids=ids,status=status,nodes=nodes,lp=lpcount,leaves=leaves,rows=N,seconds=round(time.monotonic()-t,3),model=last)

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--classes',default='fixed_slice_canon.log');p.add_argument('--cases');p.add_argument('--jobs',type=int,default=1);p.add_argument('--limit',type=int,default=10000);p.add_argument('--seconds',type=int,default=300);p.add_argument('--folder',default='fixed-slice-proofs');args=p.parse_args();pathlib.Path(args.folder).mkdir(exist_ok=True)
 C=[(i,a,args.limit,args.seconds,args.folder) for i,a in classes(args.classes) if not args.cases or i.split(',')[0] in args.cases.split(',')]
 with concurrent.futures.ProcessPoolExecutor(max_workers=args.jobs) as ex:
  for f in concurrent.futures.as_completed([ex.submit(solve,c) for c in C]):print(json.dumps(f.result()),flush=True)
