#!/usr/bin/env python3
"""High common-core independent identical mark neighborhoods.
Only the discovery routine imports scipy; integer replay is standalone.
"""
import argparse,itertools,math,json,importlib.util
from pathlib import Path
C=math.comb
def load(name,file):
 spec=importlib.util.spec_from_file_location(name,Path(__file__).with_name(file))
 m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
base=load('base8','golden-zero-interface-agent8.py')
shape=load('shape8','golden-colored-hall-agent8.py')
forced=load('forced8','golden-forced-root-agent8.py')
compositions=shape.compositions
intercap=shape.intercap
def cb(n,k):return C(n,k) if 0<=k<=n else 0

def high_profiles(r,q,c,fz=None):
 ans={}
 def add(w,col,f,s,t,split):
  k=len(w);z=sum(col);m=sum(w)
  lo=2*f+m+sum(v for v in w if v>=2)+(s+t-1 if s else 0)
  hi=f*(r-m)+sum(v*v for v in w)+(intercap(w,s,t,split) if s else 0)
  profile=[0]*((q+1)*(c+1));empty=[0]*(q+1);service1=[0]*(q+1);service0=[0]*(q+1)
  arcs=[(i,i+1) for i in range(s-1)]+[(s-1,j) for j in range(s,s+t)] if s else []
  for S in range(1<<k):
   if any(S>>i&1 and not S>>j&1 for i,j in arcs):continue
   a=sum(w[i] for i in range(k) if S>>i&1);zS=sum(col[i] for i in range(k) if S>>i&1)
   profile[a*(c+1)+zS]+=1
   cross=any(not S>>i&1 and S>>j&1 for i,j in arcs)
   if cross:
    assert zS<=1
    (service1 if zS else service0)[a]+=1
   elif zS==0:empty[a]+=1
  key=tuple(profile+empty+service1+service0)
  if key in ans:
   old=ans[key];ans[key]=(min(old[0],lo),max(old[1],hi))
  else:ans[key]=(lo,hi)
 for f in range(q+1):
  m=q-f
  for z in range(max(2,c-(r-m)),min(c,m)+1):
   if fz is not None and (f,z)!=fz:continue
   for k in range(1,m+1):
    for w in compositions(m,k):
     if tuple(sorted(w))==w:
      for col in itertools.product(*(range(v+1) for v in w)):
       if sum(col)==z:add(w,col,f,0,0,False)
     for s in range(1,k+1):
      for t in range(k-s+1):
       if t==1 or s+t<2:continue
       if tuple(sorted(w[s:s+t]))!=w[s:s+t] or tuple(sorted(w[s+t:]))!=w[s+t:]:continue
       if w[0]>=z:add(w,(z,)+(0,)*(k-1),f,s,t,False)
       if s>=2 and w[0]>=z-1:add(w,(z-1,1)+(0,)*(k-2),f,s,t,True)
 return [(key,lo,hi) for key,(lo,hi) in sorted(ans.items())]

def low_profiles(r,q,c,fz,degree):
 ans={}
 def add(w,col,f,F,b,s,t):
  n=len(w);z=sum(col);m=q-f
  lo=2*f+m+sum(v for i,v in enumerate(w) if i!=F and v>=2)
  hi=f*(r-m)+sum(v*v for i,v in enumerate(w) if i!=F)
  if s:
   arcs=[(i,b) for i in range(b)]+[(i,i+1) for i in range(b,b+s-1)]+[(b+s-1,j) for j in range(b+s,b+s+t)]
   cap=sum(w[:b])+sum(w[b+s:b+s+t])+sum(max(w[j],w[j+1]) for j in range(b,b+s-1))
   j=b+1
   while j<b+s-1:
    if w[j]>=max(w[j-1],w[j+1]):cap+=1;j+=2
    else:j+=1
   lo+=len(arcs);hi+=cap
  else:arcs=[]
  reach=[1<<i for i in range(n)]
  for i,j in reversed(arcs):reach[i]|=reach[j]
  for i,j in arcs:
   zmax=sum(col[h] for h in range(n) if h!=F and not reach[h]>>i&1)
   if zmax>1 or (zmax==1 and not col[j]):return
  for i in range(n):
   Bpossible=sum(w[h]-col[h] for h in range(n) if h!=F and reach[i]>>h&1)
   if i==F:Bpossible+=(r-c)-(m-z)
   if Bpossible<r-c-degree:return
  profile=[0]*((q+1)*(c+1));empty=[0]*(q+1);service1=[0]*(q+1);service0=[0]*(q+1)
  for S in range(1<<n):
   if F>=0 and S>>F&1:continue
   if any(S>>i&1 and not S>>j&1 for i,j in arcs):continue
   a=sum(w[i] for i in range(n) if S>>i&1);zS=sum(col[i] for i in range(n) if S>>i&1)
   profile[a*(c+1)+zS]+=1
   cross=any(not S>>i&1 and S>>j&1 for i,j in arcs)
   if cross:
    assert zS<=1
    (service1 if zS else service0)[a]+=1
   elif zS==0:empty[a]+=1
  key=tuple(profile+empty+service1+service0)
  if key in ans:
   old=ans[key];ans[key]=(min(old[0],lo),max(old[1],hi))
  else:ans[key]=(lo,hi)
 f,z=fz;m=q-f
 assert max(0,c-(r-m))<=z<=min(c,m)
 for n in range(1,q+1):
  for w in compositions(q,n):
   Fset=[i for i,v in enumerate(w) if v==f] if f else [-1]
   for F in Fset:
    free=[i for i in range(n) if i!=F]
    if sum(w[i] for i in free)!=m:continue
    cols=[]
    for sub in itertools.combinations_with_replacement(free,z):
     col=tuple(sub.count(i) for i in range(n))
     if all(col[i]<=w[i] for i in free):cols.append(col)
    if not cols:continue
    if tuple(sorted(w[i] for i in free))==tuple(w[i] for i in free) and (F<0 or F==0):
     for col in cols:add(w,col,f,F,0,0,0)
    for b in range(n):
     if b==1:continue
     for s in range(1,n-b+1):
      for t in range(n-b-s+1):
       if t==1 or b+s+t<2:continue
       if F>=0 and not(F<b or (b==0 and F==0) or F>=b+s+t):continue
       if any(tuple(sorted(w[i] for i in inds if i!=F))!=tuple(w[i] for i in inds if i!=F) for inds in (range(b),range(b+s,b+s+t),range(b+s+t,n))):continue
       for col in cols:add(w,col,f,F,b,s,t)
 return [(key,lo,hi) for key,(lo,hi) in sorted(ans.items())]

