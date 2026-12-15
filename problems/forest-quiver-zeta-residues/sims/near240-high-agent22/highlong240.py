#!/usr/bin/env python3
"""High-support mixed A240: exact mass-box/interval reconstruction, fail closed."""
from pathlib import Path
import sys
root=Path(__file__).resolve().parent.parent
sys.path[:0]=[str(root/'near240-agent22'),str(root/'near240-long-agent22')]
from long240 import *
from high240 import vcoef,hc,fullv,TX,XMIN
from core240 import enumerate_cores

def hdecode(vs,w,u,S,side,k,LL,HH):
 if side:vs=[vs[i] for i in (0,2,1,3,4,6,5,7)]
 L=sum(w+s for s in S);U=fprod([w+s for s in S],848)
 aff=[affine(vs[j],vs[j+2],L,U) for j in (0,1,4,5)]
 _,a0,_=aff[0];_,b0,_=aff[1];p,a1,n=aff[2];q,b1,m=aff[3]
 if p is None or q is None:return 'affine_unknown',None
 W=b1-a1
 def unequal(lo,hi):return lo<=hi and not (lo==hi==W)
 if a1>=a0+XMIN and unequal(LL,min(HH,b0-a0,b1-a0-XMIN)):return 'unequal_low',None
 if b1>=b0+XMIN and unequal(max(LL,b0-a0,b0+XMIN-a1),HH):return 'unequal_high',None
 if not LL<=W<=HH:return 'mass_range',None
 gap=min(a0,b0-W)+XMIN-a1;prec=min(n,m,u+A,gap)
 if prec<=0:return 'gap',None
 pp=fmul(1^(1<<A),fdiv(p,q,prec),prec);es=decode(pp,prec)
 if any(e<=u or e>=u+A or e==242 for e in es):return 'invalid',None
 if u+121<prec and u+121 not in es:return 'missing',None
 if sum(es)>W:return 'overmass',None
 if prec<u+A:
  rem=W-sum(es);choices=[x for x in range(max(prec,u+1),u+A) if x!=242];r=len(es)
  for kk in range(r,r+len(choices)+1):
   if (kk!=k if k<=K else kk<k or kk%2!=k%2):continue
   j=kk-r
   if sum(choices[:j])<=rem<=sum(choices[-j:] if j else []):return 'partial',(W,es,prec,gap)
  return 'partial_impossible',None
 if sum(es)!=W:return 'mass',None
 T=tuple(e-u for e in es)
 if (len(T)!=k if k<=K else len(T)<k or len(T)%2!=k%2):return 'count',None
 return 'decoded',T

@lru_cache(maxsize=16384)
def selection_cost(w,k,L):
 c=cost(w,k,L)
 if c<2000000 or L[1]-L[0]>100 or L[1]>2000:return c
 total=0
 for n,lo,hi in variants(w,k,L):
  if hi>2000:return c
  lo=max(lo,0);dp=[[0]*(hi+1) for _ in range(n+1)];dp[0][0]=1
  for s in legal(w):
   if s>hi:break
   for j in range(n,0,-1):
    for t in range(hi,s-1,-1):dp[j][t]+=dp[j-1][t-s]
  total+=sum(dp[n][lo:hi+1])
 return total

