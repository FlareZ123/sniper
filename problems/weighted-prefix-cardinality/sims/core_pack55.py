#!/usr/bin/env python3
"""Mixed core packing, exact integer dual certificates; finite masked SP."""
from core_difference55 import ADJ, IX, indices
from h45_replay55 import sp,sp_add,bases,enc
from higher_tail_pair55 import g,score,typ,words
from collections import defaultdict,Counter
from functools import lru_cache
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
from concurrent.futures import ProcessPoolExecutor
from random import Random
from pathlib import Path
import numpy as np
import ctypes as C
import argparse,time,json

lib=C.CDLL(str(Path(__file__).with_name('libmasksp55.so')))
P=C.POINTER(C.c_int);Q=C.POINTER(C.c_ubyte)
lib.udmask.argtypes=[P,C.c_int,C.c_int];lib.udmask.restype=C.c_int
lib.graphmask.argtypes=[P,C.c_int,P,P,P,C.c_int,C.c_int,C.c_int,Q,Q];lib.graphmask.restype=C.c_int
def ints(v):return (C.c_int*len(v))(*v)
def udmask(F,mask):
 assert all(0<enc(w)<1<<16 for w in F)
 return bool(lib.udmask(ints(list(map(enc,F))),len(F),mask))
def graphmask(F,V,sparse,mask):
 n=len(V);assert all(0<enc(w)<1<<16 for w in F+V)
 F0=ints(list(map(enc,F)));V0=ints(list(map(enc,V)));aa=ints([w.count('a') for w in V]);bb=ints([w.count('b') for w in V]);valid=np.zeros(n,dtype=np.uint8);G=np.zeros((n,n),dtype=np.uint8)
 ok=lib.graphmask(F0,len(F),V0,aa,bb,n,sparse,mask,valid.ctypes.data_as(Q),G.ctypes.data_as(Q));return (valid,G) if ok else (None,None)
ALL=(1<<36)-1
def maximal_cliques(adj):
 out=[]
 def dfs(R,P,X):
  if not(P|X):out.append(R);return
  u=max(indices(P|X),key=lambda u:(P&adj[u]).bit_count());S=P&~adj[u]
  for v in indices(S):
   dfs(R|1<<v,P&adj[v],X&adj[v]);P^=1<<v;X|=1<<v
 dfs(0,(1<<len(adj))-1,0);return out
CL=[maximal_cliques([ALL&~(a|1<<i) for i,a in enumerate(ADJ[m])]) for m in range(32)]
INCL=[[tuple(k for k,c in enumerate(CL[m]) if c>>i&1) for i in range(36)] for m in range(32)]
@lru_cache(None)
def pool(j,S):return tuple(w for a in range(1,6) for b in range(2,S+1) if score(a,b,j,S) for w in words(a,b))
@lru_cache(None)
def pos(w):return w.strip('a'),IX[typ(w)[2:]]
def generate(F,V,T):
 fb=[w.count('b') for w in F]
 def rec(D,db,budget,seq,need,used,emit):
  if seq and (not need or used):emit(''.join(seq))
  for i,w in enumerate(D):
   if db[i]<=budget:rec(D,db,budget-db[i],seq+[w],need,used or i==len(D)-1,emit)
 fix=defaultdict(Counter)
 def em(w):c,p=pos(w);fix[c][p]+=1
 rec(F,fb,T,[],False,False,em)
 opt=defaultdict(dict)
 for i,v in enumerate(V):
  b=v.count('b');d=defaultdict(Counter)
  def em(w):c,p=pos(w);d[c][p]+=1
  rec(F+[v],fb+[b],T,[],True,False,em)
  for c,P in d.items():opt[c][i]=P
 return fix,opt