def hull(B,q,d,mode,fz=None):
 n,groups,pop,eq,rhs,ub,ur,X=base.build(B,q,d)
 c=12-B;h=11-q;P=high_profiles(12,q,c,fz) if mode=='high' else low_profiles(12,q,c,fz,d)
 assert P
 Y={};idx=len(X)
 for p in itertools.product(range(1),range(B+1),range(1),range(c+1),range(1),range(h+1)):
  b0,b1,j,j1,k,k1=p
  for v in range(q+1):
   if v+int(k1>0)<=q and v+b1+max(j1,int(k1>0))<=12 and (v==0 or b1<=d):Y[p,v]=idx;idx+=1
 assert idx==n
 residue=eq[-4:];resrhs=rhs[-4:];eq=eq[:-4];rhs=rhs[:-4]
 lambdas=list(range(n,n+len(P)));n+=len(P);groups.append(lambdas);pop.append(1)
 eq.append(dict.fromkeys(lambdas,1));rhs.append(1)
 def add(row,b=0,ineq=False):
  row={i:v for i,v in row.items() if v}
  if row:(ub if ineq else eq).append(row);(ur if ineq else rhs).append(b)
 for a in range(q+1):
  for z in range(c+1):
   row={i:1 for (aa,(_,b,_,j,_,k)),i in X.items() if aa==a and a+b+j==12 and c-j==z}
   for i,(p,lo,hi) in zip(lambdas,P):
    if p[a*(c+1)+z]:row[i]=-p[a*(c+1)+z]
   add(row)
 present={i:b+j for (a,(_,b,_,j,_,k)),i in X.items() if a==1 and b+j}
 add({**{i:-v for i,v in present.items()},**{i:-hi for i,(_,lo,hi) in zip(lambdas,P)}},-12*q,True)
 add({**present,**{i:lo for i,(_,lo,hi) in zip(lambdas,P)}},12*q,True)
 add({i:-1 for (a,(_,b,_,j,_,k)),i in X.items() if a==1 and b==d},-1,True)
 if q==8 and d==8:bad=lambda b,j,k:b==8 and j==0
 elif (q==8 and d==7) or (q==7 and d==8):bad=lambda b,j,k:b==d and j+k==0
 else:bad=lambda b,j,k:False
 add({i:1 for (a,(_,b,_,j,_,k)),i in X.items() if a==1 and bad(b,j,k)},0,True)
 for a,b,lo in ((2,2,9 if q==7 else 19),(2,3,3 if q==7 else 7),(3,2,0 if q==7 else 1)):
  if lo:add({i:-cb(bb+j,b) for (aa,(_,bb,_,j,_,k)),i in X.items() if aa==a},-lo,True)
 offset=(q+1)*(c+1);marks=(0,0,0,0,0,1)
 for a in range(q+1):
  t=q-a
  row={i:-1 for (aa,(_,b,_,j,_,k)),i in X.items() if aa==t and k==0}
  for i,(p,lo,hi) in zip(lambdas,P):
   if p[offset+a]:row[i]=p[offset+a]
  if q==8:add(row,0,True)
  row={i:-1 for (aa,(_,b,_,j,_,k)),i in X.items() if aa==t and k>0}
  for i,(p,lo,hi) in zip(lambdas,P):
   if p[offset+q+1+a]:row[i]=p[offset+q+1+a]
  add(row,0,True)
  row={Y[marks,v]:-(cb(v,t)+(q-v)*cb(v,t-1)) for v in range(q+1) if (marks,v) in Y}
  for i,(p,lo,hi) in zip(lambdas,P):
   if p[offset+2*(q+1)+a]:row[i]=p[offset+2*(q+1)+a]
  add(row,0,True)
 eq+=residue;rhs+=resrhs
 print('profiles',len(P),flush=True)
 return n,groups,pop,eq,rhs,ub,ur,X

