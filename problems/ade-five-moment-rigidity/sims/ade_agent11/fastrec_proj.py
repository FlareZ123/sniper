import os
os.environ['OPENBLAS_NUM_THREADS']='1';os.environ['OMP_NUM_THREADS']='1'
from caplp import *
rates=np.asarray(rates,dtype=float);weights=np.asarray(weights,dtype=float)
import sys,json,time,collections,glob,bisect
from math import gcd
from projprune import strengthen
R=list(map(int,r));FAM=list(fam);KMAX=310;D,C=ints(tuple(sc));W=[[rr*int(f!='A'),rr*int(f=='E' or (f=='A' and rr not in (1,3))),int(f!='A'),int(f=='A' and rr>=29)] for rr,f in zip(R,FAM)]
C=np.array(C,dtype=object);W=np.array(W,dtype=object)
F=[np.flatnonzero(fam==f) for f in ('A','D','E')];FR=[list(map(int,r[I])) for I in F];FI=[list(map(int,I)) for I in F]
# Cached exact rate extrema, per family and sign. A query uses only 6 precomputed entries.
@lru_cache(maxsize=1024)
def ev(z):
 v=list(C@np.array(z[:8],dtype=object));w=list(D*(W@np.array(z[8:],dtype=object)));out=[]
 for I in FI:
  pp=[];qq=[];p=q=None
  for i in I:
   rr=R[i];a=v[i]+w[i];b=-v[i]+w[i]
   if p is None or a*p[1]>p[0]*rr:p=(a,rr)
   if q is None or b*q[1]>q[0]*rr:q=(b,rr)
   pp.append(p);qq.append(q)
  out.append((pp,qq))
 return v,w,out

def state(H):
 p=q=N;ac=432;dc=337;h=[206,301,7,1];t=np.zeros(8)
 for i,a in H:
  rr=R[i];f=FAM[i];b=abs(a);p-=rr*max(a,0);q-=rr*max(-a,0);ac-=rr*b*(f=='A');dc-=rr*b*(f=='D');t-=a*rates[i]*rr
  h[0]-=b*int(W[i,0]);h[1]-=b*int(W[i,1]);h[2]-=int(W[i,2]);h[3]-=int(W[i,3])
 h=[max(x,0) for x in h]
 return p,q,ac,dc,h,t

def lengths(k,st):
 p,q,ac,dc,h,t=st
 return [(min(bisect.bisect_left(I,k),bisect.bisect_right(RR,min(p,fc))),min(bisect.bisect_left(I,k),bisect.bisect_right(RR,min(q,fc)))) for I,RR,fc in zip(FI,FR,(ac,dc,N))]

def check(z,H,st,lens):
 p,q,ac,dc,h,t=st;v,w,ex=ev(tuple(z));target=-sum(a*v[i] for i,a in H)+D*sum(a*b for a,b in zip(z[8:],h));u=b=None
 for (ll,rr),(pp,qq) in zip(lens,ex):
  if ll:
   a=pp[ll-1]
   if u is None or a[0]*u[1]>u[0]*a[1]:u=a
  if rr:
   a=qq[rr-1]
   if b is None or a[0]*b[1]>b[0]*a[1]:b=a
 u=u or (0,1);b=b or (0,1)
 return target*u[1]*b[1]>p*u[0]*b[1]+q*b[0]*u[1]+max(0,-min(p,q)*(u[0]*b[1]+b[0]*u[1]))

# Keep the initial pool compact; newer directions are concentrated at nearby roots.
maxpool=int(os.getenv('ADE_POOL','2500'));initial=json.load(open('fixed-small.json'))['dirs'];recent=[]
for fn in sorted(glob.glob('recurse*.json')+glob.glob('fast*.json'),key=os.path.getmtime):
 try:
  j=json.load(open(fn))
  if 'cuts' in j and j.get('sc')==sc:recent.extend(x[-1] for x in j['cuts'] if len(x)==3)
  if 'records' in j:recent.extend(x[-1] for x in j['records'] if len(x)==4 and x[2] in ('r','p'))
 except Exception:pass
