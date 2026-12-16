#!/usr/bin/env python3
"""Strengthened exact certificate generator/verifier: residual shadows, balls, mixed compatibility.
Precompute shadows and the required ball files in the working directory. SciPy only proposes weights.
"""
import argparse,json,sys,multiprocessing as mp,os
from itertools import product, permutations, combinations_with_replacement
import numpy as np
import scipy.sparse as sp
from scipy.optimize import linprog

def comps(n,k):
 if k==1:yield (n,);return
 for x in range(n+1):
  for r in comps(n-x,k-1):yield (x,*r)
H=np.array(list(comps(19,6)),dtype=np.int16)
base=np.array([20**i for i in range(5,-1,-1)],np.int64);he=H@base
FAM=[(10,0,0),(8,4,1),(6,4,2),(4,4,3),(2,4,4),(6,5,1),(2,5,2),(0,5,3),(4,6,1),(0,6,2)]
SH=[]
for s,r,l in FAM:
 T=np.array(list(comps(s,6)),dtype=np.int16);p=f'{s}_{r}_{l}'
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
def symdata(G,mode=0):
 key=(G,mode)
 if key in cache:return cache[key]
 hc=np.flatnonzero((H==canonical(H,G)).all(axis=1));cmap=np.full(len(H),-1,np.int32);cmap[hc]=np.arange(len(hc))
 mats=[];rhs=[];desc=[]
 for (s,r,l),(T,A0) in zip(FAM,SH):
  t=canonical(T,G);tc=np.flatnonzero((T==t).all(axis=1));te=T@base
  tmap=np.searchsorted(te[tc],t@base);assert np.array_equal(te[tc][tmap],t@base)
  w=np.bincount(tmap,minlength=len(tc));p=sp.csr_matrix((np.ones(len(T),np.int32),(tmap,np.arange(len(T)))),shape=(len(tc),len(T)))
  a=(p@A0[:,hc]).tocsc();a.sort_indices();mats.append(a);rhs.append(w)
  desc.extend([['shadow',s,r,l,*map(int,T[t])] for t in tc])
 # Anticode balls: O(H,a) >= (p+10)/2, p even, 12..28.
 cuts=''.join(str(g[0]) for g in G[2:]); ps=(tuple(range(12,29,2)) if mode else (14,18,22,26,28)) if not cuts else (12,16,18,24,28)
 for p in ps:
  name=f'ball_{p}_{cuts}'
  if not all(os.path.isfile(name+x) for x in ('.idx','.ptr','.val')):raise FileNotFoundError(name)
  T=np.array(list(comps(p,6)),dtype=np.int16);t=canonical(T,G);tc=np.flatnonzero((T==t).all(axis=1));base32=np.array([32**i for i in range(5,-1,-1)],np.int64);te=T@base32
  tmap=np.searchsorted(te[tc],t@base32);assert np.array_equal(te[tc][tmap],t@base32)
  idx=np.fromfile(name+'.idx',np.int32);ptr=np.fromfile(name+'.ptr',np.int32);val=np.fromfile(name+'.val',np.int32)
  a=sp.csc_matrix((val,idx,ptr),shape=(len(tc),len(hc)));assert len(ptr)==len(hc)+1
  mats.append(a);rhs.append(np.bincount(tmap,minlength=len(tc)));desc.extend([['ball',p,*map(int,T[t])] for t in tc])
 out=(hc,sp.vstack(mats,format='csc'),np.concatenate(rhs),desc,cmap)
 if len(cache)>=1:cache.pop(next(iter(cache)))
 cache[key]=out;return out

def compatible_mixed(q,G,e):
 # q canonical mixed rows, unique heavy owner; test possible deficit assignment
 # in each group for every other owner, using exact minimum pair overlap.
 own=q.argmax(axis=1);ok=np.ones(len(q),bool)
 for g in G:
  ds=tuple(e[b] for b in g);tests={}
  for b in g:
   v=np.sort(np.minimum(q[:,[i for i in range(6) if i!=b]],3),axis=1)
   for d in set(ds):
    n,r=divmod(d,3);lb=q[:,b]+v[:,:n].sum(axis=1)+(np.minimum(v[:,n],r) if r else 0)
    tests[b,d]=np.where(own==b,(13-q[:,b])==d,lb<=3)
  anyp=np.zeros(len(q),bool)
  for perm in set(permutations(ds)):
   t=np.ones(len(q),bool)
   for b,d in zip(g,perm):t&=tests[b,d]
   anyp|=t
  ok&=anyp
 return ok

