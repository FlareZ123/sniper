#!/usr/bin/env python3
"""Exact balanced-cut matching-rank certificates for WOWII 384b.
See ../im-results/balanced-matching-ranks-agent21.md.
"""
from math import comb
from functools import lru_cache

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def qbound(c,t,f,ot,of,e,rich):
 q=0
 eff=f-max(0,2*rich-3*t)
 for a in range(min(c,2*t)+1):
  for w in range(c-a+1):
   if C(w,2)-w//2<=3*eff//2:
    j=min(a,rich)
    em=max(0,C(w,2)-3*eff//2)
    q=max(q,C(j,2)+(a+w-j-em if j else (a+w)//2))
 if t==0:
  if f<4:q=min(q,1)
  if f==4 and max(0,f-(5+e-ot-of))>2*e:q=min(q,1)
 return q

def fragmax(t,ot):return 6 if ot==0 else 8 if t==0 else 9 if t==1 else 10

def census(c,e):
 return [(ta,tb,fa,fb) for ta in range(3+e) for tb in range(ta+1) if ta+tb<=2+e for fa in range(10+e-ta-tb) for fb in range(10+e-ta-tb-fa) if ta+fa<=c and tb+fb<=c and ta+tb+max(0,fa-2*tb)+max(0,fb-2*ta)<=5+e and ta+tb+fa+fb<=max(fragmax(ta,tb),fragmax(tb,ta))-1+e and ta+tb+fa<=fragmax(ta,tb)-1+e and ta+tb+fb<=fragmax(tb,ta)-1+e]

def pairref(c,e,tA,tB,fA,fB):
 tt=[tA,tB];ff=[fA,fB];ms=[fragmax(tA,tB),fragmax(tB,tA)]
 for rA in range(min(c-tA,2*tB,(3*tB+fB)//2)+1):
  for rB in range(min(c-tB,2*tA,(3*tA+fA)//2)+1):
   for rfA in range(min(rA,fA)+1):
    if c-tA-fA<rA-rfA:continue
    for rfB in range(min(rB,fB)+1):
     if c-tB-fB<rB-rfB:continue
     qa=qbound(c,tA,fA,tB,fB,e,rB);qb=qbound(c,tB,fB,tA,fA,e,rA);qs=[qa,qb]
     rs=[rA,rB];rfs=[rfA,rfB]
     # class side, kind(T,F,O,RF,RO), q, mixed cap, standalone cap, triangle cap
     classes=[];cts=[]
     for side,r,rf in ((0,rA,rfA),(1,rB,rfB)):
      t,f,q,m=tt[side],ff[side],qs[side],ms[side]
      for ct,kind,Q,mc,sc,cap in [(t,0,min(q,1),2,-1,min(3,q+2)),(f-rf,1,min(q,3),3,max(min(q,3),min(q,1)+1),min(q,3)+3),(c-t-f-(r-rf),2,q,c,q+1,q+c),(rf,3,min(q,3)+min(C(r-1,2),1)+1,0,m,min(m,min(q,3)+6+min(C(r-1,2),1))),(r-rf,4,q+C(r-1,2)+1,0,2*c+1,2*c+1)]:
       if ct:cts.append(ct);classes.append((side,kind,Q,mc,sc,cap))
     def budget(side):
      r,rf,t,f,q,ot,of=(rA,rfA,tA,fA,qb,tB,fB) if side==0 else (rB,rfB,tB,fB,qa,tA,fA)
      qbudget=ot*min(q,1)+of*min(q,3)+(c-ot-of)*q
      wA=c-t-f
      m=max(k for k in range(c+1) if C(k,3)<=3*f*max(0,k-2)+4*wA)
      common=min(c,2*t+m)
      ur=t*min(2,common)+(f-rf)*min(3,common)+(c-t-f-(r-rf))*common
      if not r:ebudget=ur//2
      else:ebudget=ur+C(r-rf,2)*common+(C(r,2)-C(r-rf,2))*min(3,common)
      return 2*min(qbudget,ebudget)
     maxr=2*c-e+1;mask=(1<<(maxr-1))-1
     @lru_cache(None)
     def scalar(t,ct,ba,bb):
      if t<2:return True
      for d in set(x[-1] for x in classes):
       if sum(x for x,cl in zip(ct,classes) if cl[-1]<=d)>max(0,min(t,d)-1)+e:return False
      for i,(side,kind,Q,mc,sc,cap) in enumerate(classes):
       if not ct[i] or t>cap:continue
       cost=max(0,t-Q) if kind==0 or kind>=3 or kind in (1,2) and t>sc else 0
       if (ba if side==0 else bb)<cost:continue
       nct=ct[:i]+(ct[i]-1,)+ct[i+1:]
       if scalar(t-1,nct,ba-cost if side==0 else ba,bb-cost if side==1 else bb):return True
      return False
     ba,bb=budget(0),budget(1)
     if not scalar(maxr,tuple(cts),ba,bb):continue
     @lru_cache(None)
     def dp(mask,ct,ba,bb,ex):
      if not mask:return True
      t=mask.bit_length()+1;mask^=1<<(t-2)
      for d in set(x[-1] for x in classes):
       if sum(x for x,cl in zip(ct,classes) if cl[-1]<=d)>((mask&((1<<max(0,d-1))-1)).bit_count()+(t<=d))+ex:return False
      for i,(side,kind,Q,mc,sc,cap) in enumerate(classes):
       if not ct[i] or t>cap:continue
       nct=list(ct);nct[i]-=1;nct=tuple(nct)
       if kind>=3:
        m=max(0,t-Q)
        if m<=(ba if side==0 else bb) and dp(mask,nct,ba-m if side==0 else ba,bb-m if side==1 else bb,ex):return True
        continue
       if t<=sc and dp(mask,nct,ba,bb,ex):return True
       if rs[side]:
        cost=max(0,t-Q)
        if cost<=mc and cost<=(ba if side==0 else bb) and dp(mask,nct,ba-cost if side==0 else ba,bb-cost if side==1 else bb,ex):return True
       for j,(s2,k2,Q2,mc2,sc2,cap2) in enumerate(classes):
        if s2!=side or k2>=3 or not nct[j]:continue
        nn=list(nct);nn[j]-=1;nn=tuple(nn)
        if ex:
         m=max(0,t-Q)
         if m<=min(mc,mc2) and m<=(ba if side==0 else bb) and dp(mask,nn,ba-m if side==0 else ba,bb-m if side==1 else bb,ex-1):return True
        if kind==k2==0:continue
        mm=mask&((1<<max(0,cap2-1))-1)
        while mm:
         bit=1<<(mm.bit_length()-1);mm^=bit;u=bit.bit_length()+1
         m=max(0,t-Q,u-Q2)
         if m>min(mc,mc2,u) or 2*m>(ba if side==0 else bb):continue
         if dp(mask^bit,nn,ba-2*m if side==0 else ba,bb-2*m if side==1 else bb,ex):return True
      return False
     if dp(mask,tuple(cts),ba,bb,e):return (rA,rB,rfA,rfB,dp.cache_info().currsize)
 return None

def survivors(c,e):
 return [x for x in census(c,e) if pairref(c,e,*x) is not None]

if __name__=='__main__':
 import sys
 if len(sys.argv)==4 and sys.argv[1]=='--tuples':
  for x in survivors(int(sys.argv[2]),int(sys.argv[3])):print(*x)
 else:
  for e in (0,1):
   for c in range(6,18):
    out=survivors(c,e)
    print('e,c',e,c,'survivors',len(out),out if len(out)<8 else '',flush=True)
    if e==0 and c==6:assert out==[(1,1,1,3),(1,1,3,1),(2,0,2,0),(2,0,2,1)]
    if e==0 and c>=7 or e==1 and c>=14:assert not out
  print('PASS balanced matching-rank certificates')
