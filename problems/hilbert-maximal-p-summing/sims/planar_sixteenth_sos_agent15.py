#!/usr/bin/env python3
"""Exact unrestricted planar p=16 certificate; numerical candidate generation only.
Run with OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 and assertions enabled.
"""
from pathlib import Path
from scipy.linalg import eigh,cholesky
from scipy.sparse import coo_matrix,hstack,diags
from scipy.sparse.linalg import factorized
import itertools as it
from collections import defaultdict, Counter
from fractions import Fraction as F
from math import comb
import numpy as np,pickle,time
m=8;n=m+1;hc=m-1;nv=2*hc
D=[F(comb(m,i),2**m) for i in range(n)];c=sum(x*x for x in D)

def metric():
    pairs={(0,1):'73499/10000',(0,2):'2754563/715000',(0,3):'56203/39000',(0,4):'8456/8125',(0,5):'8467/12500',(0,6):'2617/3750',(0,7):'1',(0,8):'1',(1,2):'5979/2500',(1,3):'115139/71500',(1,4):'407083/390000',(1,5):'131591/130000',(1,6):'54033/50000',(1,7):'37931/30000',(2,3):'11271/10000',(2,4):'1384291/1430000',(2,5):'75551/78000',(2,6):'31809/32500',(3,4):'7537/10000',(3,5):'1164929/1430000'}
    T=[[c/D[i] if i==j else F(pairs[min((min(i,j),max(i,j)),(m-max(i,j),m-min(i,j)))]) for j in range(n)] for i in range(n)]
    G=[r[:] for r in T]
    for k in range(n):
        assert G[k][k]>0
        for i in range(k+1,n):
            for j in range(k+1,n):G[i][j]-=G[i][k]*G[k][j]/G[k][k]
    for h in range(2,n):assert sum(D[i]*D[i+h]*(T[i][i+h]-1) for i in range(n-h))==0
    return T
def cj(k):return (k>>28)|((k&((1<<28)-1))<<28)
def canon(k):return min(k,cj(k))
def unpack(k):return tuple((k>>(4*i))&15 for i in range(nv))
def pack(t):return sum(int(x)<<(4*i) for i,x in enumerate(t))
def deg(k):return sum(unpack(k))
def wt(k):return sum((h+2)*(v[h]-v[h+hc]) for h in range(hc)) if (v:=unpack(k)) else 0

def terms(T):
 # compute determinant terms with exact fractions, group permutation monomial keys
 M=[[T[i][j]*D[i]/c for j in range(n)] for i in range(n)]
 V=[[1/T[i][j]-(D[i]+D[j])/(2*c) for j in range(n)] for i in range(n)]
 E=[[1<<(4*(i-j-2 if i>j else j-i-2+hc)) if abs(i-j)>1 else 0 for j in range(n)] for i in range(n)]
 terms=defaultdict(F);count=0
 # recursively generate allowed permutations, products incremental
 def rec(i,mask,sign,v,delta,key):
  nonlocal count
  if i==n:
   count+=1
   if key:terms[key]-=sign*v*delta
   return
  for j in range(n):
   if mask>>j&1 or abs(i-j)==1:continue
   s=(-1)**((mask>>(j+1)).bit_count())
   if j==i:rec(i+1,mask|1<<j,sign*s,v,delta,key)
   else:rec(i+1,mask|1<<j,sign*s,v*M[i][j],delta+V[i][j],key+E[i][j])
 rec(0,0,1,F(1),F(0),0)
 terms={k:v for k,v in terms.items() if v}
 assert all(terms.get(cj(k))==v and wt(k)==0 for k,v in terms.items())
 coef=defaultdict(F)
 for k,v in terms.items():coef[canon(k)]+=v
 print('perms',count,'terms',len(terms),'coef',len(coef),'degree dist',Counter(deg(k) for k in coef),flush=True)
 return dict(coef)
