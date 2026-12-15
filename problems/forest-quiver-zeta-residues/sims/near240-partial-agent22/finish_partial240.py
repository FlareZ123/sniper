#!/usr/bin/env python3
"""Complete finite hidden exponent subsets in highlong partial residuals.
Every legal completion must obey exact residual mass, count, mandatory
prefix and forbidden cut. Recheck real and full 2-adic bounds. Other
residual types, budget exhaustions and undecided pairs remain unresolved.
"""
from highlong240 import *

def completions(w,cls,W,es,prec,limit=250000):
 es=tuple(es);assert len(set(es))==len(es) and all(w<e<w+A and e!=242 and e<prec for e in es)
 if w+121<prec and w+121 not in es:return
 fixed=es+((w+121,) if w+121>=prec else ())
 hidden=[w+s for s in legal(w) if w+s>=prec];N=len(hidden);ps=[0]
 for e in hidden:ps.append(ps[-1]+e)
 nodes=0
 def rec(start,n,m,vals):
  nonlocal nodes
  nodes+=1
  if nodes>limit:raise Budget('partial')
  if n==0:
   if m==0:yield tuple(sorted(e-w for e in (*fixed,*vals)))
   return
  if start+n>N or ps[start+n]-ps[start]>m or ps[N]-ps[N-n]<m:return
  for j in range(start,N-n+1):
   e=hidden[j]
   if ps[j+n]-ps[j]>m:break
   yield from rec(j+1,n-1,m-e,(*vals,e))
 for n in range(N+1):
  k=len(fixed)+n
  if (k!=cls if cls<=K else k<cls or k%2!=cls%2):continue
  yield from rec(0,n,W-sum(fixed),())

def finish(index,rs,limit=250000):
 _,cores,_=enumerate_cores();cc=((),*list(cores.values())[index]);F=combine(cc);ct=Counter();ret=[]
 for r in rs:
  if r[0]!='partial':ret.append(r);continue
  _,y,z,k,l,tag,side,S,p,othermass=r;W,es,prec,gap=p;assert othermass[0]<=W<=othermass[1]
  w,cl=(y,k) if side else (z,l);vs=[vcoef(modnorm(f,y,z)) for f in F];cs=[icoef(modnorm(f,y,z)) for f in F]
  ct['partials']+=1
  try:
   for T in completions(w,cl,W,es,prec,limit):
    ct['completions']+=1;U,V=(T,S) if side else (S,T)
    if not has0(hc(cs,arm(y,U),arm(z,V))):ct['real']+=1;continue
    (v0,lb0),(v1,lb1)=fullv(vs,y,z,U,V)
    if v1 is not None and v1-(v0 if v0 is not None else lb0)<XMIN:ct['Xsmall']+=1;continue
    ret.append(('pair',y,z,k,l,tag,U,V,v0,v1,lb0,lb1))
  except Budget:ret.append(r);ct['budget']+=1
 return ct,ret
if __name__=='__main__':
 i=int(sys.argv[1]);rs=json.load(open(f'highlong-{i}-2-117.json'));ct,ret=finish(i,rs);print('CORE',i,'TOTAL',dict(ct),'remaining',len(ret),flush=True);json.dump(ret,open(f'partial-finish-{i}.json','w'));assert not ret
