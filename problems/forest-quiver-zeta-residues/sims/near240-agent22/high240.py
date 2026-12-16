#!/usr/bin/env python3
"""General high-upper-support transfer and prefix reconstruction, A=240.
Uses X>=1301 and >=7 upper max prefixes; all arithmetic gates exact.
"""
from closure240 import *
from core240 import enumerate_cores
XMIN=1301
TX=FACT[121][0]
for s in [s for s in range(A-1,0,-1) if s%11][:7]:TX=imul(TX,FACT[121][1][s])
TX=TX[1]

def vcoef(ts,N=1089):
 v0=min(e for e,ds,c in ts);q=0;mask=(1<<N)-1
 for e,ds,c in ts:
  if c%2==0 or e-v0>=N:continue
  r=1<<(e-v0)
  for d in ds:
   while d<N:r=(r^(r<<d))&mask;d*=2
  q^=r
 if not q:return None
 j=(q&-q).bit_length()-1
 return v0+j,q>>j,N-j

def hc(cs,Y,Z):
 lo=hi=None
 for y,z in product(Y,Z):
  a=(y,y);b=(z,z)
  n=iadd(iadd(cs[0],imul(cs[1],b)),imul(a,iadd(cs[2],imul(cs[3],b))))
  d=iadd(iadd(cs[4],imul(cs[5],b)),imul(a,iadd(cs[6],imul(cs[7],b))))
  r=up(TX,maxabs(d));lo=n[0]-r if lo is None else min(lo,n[0]-r);hi=n[1]+r if hi is None else max(hi,n[1]+r)
 return lo,hi

def hs(w,k,cs,side,Z,Y):
 if side:cs=[cs[i] for i in (0,2,1,3,4,6,5,7)]
 B=maxabs(Z);W=maxabs(Y);c=cs[0];b=iscale(cs[2],(-1)**k)
 E=up(B,maxabs(cs[1]))+up(B,W,maxabs(cs[3]))+up(TX,maxabs(cs[4]))+up(TX,W,maxabs(cs[6]))+up(TX,B,maxabs(cs[5]))+up(TX,W,B,maxabs(cs[7]))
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

def hdecode(vs,w,u,S,side,otherk):
 if side:vs=[vs[i] for i in (0,2,1,3,4,6,5,7)]
 L=sum(w+s for s in S);U=fprod([w+s for s in S],848)
 aff=[affine(vs[j],vs[j+2],L,U) for j in (0,1,4,5)]
 _,a0,_=aff[0];_,b0,_=aff[1];p,a1,n=aff[2];q,b1,m=aff[3]
 LL,HH=cr(u,otherk)[1]
 if p is None or q is None:return 'affine_unknown',None
 W=b1-a1
 # Test necessary inequality v(F1)>=min(v(A0),v(B0)-W)+XMIN
 # for all W unequal to the exact tie point.
 def unequal(lo,hi):return lo<=hi and not (lo==hi==W)
 if a1>=a0+XMIN and unequal(LL,min(HH,b0-a0,b1-a0-XMIN)):
  return 'unequal_low',None
 if b1>=b0+XMIN and unequal(max(LL,b0-a0,b0+XMIN-a1),HH):
  return 'unequal_high',None
 if not LL<=W<=HH:return 'mass_range',None
 gap=min(a0,b0-W)+XMIN-a1
 prec=min(n,m,u+A,gap)
 if prec<=0:return 'gap',None
 pp=fmul(1^(1<<A),fdiv(p,q,prec),prec);es=decode(pp,prec)
 if any(e<=u or e>=u+A for e in es):return 'invalid',None
 if u+121<prec and u+121 not in es:return 'missing',None
 if sum(es)>W:return 'overmass',None
 if prec<u+A:
  rem=W-sum(es);choices=list(range(max(prec,u+1),u+A));r=len(es);feasible=False
  for k in range(r,r+len(choices)+1):
   if (k!=otherk if otherk<=K else k<otherk or k%2!=otherk%2):continue
   j=k-r
   if sum(choices[:j])<=rem<=sum(choices[-j:] if j else []):feasible=True;break
  if not feasible:return 'partial_impossible',None
  return 'partial',(W,es,prec,gap)
 if sum(es)!=W:return 'mass',None
 T=tuple(e-u for e in es)
 if (len(T)!=otherk if otherk<=K else len(T)<otherk or len(T)%2!=otherk%2):return 'count',None
 return 'decoded',T

