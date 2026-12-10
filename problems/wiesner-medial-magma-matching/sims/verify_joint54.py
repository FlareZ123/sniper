#!/usr/bin/env python3
"""Independent integer-only verifier for joint rank/row-signature certificates.
Usage: verify_joint54.py m residual.txt certificate.jsonl [--complete]
No scipy or optimizer import. All local minima enumerate the exact domains.
"""
import sys,json
from itertools import product
from math import comb
import numpy as np
from nonheavy_profiles54 import comps
from verify_pop54 import l_table

def domain_caps(g,allH,L):
 m=len(g);a=19-m
 B=g.copy();B[:,0]+=m;H=allH[(allH<=a+(g>0).sum(axis=0)).all(axis=1)]
 for b in B:
  ov=np.minimum(H,b).sum(axis=1);H=H[(ov>=1)&(ov<=9)]
 for U in range(1,1<<m):
  z=[i for i in range(m) if U>>i&1];K=int((g[:,z].sum(axis=1)==a).sum());H=H[H[:,z].sum(axis=1)>=K]
 assert len(H)>0
 caps=[]
 for z in range(m):
  cap=[int(H[:,z].max())];need=int(g[:,z].max())
  for k in range(2,a+1):
   q=np.maximum(g-a+k,0);own=int(q[:,z].sum());q[:,z]=0;other=int((q*(q-1)//2).sum());den=comb(k,2)
   hi=min(cap[-1],9-(other+den-1)//den);ok=-1
   for u in range(hi,-1,-1):
    lo=[max(u,int(r<need)) for r in range(k)];upper=cap+[hi]
    if any(v>w for v,w in zip(lo,upper)):continue
    mass=sum(lo);rank=sum(r*x for r,x in enumerate(lo))
    def test():
     N=max(0,a*k-mass+own)
     return N<=a*k and rank+other+L[k][N]<=9*den
    if test():ok=u;break
    for r in range(k):
     if ok>=0:break
     for _ in range(lo[r],upper[r]):
      mass+=1;rank+=r
      if test():ok=u;break
    if ok>=0:break
   assert ok>=0;cap.append(ok)
  caps.append(cap)
 return H,np.array(caps,dtype=np.int64)

def check(g,cert,allH,L):
 m=len(g);a=19-m;C=9*comb(a,2);M=int((g*(g-1)//2).sum());S=C-{6:350,7:247}[m]-M;ld,lp={6:(2,7),7:(1,6)}[m]
 assert g.shape==(m,m) and np.all(g>=0) and np.all(g.sum(axis=1)==a)
 assert all(np.minimum(g[i],g[j]).sum()<=9-m for i in range(m) for j in range(i))
 H,K=domain_caps(g,allH,L);need=g.max(axis=0)
 lam=np.zeros((m,20,1<<m),dtype=np.int64);mu=np.zeros((m,m),dtype=np.int64);nu=np.zeros((m,a),dtype=np.int64);theta=np.zeros((m,a-1,20),dtype=np.int64)
 etaD=etaO=bi=bp=0;pack=[];hall=[];edgecuts=[];seen=set()
 assert len(cert)<100000
 for lab,v in cert:
  assert type(v) is int and 0<v<=10**7 and tuple(lab) not in seen;seen.add(tuple(lab));neg=lab[-1]=='neg';w=-v if neg else v;key=lab[:-1] if neg else lab
  typ=key[0]
  if typ=='J':
   _,z,h,u=key;assert 0<=z<m and 0<=h<20 and 0<=u<(1<<m);lam[z,h,u]+=w
  elif typ=='M':
   _,b,z=key;assert 0<=b<m and 0<=z<m and g[b,z]>0;mu[b,z]+=w
  elif typ=='D' and len(key)==3:
   _,z,r=key;assert 0<=z<m and 0<=r<a;nu[z,r]+=w
  elif typ=='L':assert len(key)==1;etaD+=w
  elif typ=='O':assert len(key)==1;etaO+=w
  elif typ=='I':assert len(key)==1 and not neg;bi+=w
  elif typ=='P':assert len(key)==1 and not neg;bp+=w
  elif typ=='S':
   _,z,r,l=key;assert not neg and 0<=z<m and 0<=r<a-1 and 1<=l<=K[z,r+1];theta[z,r,l]+=w
  elif typ in ('U','D'):
   assert not neg and len(key)==m+1 and all(type(x) is int and x>=0 for x in key[1:]);t=key[1:];assert (sum(t)==10 if typ=='U' else sum(t)==28);pack.append((typ,t,v))
  elif typ=='E':
   _,z,r,T=key;assert not neg and 0<=z<m and 0<=r<a and 0<T<(1<<a);edgecuts.append((z,r,T,v))
  elif typ in ('HU','HD'):
   assert not neg and len(key)==m+2 and all(type(x) is int and x>=0 for x in key[1:]);U=key[1];t=key[2:];assert 0<U<(1<<m) and max(t)<=19;assert (10<=sum(t)<=19 if typ=='HU' else 19<=sum(t)<=28);hall.append((typ,U,t,v))
  else:raise ValueError(lab)
 low=0
 ec=np.zeros((m,a,a),dtype=np.int64);rc=np.zeros((m,a,a+1),dtype=np.int64)
 for z,r,T,v in edgecuts:
  k=T.bit_count()
  for q in range(a+1):rc[z,r,q]-=v*min(q,k)
  for t in range(a):
   if T>>t&1:ec[z,min(r,t),max(r,t)]+=v
 for z in range(m):
  support=sum(1<<b for b in range(m) if g[b,z]>0);force=sum(1<<b for b in range(m) if g[b,z]==a)
  masks=[u for u in range(1<<m) if u&support==u and u&force==force];hs=sorted(set(map(int,H[:,z])))
  for r in range(a):
   aa=sorted([2*(r-ld)]+[r+s-lp for s in range(a) if s!=r]);base=-sum(min(0,w) for w in aa+[2*(r-int(g[b,z])) for b in range(m) if g[b,z]])
   best=None
   for h in hs:
    if h>K[z,r] or (h==0 and r<need[z]):continue
    I=r*h;order=(int(theta[z,r-1,1:h+1].sum()) if r else 0)-(int(theta[z,r,1:h+1].sum()) if r<a-1 else 0)
    for u in masks:
     q=h-u.bit_count()
     if not 0<=q<=a:continue
     p=base+sum(aa[:q])+sum(2*(r-int(g[b,z])) for b in range(m) if u>>b&1);assert p>=0
     c=int(lam[z,h,u])+sum(int(mu[b,z]) for b in range(m) if u>>b&1)+int(nu[z,r])*q+bi*I+bp*(p-2*I)+order+int(rc[z,r,q])
     best=c if best is None else min(best,c)
   assert best is not None;low+=best
  for r in range(a):
   for s in range(r,a):low+=min(0,(etaD if r==s else etaO)-int(nu[z,r])-(int(nu[z,s]) if r!=s else 0)+int(ec[z,r,s]))
 pscore=np.zeros(len(H),dtype=np.int64)
 for typ,t,v in pack:pscore+=v*((H>=t).all(axis=1) if typ=='U' else (H<=t).all(axis=1))
 rowmin=None
 hc=[]
 for typ,U,t,v in hall:
  zz=[z for z in range(m) if U>>z&1]
  if typ=='HU':grp=(H>=t).all(axis=1);nb=np.minimum(H,t).sum(axis=1)<=9
  else:grp=(H<=t).all(axis=1);nb=np.maximum(H,t).sum(axis=1)>=29
  hc.append((zz,grp,nb,v,H[:,zz].sum(axis=1)))
 for ass in product(*[list(np.flatnonzero(g[b])) for b in range(m)]):
  masks=[sum(1<<b for b in range(m) if ass[b]==z) for z in range(m)];cnt=np.array([u.bit_count() for u in masks]);ok=(H>=cnt).all(axis=1)&(H<=cnt+a).all(axis=1);HH=H[ok]
  if len(HH)==0:continue
  score=pscore[ok].copy()
  for z in range(m):score-=lam[z,HH[:,z],masks[z]]
  for zz,grp,nb,w,hs in hc:
   q=hs[ok]-cnt[zz].sum();score+=w*(grp[ok]*np.maximum(q-1,0)-nb[ok]*(q>0))
  v=int(score.min());rowmin=v if rowmin is None else min(rowmin,v)
 assert rowmin is not None;low+=a*rowmin
 high=int((mu*g).sum())+etaD*a+etaO*comb(a,2)+bi*C+bp*2*(S-C)+sum(v for _,_,v in pack)
 return low-high

if __name__=='__main__':
 m=int(sys.argv[1]);a=19-m;allH=np.array(list(comps(19,m)),dtype=np.int64);L=l_table(a,m);profiles=np.loadtxt(sys.argv[2],dtype=np.int64).reshape(-1,m,m);seen=set()
 for line in open(sys.argv[3]):
  x=json.loads(line)
  if x['status']!='EX':continue
  i=x['i'];assert 1<=i<=len(profiles) and i not in seen and np.array_equal(profiles[i-1],x['g']);seen.add(i)
  gap=check(profiles[i-1],x['cert'],allH,L);assert gap==x['gap'] and gap>0,(i,gap,x['gap']);print(i,gap,flush=True)
 if '--complete' in sys.argv:assert len(seen)==len(profiles)
 print('CERTIFIED',len(seen))
