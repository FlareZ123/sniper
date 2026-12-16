"""Exact finite-profile bridge for even d=82,...,998 (Agent59).
No graph topology, degree histogram, or metric length enumeration.
Only abstract integer profiles below proved order tails are considered. Every numerical inequality uses Fraction or
outward-rounded int64, with conservative min/max and convex combinations.
Requires numpy; uses range_q59.py (exact quotient setup). Run degree arguments.
"""
from range_q59 import *
from range_allfull59 import allfull
from collections import Counter
from functools import lru_cache
import sys,time

def divup(n,d):return (n+d-1)//d

def certify(d):
 P=setup(d);B=P['bs'][:-1];H=P['H0'];g=H[:-1]-H[-1];reqU=np.array([hi(P['req'][int(b)]) for b in B],dtype=np.int64);h3=np.array([lo(3*P['h'][int(b)]) for b in B],dtype=np.int64);sb=np.array([lo(3*P['h'][int(b)]-P['C4'](int(b))) for b in B],dtype=np.int64)
 hD=P['h'][d];zeta=P['zeta'];alpha=P['alpha'];sig=P['sigp'];V=P['V'];eta=P['eta'];vf=P['vf'];gamma=P['gamma'];A0=P['A0'];G=int(H[-1]);zU=hi(zeta);etaL=lo(eta);VL=hi(V);gammaL=lo(gamma);req2=hi(P['req'][2]);reqmax=max(req2,int(reqU.max()));gmin=int(g.min());markmin=int((g-reqU).min());tm=P['tmax'];
 assert gmin>0 and etaL>0 and lo(sig-V)>0
 # Q(t)=rounded lower baseline. Monotonicity and all-order tails checked in setup.
 Q=np.array([t*G-P['loss'](t)-zU for t in range(tm)],dtype=np.int64)
 # If a test fails, all three nonnegative defect costs are at most budget.
 budget=max(reqmax,hi(alpha+sig))-int(Q[2]);rmax=budget//gmin;qmax=budget//etaL;pmax=budget//lo(sig-V)
 assert rmax<=20 and pmax<=20 and qmax<=20
 cnt=Counter();min_margin=8*SCALE;res=[]
 # No full vertex: t=r. Drop q from Q and otherwise use simple-unit incidence/chord lower bound.
 for t in range(2,min(rmax+1,tm)):
  for p in range(pmax+1):
   if p>t*(d-2)//2:continue
   re=reqmax if not p else hi(alpha-sig*(p-1))
   if int(Q[t])+t*gmin-VL*p>=re:cnt['nofull Q']+=1;continue
   v=t*int((sb+(gammaL*np.maximum(0,B-t+1))//2).min())-hi(gamma)*p
   assert v>=re,(d,'nofull',t,p,v-re)
   cnt['nofull incidence']+=1
 # Per-profile exact spectral reserve (a_i denotes guaranteed full-unit neighbors).
 # The min over each degree bin is safe even if independent minimizers do not form a graph.
 def mixed(qb,sb0,re,root,r,z,k,low,high,lc,hc):
  best=-10**18
  for th in range(9):
   if z:lv=th*g[low]+(8-th)*lc[low];ml=int(lv.min())
   else:ml=0
   if k:hv=th*g[high]+(8-th)*hc[high];mh=int(hv.min())
   else:mh=0
   val=th*qb+(8-th)*sb0+z*ml+k*mh
   if root=='branch':
    val+=min(int((lv-8*reqU[low]).min())-ml if z else 10**18,int((hv-8*reqU[high]).min())-mh if k else 10**18)
   else:val-=8*re
   best=max(best,val)
   if best>=0:break
  return best
 @lru_cache(maxsize=None)
 def spectral_arrays(r,s,p,inv):
  a=np.maximum(1,B-(r-1)-s)
  assert 3*inv**2*SCALE+(inv-1)**2*d*d<2**62
  C=divup(3*SCALE,a+1)+divup(3*inv**2*SCALE,(inv-1)**2*a*a)
  return a,C,h3-C-divup(p*SCALE,4*a)
 @lru_cache(maxsize=None)
 def no_del_min(r,s,p,inv,root,feasible_lower):
  a,C,hc=spectral_arrays(r,s,p,inv);mask=B>=feasible_lower
  if r and (not mask.any() or min(B[mask])-(r-1)-s<=0):return None
  ans=[]
  for th in range(9):
   if r:
    v=th*g[mask]+(8-th)*hc[mask];m=int(v.min());value=r*m
    if root=='branch':value+=int((v-8*reqU[mask]).min())-m
   else:value=0
   ans.append(value)
  return ans
 def bulk(t,r,s,z,inv):
  f=t-r;k=r-z;gap=2*d+2-t-r-2*s;Dmin=d-r-s;shift=k*(inv-1);ell=gap-shift
  if ell<=0 or Dmin<=0 or f<=1:return None
  MF=min(f*(r+s),r*d+2*s)
  var=max(0,d*(f-d)+(r+s-1)*MF+2*shift*(MF-d)+shift**2*(f-1))
  U=F(f-1,d*d)+F(2*(MF-d+shift*(f-1)),d**3)+F(var*(2*ell+d),d**3*ell**2)
  den=(d+1)*(d+1-z-s)
  pf=F(1,Dmin)+F(1,gap)*(F(1,Dmin)-F(1,f))
  assert pf>0 and den>0
  sbas=3*f*hD-(3-A0)-3*(F(f,d+1)+F(2*s,den)+U)
  return f,k,gap,Dmin,den,pf,sbas
 def spectral_profile(t,r,p,q,root,qb,re):
  s=p+q;f=t-r;feasible_lower=max(4,f-f*max(0,t-d-1)-2*s)
  if r and feasible_lower>d-2:return None # no possible deficient degree
  # First no deletion; then allow exact low/high degree partition for every z.
  for inv in (2,3,4,5,8,10,16):
   vals=no_del_min(r,s,p,inv,root,feasible_lower)
   if vals is None:continue
   bc=bulk(t,r,s,0,inv)
   if bc is None:continue
   *_,pf,sbas=bc;sb0=lo(sbas+F(q,2)-p*pf)
   m=max(th*qb+(8-th)*sb0+vals[th]-(0 if root=='branch' else 8*re) for th in range(9))
   if m>=0:return m
  if r==0:return -10**18
  for cutb in (6,8,10,12,16,20,24,32,40,60):
   low=(B<cutb)&(B>=feasible_lower);high=(B>=cutb)&(B>=feasible_lower)
   # z=0 is a subcase: do not assume it closed by the all-degrees attempt.
   zbest=10**18
   for z in range(r+1):
    k=r-z
    if (z and not low.any()) or (k and not high.any()):continue
    if k and int(B[high].min())-(r-1)-s<=0:zbest=-10**18;break
    amin=int(B[high].min())-(r-1)-s if k else d
    bestz=-10**18
    for inv in (2,3,4,5,8,10,16):
     bc=bulk(t,r,s,z,inv)
     if bc is None:continue
     f,k,gap,Dmin,den,pf,sbas=bc
     a,C,hc0=spectral_arrays(r,s,p,inv)
     if not z:
      bestz=max(bestz,mixed(qb,lo(sbas+F(q,2)-p*pf),re,root,r,z,k,low,high,sb,hc0))
      if bestz>=0:break
      continue
     cutmin=min(Dmin,(f//2)*(Dmin+1-f//2))
     if cutmin<=0:continue
     L=F(5,2)+F(2*(t-1),cutmin)+F(2*r,amin)
     E=F(k*k,gap*f*f*amin);O=F(k,f*f*amin)
     for tau in (F(1,100),F(1,20),F(1,10),F(1,5),F(2,5)):
      add=(1+1/tau)*E+O;dfull=(1+tau)*pf+add;di=1+(1+tau)/gap+d*add
      lowcoef=hi(L*dfull+F(3,den));highcoef=hi(L*di*z+max(L*di,F(13,4))*s)
      # explicit conservative int64 guard, all operations below bounded by 8*sum.
      assert lowcoef*d<10**16 and highcoef<10**16
      lc=sb-lowcoef*B;hc=h3-C-divup(highcoef,a)
      sb0=lo(sbas+gamma*q-13*s*pf)
      bestz=max(bestz,mixed(qb,sb0,re,root,r,z,k,low,high,lc,hc))
      if bestz>=0:break
     if bestz>=0:break
    zbest=min(zbest,bestz)
    if zbest<0:break
   if zbest>=0:return zbest
  return -10**18
 # Full vertex present. Enumerate r,p,q up to proven budgets; t range only where Q can fail.
 for r in range(rmax+1):
  for p in range(pmax+1):
   for q in range(qmax+1):
    s=p+q
    if r==0 and p==q==0:continue # no admissible marked entrance
    tmin=max(2,r+1,d+1-s)
    if tmin>=tm:continue
    for root in (['split'] if p else (['two'] if q and r==0 else (['two','branch'] if q else ['branch']))):
     if root=='branch' and not r:continue
     re=hi(alpha-sig*(p-1)) if p else req2
     # exact monotone Q filter, allowing a marked entrance contribution to cancel its own requirement
     off=etaL*q-VL*p
     bound=(r-1)*gmin+markmin if root=='branch' else r*gmin-re
     # searchsorted valid because Q[t] monotone; no unchecked larger t.
     tstop=int(np.searchsorted(Q,-off-bound,side='left'))
     for t in range(tmin,min(tm,tstop)):
      f=t-r
      if f<=0 or f*max(0,d+1-t)>2*s:cnt['incidence impossible']+=1;continue
      qb=int(Q[t])+off
      assert qb+bound<0
      if r==0 and p==1 and q==0:
       if t==d+1:cnt['canonical bead']+=1;continue
       if int(Q[t])-hi(vf)>=hi(alpha):cnt['full special Q']+=1;continue
       v,kind=allfull(d,t,P);assert v>=0,(d,t,'allfull',float(v));cnt['full '+kind]+=1;min_margin=min(min_margin,8*lo(v));continue
      if root=='branch' and r==1 and s==0:
       if t==d+1:cnt['impossible one defect']+=1;continue
       if t==d+2:cnt['minimal cap']+=1;continue
      margin=spectral_profile(t,r,p,q,root,qb,re)
      if margin is None:cnt['deficient degree impossible']+=1;continue
      if margin<0:res.append((r,p,q,t,root));continue
      min_margin=min(min_margin,margin);cnt['spectral mixture']+=1
 if res:raise AssertionError((d,'residual',len(res),res[:100]))
 return dict(cnt),min_margin
if __name__=='__main__':
 for d in map(int,sys.argv[1:] or [82,100,200,500,998]):
  start=time.monotonic();counts,m=certify(d);print(d,counts,'margin',m,'seconds',round(time.monotonic()-start,3),'PASS',flush=True)