def phase(model,limit):
 import numpy as np
 from scipy.sparse import coo_matrix,hstack,eye,csr_matrix
 from scipy.optimize import linprog
 n,groups,pop,eq,rhs,ub,ur,X=model
 def matrix(rows):
  ii=[];jj=[];vv=[]
  for i,d in enumerate(rows):
   for j,v in d.items():ii.append(i);jj.append(j);vv.append(v)
  return coo_matrix((vv,(ii,jj)),shape=(len(rows),n)).tocsr()
 A=matrix(eq);U=matrix(ub);ne=len(eq);nu=len(ub);E=eye(ne);V=eye(nu)
 AA=hstack([A,E,-E,csr_matrix((ne,nu))]).tocsr();UU=hstack([U,csr_matrix((nu,2*ne)),-V]).tocsr()
 weights=lambda rows,bs:np.array([1/max(1,abs(b),*(abs(x) for x in d.values())) for d,b in zip(rows,bs)])
 w=weights(eq,rhs);v=weights(ub,ur)
 res=linprog(np.r_[np.zeros(n),w,w,v],A_ub=UU,b_ub=ur,A_eq=AA,b_eq=rhs,bounds=(0,None),method='highs-ipm',options={'time_limit':limit})
 print('phase',res.status,res.message,'minres',res.fun,flush=True)
 if res.success and res.fun>1e-8:
  for scale in [1000,10000,100000,1000000,10000000,100000000,1000000000,10000000000]:
   cert={'alpha':[(i,round(v*scale)) for i,v in enumerate(res.eqlin.marginals) if round(v*scale)],'beta':[(i,min(0,round(v*scale))) for i,v in enumerate(res.ineqlin.marginals) if round(v*scale)<0]}
   margin=base.verify(model,cert);print('margin',scale,margin,flush=True)
   if margin>0:cert['margin']=margin;return cert
 return None

def cases():
 out=[('high',8,7,7),('high',8,7,8),('high',9,8,7)]
 # All geometrically possible f,z with z>=2 in the remaining q8,d8 branch.
 for f in range(9):
  m=8-f
  for z in range(max(2,3-(12-m)),min(3,m)+1):
   if m-z>=1:out.append(('high',9,8,8,f,z))
 for B,q in ((8,7),(9,8)):
  c=12-B
  for d in (7,8):
   for f in range(q+1):
    m=q-f
    for z in range(max(0,c-(12-m)),min(1,c,m)+1):
     if m and m-z<B-d:continue
     if (B,q,d,f,z)==(9,8,8,8,0):continue
     out.append(('low',B,q,d,f,z))
 for j in (1,2):
  for k in range(4):out.append(('root',9,8,8,j,k))
 assert len(out)==80 and len(set(out))==80
 return out

def main():
 p=argparse.ArgumentParser();p.add_argument('--shards',type=int,default=1);p.add_argument('--shard',type=int,default=0);p.add_argument('--limit',type=float,default=120);p.add_argument('--dir',default='identical-certificates');p.add_argument('--verify',action='store_true');a=p.parse_args()
 assert 0<=a.shard<a.shards
 selected=cases()[a.shard::a.shards]
 for case in selected:
  mode,B,q,d,*rest=case
  print('CASE',case,flush=True)
  model=forced.build(B,q,d,*rest,True) if mode=='root' else hull(B,q,d,mode,tuple(rest) if rest else None)
  path=Path(a.dir)/('-'.join(map(str,case))+'.json')
  if a.verify:
   cert=json.loads(path.read_text());assert tuple(cert['case'])==case
  else:
   cert=base.generate(model,a.limit)
   if not cert:cert=phase(model,a.limit)
   assert cert is not None,case
   cert['case']=case;path.parent.mkdir(parents=True,exist_ok=True);path.write_text(json.dumps(cert,separators=(',',':'))+'\n')
  assert base.verify(model,cert)==cert['margin']>0
  print('EXACT PASS',case,cert['margin'],flush=True)
 print('PASS shard',a.shard,'of',a.shards,'cases',len(selected),'total',len(cases()),flush=True)
if __name__=='__main__':main()
