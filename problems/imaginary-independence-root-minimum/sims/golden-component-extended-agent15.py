#!/usr/bin/env python3
"""Regenerate or replay exact component certificates. Extract Agent15's first archive
in the current directory and build outer.cpp. Floating optimization is only a proposer.
For pair mode, verify every integer direction on the exact outer palette."""
import base64,zlib,json,sys,subprocess
from pathlib import Path
from itertools import product
import markedhull
from markedhull import Hull
from multipart_fixedq import Model,C,lin,one,power,term,parts,vectors,rank,sub,choose,replace
from collections import Counter
from math import prod
LEDGER=json.loads(zlib.decompress(base64.b64decode("eNqdl0tu3DAMhvc9htc0ID5E2blK4EWapmiBpF20BQIEuXtly5NobHkkeiMEI33kz5fkvHU//j0/d3dv3cvPX93dfc86Qs8M/RgU+sATdC8Pr3EHSQBHBEYECRJ///7w+PT3T9y6v++RePQCgsIhbofgoUchRxPQyCx+guUUqR/Ap0NIAdwE7JgxLPvCOnthGQJgIHXQi/fRBjrB4JINHZFAlBB0kHgCFXUCcYSXA06GBQ+gs71+XqfoVZymE+IGhcCBo51ZqZAMs1ClpHPE2QKrAC8iRhyjhiGsEjQIAYUBgWgJVH00HM+vuApGnGImSTnu+zldKF7TNsVg5h0YXLRNPMzqvZumd+i+/n59mlP61j3+/vbU3bnlpznHDmIe4rpEGWNf1uwnB4uFPciX/ZWkkyQDnyTFoNZt1OriWZvIZJ+y/GhuCitaqZyeNrCQnTYwDs050O+z2hrjLqmH4Eftr9pO1zrcBLnMYcWjbDzSSZINPo9bZ8Yo/t3eOVbu0jhW7tI3Vs63x1crfg0sXDlzCZrBfKaqIJXvmwq3vajkHOjbPRbu8UurorHZ7ByvU2nlxKzzan5PgCWl1AKWpNI5j1yVykWHNU6OlLKhaVJmaV3V+vabwHwQTWA+UCbQt8dYumxSUqsgZYOhO4yMA2XhpN3f1Utq0CmH3W0CTUpvJZTNN5SFk3Z/lYQecqXviyTXCH7eGiYwIdIW4tHcr7Zu1PBo8G1k/gbbSLzqnxrJuVhtBqUQ5hlSDD63YfLHmrWUIbV2Eq8erEaSN62XtfEBKNs3rg30hdex1eU+P+npyUan3kAJ9LlLqYxmnh4TKK0usfwR4Nbv8CR/XFZf5q5f1osVM8grYgZTJU6Avj1Gt4nxsyqtIG06p8rx/mZu4GT/CFg4WYfLynmz0M1/VJLVw1x7b6oEfxCNXHbfGDi/V2jh/G2H0/uX/2CYlWA=")))
def pair_model(code,box):
 r=11;M=Hull(r,7,2,code,2,2)
 for k in range(1,r):M.le({**{M.idx['X',2,0,j]:1 for j in range(k,r)},**{M.idx['X',1,0,j]:-1 for j in range(k,r)}})
 if code:M.le({M.idx['Y',1,0,0]:1,M.idx['Y',2,0,0]:1},1)
 for i,(l,h)in enumerate(box):
  side,A=[('X',1),('X',2),('Y',1),('Y',2),('X',3),('Y',3)][i]
  M.eq({M.idx[side,A,0,j]:1 for j in range(l,h+1)},1)
 return M
def volume(b):
 p=sum(a>=z for a in range(b[0][0],b[0][1]+1)for z in range(b[1][0],b[1][1]+1))
 q=sum(a+z>0 for a in range(b[2][0],b[2][1]+1)for z in range(b[3][0],b[3][1]+1))
 return p*q*(b[4][1]-b[4][0]+1)*(b[5][1]-b[5][0]+1)
def pair_cases(code):
 H=LEDGER['hull'];P=[tuple(map(int,l.split())) for l in subprocess.check_output(['./outer','11','2'],text=True).splitlines()]
 assert all(min(p[i] for p in P)==H['min'][i] and max(p[i] for p in P)==H['max'][i] for i in range(4))
 for n,b in H['facets']:assert max(sum(x*y for x,y in zip(n,p)) for p in P)==b
 markedhull.hull=lambda r,m:H if (r,m)==(11,2) else None
 D=[d for d in LEDGER['boxes'] if d['code']==code]
 root=[(0,10)]*2+([(0,6)]*2 if code else [(1,6)]*2)+[(0,10-code),(0,6-code)]
 for i,d in enumerate(D):
  b=d['box'];assert all(l<=a<=z<=h for (l,h),(a,z)in zip(root,b))
  for d2 in D[:i]:assert any(a>d or c>b0 for (a,b0),(c,d) in zip(b,d2['box']))
 assert sum(volume(d['box'])for d in D)==volume(root)
 for d in D:yield d,pair_model(code,d['box'])
def types(s):
 for p in parts(s):
  g=Counter(p);weights=sorted(g)
  for a in product(*(range(g[w]+1) for w in weights)):
   yield tuple((w,z,n) for w,i in zip(weights,a) for z,n in [(0,g[w]-i),(1,i)] if n)
