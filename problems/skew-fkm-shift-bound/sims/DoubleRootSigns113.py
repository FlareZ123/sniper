#!/usr/bin/env python3
"""Exact degree-five double effective-root sign certificates (A113).
All expansions over ZZ; negative monomials in two cones are eliminated
using the proved linear cap u<=q. No parameter sampling.
"""
from itertools import permutations,product
from concurrent.futures import ProcessPoolExecutor
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
from DenseOverhang113 import add,mul,scale,kernels
from argparse import ArgumentParser
from math import prod

def times(p,*factors):
 for x in factors:p=p*x
 return p

def sc(p,*factors):return [times(x,*factors) for x in p]

def pm(*arrays):
 p=[1]
 for a in arrays:p=mul(p,a)
 return p

def cleared(order):
 Rg,X,Y,W,Z,T=ring('X,Y,W,Z,T',ZZ)
 vals={order[0]:X+1,order[1]:X+Y+1,order[2]:X+Y+W+1,order[3]:X+Y+W+Z+1}
 i,j,u,v=map(vals.get,'ijuv');z=T+2
 if order.index('i')<order.index('j'):ell,b=i,j
 else:ell,b=j,i
 if order.index('j')<order.index('v'):k,w=j,v
 else:k,w=v,j
 q=z+i+j;x=z+j;y=z+i;p=x+u;r=y+v;A=q+u+v-1;a=A+1;P=q+u;R=q+v;n=u-1
 X0=[A-1,1];Y0=[A+1,-1];Z0=[A+2,-2]
 S0=(16,A,A);S1=(4*A-1,4*A+1)
 dv=(R-k,2*y+k-1,2*R-k-1);du=(q,2*x+u-1,2*q+u-1)
 denv=prod(dv);v0=times(u+k-1,*dv[1:]);Hv=[v0,denv];Jv=[v0+times(4,A,k,w,R-k),denv]
 denu=prod(du);u0=times(u+v-1,*du[1:]);Hu=[u0,denu];Ju=[u0+times(4,A,u,i,q),denu]
 Pa=(P,P+1);Ra=(R,R+1);Ga=(a,a+1,a+2)
 K=add(sc(pm(Ju,Jv,X0),*S1,*Pa,*Ra,*Ga,A,A),sc(pm(Ju,Hv,X0,Y0),-1,*S0,*Pa,*Ga,r,q,A),sc(pm(Hu,Jv,X0,Y0),-1,*S1,*Ra,*Ga,p,q,A))
 H=sc(pm(Hu,Hv,Y0,Y0),*S0,*Ga,p,r,q,z-1,A)
 C=sc(pm([0,1],Hv,X0,Y0,Z0),*du,*S0,*Pa,*Ra,p,q,r)
 D=sc(pm([0,1],Hv,Y0,Z0),-1,*du,*S0,*Pa,*Ra,p,r,z-1,A)
 def pad(p):return (p+[Rg.zero]*6)[:6]
 K,H,C,D=map(pad,[K,H,C,D]);T=add(K,H,C,D)
 return Rg,z,i,j,u,v,q,x,y,A,P,R,ell,b,k,w,n,K,H,C,D,T

def signs(order):
 Rg,z,i,j,u,v,q,x,y,A,P,R,ell,b,k,w,n,K,H,C,D,T=cleared(order)
 S=add(H,D);Tc=add(C,D);Dneg=scale(D,-1)
 g=z*(z+b);h=(q+1)*R;ln=A*b;nn=A*(v-1)
 lmnum=A-z-ell+1;lmden=z+ell-1;nmnum=v;nmden=q+u-1
 def nonneg(f):return not f or min(f.values())>=0
 def nonpos(f):return not f or max(f.values())<=0
 def options(f):
  if nonneg(f):return (f,)
  if nonpos(f):return (Rg.zero,)
  return (Rg.zero,f)
 tests=[]
 def push(label,f):tests.append((label,f))
 push('H0',H[0]);push('D1-',-D[1]);push('D2-',-D[2]);push('D3+',D[3]);push('D4-',-D[4]);
 for k in range(1,6):
  ss=options(S[k+1]) if k<5 else (Rg.zero,)
  ts=options(Tc[k+1]) if k<5 else (Rg.zero,)
  ds=options(Dneg[k+2]) if k<4 else (Rg.zero,)
  for idx,(s,t,d) in enumerate(product(ss,ts,ds)):
   G=times(T[k],z,z+b,q+1,R)-times(s,q+1,R,A,b,ell)-times(t,z,z+b,A,v-1,n)-times(d,A,A,b,v-1,ell,n)
   push(f'G{k}_{idx}',G)
   if k==1:
    for si,s1 in enumerate(options(S[1])):
     for ti,t1 in enumerate(options(Tc[1])):
      push(f'corner00',times(T[0],z,z+b,lmnum)-times(H[0],A,b,ell,lmden))
      push(f'corner0n_{idx}_{ti}',times(times(T[0],z,z+b,q+1,R)-times(t1,z,z+b,A,v-1,n),2,lmnum,nmden)-times(times(H[0],q+1,R)+times(-D[1],A,v-1,n),2,lmden,nmden,A,b,ell)+times(G,lmnum,nmnum))
      push(f'cornere0_{idx}_{si}',times(times(T[0],z,z+b,q+1,R)-times(s1,q+1,R,A,b,ell),2,lmden)+times(G,lmnum))
      push(f'corneren_{idx}_{si}_{ti}',times(times(T[0],z,z+b,q+1,R)-times(s1,q+1,R,A,b,ell)-times(t1,z,z+b,A,v-1,n)-times(-D[2],A,A,b,v-1,ell,n),2,lmden,nmden)+times(G,lmnum,nmden)+times(G,lmden,nmnum))
 failed=[]; capped=0
 def cap_certificate(f):
  # On u after both i,j: W=u-max(i,j) <= z+min(i,j)=3+X+T.
  # Replace negative W^d terms by lower terms using W<=3+X+T.
  d=dict(f)
  for power in range(max(t[2] for t in d),0,-1):
   for t,c in list(d.items()):
    if c>=0 or t[2]!=power:continue
    del d[t];tt=list(t);tt[2]-=1;tt=tuple(tt)
    d[tt]=d.get(tt,0)+3*c
    for k in (0,4):
     nt=list(tt);nt[k]+=1;nt=tuple(nt)
     d[nt]=d.get(nt,0)+c
  return all(c>=0 for c in d.values())
 for lab,f in tests:
  if not nonneg(f):
   if order.index('u')==2 and cap_certificate(f):
    capped+=1;print('CAPPED',''.join(order),lab,flush=True);continue
   neg=[(t,c) for t,c in f.items() if c<0];print('FAIL',''.join(order),lab,len(neg),'of',len(f),'const',f.get((0,0,0,0,0),0),neg[:3],flush=True);failed.append(lab)
 print('TOTAL',''.join(order),len(tests),sum(len(f) for _,f in tests),'fails',failed,'capped',capped,flush=True)
 assert not failed,(order,failed)
 return len(tests),sum(len(f) for _,f in tests),capped
if __name__=='__main__':
 ap=ArgumentParser();ap.add_argument('--order');ap.add_argument('--workers',type=int,default=2);args=ap.parse_args()
 oo=[x for x in permutations('ijuv') if x.index('u')<x.index('v') and (args.order is None or ''.join(x)==args.order)]
 with ProcessPoolExecutor(max_workers=args.workers) as pool:ans=list(pool.map(signs,oo))
 print("SIGN TOTAL",len(ans),*[sum(x[k] for x in ans) for k in range(3)],flush=True)