def row_system(mask,F,V,fix,opt,rs):
 bad=set();rows=set()
 for t in {(w.count('a'),w.count('b')) for w in V if w.count('a')<=rs}:
  rows.add((tuple(i for i,w in enumerate(V) if (w.count('a'),w.count('b'))==t),1))
 for c,P in fix.items():
  fc=[0]*len(CL[mask])
  for p,n in P.items():
   for k in INCL[mask][p]:fc[k]+=n
  if max(fc,default=0)>1:return None,None
 for c,D in opt.items():
  fc=[0]*len(CL[mask]);oc=[[] for _ in fc]
  for p,n in fix.get(c,{}).items():
   for k in INCL[mask][p]:fc[k]+=n
  for i,P in D.items():
   seen=Counter()
   for p,n in P.items():
    for k in INCL[mask][p]:seen[k]+=n
   for k,n in seen.items():
    if n+fc[k]>1:bad.add(i)
    else:oc[k].append(i)
  for r in oc:
   if len(r)>1:rows.add((tuple(sorted(r)),1))
 rr={tuple(i for i in row if i not in bad) for row,b in rows}
 return {r for r in rr if len(r)>1},bad
def glp(rows,weights,bad,target,forced=()):
 n=len(weights);rem=[i for i in range(n) if i not in bad and i not in forced];fixed=sum(weights[i] for i in forced);t=target-fixed
 if t<=0:return 'open',fixed,[(i,1.) for i in forced]
 if sum(weights[i] for i in rem)<t:return 'cap',fixed+sum(weights[i] for i in rem),None
 fs=set(forced);ix={i:k for k,i in enumerate(rem)};rr={}
 for r,b in rows:
  b-=sum(i in fs for i in r)
  if b<0:return 'cap',-1,None
  row=tuple(i for i in r if i in ix)
  if len(row)>b:rr[row]=min(rr.get(row,b),b)
 if not rr:return 'open',fixed+sum(weights[i] for i in rem),[(i,1.) for i in (*forced,*rem)]
 rr=sorted(rr.items());ind=[];ptr=[0]
 for r,b in rr:ind.extend(ix[i] for i in r);ptr.append(len(ind))
 A=csr_matrix((np.ones(len(ind)),ind,ptr),shape=(len(rr),len(rem)))
 w=np.array([weights[i] for i in rem],dtype=float);rhs=np.array([b for r,b in rr])
 res=linprog(-w,A_ub=A,b_ub=rhs,bounds=(0,1),method='highs')
 if not res.success:raise RuntimeError(res.message)
 den=1000000;mult=[max(0,round(-x*den)) for x in res.ineqlin.marginals];caps=[weights[i]*den for i in range(n)]
 for (r,b),y in zip(rr,mult):
  if y:
   for i in r:caps[i]-=y
 ub=sum(b*y for (r,b),y in zip(rr,mult))+sum(max(0,caps[i]) for i in rem)
 assert all(y>=0 for y in mult)
 if ub<t*den:return 'lp',fixed+ub//den,None
 return 'open',fixed+ub/den,[(i,1.) for i in forced]+[(rem[k],float(x)) for k,x in enumerate(res.x) if x>1e-8]
def pairrows(F,V,rs,mask,rows,bad):
 valid,G=graphmask(F,V,rs,mask)
 if valid is None:return None,None
 bad.update(i for i,v in enumerate(valid) if not v)
 rem=[i for i in range(len(V)) if i not in bad];adj={i:sum(1<<j for j in rem if j!=i and not G[i,j]) for i in rem}
 rr={tuple(i for i in r if i not in bad) for r in rows};rr={r for r in rr if len(r)>1}
 for i in rem:
  for j in indices(adj[i]&((1<<i)-1)):
   T=adj[i]&adj[j];cl=[i,j]
   while T:
    k=max(indices(T),key=lambda k:(T&adj[k]).bit_count());cl.append(k);T&=adj[k]
   rr.add(tuple(sorted(cl)))
 return {(r,1) for r in rr},bad
