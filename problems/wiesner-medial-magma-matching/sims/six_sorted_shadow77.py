#!/usr/bin/env python3
"""Order-19 six-image all-heavy: sorted-profile shadows and all class subunions.
Derived from Agent17's E18 model. Every accepted certificate uses exact integer dual checking.
Run precompute.cpp in the working directory first.
"""
import argparse,json,sys,multiprocessing as mp
from itertools import product, permutations, combinations_with_replacement
from math import lcm
import numpy as np
import scipy.sparse as sp
from scipy.optimize import linprog

def comps(n,k):
 if k==1:yield (n,);return
 for x in range(n+1):
  for r in comps(n-x,k-1):yield (x,*r)
H=np.array(list(comps(19,6)),dtype=np.int16)
base=np.array([20**i for i in range(5,-1,-1)],np.int64);he=H@base
FAM=[tuple(map(int,l.split())) for l in open('families.txt')]
SH=[]
for s,*need in FAM:
 T=np.array(list(comps(s,6)),dtype=np.int16);p='_'.join(map(str,(s,*need)))
 idx=np.fromfile(p+'.idx',np.int32);ptr=np.fromfile(p+'.ptr',np.int32)
 SH.append((T,sp.csc_matrix((np.ones(len(idx),np.int32),idx,ptr),shape=(len(T),len(H)))))
mask=np.fromfile('masks.bin',np.uint8).reshape(6,10,len(H)).astype(bool)
OP={(b,e):np.array([(*a[:b],13-e,*a[b:]) for a in product(range(4),repeat=5) if sum(a)==e],dtype=np.int16) for b in range(6) for e in range(10)}

def C(t):return t*(t-1)//2

def profiles(E):
 for a in combinations_with_replacement(range(10),5):
  e=(E-sum(a),*a)
  if 0<=e[0]<=9 and sum(C(13-d)+max(0,d-5) for d in e)<=(347 if e[0]>=6 else 350):yield e

def known(e):
 h=[13-x for x in e]
 return (h[0]>=8 and h[5]>=9) or (h[0]>=10 and h[5]==8 and h[4]>=9)

def groups(cuts):
 assert tuple(sorted(set(cuts)))==cuts and all(2<=j<=5 for j in cuts)
 return ((0,),)+tuple(tuple(range(a,b)) for a,b in zip((1,)+cuts,cuts+(6,)))

def canonical(X,G):
 Y=X.copy()
 for a in G:
  if len(a)>1:Y[:,a]=np.sort(Y[:,a],axis=1)
 return Y

cache={}
def symdata(G):
 if G in cache:return cache[G]
 hc=np.flatnonzero((H==canonical(H,G)).all(axis=1));cmap=np.full(len(H),-1,np.int32);cmap[hc]=np.arange(len(hc))
 mats=[];rhs=[];desc=[]
 for (s,*need),(T,A0) in zip(FAM,SH):
  t=canonical(T,G);tc=np.flatnonzero((T==t).all(axis=1));te=T@base
  tmap=np.searchsorted(te[tc],t@base);assert np.array_equal(te[tc][tmap],t@base)
  w=np.bincount(tmap,minlength=len(tc));p=sp.csr_matrix((np.ones(len(T),np.int32),(tmap,np.arange(len(T)))),shape=(len(tc),len(T)))
  a=(p@A0[:,hc]).tocsc();a.sort_indices();mats.append(a);rhs.append(w)
  desc.extend([['shadow',s,*need,*map(int,T[t])] for t in tc])
 out=(hc,sp.vstack(mats,format='csc'),np.concatenate(rhs),desc,cmap)
 if len(cache)>=3:cache.pop(next(iter(cache)))
 cache[G]=out;return out

