#!/usr/bin/env python3
"""All-heavy (19,6), exact orbit-packing upper certificates. SciPy only proposes weights."""
import numpy as np
import scipy.sparse as sp
from scipy.optimize import linprog
from itertools import combinations_with_replacement, product
import argparse,json,sys
from pathlib import Path

def comps(n,k):
 if k==1:yield (n,);return
 for i in range(n+1):
  for r in comps(n-i,k-1):yield (i,*r)
H=np.array(list(comps(19,6)),dtype=np.int16)
T=np.array(list(comps(10,6)),dtype=np.int16)
idx=np.fromfile('idx.bin',np.int32);ptr=np.fromfile('ptr.bin',np.int32)
A0=sp.csc_matrix((np.ones(len(idx),np.int32),idx,ptr),shape=(len(T),len(H)))
mask=np.fromfile('masks.bin',np.uint8).reshape(6,10,len(H)).astype(bool)
base=np.array([20**i for i in range(5,-1,-1)],np.int64)
he=H@base;te=T@base
opts={}
for b in range(6):
 for e in range(10):
  ar=[]
  for a in product(range(4),repeat=5):
   if sum(a)==e:ar.append((*a[:b],13-e,*a[b:]))
  opts[b,e]=np.array(ar,dtype=np.int16)