def build_bases(coef):
 byfreq=defaultdict(list)
 for degree in range(1,5):
  for seq in it.combinations_with_replacement(range(nv),degree):
   k=sum(1<<(4*i) for i in seq);byfreq[wt(k)].append(k)
 lower=defaultdict(set)
 for w in range(-4,33):
  for i in range(n):
   lower[w].update((i,k) for k in byfreq[w+i] if deg(k)<=3)
 high={k for k in coef if deg(k)==9}
 options={}
 for k in high:
  ks=[]
  for i,v in enumerate(unpack(k)):ks.extend([i]*v)
  cand=set()
  for a in set(ks):
   h=a+2 if a<hc else -(a-hc+2)
   rem=ks.copy();rem.remove(a)
   for ss in set(it.combinations(rem,4)):
    left=sum(1<<(4*x) for x in ss);right=k-(1<<(4*a))-left
    mon=cj(left);mon2=right
    for i in range(max(h,0),min(n,n+h)):
     j=i-h;w=wt(mon)-i
     if w< -4:
      i1,j1=m-i,m-j;mon1,mon2r=cj(mon),cj(mon2);w1=-w-m
     else:i1,j1,mon1,mon2r,w1=i,j,mon,mon2,w
     assert wt(mon1)-i1==wt(mon2r)-j1==w1
     p=(w1, min((i1,mon1),(j1,mon2r)),max((i1,mon1),(j1,mon2r)))
     cand.add(p)
  options[k]=list(cand)
 print('high degree options',len(high),sum(map(len,options.values())),flush=True)
 added=defaultdict(set)
 for k in sorted(high,key=lambda k:-abs(coef[k])):
  opt=options[k]
  def cost(o):
   w,a,b=o;miss=int(a not in added[w])+int(b not in added[w]);sz=len(lower[w])+len(added[w]);return (miss,sz,w,a,b)
  w,a,b=min(opt,key=cost);added[w].update([a,b])
 for i,k in list(added[-4]):added[-4].add((m-i,cj(k)))
 toe=[sorted(lower[w]|added[w]) for w in sorted(lower) if lower[w] or added[w]]
 print('toe sizes',len(toe),sum(map(len,toe)),sum(len(x)**2 for x in toe),max(map(len,toe)),'added',sum(map(len,added.values())),flush=True)
 pure=[byfreq[w] for w in range(33) if byfreq[w]]
 disk=[(h,[k for k in byfreq[w] if deg(k)<=3]) for h in range(2,n) for w in range(25) if any(deg(k)<=3 for k in byfreq[w])]
 return toe,pure,disk

def canon_vec(a):
 b=(a>>28)|((a&((1<<28)-1))<<28);return np.minimum(a,b)

def build_map(coef):
 toe,pure,disk=build_bases(coef);pos=[];neg=[]
 for b in toe:
  i=np.array([i for i,k in b],np.int64);k=np.array([k for i,k in b],np.int64)
  h=i[:,None]-i[None,:];e=np.zeros_like(h);mask=h>=2;e[mask]=np.left_shift(np.int64(1),4*(h[mask]-2));mask=h<=-2;e[mask]=np.left_shift(np.int64(1),4*(-h[mask]-2+hc))
  a=canon_vec(((k>>28)|((k&((1<<28)-1))<<28))[:,None]+k[None,:]+e);a[np.abs(h)==1]=-1
  assert np.array_equal(a,a.T)
  pos.append(a);neg.append(np.full(a.shape,-1,np.int64))
 for b in pure:
  k=np.array(b,np.int64);a=canon_vec(((k>>28)|((k&((1<<28)-1))<<28))[:,None]+k[None,:]);pos.append(a);neg.append(np.full(a.shape,-1,np.int64))
 baseN=len(pos)
 for h,b in disk:
  k=np.array(b,np.int64);a=((k>>28)|((k&((1<<28)-1))<<28))[:,None]+k[None,:]
  pos.append(canon_vec(a));neg.append(canon_vec(a+(1<<(4*(h-2)))+(1<<(4*(h-2+hc)))))
 sizes=[len(x) for x in pos];offsets=np.cumsum([0]+[s*s for s in sizes]);idx0=np.concatenate([x.ravel() for x in pos]);nidx0=np.concatenate([x.ravel() for x in neg]);keys=np.unique(np.r_[idx0,nidx0]);assert keys[0]==-1;keys=keys[1:];idx=np.searchsorted(keys,idx0).astype(np.int32);idx[idx0==-1]=-1;nidx=np.searchsorted(keys,nidx0).astype(np.int32);nidx[nidx0==-1]=-1
 keyset=set(keys);assert all(k in keyset for k in coef)
 baseLen=offsets[baseN];baseMask=idx[:baseLen]>=0;baseCnt=np.bincount(idx[:baseLen][baseMask],minlength=len(keys));missing=np.where(baseCnt==0)[0]
 print('sizes',len(sizes),sum(sizes),len(idx),len(keys),baseN,'missing',len(missing),flush=True)
 assert not len(missing)
 C=[coef.get(int(k),F(0)) for k in keys]
 data=(sizes,offsets,idx,nidx,baseN,baseLen,baseCnt,C)
 return data,keys

def lag(i,j):
 h=i-j
 if abs(h)==1:return None
 return 0 if h==0 else 1<<(4*(h-2 if h>0 else -h-2+hc))

def schur_poly(i,j,piv):
 terms=Counter();k=lag(i,j)
 if k is not None:terms[k]+=1
 for a in piv:
  x,y=lag(i,a),lag(a,j)
  if x is not None and y is not None:terms[x+y]-=1
 return {k:v for k,v in terms.items()if v}

