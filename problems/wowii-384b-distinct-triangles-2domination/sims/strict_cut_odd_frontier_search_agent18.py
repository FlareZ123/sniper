"""LP proposal generator for odd frontier certificates; exact verification is separate.
Run: python strict_cut_odd_frontier_search_agent18.py 33 31 29
Requires numpy and scipy. Writes odd-frontier-H.json.gz.b64 for each order.
"""
import strict_cut_odd_frontier_agent18 as b
from strict_cut_odd_augmentation_agent18 import prove
import numpy as np
from scipy.optimize import linprog
from itertools import product,combinations
from functools import lru_cache
from math import lcm,prod
from fractions import Fraction
import sys,json,time,gc,gzip,base64
from pathlib import Path
C=b.C
pairs=list(combinations(range(8),2))
feature_rhs=b.feature_rhs
features=b.features

@lru_cache(None)
def btable(h):
 return np.array([[C(n,k) for k in range(-1,h+1)] for n in range(h+1)],dtype=np.int64)

def qcost(N,d,j,l,Q,h,cls=True):
 # shape (samples, options), exact integer numerator / denominator.
 if cls:
  NN=np.asarray(N,dtype=np.int16)[None,:]-(np.arange(8)[None,:]==j[:,None]);dd=d;D=np.array(N)
 else:
  K=sum(N[:4]);J=sum(N[4:]);NN=np.stack([K-(j<4),J-(j>=4)],axis=1);dd=np.stack([d[:,:4].sum(1),d[:,4:].sum(1)],axis=1);D=np.array([K,J])
 T=btable(h);Q=np.asarray(Q,dtype=np.int16);n=len(j);r=len(Q)
 base=np.ones((r,n),dtype=np.int64);zero=base.copy();one=np.zeros((r,n),dtype=np.int64);den=np.ones(r,dtype=np.int64)
 for k in range(len(D)):
  q=Q[:,k,None];nn=NN[:,k][None,:];dk=dd[:,k][None,:]
  base*=T[nn,q+1];zz=T[nn-dk,q+1];oo=dk*T[nn-dk,q]
  one=one*zz+zero*oo;zero*=zz;den*=T[D[k],Q[:,k]+1]
 num=base-zero*(l[None,:]<2)-one*(l[None,:]==0)
 return num/den[:,None]