def build(e,cuts,mode=0):
 G=groups(cuts);hc,a,w,desc,cmap=symdata(G,mode);W=H[hc]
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
   oi=np.unique(np.searchsorted(he,o@base));assert np.all(cmap[oi]>=0)
   q=H[oi].copy();q[:,0]-=6;oi=oi[compatible_mixed(q,G,e)]
   ids.append(oi);lens.append(len(oi));counts.append(ds.count(d));types.append((b,d))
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
 own=Q.argmax(axis=1);off=Q.copy();off[np.arange(len(Q)),own]=0
 # Pairwise mixed overlap budget on each pair of owner groups.
 for i,g in enumerate(G):
  for j,h in enumerate(G[i:],i):
   if i==j:
    if len(g)<2:continue
    v=np.isin(own,g)*off[:,g].sum(axis=1);bd=3*C(len(g))
   else:
    v=np.isin(own,g)*off[:,h].sum(axis=1)+np.isin(own,h)*off[:,g].sum(axis=1);bd=3*len(g)*len(h)
   row=np.zeros(N,np.int32);row[n:]=v;add(row,bd,['Bpair',i,j])
 # All mixed rows have one heavy owner per color. For each l<=3,
 # Q_B overlap = sum_{z,l} C(k_zl+1,2), where k_zl counts offheavy hits.
 # Uniform layer tangents: C(k+1,2) >= t*k-C(t,2).
 L=np.array([(off>=l).sum(axis=1) for l in (1,2,3)],np.int32)
 for t in product(range(1,6),repeat=3):
  row=np.zeros(N,np.int32);row[n:]=np.array(t)@L;add(row,45+6*sum(C(v) for v in t),['Bmoment',*t])
 # Stronger all-A multi-coordinate positivity: union bound on missing colors.
 Uorbs={}
 for m in range(1,63):
  U=tuple(z for z in range(6) if m>>z&1);key=tuple(sum(z in U for z in g) for g in G);Uorbs.setdefault(key,[]).append(U)
 for key,orb in sorted(Uorbs.items()):
  VA=np.array([V[:,u].sum(axis=1) for u in orb],np.int16)
  QB=np.array([Q[:,u].sum(axis=1) for u in orb],np.int16).sum(axis=0).astype(np.int32)
  ac=[None]+[np.minimum(k,VA).sum(axis=0).astype(np.int32) for k in range(1,7)]
  d=sum(max(0,13-sum(e[z] for z in u)) for u in orb)
  if d:aa(-sum((V[:,u]>0).all(axis=1).astype(np.int32) for u in orb),-d,['positive',list(key)])
  for m in [1<<i for i in range(len(cl))]+[(1<<len(cl))-1]:
   J=[i for i in range(len(cl)) if m>>i&1];k=sum(counts[i+1] for i in J);row=np.zeros(N,np.int32);row[:n]=-ac[k]
   for i in J:row[n+cl[i]]=QB[cl[i]]
   add(row,0,['cap',list(key),m])
 return sp.vstack(rows,format='csc'),np.array(rhs,np.int64),desc,n

def check(A,b,weights):
 Y=np.zeros(len(b),np.int64);seen=set();sw=0;bound=max(1,int(np.abs(A.data).max()),int(np.abs(b).max()))
 for i,w in weights:
  assert type(i) is int and type(w) is int and 0<=i<len(b) and w>0 and i not in seen
  sw+=w;seen.add(i);assert sw*bound<2**62;Y[i]=w
 m=int((A.T@Y).min());cost=int(b@Y);return m,cost,19*m-cost

