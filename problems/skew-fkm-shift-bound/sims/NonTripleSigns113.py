#!/usr/bin/env python3
"""Exact degree-four certificate for nontriple and single-cell-triple overlap.
Covers x,y>=1, i>=0,j>=1, z=x+y-q<=1, 1<=u<=v, u<q.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
from itertools import permutations
from concurrent.futures import ProcessPoolExecutor
from argparse import ArgumentParser
from math import prod
from DoubleRootSigns113 import times,sc,pm
from DenseOverhang113 import add

def params(case):
 Rg,X,Y,W,Z,T=ring('X,Y,W,Z,T',ZZ)
 if isinstance(case,int):
  if case==1:
   u=1+X;v=u+Y;x=v+W;y=1+Z;c=T;k=v;w=x+c
  elif case==2:
   u=1+X;x=u+Y;v=x+1+W;c=v-x+Z;y=1+T;k=v;w=x+c
  elif case==3:
   x=1+X;u=x+1+Y;v=u+W;c=v-x+Z;y=1+T;k=v;w=x+c
  elif case==4:
   u=1+X;x=u+Y;c=W;v=x+c+Z;y=1+T;k=x+c;w=v
  elif case==5:
   x=1+X;u=x+1+Y;c=u-x+W;v=x+c+Z;y=1+T;k=x+c;w=v
  elif case==6:
   x=1+X;c=Y;u=x+c+W;v=u+Z;y=W+1+T;k=x+c;w=v
  elif case==7:
   u=1+X;v=u+Y;j=v+W;x=j+1;y=1;c=-1;k=v;w=j
  elif case==8:
   u=1+X;j=u+Y;v=j+W;x=j+1;y=1;c=-1;k=j;w=v
  q=x+y+c;i=y+c;j=x+c
 else:
  vals={case[0]:X+1,case[1]:X+Y+1,case[2]:X+Y+W+1,case[3]:X+Y+W+Z+1}
  i,j,u,v=map(vals.get,'ijuv');q=i+j+1;x=q-i;y=q-j
  if case.index('j')<case.index('v'):k,w=j,v
  else:k,w=v,j
 return Rg,q,x,y,i,j,u,v,k,w

def cert(case):
 Rg,q,x,y,i,j,u,v,k,w=params(case)
 p=x+u;r=y+v;A=q+u+v-1;a=A+1;P=q+u;R=q+v;n=u-1
 Y0=[A+1,-1];Z0=[A+2,-2]
 S0=(16,A,A);S1=(4*A-1,4*A+1)
 dv=(R-k,2*y+k-1,2*R-k-1);du=(q,2*x+u-1,2*q+u-1)
 denv=prod(dv);v0=times(u+k-1,*dv[1:]);Hv=[v0,denv];Jv=[v0+times(4,A,k,w,R-k),denv]
 denu=prod(du);u0=times(u+v-1,*du[1:]);Hu=[u0,denu];Ju=[u0+times(4,A,u,i,q),denu]
 Pa=(P,P+1);Ra=(R,R+1);Ga=(a,a+1,a+2)
 K=add(sc(pm(Ju,Jv),*S1,*Pa,*Ra,*Ga,A,A),sc(pm(Ju,Hv,Y0),-1,*S0,*Pa,*Ga,r,q,A),sc(pm(Hu,Jv,Y0),-1,*S1,*Ra,*Ga,p,q,A))
 C=sc(pm([0,1],Hv,Y0,Z0),*du,*S0,*Pa,*Ra,p,q,r)
 K=(K+[Rg.zero]*5)[:5];C=(C+[Rg.zero]*5)[:5];T=add(K,C)
 h=(q+1)*R;nn=A*(v-1)*n;nmnum=v;nmden=q+u-1
 def nonneg(f):return not f or min(f.values())>=0
 def nonpos(f):return not f or max(f.values())<=0
 def options(f):
  if nonneg(f):return (f,)
  if nonpos(f):return (Rg.zero,)
  return (Rg.zero,f)
 tests=[('T0',T[0])]
 for k in range(1,5):
  for idx,c in enumerate(options(C[k+1]) if k<4 else (Rg.zero,)):
   G=times(T[k],h)-times(c,nn)
   tests.append((f'G{k}_{idx}',G))
   if k==1:
    for id1,c1 in enumerate(options(C[1])):
     tests.append((f'corner{idx}_{id1}',times(times(T[0],h)-times(c1,nn),nmden)+times(G,nmnum)))
 def cap_certificate(f):
  # z=1, u after i,j => W=u-max(i,j) <= min(i,j) = 1+X
  d=dict(f)
  for power in range(max(t[2] for t in d),0,-1):
   for t,c in list(d.items()):
    if c>=0 or t[2]!=power:continue
    del d[t];tt=list(t);tt[2]-=1;tt=tuple(tt);d[tt]=d.get(tt,0)+c
    nt=list(tt);nt[0]+=1;nt=tuple(nt);d[nt]=d.get(nt,0)+c
  return all(c>=0 for c in d.values())
 failed=[];capped=0
 for lab,f in tests:
  if not nonneg(f):
   if not isinstance(case,int) and case.index('u')==2 and cap_certificate(f):
    capped+=1;print('CAPPED',case,lab,flush=True);continue
   neg=[(t,c) for t,c in f.items() if c<0];print('FAIL',case,lab,len(neg),'of',len(f),'const',f.get((0,0,0,0,0),0),neg[:5],flush=True);failed.append(lab)
 print('CONE',case,len(tests),sum(len(f) for _,f in tests),'fails',failed,'capped',capped,flush=True)
 return len(tests),sum(len(f) for _,f in tests),capped,len(failed)
if __name__=='__main__':
 ap=ArgumentParser();ap.add_argument('--case');ap.add_argument('--workers',type=int,default=3);a=ap.parse_args()
 cs=list(range(1,9))+[x for x in permutations('ijuv') if x.index('u')<x.index('v')]
 if a.case:cs=[c for c in cs if str(c)==a.case or (not isinstance(c,int) and ''.join(c)==a.case)]
 with ProcessPoolExecutor(max_workers=a.workers) as pool:ans=list(pool.map(cert,cs))
 print('TOTAL',len(ans),*[sum(x[k] for x in ans) for k in range(4)],flush=True)
 assert all(x[-1]==0 for x in ans)