def augment(data,keys,degree=3,pivots=(0,)):
 sizes,offsets,idx,nidx,baseN,baseLen,baseCnt,coef=data;b=np.array(list(map(float,coef)));R=len(coef);K={int(k):i for i,k in enumerate(keys)}
 mask=idx>=0;nm=nidx>=0;col=np.arange(len(idx),dtype=np.int32)
 A0=coo_matrix((np.r_[np.ones(mask.sum()),-np.ones(nm.sum())],(np.r_[idx[mask],nidx[nm]],np.r_[col[mask],col[nm]])),shape=(R,len(idx))).tocsr()
 # Compute separate sparse rows for every polynomial matrix block.
 rows=[];cols=[];vals=[];p=0;ss=[];new=[];byfreq=defaultdict(list)
 for deg0 in range(1,degree+1):
  for seq in it.combinations_with_replacement(range(nv),deg0):
   k=sum(1<<(4*i)for i in seq);byfreq[wt(k)].append(k)
 for a in pivots:
  piv=(a,a+1);J=[i for i in range(n)if i not in piv];polys={(i,j):schur_poly(i,j,piv)for i in J for j in J}
  for w in range(-degree*m-m,degree*m+1):
   B=[(i,k)for i in J for k in byfreq[w+i]]
   if not B:continue
   s=len(B);base0=np.array([cj(k)for i,k in B],np.int64)[:,None]+np.array([k for i,k in B],np.int64)[None,:]
   ii=np.array([i for i,k in B]);rowcol=np.arange(s*s).reshape(s,s)+p
   for (i,j),P in polys.items():
    inds=(ii[:,None]==i)&(ii[None,:]==j)
    if not np.any(inds):continue
    for k,v in P.items():
     q=base0[inds]+k;c=(q>>28)|((q&((1<<28)-1))<<28);q=np.minimum(q,c);ind=np.searchsorted(keys,q);assert np.all(ind<len(keys))and np.all(keys[ind]==q),(piv,w,i,j,k)
     rows.append(ind.astype(np.int32));cols.append(rowcol[inds].astype(np.int32));vals.append(np.full(len(ind),v,np.int8))
   ss.append(s);p+=s*s;new.append((piv,w,B))
 A1=coo_matrix((np.concatenate(vals),(np.concatenate(rows),np.concatenate(cols))),shape=(R,p)).tocsr();A=hstack([A0,A1],format='csr');sizes=list(sizes)+ss;offsets=np.r_[0,np.cumsum(np.array(sizes)**2)];assert offsets[-1]==A.shape[1]
 print('Schur aug',pivots,'blocks',len(ss),'rows',sum(ss),'entries',p,'A nnz',A.nnz,'total',A.shape,flush=True)
 return sizes,offsets,A,b,coef,new
def propose(A,b,sizes,offs,slug,iterations,start=None,mhist=7,target=1e-8):
 srow=1/np.sqrt(np.asarray(A.multiply(A).sum(axis=1)).ravel());A=(diags(srow)@A).tocsr();b=b*srow;AT=A.T.tocsr();solve=factorized((A@AT).tocsc())
 def aff(v):return v+AT@solve(b-A@v)
 if start is not None:v=aff(start);assert len(v)==A.shape[1]
 else:v=aff(np.zeros(A.shape[1]))
 t0=time.time();best=-np.inf;vp=[];rp=[];prev=None;acc=0;bad=0;last=1e10
 print('start',slug,'blocks',len(sizes),'rows',sum(sizes),'vars',A.shape[1],'eqs',len(b),'target',target,flush=True)
 for k in range(iterations):
  x=np.empty_like(v)
  for i,s in enumerate(sizes):
   l,r=offs[i:i+2];M=v[l:r].reshape(s,s);M=(M+M.T)/2
   w,Q=eigh(M,check_finite=False,driver='evd');x[l:r]=((Q*np.maximum(w,target))@Q.T).ravel()
  y=aff(2*x-v);r=1.6*(y-x);nr=np.linalg.norm(r)
  if prev is not None and nr>max(last*1.7,last+1e-9):
   v=prev;prev=None;vp.clear();rp.clear();bad+=1;continue
  f=v+r
  if vp and (k%10==0):
   vv=vp+[v];rr=rp+[r];ds=np.stack([vv[j+1]-vv[j] for j in range(len(vv)-1)],axis=0);dr=np.stack([rr[j+1]-rr[j] for j in range(len(rr)-1)],axis=0)
   gram=dr@dr.T;reg=max(np.trace(gram)*1e-14,1e-30)
   try:
    g=np.linalg.solve(gram+reg*np.eye(len(gram)),dr@r)
    delta=(ds+dr).T@g
    if np.linalg.norm(delta)<10000*max(nr,1e-15) and np.linalg.norm(g)<1e7:
     prev=f.copy();f-=delta;acc+=1
    else:prev=None
   except np.linalg.LinAlgError:prev=None
  else:prev=None
  if k%10==0:vp.append(v);rp.append(r)
  if len(vp)>mhist:vp.pop(0);rp.pop(0)
  v=f;last=nr
  if k%50==0 or k==iterations-1:
   y=aff(x);mn=1
   for i,s in enumerate(sizes):
    l0,r0=offs[i:i+2];M=y[l0:r0].reshape(s,s);M=(M+M.T)/2
    mn=min(mn,eigh(M,subset_by_index=[0,0],eigvals_only=True,check_finite=False)[0]);y[l0:r0]=M.ravel()
   print('iteration',k,'min',mn,'resid',np.linalg.norm(A@x-b),'fp',nr,'acc/bad',acc,bad,'elapsed',time.time()-t0,flush=True)
   if mn>best:
    best=mn
   if mn>target*.25:
    print('candidate PASS numerical',flush=True);return y
 raise RuntimeError('No candidate')