def solve(F,V,mask,rows,bad,weights,target,cap=1000):
 nodes=0;cuts=0;stats=Counter();rng=Random(55);witness=None
 def feasible(S):return udmask(F+[V[i] for i in S],mask)
 def minimize(S,order):
  S=set(S)
  for i in order:
   if i in S and not feasible(sorted(S-{i})):S.remove(i)
  return tuple(sorted(S))
 def dfs(bad,forced):
  nonlocal nodes,cuts,witness
  nodes+=1
  if nodes>cap:return False
  if not feasible(sorted(forced)):stats['forced']+=1;return True
  for rep in range(25):
   stat,ub,x=glp(rows,weights,bad,target,forced);stats[stat]+=1
   if stat!='open':return True
   xx=dict(x);S=[i for i,v in x if v>.5];new=0
   T=[];loss=0.
   for i,v in sorted(x,key=lambda z:-z[1]):
    loss+=1-v
    if loss>=1-1e-8:break
    T.append(i)
   if T and not feasible(T):
    for k in range(8):
     order=T.copy()
     if k==0:order.sort(key=lambda i:xx[i])
     else:rng.shuffle(order)
     C=minimize(T,order);row=(C,len(C)-1)
     assert not feasible(C)
     if row not in rows:rows.add(row);cuts+=1;new+=1
    if new:continue
   if all(abs(v-1)<1e-8 for i,v in x):
    if feasible(S):witness=[V[i] for i in S];return False
    C=minimize(S,S);row=(C,len(C)-1)
    assert not feasible(C)
    if row not in rows:rows.add(row);cuts+=1;continue
   break
  frac=[(i,v) for i,v in x if i not in forced and i not in bad and 1e-8<v<1-1e-8]
  if frac:i,v=max(frac,key=lambda z:min(z[1],1-z[1])*weights[z[0]])
  else:
   rem=[i for i,v in x if i not in forced and i not in bad]
   if not rem:return False
   i=max(rem,key=lambda i:weights[i])
  return dfs(bad|{i},forced) and dfs(bad,forced|{i})
 result=dfs(set(bad),set());return result,nodes,cuts,dict(stats),witness
def task(tup):
 i,B1,m,j,S,T=tup;F=B1+(['b'*m] if m else []);R=sp(F);V=[w for w in pool(j,S) if sp_add(F,R,w) is not None];fixed=sum(score(*typ(w)[:2],j,S) for w in F);target=g(j,S)+(j==5)-fixed;stats=Counter();opens=[];records=[]
 fix,opt=generate(F,V,T);weights=[score(*typ(w)[:2],j,S) for w in V]
 for mask in range(32):
  if not udmask(F,mask):continue
  rows,bad=row_system(mask,F,V,fix,opt,j-2)
  if rows is None:stats['incompat']+=1;continue
  bad.update(i for i,w in enumerate(V) if i not in bad and not udmask(F+[w],mask))
  stat,ub,x=glp({(r,1) for r in rows},weights,bad,target);stats[stat]+=1
  if stat!='open':continue
  rr,bad=pairrows(F,V,j-2,mask,rows,bad)
  if rr is None:continue
  ans=solve(F,V,mask,rr,bad,weights,target,cap=500);records.append((mask,*ans[:4]))
  if not ans[0]:opens.append([mask,ans[1],ans[2],ans[4]])
 return i,m,'open' if opens else 'closed',dict(stats),opens,records
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('j',type=int);p.add_argument('S',type=int);p.add_argument('lo',type=int);p.add_argument('hi',type=int);p.add_argument('--T',type=int,default=None);p.add_argument('--workers',type=int,default=4);p.add_argument('--markers',type=int,nargs='*',default=None);a=p.parse_args();j,S=a.j,a.S;T=a.T or S;bs=bases(j-2);assert len(bs)=={4:4500,5:3662}[j];tasks=[]
 for i,B1 in enumerate(bs):
  if a.lo<=i<a.hi:
   R=sp(B1)
   for m in a.markers if a.markers is not None else [0]+list(range(3 if j==4 or S==2 else 2,S+1)):
    if m and sp_add(B1,R,'b'*m) is None:continue
    tasks.append((i,B1,m,j,S,T))
 print('tasks',len(tasks),flush=True);start=time.time();out=[];stats=Counter()
 with ProcessPoolExecutor(max_workers=a.workers) as e:
  for k,r in enumerate(e.map(task,tasks,chunksize=4)):
   out.append(r);stats.update(r[3])
   if (k+1)%100==0:print(k+1,Counter(x[2] for x in out),stats,round(time.time()-start,1),flush=True)
 print('result',Counter(x[2] for x in out),stats,'fallback masks',sum(len(r[5]) for r in out),'nodes',sum(v[2] for r in out for v in r[5]),'cuts',sum(v[3] for r in out for v in r[5]),round(time.time()-start,2),flush=True)
 json.dump(out,open(f'corepack_{j}_{S}_{T}_{a.lo}_{a.hi}.json','w'))
 assert all(r[2]=='closed' for r in out)
