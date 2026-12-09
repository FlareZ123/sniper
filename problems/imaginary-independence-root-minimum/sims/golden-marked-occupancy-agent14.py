#!/usr/bin/env python3
import runpy
from pathlib import Path
# Load the shared exact integer model without executing its CLI.
globals().update({k:v for k,v in runpy.run_path(str(Path(__file__).with_name("golden-marked-oneedge-agent14.py"))).items() if not k.startswith("__")})
from itertools import combinations
from collections import Counter

def profiles(T,t,h,V):
 A,B,Cc,D=T;labels=[j for j,n in enumerate(t) for _ in range(n)];H=(0,h)
 choices={j:sorted(diff(s,H) for s in V[tuple(int(k==j) for k in range(4))]) for j in set(labels)}
 def rec(vals,rem):
  k=len(vals)
  if k==6:yield tuple(vals);return
  j=labels[k];lower=vals[-1] if k and labels[k-1]==j else (0,0)
  for s in choices[j]:
   if s>=lower and sub(s,rem):yield from rec(vals+[s],diff(rem,s))
 yield from rec([],(A,D-h))

def add_occupancy(M,V,T,t,h,mode=1):
 A,B,Cc,D=T;cap=(A,D-h);H=(0,h);U=list(V);z=(0,)*4
 ls=list(profiles(T,t,h,V));print('profiles',len(ls),flush=True)
 g=M.group(('occupancy',),ls)
 labs=[j for j,n in enumerate(t) for _ in range(n)];inds={j:[i for i,k in enumerate(labs) if j==k] for j in set(labs)}
 for j,ix in inds.items():
  u=tuple(int(k==j) for k in range(4))
  for s,i in M.inds[u].items():
   w=diff(s,H);row={k:sum(l[i]==w for i in ix) for l,k in g.items()};row[i]=-len(ix);M.eq(row,tag=('singleprofile',u,s))
 if not mode:return
 for u in U:
  if sum(u)<2 or u==t:continue
  ix=[tuple(i for L in vs for i in L) for vs in product(*(list(combinations(inds.get(j,[]),u[j])) for j in range(4)))];m=len(ix);assert m==mult(t,u)
  Vw=V[u]
  tests=[(p,k) for p in [(1,0),(0,1),(1,1)] for k in range(1,sum(p[i]*((A,D)[i]) for i in range(2))+1)]
  if mode>=2:tests += [((i,j),None) for i in range(1,A+1) for j in range(1,D+1)]
  hs=[]
  for l in ls:
   s=(sum(a for a,d in l),sum(d for a,d in l));extra=diff(cap,s)
   counts=Counter((sum(l[i][0] for i in I),sum(l[i][1] for i in I)+h) for I in ix)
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
  print('occupancy orbit',u,'rows',len(M.rows),flush=True)

def main():
 import argparse,time
 from pathlib import Path
 p=argparse.ArgumentParser();p.add_argument('T',nargs=4,type=int);p.add_argument('t',nargs=4,type=int);p.add_argument('h',type=int);p.add_argument('--mode',type=int,default=1);p.add_argument('--level',type=int,default=1);p.add_argument('--seconds',type=int,default=15);p.add_argument('--out',required=True);p.add_argument('--verify',action='store_true');a=p.parse_args();T=tuple(a.T);t=tuple(a.t);M,V=build(T,t,a.h,a.level);start=time.monotonic();add_occupancy(M,V,T,t,a.h,a.mode);print('build seconds',time.monotonic()-start,'rows',len(M.rows),'cols',M.n,flush=True)
 if a.verify:
  c=json.loads(Path(a.out).read_text());assert tuple(c['T'])==T and tuple(c['t'])==t and c['h']==a.h and c['level']==a.level and c['mode']==a.mode;assert M.exact(c['y'])==c['gap']>0;print('PASS',c['gap']);return
 y,r=solve(M,a.seconds);print('RESULT',r,'elapsed',time.monotonic()-start,flush=True)
 if y is not None:Path(a.out).write_text(json.dumps({'T':T,'t':t,'h':a.h,'level':a.level,'mode':a.mode,'y':y,'gap':r[1]},separators=(',',':')))
if __name__=='__main__':main()