def verify(A,coef,sizes,offs,base,x_int,scale=10**14,ls=10**13,margin=1e-10):
 _,_,idx,nidx,baseN,baseLen,baseCnt,_=base
 assert len(x_int)==A.shape[1] and len(offs)==len(sizes)+1 and offs[-1]==len(x_int)
 A=A.tocsr();assert np.all(A.data==np.rint(A.data));A.data=A.data.astype(np.int64)
 # Check exact base-map incidence, including single contributions where repairing.
 assert np.array_equal(np.bincount(idx[:baseLen][idx[:baseLen]>=0],minlength=len(coef)),baseCnt)
 assert np.all(nidx[:baseLen]==-1)
 # A rounded integer row sum uses exact int64 only after checking no overflow.
 x=np.asarray(x_int);assert x.dtype==np.int64;R=len(coef)
 maxrow=max(np.diff(A.indptr));assert int(np.max(abs(x)))*int(np.max(abs(A.data)))*int(maxrow)<2**63
 s=A@x
 delta=[(coef[j]-F(int(s[j]),scale))/int(baseCnt[j])for j in range(R)]
 vals=[F(int(v),scale)+(delta[int(idx[i])]if i<baseLen and idx[i]>=0 else 0)for i,v in enumerate(x)]
 # independently replay all coefficients, including all Schur localizer contributions
 for j in range(R):
  a,b=A.indptr[j:j+2];u=sum(int(t)*vals[int(i)]for i,t in zip(A.indices[a:b],A.data[a:b]));assert u==coef[j],j
 print('exact coefficients',R,'PASS',flush=True)
 gap=None;rows=0;t=time.time()
 for k,n in enumerate(sizes):
  a=np.array(vals[offs[k]:offs[k+1]],dtype=object).reshape(n,n);assert (a==a.T).all()
  M=np.array(a,dtype=float);L=cholesky(M-np.eye(n)*margin,lower=True,check_finite=False)
  l=np.rint(L*ls).astype(np.int64).astype(object);P=l@l.T
  for i in range(n):
   diag=a[i,i]-F(P[i,i],ls*ls);off=sum(abs(a[i,j]-F(P[i,j],ls*ls))for j in range(n)if j!=i)
   g=diag-off;assert g>0,(k,i,float(g));gap=g if gap is None else min(gap,g);rows+=1
 print('exact strict positivity',rows,'rows PASS, minimum gap',float(gap),'elapsed',time.time()-t,flush=True)
 return vals
if __name__=='__main__':
 import argparse,hashlib
 ap=argparse.ArgumentParser();ap.add_argument('--read');ap.add_argument('--write');ap.add_argument('--warm');ap.add_argument('--iterations',type=int,default=20000);args=ap.parse_args()
 if not __debug__:raise RuntimeError('do not disable assertions')
 T=metric();C=terms(T);base,keys=build_map(C);s,o,A,b,coef,new=augment(base,keys)
 assert len(C)==3648 and len(coef)==6108 and sum(s)==12268 and len(s)==292 and A.shape[1]==1426354
 if args.read:x_int=np.load(args.read,allow_pickle=False)['x']
 else:
  start=np.load(args.warm,allow_pickle=False) if args.warm else None
  if start is not None:start=np.r_[start,np.zeros(A.shape[1]-len(start))]
  x=propose(A,b,s,o,'p16',args.iterations,start,8,1e-8)
  x_int=np.rint(x*10**14).astype(np.int64)
 verify(A,coef,s,o,base,x_int)
 if args.write:
  np.savez_compressed(args.write,x=x_int)
  print('certificate sha256',hashlib.sha256(Path(args.write).read_bytes()).hexdigest(),flush=True)
 print('UNRESTRICTED PLANAR p=16 CERTIFICATE PASS',flush=True)
