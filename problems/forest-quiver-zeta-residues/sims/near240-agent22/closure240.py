#!/usr/bin/env python3
"""Exact dyadic and 2-adic closure of sparse-upper A240 generic cores.
All exclusions certified by integer bounds, no floating point pruning.
"""
from transfer240 import *
from bisect import bisect_left,bisect_right
from argparse import ArgumentParser
from time import time
P0=1<<80;ONE=(P0,P0);ZERO=(0,0)
def imul(a,b):
 c=[x*y for x in a for y in b];return min(c)//P0,-(-max(c)//P0)
def idiv(a,b):
 assert b[0]*b[1]>0
 return min(x*P0//y for x in a for y in b),max(-(-x*P0//y) for x in a for y in b)
def iadd(a,b):return a[0]+b[0],a[1]+b[1]
def iscale(a,k):return tuple(sorted([a[0]*k,a[1]*k]))
def isub(a,b):return iadd(a,iscale(b,-1))
def maxabs(a):return max(abs(a[0]),abs(a[1]))
def has0(a):return a[0]<=0<=a[1]
def up(*a):return -(-prod(a)//P0**(len(a)-1))
lo=P0;hi=2*P0;target=2*P0**M
while hi-lo>1:
 m=(lo+hi)//2
 if m**M<target:lo=m
 else:hi=m
assert lo**M<target<hi**M
R=(lo,hi);pw={0:ONE}
for i in range(1,15001):pw[i]=imul(pw[i-1],R);pw[-i]=idiv(ONE,pw[i])
inv={i:idiv(ONE,isub(ONE,pw[i])) for i in range(1,15001)}
def icoef(ts):
 r=ZERO
 for e,ds,c in ts:
  a=pw[e]
  for d in ds:a=imul(a,inv[d])
  r=iadd(r,iscale(a,c))
 return r

def factors(w):
 b=idiv(isub(pw[M+w+A],ONE),isub(pw[A],ONE))
 rs=[None]+[idiv(isub(ONE,pw[-s-w]),isub(pw[M-s],ONE)) for s in range(1,A)]
 assert all(0<a<=b<P0 for a,b in rs[1:]);assert all(rs[i][1]<rs[i+1][0] for i in range(1,A-1))
 return b,rs
FACT={w:factors(w) for w in range(1,122)};OTH=[s for s in range(1,A) if s!=121]
def arm(w,S):
 a,rs=FACT[w]
 for s in S:a=imul(a,rs[s])
 return iscale(a,(-1)**len(S))
# exact counts 1..7; 8/9 represent all larger even/odd counts
K=7
@lru_cache(None)
def cr(w,k):
 a,rs=FACT[w];fixed=imul(a,rs[121]);low=high=fixed
 small=OTH[:k-1];large=OTH[-(k-1):] if k>1 else []
 for s in small:low=imul(low,rs[s])
 for s in large:high=imul(high,rs[s])
 Llo=121+sum(small)+k*w;Lhi=121+sum(large)+k*w
 if k>K:
  low=ZERO;kk=A-1 if (A-1)%2==k%2 else A-2
  Lhi=121+sum(OTH[-(kk-1):])+kk*w
 return iscale((low[0],high[1]),(-1)**k),(Llo,Lhi)

def can_tie(v,Y,Z):
 a,b,c,d=v;l,h=Y;r,s=Z
 # A B, A C
 if r<=b-a<=s and l<=min(h,c-a,d-b):return True
 if l<=c-a<=h and r<=min(s,b-a,d-c):return True
 # A D
 hh=min(h,c-a);ss=min(s,b-a)
 if l<=hh and r<=ss and l+r<=d-a<=hh+ss:return True
 # B C
 delta=b-c
 if max(l,r-delta,b-a-delta)<=min(h,s-delta,d-b):return True
 # B D
 if l<=d-b<=h and max(r,b-a,b-c+d-b)<=s:return True
 # C D
 if r<=d-c<=s and max(l,c-a,c-b+d-c)<=h:return True
 return False

def corners(cs,Y,Z):
 v=[]
 for a,b in product(Y,Z):
  x=(a,a);y=(b,b)
  v.append(iadd(iadd(cs[0],imul(cs[1],y)),imul(x,iadd(cs[2],imul(cs[3],y)))))
 return min(a[0] for a in v),max(a[1] for a in v)

def short_shapes(w,k,cs,side,Z,Y):
 if side:cs=[cs[i] for i in (0,2,1,3)]
 B=maxabs(Z);W=maxabs(Y);c=cs[0];b=iscale(cs[2],(-1)**k)
 E=up(B,maxabs(cs[1]))+up(B,W,maxabs(cs[3]))
 if has0(b):lo,hi=0,W
 else:lo,hi=idiv((-E-c[1],E-c[0]),b)
 lo=max(0,lo);hi=min(W,hi)
 if hi<lo:return
 a,rs=FACT[w];fixed=imul(a,rs[121]);low=[rs[s][0] for s in OTH];high=[rs[s][1] for s in OTH]
 if k==1:
  if fixed[0]<=hi and fixed[1]>=lo:yield (121,)
 elif k==2:
  l,h=idiv((lo,hi),fixed)
  for i in range(bisect_left(high,l),bisect_right(low,h)):yield (121,OTH[i])
 elif k==3:
  for i,s in enumerate(OTH):
   l,h=idiv((lo,hi),imul(fixed,rs[s]))
   for j in range(bisect_left(high,l,i+1),bisect_right(low,h,i+1)):yield (121,s,OTH[j])
 else:raise ValueError(k)

def fdiv(n,d,N):
 mask=(1<<N)-1;n&=mask;d&=mask;assert d&1
 while d!=1:n=fmul(n,d,N);d=fmul(d,d,N)
 return n

def decode(v,N):
 es=[];mask=(1<<N)-1;v&=mask;assert v&1
 while v!=1:
  e=((v^1)&-(v^1)).bit_length()-1;es.append(e)
  while e<N:v=(v^(v<<e))&mask;e*=2
 return es

def affine(v0,v1,L,U):
 # multiply c0+c1*t_w by H=1+T^A, common unit.
 a,u,n=v0;b,v,m=v1;b-=L;vmin=min(a,b);prec=min(848,a+n-vmin,b+m-vmin)
 assert prec>0
 H=1^(1<<A);q=(fmul(u,H,prec)<<(a-vmin))^(fmul(v,U,prec)<<(b-vmin));q&=(1<<prec)-1
 if not q:return None,vmin+prec,0
 j=(q&-q).bit_length()-1
 return q>>j,vmin+j,prec-j

def reconstruct(vs,w,u,S,side,otherk):
 if side:vs=[vs[i] for i in (0,2,1,3)]
 L=sum(w+s for s in S);U=fprod([w+s for s in S],848)
 p,a,n=affine(vs[0],vs[2],L,U);q,b,m=affine(vs[1],vs[3],L,U)
 LL,HH=cr(u,otherk)[1]
 if p is None or q is None:
  if p is None and q is not None and b-a<LL:return 'unknown_small',None
  if q is None and p is not None and b-a>HH:return 'unknown_large',None
  return 'unknown',None
 W=b-a
 if not LL<=W<=HH:return 'mass_range',None
 prec=min(n,m,u+A)
 if prec<=0:return 'unknown',None
 pp=fmul(1^(1<<A),fdiv(p,q,prec),prec);es=decode(pp,prec)
 if any(e<=u or e>=u+A for e in es):return 'invalid',None
 if u+121<prec and u+121 not in es:return 'missing',None
 if sum(es)>W:return 'overmass',None
 if prec<u+A:
  # Any hidden prefix exponents >=prec and <=u+A-1.
  rem=W-sum(es);choices=list(range(max(prec,u+1),u+A));r=len(es)
  feasible=False
  for k in range(r,r+len(choices)+1):
   if (k!=otherk if otherk<=K else k<otherk or k%2!=otherk%2):continue
   j=k-r
   if sum(choices[:j])<=rem<=sum(choices[-j:] if j else []):feasible=True;break
  if not feasible:return 'partial_impossible',None
  return 'partial',(W,es,prec)
 if sum(es)!=W:return 'mass',None
 T=tuple(e-u for e in es)
 if (len(T)!=otherk if otherk<=K else len(T)<otherk or len(T)%2!=otherk%2):return 'count',None
 return 'decoded',T

def run(core,lo=2,hi=117,scout=False):
 S=core[0];F=combine(core);tx=arm(121,S);ct=Counter();classes=Counter();res=[]
 for y in range(lo,hi+1):
  for z in range(2,120-y):
   if 121-y-z<2:continue
   vs,arr=getvs(F,y,z,S);ct['weight_rows']+=1
   if not all(vs):res.append(('coef',y,z));ct['coef_unresolved']+=1;continue
   v=[x[0] for x in vs]
   cs=[iadd(icoef(arr[j]),imul(tx,icoef(arr[j+4]))) for j in range(4)]
   for k,l in product(range(1,10),repeat=2):
    Y,p=cr(y,k);Z,q=cr(z,l)
    if not can_tie(v,p,q) or not has0(corners(cs,Y,Z)):continue
    ct['classes']+=1;classes[k,l]+=1
    if min(k,l)>3:
     res.append(('long',y,z,k,l,v));ct['long']+=1;continue
    if scout:continue
    side=int(k>l);w,u,kk,ll=(y,z,k,l) if not side else (z,y,l,k);YY,ZZ=(Y,Z) if not side else (Z,Y)
    for U in short_shapes(w,kk,cs,side,ZZ,YY):
     ct['short']+=1;LU=sum(w+s for s in U)
     if not can_tie(v,(LU,LU) if not side else p,q if not side else (LU,LU)):ct['short_v']+=1;continue
     t=arm(w,U)
     if not has0(corners(cs,t,Z) if not side else corners(cs,Y,t)):ct['short_real']+=1;continue
     why,T=reconstruct(vs,w,u,U,side,ll);ct[why]+=1
     if why!='decoded':
      if why in ('unknown','partial'):res.append((why,y,z,k,l,side,U,T))
      continue
     tt=arm(u,T)
     if not has0(corners(cs,t,tt) if not side else corners(cs,tt,t)):ct['decoded_real']+=1;continue
     res.append(('pair',y,z,k,l,side,U,T));ct['pair']+=1
 return ct,classes,res
if __name__=='__main__':
 ap=ArgumentParser();ap.add_argument('core',type=int);ap.add_argument('--lo',type=int,default=2);ap.add_argument('--hi',type=int,default=117);ap.add_argument('--scout',action='store_true');a=ap.parse_args()
 core=json.load(open('a240-cores.json'))[a.core];st=time();ct,cl,res=run(core,a.lo,a.hi,a.scout)
 print('CORE',a.core,'seconds',round(time()-st,2),'counts',dict(ct),'classes',dict(cl),'residuals',len(res),'examples',res[:10],flush=True)
 if not a.scout:json.dump(res,open(f'a240-residual-{a.core}-{a.lo}-{a.hi}.json','w'))