class Separator(Model):
 def __init__(self,r,m,smax,u,qcap=None,cuts=0):
  self.r=r;self.m=m;self.smax=smax;self.u=u;self.blocks=None;self.qcap=qcap if qcap is not None else r;self.names=[];self.ub=[];self.idx={};self.rows=[];self.rhs=[];self.root=[{} for _ in range(4)];self.budget={};self.types=[]
  for s in range(1,min(smax,m)+1):
   for p in types(s):
    if sum(t[2] for t in p)>min(r,self.qcap):continue
    if sum(t[2] for t in p if t[1])>=self.qcap:continue
    if sum(t[2] for t in p)==1 and s>1:continue
    self.addtype(p,cuts)
  self.le(self.budget,m)
  for i in range(4):self.eq(self.root[i],-power(r)[i]-term(1,u)[i])
 def addtype(self,p,cuts):
  r,m,u=self.r,self.m,self.u;s=sum(w*n for w,z,n in p);Lmax=m//s
  L=self.new((p,'L'),Lmax);self.budget[L]=s;self.types.append(p)
  weights=tuple(w for w,z,n in p);g=tuple(n for w,z,n in p);near=tuple(z for w,z,n in p);h=sum(g)
  vs=vectors(g);zero=(0,)*len(g);mult={v:choose(g,v) for v in vs};fac={v:prod(w**a for w,a in zip(weights,v)) for v in vs}
  Z={v:all(not a or b for a,b in zip(v,near)) for v in vs};X={};Y={};cx={};cy={}
  bs=list(product(range(u+1),range(r-u+1)))
  def allowed(v,k):return rank(v)+rank(k)<=r and (not Z[v] or rank(v)+k[0]+1<=r)
  for v in vs:
   if v==zero:continue
   d=rank(v)
   for k in bs:
    if not allowed(v,k):continue
    z=self.new((p,'X',v,k),Lmax*mult[v]);X[v,k]=z
    for i,c in enumerate(term(d,rank(k))):
     cc=(c+term(d+1,k[0])[i]) if Z[v] else c
     if cc:self.root[i][z]=cc*fac[v]
   self.eq(lin((1,{z:1 for (vv,k),z in X.items() if vv==v}),(-mult[v],one(L))))
  for a in bs:
   if not rank(a):continue
   for v in vs:
    if rank(v)+rank(a)>r or sum(x*b for x,b in zip(v,near))+a[0]+1>r:continue
    z=self.new((p,'Y',a,v),Lmax*C(u,a[0])*C(r-u,a[1]));Y[a,v]=z
   self.eq(lin((1,{z:1 for (aa,v),z in Y.items() if aa==a}),(-C(u,a[0])*C(r-u,a[1]),one(L))))
   for v in vs:
    if v==zero or not allowed(v,a):continue
    self.eq(lin((1,{z:choose(k,a) for (vv,k),z in X.items() if vv==v and sub(a,k)}),(-1,{z:choose(w,v) for (aa,w),z in Y.items() if aa==a and sub(v,w)})))
  def T(v,k):
   key=v,k
   if key not in cx:cx[key]={z:1 for (vv,w),z in X.items() if vv==v and sub(k,w)}
   return cx[key]
  def U(a,v):
   key=a,v
   if key not in cy:cy[key]={z:1 for (aa,w),z in Y.items() if aa==a and sub(v,w)}
   return cy[key]
  for v in vs:
   if not rank(v):continue
   for i,vi in enumerate(v):
    if not vi:continue
    w=replace(v,i,-1)
    if not rank(w):continue
    for k in bs:
     if rank(k) and allowed(v,k):self.le(lin((mult[w],T(v,k)),(-mult[v],T(w,k))))
  for a in bs:
   if rank(a)<=1:continue
   for i,ai in enumerate(a):
    if not ai:continue
    b=replace(a,i,-1);cap=(u,r-u)[i]
    for v in vs:
     if rank(v) and allowed(v,a):self.le(lin((ai,U(a,v)),(-(cap-ai+1),U(b,v))))
def sep_cases(lo,hi):
 for r in range(lo,hi+1):
  for u in range(r):yield {'r':r,'u':u},Separator(r,25-r,3,u)
def main():
 mode=sys.argv[1];path=Path(sys.argv[2]);verify='--verify' in sys.argv
 if mode.startswith('pair'):cases=pair_cases(int(mode[-1]))
 else:_,lo,hi=mode.split('-');cases=sep_cases(int(lo),int(hi))
 recs=iter(map(json.loads,path.read_text().splitlines())) if verify else None
 f=None if verify else path.open('w')
 count=0;gapmin=None
 for key,M in cases:
  if verify:
   d=next(recs);assert all(d[k]==v for k,v in key.items());w=[0]*len(M.rows)
   for i,a in d['w']:assert not w[i] and type(a)==int and a>0;w[i]=a
  else:
   status,w,x=M.propose(120);assert w is not None,(key,status);f.write(json.dumps({**key,'w':[(i,a)for i,a in enumerate(w)if a]})+'\n');f.flush()
  gap=M.check(w);assert gap>0,(key,gap);gapmin=gap if gapmin is None else min(gap,gapmin);count+=1
  print('PASS',key,gap,flush=True)
 if verify:assert next(recs,None) is None
 else:f.close()
 print('ALL EXACT PASS',mode,count,'minimum gap',gapmin,flush=True)
if __name__=='__main__':main()