def certify(h,p,aug,double,ops,N,active,weights,beta,eta,fs,frhs):
 K=sum(N[:4]);J=sum(N[4:])
 for scale in (10**5,10**7,10**9):
  ss=[(tuple(q),max(1,round(w*scale))) for q,w in weights if w>1e-10]
  if not ss:ss=[((K,J),1)];factor=scale
  else:factor=sum(v for _,v in ss)
  Ds=[prod(C(n,m) for n,m in zip((K,J) if len(q)==2 else N,q)) for q,w in ss];bon=[b.lowbonus(N,q,aug,double) for q,w in ss]
  M=lcm(*Ds,*(v.denominator for v in bon));P=sum(v for _,v in ss);F=M*factor
  B=[round(x*F) for x in beta[:len(active)]];G0=[round(x*F) for x in beta[len(active):]];E=[max(0,round(x*F)) for x in eta]
  bd=dict(zip(active,B));G=[[0]*8 for _ in range(8)]
  for (u,v),g in zip(pairs,G0):G[u][v]=g;G[v][u]=-g
  A=[None]*h
  @lru_cache(None)
  def sidecnt(j,da,db,l,q):return b.count((K-(j<4),J-(j>=4)),(da,db),q,l)
  for idx,(j,d,l,U,m) in enumerate(ops):
   NN=list(N);NN[j]-=1
   val=-bd[j]-sum(g*x for g,x in zip(G[j],d))-sum(g*int(x) for g,x in zip(E,fs[:,idx]))
   for (q,w),D in zip(ss,Ds):
    n=sidecnt(j,sum(d[:4]),sum(d[4:]),l,q) if len(q)==2 else b.count(NN,d,q,l)
    val+=w*(M//D)*n
   if A[U-2] is None or val<A[U-2]:A[U-2]=val
  for k in range(h-2,-1,-1):
   if A[k+1] is not None and (A[k] is None or A[k]>A[k+1]):A[k]=A[k+1]
  if None in A:return [h,p,aug,double,[],[],[],None]
  lower=Fraction(sum(A)+sum(N[j]*bd[j] for j in active)+sum(g*x for g,x in zip(E,frhs))+sum(w*int(M*v) for (_,w),v in zip(ss,bon)),M*P)
  if lower>K:return [h,p,aug,double,ss,B+G0,E,str(lower)]
  print('  exact cert fail',scale,float(lower),flush=True)
 return None

def solve(h,p,aug,double,allcls=True):
 N=b.sizes(h,*p);K=sum(N[:4]);J=sum(N[4:]);active=[j for j,n in enumerate(N) if n]
 ops=list(b.options(h,*p,aug,double));n=len(ops)
 if not ops or max(o[3] for o in ops)<h+1:return [h,p,aug,double,[],[],[],None],'empty',n
 a,bb,s,t,z,q=p
 js=np.array([o[0] for o in ops],dtype=np.int16);ds=np.array([o[1] for o in ops],dtype=np.int16);ls=np.array([o[2] for o in ops],dtype=np.int16);Us=np.array([o[3] for o in ops],dtype=np.int16)
 frhs=feature_rhs(h,p,aug,double);fs=np.array([features(h,p,aug,double,*o) for o in ops],dtype=np.int32).T
 assert len(frhs)==len(fs)
 eq=np.array([js==j for j in active]+[np.where(js==u,ds[:,v],np.where(js==v,-ds[:,u],0)) for u,v in pairs],dtype=np.float64)
 er=np.array([N[j] for j in active]+[0]*28,dtype=float)
 low=np.vstack([np.array([Us>=r for r in range(2,h+2)],dtype=float),fs]);lr=np.array(list(range(h,0,-1))+frhs,float)
 A0=np.vstack([eq,-eq,-low]);rhs0=np.r_[er,-er,-lr];n0=len(rhs0);ne=len(er)
 inds={}
 for idx,(j,d,l,U,m) in enumerate(ops):
  key=(j,sum(d[:4]),sum(d[4:]),l,m)
  if key not in inds or U>Us[inds[key]]:inds[key]=idx
 selected=set(inds.values())
 qlist=[(x,y) for x in range(K+1) for y in range(J+1) if (x+y<K and abs(x/K-.33)+abs(y/J-.33)<=.23) or (x,y) in ((0,J),(K,0),(K,J))]
 def cost(q,ids):return qcost(N,ds[ids],js[ids],ls[ids],[q],h,len(q)==8)[0]
 qset=set(qlist);scost={q:cost(q,np.arange(n)) for q in qlist};qbonus={q:float(b.lowbonus(N,q,aug,double)) for q in qlist}
 for it in range(150):
  idx=np.array(sorted(selected));S=len(idx);A=np.vstack([A0[:,idx],np.array([scost[q][idx] for q in qlist])]);nr=len(A);bub=np.r_[rhs0,[-qbonus[q] for q in qlist]]
  aux=np.zeros((nr,2));aux[n0:,0]=-1;aux[:n0,1]=-1
  res=linprog(np.r_[np.zeros(S),1,1000*h],A_ub=np.column_stack([A,aux]),b_ub=bub,bounds=(0,None),method='highs')
  if not res.success:return None,f'LP status {res.status}',n
  y=res.ineqlin.marginals;bet=y[:ne]-y[ne:2*ne];eta=-y[2*ne+h:n0];ys=y[n0:]
  nz=np.flatnonzero(abs(y[:n0])>1e-10);rc=y[nz]@A0[nz]
  for q,w in zip(qlist,ys):
   if w<-1e-10:rc+=w*scost[q]
  rc[idx]=-1
  mx=float(rc.max())
  if res.fun>K+1e-7 and mx<1e-7:
   weights=[(q,-float(w)) for q,w in zip(qlist,ys) if w<-1e-10]
   row=certify(h,p,aug,double,ops,N,active,weights,bet,eta,fs,frhs)
   return row,f'{res.fun:.8f} it {it} columns {S} samples {len(qlist)}',n
  if res.fun>K+1e-7 and mx>1e-7:
   add=[]
   for j in active:
    ids=np.flatnonzero((js==j)&(rc>1e-7));take=min(len(ids),100)
    if take:add.extend(ids[np.argpartition(rc[ids],-take)[-take:]])
   selected.update(map(int,add))
   if it%10==0:print('  price',it,'bound',round(res.fun,5),'col',S,'samples',len(qlist),'violation',round(mx,5),flush=True)
   continue
  support=np.flatnonzero(res.x[:S]>1e-8);ii=idx[support];xx=res.x[support]
  scores=[]
  sideqs=[(x,y) for x in range(K+1) for y in range(J+1) if (x,y) not in qset]
  clsqs=list(product(*(range(v+1) for v in N))) if allcls else []
  for cls,qs in [(False,sideqs),(True,clsqs)]:
   for off in range(0,len(qs),4096):
    qq=qs[off:off+4096];P=qcost(N,ds[ii],js[ii],ls[ii],qq,h,cls)
    val=P@xx+np.array([float(b.lowbonus(N,q,aug,double)) for q in qq]);sel=np.flatnonzero(val>res.fun+1e-8)
    if len(sel):
     take=min(len(sel),30);top=sel[np.argpartition(val[sel],-take)[-take:]];scores.extend((float(val[i]),qq[i]) for i in top if qq[i] not in qset)
  if not scores:return None,f'{res.fun:.8f} all sample feasible it {it}',n
  scores.sort(reverse=True)
  for v,q in scores[:20]:
   if q not in qset:qlist.append(q);qset.add(q);scost[q]=cost(q,np.arange(n));qbonus[q]=float(b.lowbonus(N,q,aug,double))
  print('  row',it,'bound',round(res.fun,5),'worst',scores[0],'cols',S,'samples',len(qlist),flush=True)
 return None,'iteration limit',n

def main(h):
 path=Path(f'odd-frontier-{h}.json.gz.b64')
 out=json.loads(gzip.decompress(base64.b64decode(path.read_text()))) if path.exists() else []
 done={(tuple(r[1]),bool(r[2]),bool(r[3])) for r in out};fail=[]
 def save():path.write_text(base64.b64encode(gzip.compress(json.dumps(out,separators=(',',':')).encode(),mtime=0)).decode()+'\n')
 for aug in (True,False):
  if not aug and fail:break
  kk=sorted(set((tuple(x[:6]),bool(x[6])) for x in prove(h,int(aug))))
  for p,double in kk:
   if (p,aug,double) in done:continue
   assert b.guard_rhs(h,p,aug,double) is not None
   start=time.monotonic();print('START',h,aug,double,p,flush=True)
   row,info,n=solve(h,p,aug,double);print('RESULT',h,aug,double,p,'PASS' if row else 'FAIL',info,n,round(time.monotonic()-start,1),flush=True)
   if row:out.append(row);save()
   else:fail.append((p,aug,double))
   b.vectors.cache_clear();b.edgeA.cache_clear();b.edgeB.cache_clear();gc.collect()
 print('RESIDUAL',h,fail,flush=True)
 if not fail:
  b.main(path,True,(h,))
 return not fail
if __name__=='__main__':
 for h in map(int,sys.argv[1:] or [33,31,29]):
  assert main(h),h
