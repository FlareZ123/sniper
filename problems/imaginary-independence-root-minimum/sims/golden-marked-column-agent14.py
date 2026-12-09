#!/usr/bin/env python3
import runpy
from pathlib import Path
globals().update({k:v for k,v in runpy.run_path(str(Path(__file__).with_name("golden-marked-occupancy-agent14.py"))).items() if not k.startswith("__")})
from itertools import combinations
from collections import Counter

def geometry(T,t,h,V):
 labs=[j for j,n in enumerate(t) for _ in range(n)];inds={j:[i for i,k in enumerate(labs) if j==k] for j in sorted(set(labs))}
 I={}
 for u in V:
  if sum(u)<2 or u==t:continue
  I[u]=[tuple(i for L in vs for i in L) for vs in product(*(list(combinations(inds.get(j,[]),u[j])) for j in range(4)))]
 return labs,inds,I

def add_columns(M,V,T,t,h,ls,mode=2):
 A,B,Cc,D=T;cap=(A,D-h);H=(0,h);labs,inds,I=geometry(T,t,h,V);g=M.group(('occupancy',),ls)
 for j,ix in inds.items():
  u=tuple(int(k==j) for k in range(4))
  for s,i in M.inds[u].items():
   w=diff(s,H);row={k:sum(l[i]==w for i in ix) for l,k in g.items()};row[i]=-len(ix);M.eq(row,tag=('singleprofile',u,s))
 for u,ix in I.items():
  m=len(ix);tests=[(p,k) for p in [(1,0),(0,1),(1,1)] for k in range(1,sum(p[i]*((A,D)[i]) for i in range(2))+1)]
  if mode>=2:tests += [((i,j),None) for i in range(1,A+1) for j in range(1,D+1)]
  hs=[]
  for l in ls:
   s=(sum(a for a,d in l),sum(d for a,d in l));extra=diff(cap,s)
   counts=Counter((sum(l[i][0] for i in J),sum(l[i][1] for i in J)+h) for J in ix)
   hs.append((counts,extra))
  for p,k in tests:
   if k is None:cond=lambda s:sub(p,s)
   else:cond=lambda s:sum(a*b for a,b in zip(p,s))>=k
   row={i:-m for s,i in M.inds[u].items() if cond(s)};row2={i:m for s,i in M.inds[u].items() if cond(s)}
   for (counts,extra),i in zip(hs,g.values()):
    n=sum(v for s,v in counts.items() if cond(s));n2=sum(v for s,v in counts.items() if cond(add(s,extra)))
    if n:row[i]=n
    if n2:row2[i]=-n2
   M.row(row,tag=('profilelower',u,p,k));M.row(row2,tag=('profileupper',u,p,k))
 return M

def tables(M,V,T,t,h,y):
 A,B,Cc,D=T;labs,inds,I=geometry(T,t,h,V)
 single={j:[[0]*(D-h+1) for a in range(A+1)] for j in inds};low={u:[[0]*(D+1) for a in range(A+1)] for u in I};up={u:[[0]*(D+1) for a in range(A+1)] for u in I}
 for i,v in y:
  tag=M.tags[i];typ=tag[0]
  if typ=='singleprofile':
   _,u,s=tag;j=u.index(1);m=len(inds[j]);sg=-M.rows[i][M.inds[u][s]]//m
   single[j][s[0]][s[1]-h]+=sg*v
  elif typ in ('profilelower','profileupper'):
   _,u,p,k=tag;table=low[u] if typ=='profilelower' else up[u];w=v if typ=='profilelower' else -v
   for a in range(A+1):
    for d in range(D+1):
     if (a>=p[0] and d>=p[1]) if k is None else (p[0]*a+p[1]*d>=k):table[a][d]+=w
 return single,low,up