def solve(core,limit=500000,lo=2,hi=117,adaptive=False):
 F=combine(core);ct=Counter();res=[];maxgap=-10**9;maxX=-10**9
 for y in range(lo,hi+1):
  for z in range(2,120-y):
   if 121-y-z<2:continue
   arr=[modnorm(f,y,z) for f in F];vs=[vcoef(f) for f in arr];ct['weight_rows']+=1
   if not all(vs):res.append(('coef',y,z));ct['coef_unresolved']+=1;continue
   v=[x[0] for x in vs];gap=max(v[j+4]-v[j] for j in range(4));maxgap=max(gap,maxgap)
   if gap>=XMIN:res.append(('dominance',y,z,gap));ct['dominance_unresolved']+=1;continue
   cs=[icoef(f) for f in arr];eff=[iadd(cs[i],imul((-TX,TX),cs[4+i])) for i in range(4)]
   for k,l in product(range(1,10),repeat=2):
    Y,p=cr(y,k);Z,q=cr(z,l)
    if not can_tie(v[4:],p,q) or not has0(hc(cs,Y,Z)):continue
    ct['classes']+=1
    for P,Q,tag in boxes(v[4:],p,q):
     pair=isolate(eff,bounded(y,k,P),bounded(z,l,Q))
     if pair is None or not has0(hc(cs,*pair)):ct['box_real']+=1;continue
     Y1,Z1=pair;ct['boxes']+=1
     cy,cz=selection_cost(y,k,P),selection_cost(z,l,Q)
     if adaptive and tag in ('BC','AD') and k<=7 and l<=7 and min(cy,cz)>50000:
      from diag_finish240 import close_box
      dc,dr=close_box(vs,cs,y,z,k,l,tag,P,Q,limit=10000000)
      ct.update({'diag_'+key:val for key,val in dc.items()})
      if not dr:ct['diag_closed']+=1;continue
     side=int(cy>cz)
     w,u,kk,ll,LL,UU,YY,ZZ=(y,z,k,l,P,Q,Y1,Z1) if not side else (z,y,l,k,Q,P,Z1,Y1)
     try:
      for U in shapes(w,kk,LL,YY,limit):
       ct['shapes']+=1;LU=sum(w+s for s in U);t=arm(w,U)
       if not has0(hc(cs,t,ZZ) if not side else hc(cs,ZZ,t)):ct['shape_real']+=1;continue
       bs=boxes(v[4:],(LU,LU) if not side else P,Q if not side else (LU,LU))
       for PP,QQ,tag2 in bs:
        if tag!=tag2:continue
        L2=QQ if not side else PP
        why,T=hdecode(vs,w,u,U,side,ll,*L2);ct[why]+=1
        if why!='decoded':
         if why in ('affine_unknown','partial','gap','unequal_low','unequal_high'):res.append((why,y,z,k,l,tag,side,U,T,L2))
         continue
        tt=arm(u,T)
        if not has0(hc(cs,t,tt) if not side else hc(cs,tt,t)):ct['decoded_real']+=1;continue
        a,b=(U,T) if not side else (T,U);(v0,lb0),(v1,lb1)=fullv(vs,y,z,a,b)
        if v1 is not None and v1-(v0 if v0 is not None else lb0)<XMIN:
         maxX=max(maxX,v1-(v0 if v0 is not None else lb0));ct['Xsmall']+=1;continue
        res.append(('pair',y,z,k,l,tag,side,U,T,v0,v1,lb0,lb1));ct['pair']+=1
     except Budget:ct['budget']+=1;res.append(('budget',y,z,k,l,tag,P,Q,side,selection_cost(w,kk,LL)))
 return ct,res,maxgap,maxX

def main():
 ap=ArgumentParser();ap.add_argument('core',type=int);ap.add_argument('--lo',type=int,default=2);ap.add_argument('--hi',type=int,default=117);ap.add_argument('--limit',type=int,default=500000);ap.add_argument('--adaptive',action='store_true');a=ap.parse_args()
 stats,cores,_=enumerate_cores();assert len(cores)==1035;core=((),*list(cores.values())[a.core]);st=time();ct,res,gap,maxX=solve(core,a.limit,a.lo,a.hi,a.adaptive)
 print('CORE',a.core,'vertices',len(core[1]),'seconds',round(time()-st,2),'counts',dict(ct),'maxgap',gap,'maxX',maxX,'residuals',len(res),'examples',res[:8],flush=True)
 json.dump(res,open(f'{"adaptive" if a.adaptive else "highlong"}-{a.core}-{a.lo}-{a.hi}.json','w'));assert not res
if __name__=='__main__':main()