def solve(e,cuts,mode=0):
 A,b,desc,n=build(e,cuts,mode);N=A.shape[1];sel=np.unique(np.r_[np.arange(0,n,max(1,n//220)),np.arange(n,N)]).astype(np.int64)
 if not N:return None,'empty'
 rows=np.array([i for i,d in enumerate(desc) if d[0]!='ball'],np.int64)
 for it in range(100):
  B=A[:,sel];art=sp.csc_matrix(np.minimum(b[rows],0)[:,None]);r=linprog(np.r_[-np.ones(len(sel)),1000.],A_ub=sp.hstack([B[rows,:],art],format='csc'),b_ub=b[rows],bounds=(0,None),method='highs',options={'time_limit':15})
  if not r.success:return None,str(r.message)
  if -r.fun>=19-1e-8:
   vio=np.asarray(B@r.x[:-1]).ravel()-b;vio[rows]=-np.inf
   bad=np.flatnonzero(vio>1e-7)
   if not len(bad):return None,'relaxed'
   rel=vio[bad]/np.maximum(1,b[bad]);k=60
   if len(bad)>k:bad=bad[np.argpartition(rel,-k)[-k:]]
   rows=np.unique(np.r_[rows,bad]);continue
  y=np.zeros(len(b));y[rows]=np.maximum(0,-r.ineqlin.marginals)
  for Q in (10000,1000000,100000000):
   Y=np.ceil(y*Q).astype(np.int64);weights=[[int(i),int(Y[i])] for i in np.flatnonzero(Y)];m,cost,gap=check(A,b,weights)
   if m>0 and gap>0:return dict(weights=weights,min_coverage=m,cost=cost,gap=gap),'certified'
  cov=np.asarray(A.T@y).ravel();cov[sel]=np.inf;bad=np.flatnonzero(cov<1-1e-8)
  if not len(bad):return None,'rounding'
  if len(bad)>220:bad=bad[np.argpartition(cov[bad],219)[:220]]
  sel=np.unique(np.r_[sel,bad])
 return None,'limit'

def worker(arg):
 i,e,cuts,mode=arg
 if cuts is None:
  # One full group or a two-group split; choose largest gap first if requested.
  cuts=(max(range(2,6),key=lambda j:e[j]-e[j-1]),)
 c,status=solve(e,cuts,mode)
 return dict(index=i,e=e,certificate=c,status=status,cuts=cuts,mode=mode)

def verify_one(arg):
 r,es=arg;e=tuple(r['e']);assert es[r['index']]==e
 A,b,_,_=build(e,tuple(r['cuts']),r.get('mode',0));c=r['certificate'];m,cost,gap=check(A,b,c['weights'])
 assert (m,cost,gap)==(c['min_coverage'],c['cost'],c['gap']) and m>0 and gap>0
 return gap

if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('E',type=int);ap.add_argument('indices',nargs='*',type=int);ap.add_argument('--verify');ap.add_argument('--skip-known',action='store_true');ap.add_argument('--workers',type=int,default=3);ap.add_argument('--mode',type=int,choices=(0,1),default=0);ap.add_argument('--cuts',default='');ap.add_argument('--adaptive',action='store_true');args=ap.parse_args()
 es=[e for e in profiles(args.E) if not args.skip_known or not known(e)];print('profiles',len(es),'E',args.E,file=sys.stderr)
 with mp.Pool(args.workers) as pool:
  if args.verify:
   rs=[json.loads(l) for l in open(args.verify) if l.strip()];seen=set();todo=[]
   for r in rs:
    if r['certificate']:
     assert r['index'] not in seen;seen.add(r['index']);todo.append((r,es))
   todo.sort(key=lambda t:(t[0].get('mode',0),t[0]['cuts'],t[0]['index']));gs=list(pool.imap_unordered(verify_one,todo,chunksize=1));print('CERTIFIED',len(gs),'of',len(es),'minimum margin',min(gs) if gs else None,'missing',sorted(set(range(len(es)))-seen))
  else:
   ids=args.indices or range(len(es))
   for r in pool.imap_unordered(worker,[(i,es[i],None if args.adaptive else tuple(map(int,args.cuts)),args.mode) for i in ids],chunksize=1):print(json.dumps(r,separators=(',',':')),flush=True)