# prefer most recent directions, plus diverse old fixed ones
zz=[];seen=set()
for z in initial+recent[::-1]:
 if len(z)!=12:continue
 g=0
 for a in z:g=gcd(g,abs(int(a)))
 if g==0:continue
 z=tuple(int(a)//g for a in z)
 if z not in seen:seen.add(z);zz.append(z)
 if len(zz)>=maxpool:break
# Fixed capacity ring buffer of normalized float directions and precomputed prefix maxima.
nd=maxpool+1024;dirs=[None]*nd;Z=np.zeros((nd,12));PU=[np.zeros((nd,len(I))) for I in FI];PV=[np.zeros((nd,len(I))) for I in FI];count=0;ring=maxpool

def add(z):
 global count,ring
 z=tuple(map(int,z))
 if count<nd:i=count;count+=1
 else:i=ring;ring=maxpool+(ring-maxpool+1)%1024
 dirs[i]=z;z0=np.array(z,dtype=float);z0/=max(abs(z0));Z[i]=z0
 a=z0[:8]@rates.T;b=z0[8:]@weights.T
 for I,uu,vv in zip(FI,PU,PV):uu[i]=np.maximum.accumulate((a+b)[I]);vv[i]=np.maximum.accumulate((-a+b)[I])
for z in zz:add(z)
print('initial directions',count,flush=True)

def pool(k,H,st,lens=None):
 if lens is None:lens=lengths(k,st)
 p,q,ac,dc,h,t=st;su=[];sv=[]
 for (a,b),uu,vv in zip(lens,PU,PV):
  if a:su.append(uu[:count,a-1])
  if b:sv.append(vv[:count,b-1])
 u=np.maximum.reduce(su) if su else np.zeros(count);v=np.maximum.reduce(sv) if sv else np.zeros(count)
 target=Z[:count,:8]@t+Z[:count,8:]@h;gap=target-p*u-q*v-np.maximum(0,-min(p,q)*(u+v));i=int(gap.argmax())
 if gap[i]>1e-8:
  z=dirs[i]
  if check(z,H,st,lens):return z
 return None

def newlp(k,H,st,lens):
 p,q,ac,dc,h,t=st
 ip=[];iq=[]
 for I,(a,b) in zip(FI,lens):ip.extend(I[:a]);iq.extend(I[:b])
 rows=np.array(ip+[i+k for i in iq],dtype=np.int64)
 # enforce U+V>=0: common slack can never widen support if that is true.
 # General solution has separate exact common-slack replay, so this is optional proposal restriction.
 c=np.r_[-t,-np.array(h),p,q];bounds=[(-1,1)]*8+[(0,1)]*4+[(None,None) if ip else (0,0),(None,None) if iq else (0,0)]
 sol=linprog(c,A_ub=mat(k)[rows],b_ub=np.zeros(len(rows)),bounds=bounds,method='highs',options={'dual_feasibility_tolerance':1e-9,'primal_feasibility_tolerance':1e-9})
 if not sol.success or sol.fun>-1e-7:return None
 z=[round(x*10**10) for x in sol.x[:12]];z[8:]=[max(0,a) for a in z[8:]]
 if not check(z,H,st,lens):return None
 for d in (1000000,100000,10000,1000,100,10):
  zz=[round(x/d) for x in z]
  if check(zz,H,st,lens):z=zz;break
 add(z);return z
cnt=collections.Counter();records=[];rem=[];roots=[];done=[];loeff,hieff,depthmax=map(int,sys.argv[1:4]);t0=time.time();only=sys.argv[4] if len(sys.argv)>4 else ''

def attempt(k,H,st,lp=True):
 ll=lengths(k,st);z=pool(k,H,st,ll)
 if z:cnt['pool']+=1;return 'r',z
 sp= strengthen(k,H,st)
 if sp is None:cnt['projdirect']+=1;return 'p',None
 llp=lengths(k,sp);z=pool(k,H,sp,llp)
 if z:cnt['projpool']+=1;return 'p',z
 if not lp:return None,None
 z=newlp(k,H,sp,llp)
 if z:
  cnt['lp']+=1
  if check(z,H,st,ll):return 'r',z
  cnt['projlp']+=1;return 'p',z
 return None,None

def visit(k,H,dep=0):
 cnt['node']+=1;st=state(H);p,q,ac,dc,h,t=st
 if min(p,q)<0:records.append([k,H,'budget']);cnt['budget']+=1;return
 if min(ac,dc)<0:records.append([k,H,'family']);cnt['family']+=1;return
 tag,z=attempt(k,H,st) if k else (None,None)
 if tag:records.append([k,H,tag,list(z)] if z else [k,H,'projdirect']);return
 if dep>=depthmax or not k:rem.append([k,H]);cnt['remain']+=1;return
 # first binary search inexpensive pool, then refine via fresh LP
 lo=0;hi=k-1;best=None
 while lo<hi:
  m=(lo+hi+1)//2;tag,z=attempt(m,H,st,False)
  if tag:lo=m;best=(tag,z)
  else:hi=m-1
 hi=k-1
 while lo<hi:
  m=(lo+hi+1)//2;tag,z=attempt(m,H,st,True)
  if tag:lo=m;best=(tag,z)
  else:hi=m-1
 if lo:
  if best is None:best=attempt(lo,H,st);assert best[0]
  tag,z=best;records.append([lo,H,tag,list(z)] if z else [lo,H,'projdirect']);cnt['split']+=1
 else:
  if any(sum(a*cols[i][3][j] for i,a in H)!=0 for j in range(9)):records.append([0,H,'nonzero']);cnt['nonzero']+=1
  else:rem.append([0,H]);cnt['remain']+=1
 for i in range(lo,k):
  rr=R[i]
  for a in range(-(q//rr),p//rr+1):
   if a:visit(i,H+[(i,a)],dep+1)
for i,c in enumerate(cols):
 if not loeff<=c[0]<=hieff or (only and c[1]!=only):continue
 before=cnt.copy();nr=len(rem);nc=len(records)
 for a in range(1,N//c[2]+1):roots.append([i,a]);visit(i,[(i,a)])
 print(c[:3],dict(cnt-before),'records',len(records)-nc,'remain',len(rem)-nr,'sec',round(time.time()-t0,2),flush=True);done.append(i)
 json.dump({'range':[loeff,hieff],'roots':roots,'records':records,'rem':rem,'done':done},open(f'proj{loeff}-{hieff}{only}.json','w'),separators=(',',':'))
print('TOTAL',dict(cnt),'records',len(records),'rem',len(rem),flush=True)