def price(M,V,T,t,h,y,allprofiles):
 import numpy as np
 A,B,Cc,D=T;labs,inds,I=geometry(T,t,h,V);single,low,up=tables(M,V,T,t,h,y)
 bound=sum(len(inds[j])*max(abs(x) for row in tab for x in row) for j,tab in single.items())+sum(len(I[u])*(max(abs(x) for row in low[u] for x in row)+max(abs(x) for row in up[u] for x in row)) for u in I)
 assert bound<2**63,('pricing integer range',bound)
 vals=np.zeros(len(allprofiles),dtype=np.int64);extra=np.asarray((A,D-h),dtype=np.int16)-allprofiles.sum(axis=1,dtype=np.int16)
 for j,ix in inds.items():
  tab=np.asarray(single[j],dtype=np.int64)
  if tab.any():
   for i in ix:vals+=tab[allprofiles[:,i,0],allprofiles[:,i,1]]
 for u,ix in I.items():
  tab=np.asarray(low[u],dtype=np.int64);tab2=np.asarray(up[u],dtype=np.int64)
  if not tab.any() and not tab2.any():continue
  for J in ix:
   s=allprofiles[:,J,:].sum(axis=1,dtype=np.int16);s[:,1]+=h
   if tab.any():vals+=tab[s[:,0],s[:,1]]
   if tab2.any():
    s+=extra;vals+=tab2[s[:,0],s[:,1]]
 return vals

def verify_full(M,V,T,t,h,y,allprofiles,selected):
 vals=price(M,V,T,t,h,y,allprofiles);a,b=M.groups[-1][1:];assert b-a==len(selected)
 acc=[0]*(b-a)
 for i,v in y:
  for j,w in M.rows[i].items():
   if a<=j<b:acc[j-a]+=v*w
 assert all(int(vals[k])==c for k,c in zip(selected,acc))
 return M.exact(y)+max(acc)-int(vals.max()),vals

def main():
 import argparse,time
 from pathlib import Path
 import numpy as np
 p=argparse.ArgumentParser();p.add_argument('T',nargs=4,type=int);p.add_argument('t',nargs=4,type=int);p.add_argument('h',type=int);p.add_argument('--mode',type=int,default=2);p.add_argument('--level',type=int,default=1);p.add_argument('--seconds',type=int,default=20);p.add_argument('--iterations',type=int,default=30);p.add_argument('--batch',type=int,default=20);p.add_argument('--out',required=True);p.add_argument('--verify',action='store_true');a=p.parse_args();T=tuple(a.T);t=tuple(a.t);st=time.monotonic();M,V=build(T,t,a.h,a.level);ls=np.array(list(profiles(T,t,a.h,V)),dtype=np.int8);del M;print('PROFILES',len(ls),'elapsed',round(time.monotonic()-st,2),flush=True);file=Path(a.out)
 def mk(indices):
  M,V=build(T,t,a.h,a.level);P=[tuple(tuple(map(int,s)) for s in ls[k]) for k in indices];add_columns(M,V,T,t,a.h,P,a.mode);return M,V
 if a.verify:
  c=json.loads(file.read_text());assert tuple(c['T'])==T and tuple(c['t'])==t and c['h']==a.h and c['level']==a.level and c['mode']==a.mode and c['nprofiles']==len(ls);selected=c['selected'];assert len(set(selected))==len(selected) and all(0<=i<len(ls) for i in selected);M,V=mk(selected);gap,vals=verify_full(M,V,T,t,a.h,c['y'],ls,selected);assert gap==c['gap']>0;print('PASS',gap);return
 selected=[0]
 if file.with_suffix('.resume').exists():selected=json.loads(file.with_suffix('.resume').read_text())
 for it in range(a.iterations):
  M,V=mk(selected);y,r=solve(M,a.seconds)
  if y is None:print('OPEN',it,r[:2],round(time.monotonic()-st,1),flush=True);return
  gap,vals=verify_full(M,V,T,t,a.h,y,ls,selected);print('ITER',it,'cols',len(selected),'restricted',r[1],'global',gap,'elapsed',round(time.monotonic()-st,1),flush=True)
  if gap>0:
   file.write_text(json.dumps({'T':T,'t':t,'h':a.h,'level':a.level,'mode':a.mode,'nprofiles':len(ls),'selected':selected,'y':y,'gap':gap},separators=(',',':')));print('PASS',gap,flush=True);return
  mx=max(int(vals[k]) for k in selected);cand=np.flatnonzero(vals>mx);assert len(cand)>0
  if len(cand)>a.batch:cand=cand[np.argpartition(vals[cand],-a.batch)[-a.batch:]]
  selected+=sorted(map(int,cand));file.with_suffix('.resume').write_text(json.dumps(selected))
 print('OPEN iteration limit',flush=True)
if __name__=='__main__':main()