def fullv(vs,y,z,S,T,side=0):
 Ly=sum(y+s for s in S);Lz=sum(z+t for t in T);H=1^(1<<A);Py=fprod([y+s for s in S],848);Pz=fprod([z+t for t in T],848)
 def one(i):
  arr=[]
  for j,k in product((0,1),repeat=2):
   v,u,n=vs[4*i+2*j+k];v-=j*Ly+k*Lz
   r=fmul(fmul(u,Py if j else H,848),Pz if k else H,848);arr.append((v,r,n))
  v=min(x[0] for x in arr);n=min([848]+[p+a-v for a,r,p in arr]);q=0
  for a,r,p in arr:q^=r<<(a-v)
  q&=(1<<n)-1
  return (v+(q&-q).bit_length()-1 if q else None),v+n
 return one(0),one(1)

def run_high(core,lo=2,hi=117):
 F=combine(core);ct=Counter();classes=Counter();res=[];maxgap=-10**9;maxX=-10**9
 for y in range(lo,hi+1):
  for z in range(2,120-y):
   if 121-y-z<2:continue
   arr=[modnorm(f,y,z) for f in F];vs=[vcoef(f) for f in arr];ct['weight_rows']+=1
   if not all(vs):res.append(('coef',y,z));ct['coef_unresolved']+=1;continue
   v=[x[0] for x in vs];gap=max(v[j+4]-v[j] for j in range(4));maxgap=max(gap,maxgap)
   if gap>=XMIN:res.append(('dominance',y,z,gap));ct['dominance_unresolved']+=1;continue
   cs=[icoef(f) for f in arr]
   for k,l in product(range(1,10),repeat=2):
    Y,p=cr(y,k);Z,q=cr(z,l)
    if not can_tie(v[4:],p,q) or not has0(hc(cs,Y,Z)):continue
    ct['classes']+=1;classes[k,l]+=1
    if min(k,l)>3:res.append(('long',y,z,k,l,v));ct['long']+=1;continue
    side=int(k>l);w,u,kk,ll=(y,z,k,l) if not side else (z,y,l,k);YY,ZZ=(Y,Z) if not side else (Z,Y)
    for U in hs(w,kk,cs,side,ZZ,YY):
     ct['short']+=1;LU=sum(w+s for s in U)
     if not can_tie(v[4:],(LU,LU) if not side else p,q if not side else (LU,LU)):ct['short_v']+=1;continue
     t=arm(w,U)
     if not has0(hc(cs,t,Z) if not side else hc(cs,Y,t)):ct['short_real']+=1;continue
     why,T=hdecode(vs,w,u,U,side,ll);ct[why]+=1
     if why!='decoded':
      if why in ('affine_unknown','partial','gap','unequal_low','unequal_high'):res.append((why,y,z,k,l,side,U,T))
      continue
     tt=arm(u,T)
     if not has0(hc(cs,t,tt) if not side else hc(cs,tt,t)):ct['decoded_real']+=1;continue
     a,b=(U,T) if not side else (T,U);(v0,lb0),(v1,lb1)=fullv(vs,y,z,a,b)
     if v1 is not None and v1-(v0 if v0 is not None else lb0)<XMIN:
      maxX=max(maxX,v1-(v0 if v0 is not None else lb0));ct['Xsmall']+=1;continue
     res.append(('pair',y,z,k,l,side,U,T,v0,v1,lb0,lb1));ct['pair']+=1
 return ct,classes,res,maxgap,maxX

def main():
 ap=ArgumentParser();ap.add_argument('core',type=int);ap.add_argument('--lo',type=int,default=2);ap.add_argument('--hi',type=int,default=117);a=ap.parse_args()
 _,cores,_=enumerate_cores();cc=list(cores.values())[a.core];core=((),*cc);st=time();ct,cl,res,gap,maxX=run_high(core,a.lo,a.hi)
 print('CORE',a.core,'seconds',round(time()-st,2),'counts',dict(ct),'classes',dict(cl),'maxgap',gap,'maxX',maxX,'residuals',len(res),'examples',res[:8],flush=True)
 json.dump(res,open(f'a240-high-{a.core}-{a.lo}-{a.hi}.json','w'))
if __name__=='__main__':main()