def build(e,cuts,fullcap=True):
 G=groups(cuts);hc,a,w,desc,cmap=symdata(G);W=H[hc]
 d0=e[0];ok=W[:,0]<=(5 if d0>=6 else 7 if d0==5 else 9);ok&=mask[0,d0,hc]
 P=sum(d>0 for d in e);ok&=W[:,0]<=13+P+(d0==0)
 if d0==0:ok&=W[:,0]>0
 for g in G[1:]:
  ds=tuple(e[b] for b in g);tests={}
  for b in g:
   for d in set(ds):
    t=mask[b,d,hc].copy();t&=W[:,b]<=13+P+(d==0)
    if d==0:t&=W[:,b]>0
    if d<=3:t&=W[:,b]<=9
    t&=np.minimum(W[:,0],6)+np.minimum(W[:,b],13-d)<=9
    tests[b,d]=t
  anyp=np.zeros(len(hc),bool)
  for perm in set(permutations(ds)):
   t=np.ones(len(hc),bool)
   for b,d in zip(g,perm):t&=tests[b,d]
   anyp|=t
  ok&=anyp
 Aids=hc[ok];n=len(Aids);ids=[Aids];lens=[n];counts=[13];types=[('A',)]
 for g in G:
  ds=[e[b] for b in g]
  for d in sorted(set(ds)):
   b=g[0];o=OP[b,d].copy();o[:,0]+=6;o=canonical(o,G)
   oi=np.unique(np.searchsorted(he,o@base));assert np.all(cmap[oi]>=0);ids.append(oi);lens.append(len(oi));counts.append(ds.count(d));types.append((b,d))
 allids=np.concatenate(ids);N=len(allids);V=H[Aids];Q=H[allids[n:]].copy();Q[:,0]-=6
 rows=[a[:,cmap[allids]]];rhs=list(map(int,w));desc=desc.copy()
 def add(v,b,d):rows.append(sp.csc_matrix(np.asarray(v,np.int32)[None,:]));rhs.append(int(b));desc.append(d)
 def aa(f,b,d):v=np.zeros(N,np.int32);v[:n]=f;add(v,b,d)
 start=0;cl=[]
 for i,s in enumerate(lens):
  row=np.zeros(N,np.int32);row[start:start+s]=1;add(row,counts[i],['count',*types[i]])
  if i:cl.append(np.arange(start-n,start-n+s))
  start+=s
 for g in G:aa((V[:,g]==0).sum(axis=1),sum(e[b] for b in g),['zero',list(g)])
 for g in G:
  for k in range(2,20):
   capsum=0
   for b in g:
    cap=1 if k>=10 or (b==0 and k>=6) else 13
    for t in range(2,cap+1):
     s=sum(C(max(0,t-e[j])) for j in range(6) if j!=b)
     if C(t)*k+s>9*C(t):cap=t-1;break
    capsum+=cap
   if capsum<13*len(g):aa((V[:,g]>=k).sum(axis=1),capsum,['rank',list(g),k])
 row=np.zeros(N,np.int32);row[n:]=(Q*(Q-1)//2).sum(axis=1);add(row,347 if d0>=6 else 350,['Mmax'])
 Uorbs={}
 for m in range(1,63):
  U=tuple(z for z in range(6) if m>>z&1);key=tuple(sum(z in U for z in g) for g in G);Uorbs.setdefault(key,[]).append(U)
 if fullcap:
  Jlist=[j for j in product(*[range(c+1) for c in counts[1:]]) if sum(j)]
 else:
  Jlist=[tuple(c if i==j else 0 for i,c in enumerate(counts[1:])) for j in range(len(cl))]+[tuple(counts[1:])]
 for key,orb in sorted(Uorbs.items()):
  VA=np.array([V[:,u].sum(axis=1) for u in orb],np.int16)
  QB=np.array([Q[:,u].sum(axis=1) for u in orb],np.int16).sum(axis=0).astype(np.int32)
  ac=[None]+[np.minimum(k,VA).sum(axis=0).astype(np.int32) for k in range(1,7)]
  for j in Jlist:
   k=sum(j);scale=lcm(*[c for i,c in zip(j,counts[1:]) if i]);row=np.zeros(N,np.int32);row[:n]=-scale*ac[k]
   for i,ji in enumerate(j):
    if ji:row[n+cl[i]]=scale*ji//counts[i+1]*QB[cl[i]]
   add(row,0,['cap',list(key),j])
 return sp.vstack(rows,format='csc'),np.array(rhs,np.int64),desc,n

def check(A,b,weights):
 Y=np.zeros(len(b),np.int64);seen=set();sw=0;bound=max(1,int(np.abs(A.data).max()),int(np.abs(b).max()))
 for i,w in weights:
  assert type(i) is int and type(w) is int and 0<=i<len(b) and w>0 and i not in seen
  sw+=w;seen.add(i);assert sw*bound<2**62;Y[i]=w
 m=int((A.T@Y).min());cost=int(b@Y);return m,cost,19*m-cost

def solve(e,cuts,fullcap=True):
 A,b,_,n=build(e,cuts,fullcap);N=A.shape[1];sel=np.unique(np.r_[np.arange(0,n,max(1,n//220)),np.arange(n,N)]).astype(np.int64)
 for it in range(60):
  r=linprog(-np.ones(len(sel)),A_ub=A[:,sel],b_ub=b,bounds=(0,None),method='highs',options={'time_limit':30})
  if not r.success:return None,str(r.message)
  if -r.fun>=19-1e-8:return None,'relaxed'
  y=np.maximum(0,-r.ineqlin.marginals)
  for Q in (10000,1000000,100000000):
   Y=np.ceil(y*Q).astype(np.int64);weights=[[int(i),int(Y[i])] for i in np.flatnonzero(Y)];m,cost,gap=check(A,b,weights)
   if m>0 and gap>0:return dict(weights=weights,min_coverage=m,cost=cost,gap=gap),'certified'
  cov=np.asarray(A.T@y).ravel();cov[sel]=np.inf;bad=np.flatnonzero(cov<1-1e-8)
  if not len(bad):return None,'rounding'
  if len(bad)>220:bad=bad[np.argpartition(cov[bad],219)[:220]]
  sel=np.unique(np.r_[sel,bad])
 return None,'limit'

def worker(arg):
 i,e=arg
 for cuts in [(),(3,),(4,),(2,4),tuple(j for j in range(2,6) if e[j]!=e[j-1])]:
  c,s=solve(e,cuts,False)
  if c:return dict(index=i,e=e,certificate=c,status=s,cuts=cuts,fullcap=False)
 for cuts in [(),(3,),(4,),(2,4),tuple(j for j in range(2,6) if e[j]!=e[j-1])]:
  c,s=solve(e,cuts,True)
  if c:return dict(index=i,e=e,certificate=c,status=s,cuts=cuts,fullcap=True)
 return dict(index=i,e=e,certificate=None,status=s)

def verify_one(arg):
 r,es=arg;e=tuple(r['e']);assert es[r['index']]==e
 A,b,_,_=build(e,tuple(r['cuts']),r['fullcap']);c=r['certificate'];m,cost,gap=check(A,b,c['weights'])
 assert (m,cost,gap)==(c['min_coverage'],c['cost'],c['gap']) and m>0 and gap>0
 return gap

if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('E',type=int);ap.add_argument('indices',nargs='*',type=int);ap.add_argument('--verify');ap.add_argument('--skip-known',action='store_true');ap.add_argument('--workers',type=int,default=4);args=ap.parse_args()
 es=[e for e in profiles(args.E) if not args.skip_known or not known(e)];print('profiles',len(es),'E',args.E,file=sys.stderr)
 with mp.Pool(args.workers) as pool:
  if args.verify:
   rs=[json.loads(l) for l in open(args.verify) if l.strip()];seen=set();todo=[]
   for r in rs:
    if r['certificate']:
     assert r['index'] not in seen;seen.add(r['index']);todo.append((r,es))
   gs=list(pool.imap_unordered(verify_one,todo,chunksize=1));print('CERTIFIED',len(gs),'of',len(es),'minimum margin',min(gs) if gs else None,'missing',sorted(set(range(len(es)))-seen))
  else:
   ids=args.indices or range(len(es))
   for r in pool.imap_unordered(worker,[(i,es[i]) for i in ids],chunksize=1):print(json.dumps(r,separators=(',',':')),flush=True)
