#!/usr/bin/env python3
"""Integer-only replay for row-population exclusion certificates (numpy int64).
Usage: python verify_pop54.py residual54.txt population54.txt
"""
import sys,hashlib
from math import comb
import numpy as np
from nonheavy_profiles54 import comps

def l_table(a,m):
 out={}
 for k in range(2,a+1):
  D=sorted([r for r in range(k)]*(m-1));P=sorted([r+s for r in range(k) for s in range(r+1,k)]*(m-1));E=sorted([r for r in range(k)]*((a-k)*(m-1)))
  D=[0]+list(np.cumsum(D,dtype=np.int64));P=[0]+list(np.cumsum(P,dtype=np.int64));E=[0]+list(np.cumsum(E,dtype=np.int64))
  out[k]=[min(int(D[d]+P[f]+E[max(0,N-d-2*f)]) for d in range(k+1) for f in range(comb(k,2)+1) if max(0,N-d-2*f)<=k*(a-k)) for N in range(a*k+1)]
 return out

def verify(rec,allH,L):
 g=np.array(rec['g'],dtype=np.int64);m=len(g);a=19-m
 assert g.shape==(m,m) and np.all(g>=0) and np.all(g.sum(axis=1)==a)
 assert all(np.minimum(g[i],g[j]).sum()<=9-m for i in range(m) for j in range(i))
 bi,bp=rec['bi'],rec['bp'];assert isinstance(bi,int) and isinstance(bp,int) and min(bi,bp)>=0
 alpha=rec['alpha'];mix=rec['mix'];assert all(isinstance(x,int) for x in alpha)
 assert all(len(x)==3 and all(isinstance(y,int) for y in x) and 1<=x[0]<(1<<m) and 1<=x[1]<=m and x[2]>=0 for x in mix)
 assert max([bi,bp]+[abs(x) for x in alpha]+[x[2] for x in mix])<=10**7 and len(mix)<=1000
 B=g.copy();B[:,0]+=m;H=allH[(allH<=a+(g>0).sum(axis=0)).all(axis=1)]
 for b in B:
  ov=np.minimum(H,b).sum(axis=1);H=H[(ov>=1)&(ov<=9)]
 for U in range(1,1<<m):
  z=[i for i in range(m) if U>>i&1];K=int((g[:,z].sum(axis=1)==a).sum());H=H[H[:,z].sum(axis=1)>=K]
 assert len(H)>0
 base=0;offset=0;score=np.zeros(len(H),dtype=np.int64);const=0
 ld,lp={6:(2,7),7:(1,6)}[m]
 for z in range(m):
  cap=[int(H[:,z].max())];need=int(g[:,z].max())
  for k in range(2,a+1):
   q=np.maximum(g-a+k,0);own=int(q[:,z].sum());q[:,z]=0;other=int((q*(q-1)//2).sum());den=comb(k,2)
   hi=min(cap[-1],9-(other+den-1)//den);ok=-1
   for u in range(hi,-1,-1):
    lo=[max(u,int(r<need)) for r in range(k)];upper=cap+[hi]
    if any(v>w for v,w in zip(lo,upper)):continue
    for mass in range(sum(lo),sum(upper)+1):
     remain=mass-sum(lo);rank=sum(r*x for r,x in enumerate(lo))
     for r in range(k):
      v=min(remain,upper[r]-lo[r]);rank+=r*v;remain-=v
     N=max(0,a*k-mass+own)
     if N<=a*k and rank+other+L[k][N]<=9*den:ok=u;break
    if ok>=0:break
   assert ok>=0;cap.append(ok)
  weights=[]
  for r in range(a):
   w=sorted([2*(r-int(g[b,z])) for b in range(m) if g[b,z]]+[2*(r-ld)]+[r+s-lp for s in range(a) if s!=r]);weights.append(w);base-=sum(min(0,x) for x in w)
  for j,w in enumerate(zip(*weights),1):
   K=sum(c>=j for c in cap);v=alpha[offset];offset+=1
   const+=min(bi*(q*(q-1)//2)+bp*sum(w[:q])-v*q for q in range(K+1));score+=v*(H[:,z]>=j)
 assert offset==len(alpha)
 for U,k,v in mix:
  z=[i for i in range(m) if U>>i&1];b=int(sum(sorted(map(int,g[:,z].sum(axis=1)),reverse=True)[:k]));const+=v*b;score-=v*np.minimum(H[:,z].sum(axis=1),k)
 M=int((g*(g-1)//2).sum());C=9*comb(a,2);S=C-{6:350,7:247}[m]-M
 lo=const+bp*base+a*int(score.min());hi=bi*C+bp*2*S
 assert lo>hi and lo-hi==rec['gap'],(rec['i'],lo,hi,rec['gap'])
 return lo-hi

if __name__=='__main__':
 raw=open(sys.argv[1],'rb').read()
 assert hashlib.sha256(raw).hexdigest()=='60e95b38753ed71de11b1c4a5a46b7ceca1350dd3abb35ee576e0725b0d9efa9'
 profiles=[list(map(int,l.split())) for l in raw.splitlines()];assert len(profiles)==830
 m=7;a=12;allH=np.array(list(comps(19,m)),dtype=np.int64);L=l_table(a,m);seen=set()
 for line in open(sys.argv[2]):
  head,aa,mm=line.strip().split(';');i,bi,bp,gap=map(int,head.split())
  assert 1<=i<=830 and i not in seen;seen.add(i);g=[profiles[i-1][j:j+7] for j in range(0,49,7)]
  mix=list(map(int,mm.split(','))) if mm else [];assert len(mix)%3==0
  rec=dict(i=i,g=g,bi=bi,bp=bp,gap=gap,alpha=list(map(int,aa.split(','))),mix=[mix[j:j+3] for j in range(0,len(mix),3)])
  print(i,verify(rec,allH,L))
 assert len(seen)==23
 print('CERTIFIED',len(seen))