def profiles(E):
 for a in combinations_with_replacement(range(10),5):
  e=(E-sum(a),*a)
  if not 0<=e[0]<=9:continue
  h=tuple(13-x for x in e)
  M=sum(x*(x-1)//2+max(0,d-5) for x,d in zip(h,e))
  if M>(347 if e[0]>=6 else 350):continue
  if h[0]>=8 and h[5]>=9 or h[0]>=10 and h[5]==8 and h[4]>=9:continue
  yield e

def groups(e):
 g=[[0]]
 for b in range(1,6):
  if b==1 or e[b]!=e[b-1]:g.append([b])
  else:g[-1].append(b)
 return tuple(tuple(x) for x in g)

def canonical(X,g):
 Y=X.copy()
 for a in g:
  if len(a)>1:Y[:,a]=np.sort(Y[:,a],axis=1)
 return Y

cache={}
def symdata(g):
 if g in cache:return cache[g]
 h=canonical(H,g);t=canonical(T,g)
 hc=np.flatnonzero((H==h).all(axis=1));tc=np.flatnonzero((T==t).all(axis=1))
 tmap=np.searchsorted(te[tc],t@base)
 assert np.array_equal(te[tc][tmap],t@base)
 weights=np.bincount(tmap,minlength=len(tc))
 p=sp.csr_matrix((np.ones(len(T),np.int32),(tmap,np.arange(len(T)))),shape=(len(tc),len(T)))
 a=(p@A0[:,hc]).tocsc();a.sort_indices()
 cmap=np.full(len(H),-1,np.int32);cmap[hc]=np.arange(len(hc))
 cache[g]=(hc,tc,a,weights,cmap)
 return cache[g]

def domain(e):
 h=np.array([13-x for x in e]); e=np.array(e)
 ok=H[:,0]<=(5 if e[0]>=6 else 7 if e[0]==5 else 9)
 for b in range(6):
  ok&=mask[b,int(e[b])]
  if e[b]==0:ok&=H[:,b]>0
  cap=13+sum(e[j]>0 or b==j for j in range(6))
  if b>0 and h[b]>=10:cap=min(cap,9)
  ok&=H[:,b]<=cap
  if b>0:ok&=np.minimum(H[:,0],6)+np.minimum(H[:,b],h[b])<=9
 return ok

def build(e):
 g=groups(e);hc,tc,a,w,cmap=symdata(g);Aids=hc[domain(e)[hc]];ids=[Aids];lens=[len(Aids)]
 for G in g:
  b=G[0];o=opts[b,e[b]].copy();o[:,0]+=6;o=canonical(o,g)
  o=np.unique(np.searchsorted(he,o@base));assert np.all(cmap[o]>=0)
  ids.append(o);lens.append(len(o))
 V=H[Aids];n=len(V);allids=np.concatenate(ids);N=len(allids)
 blocks=[a[:,cmap[allids]]];rhs=[w];desc=[['threshold',*map(int,T[t])] for t in tc]
 def add(row,b,d):
  blocks.append(sp.csc_matrix(np.asarray(row,dtype=np.int32)[None,:]));rhs.append(np.array([b],np.int64));desc.append(d)
 start=0
 for i,s in enumerate(lens):
  row=np.zeros(N,np.int32);row[start:start+s]=1
  add(row,13 if i==0 else len(g[i-1]),['count',i]);start+=s
 for G in g:
  b=G[0];row=np.zeros(N,np.int32);row[:n]=(V[:,G]==0).sum(axis=1)
  add(row,len(G)*e[b],['zero',list(G)])
  for k in range(2,20):
   cap=1 if k>=10 or (b==0 and k>=6) else 13
   for t in range(2,cap+1):
    n2=t*(t-1)//2;s=sum(max(0,t-e[j])*(max(0,t-e[j])-1)//2 for j in range(6) if j!=b)
    if n2*k+s>9*n2:cap=t-1;break
   if cap<13:
    row=np.zeros(N,np.int32);row[:n]=(V[:,G]>=k).sum(axis=1)
    if row.any():add(row,len(G)*cap,['rank',list(G),k])
 return sp.vstack(blocks,format='csc'),np.concatenate(rhs),desc,Aids,lens

def check(A,b,weights):
 # Nonnegative integer weights; reject all overflow-risk candidates before arithmetic.
 Y=np.zeros(len(b),np.int64);seen=set();sw=0
 for i,w in weights:
  assert type(i) is int and type(w) is int and 0<=i<len(b) and w>0 and i not in seen
  sw+=w;seen.add(i)
  assert sw*max(1,int(A.data.max()),int(b.max()))<2**62
  Y[i]=w
 m=int((A.T@Y).min());cost=int(b@Y)
 return m,cost,19*m-cost

def cert(A,b,res):
 y=np.maximum(0,-res.ineqlin.marginals)
 for Q in (10000,1000000,100000000):
  Y=np.ceil(y*Q).astype(np.int64);weights=[[int(i),int(Y[i])] for i in np.flatnonzero(Y)]
  m,cost,gap=check(A,b,weights)
  if m>0 and gap>0:return {'weights':weights,'min_coverage':m,'cost':cost,'target':19}
 return None

def solve(e,full=False):
 A,b,desc,ids,lens=build(e);n=len(ids);N=A.shape[1]
 sel=np.arange(N) if full else np.unique(np.r_[np.arange(0,n,max(1,n//220)),np.arange(n,N)]).astype(np.int64)
 for it in range(50):
  r=linprog(-np.ones(len(sel)),A_ub=A[:,sel],b_ub=b,bounds=(0,None),method='highs')
  if not r.success:return None
  if -r.fun>=19-1e-8:return None
  c=cert(A,b,r)
  if c:return c
  y=np.maximum(0,-r.ineqlin.marginals);cov=np.asarray(A.T@y).ravel();cov[sel]=np.inf;bad=np.flatnonzero(cov<1-1e-8)
  if not len(bad):return None
  if len(bad)>220:bad=bad[np.argpartition(cov[bad],219)[:220]]
  sel=np.unique(np.r_[sel,bad])
 return None

def verify(rec,E):
 e=tuple(rec['e']);assert e==list(profiles(E))[rec['index']]
 A,b,_,_,_=build(e);c=rec['certificate'];m,cost,gap=check(A,b,c['weights'])
 assert c['target']==19 and m==c['min_coverage'] and cost==c['cost'] and m>0 and gap>0
 return gap

if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('E',type=int);ap.add_argument('indices',nargs='*',type=int);ap.add_argument('--full',action='store_true');ap.add_argument('--verify');ap.add_argument('--sample',action='store_true');a=ap.parse_args()
 es=list(profiles(a.E))
 if a.sample:
  rec={'index':32,'e':[1,0,0,0,8,8],'certificate':{'weights':[[6,701],[35,10000],[36,405],[91,1966],[217,3080],[218,49],[219,384],[220,1940],[221,493],[224,716],[227,977],[229,1143],[230,544],[231,492],[232,2676],[240,100],[241,288],[242,207],[245,523],[246,1847],[250,163],[252,303],[255,251],[329,47],[335,212],[383,50],[388,208],[389,475],[431,10000],[488,10000],[493,10000],[505,716],[506,925]],'min_coverage':10000,'cost':143791,'target':19}}
  print('SAMPLE gap',verify(rec,17));sys.exit()
 if a.verify:
  seen=set();gap=[]
  for line in open(a.verify):
   rec=json.loads(line)
   if rec.get('certificate'):
    assert rec['index'] not in seen;seen.add(rec['index']);gap.append(verify(rec,a.E))
  print('CERTIFIED',len(seen),'min margin',min(gap) if gap else None,'indices',sorted(seen));sys.exit()
 for i in a.indices or range(len(es)):
  c=solve(es[i],a.full);print(json.dumps({'index':i,'e':es[i],'certificate':c},separators=(',',':')),flush=True)
