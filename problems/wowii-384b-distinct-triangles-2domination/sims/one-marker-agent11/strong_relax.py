"""One-marker stronger necessary relaxation. Exact integer verifier and option generation.
All computations in verification are integral. SciPy search in a separate module.
"""
from itertools import product,combinations
from functools import lru_cache
from math import comb,lcm
from collections import Counter
C=lambda n,k:comb(n,k) if 0<=k<=n else 0
A=(0,1,2,3,4); B=(5,6,7); W=tuple(range(8)); P=(8,9)
GROUP=(1,1,1,0,1,3,2,3)
TIGHT3=(0,1,5); TIGHT=(0,1,2,5)
FIXED={0:(1,2,0),1:(1,1,1),2:(2,2,0),5:(1,2,0)}
PAIRS=tuple(combinations(range(10),2)); PAIR_INDEX={x:i for i,x in enumerate(PAIRS)}
# only potential nonzero class-pair balances; using all 45 stable indices is convenient.
NBAL=45+4+4 # individual class pair balances, common-neighbor A/B at each endpoint, union strata
NEXTRA=12 # rank-independent inequalities listed in extras()

@lru_cache(None)
def sidecap(v,side,used,M):
 """v is tuple of counts of neighbors in H,O,L,U,Z order.
 used=0 opposite W center, 1 same-side W center, 2 marked center.
 M is number of permitted marked neighbors in center's neighborhood (0 for P center).
 """
 H,O,L,U,Z=v
 ow=1-int(used!=0);lr=1-int(used==1);zr=2-int(used==1);uw=1-int(used==1);up=1-int(used==2)
 R=O*ow+L*lr+Z*zr+U*(uw+min(up,M))
 V=O*min(ow,H+M)+L*min(lr,H)+Z*min(zr,H)+U*(min(uw,H)+min(up,M))
 nn=O+L+U+Z
 return C(H,2)+H*M+min((R+V)//2,C(nn,2)+V)

def sidecounts(n,side):return (n[3],n[4],n[0],n[1],n[2]) if side==0 else (n[6],n[7],n[5],0,0)

def crosscap(n,role,tight3):
 na=sum(n[:5]);nb=sum(n[5:8]);raw=na*nb
 # ties u,z cannot meet b; distinct degree-three tights cannot meet.
 raw-=(n[1]+n[2]+(n[0] if tight3==2 else 0))*n[5]
 a=sum(n[j]*min(nb,max(0,FIXED[j][1]-int(role in B))) for j in (0,1,2))+(n[3]+n[4])*nb
 b=n[5]*min(na,2-int(role in A))+(n[6]+n[7])*na
 return min(raw,a,b)

def shape(h,prof):
 a,u,z,b,s,t=prof;q=(h-1)//2
 return (a,u,z,s,q-a-u-z-s,b,t,q-1-b-t,1,1,1), (s,q-s,t,q-1-t)

def structural(prof,br):
 a,u,z,b,s,t=prof
 # Previously proved side exclusions, plus new B-only and shared-u,z facts.
 if u and z and t>2:return True
 if br=='AB' and (t<2 or (t==2 and a+u+b==2)):return True
 if br=='BB' or (br=='BM' and not u):return True
 if br=='MM' and not u and not s:return True
 if br=='MM' and u==0 and a+b==2 and (z or a==2):return True
 if br=='AA' and z:return True
 if br=='AM' and (z>=2 or (z and u==0 and a+b==2)):return True
 return False

def neighbors_bounds(slots,role,br,prof):
 a,u,z,b,s,t=prof; caps=list(slots[:10]);caps[role]-=1
 if role in W:
  side=0 if role in A else 1
  for k in P:
   if br[k-8]==('B' if side==0 else 'A'):caps[k]=0
  if role in (0,2,5):caps[8]=caps[9]=0
  if a+u+b==2 and role in TIGHT3:
   for k in TIGHT3:caps[k]=0
  if role in (1,2):caps[5]=0
  if role==5:caps[1]=caps[2]=0
 else:
  side=br[role-8]
  if side=='A':
   for k in B:caps[k]=0
  elif side=='B':
   for k in A:caps[k]=0
  for k in (0,2,5):caps[k]=0
  caps[8]=caps[9]=0 # partner handled separately
 return caps

def extras(prof,br,role,n,i,c,e):
 """Inequalities >= RHS. Exact signs; see proof.
 0: number of A blockers c=1 (MM with u=0).
 1,2: guard cover by A heavy and z class (when both P endpoints have A neighbors).
 3: e=0 high-internal A vertices guard cover (same branches).
 4,5: flip guard bounds for u and z (summed).
 6,7: minimum newly-tight B incidence for u,z.
 8: AM z ordinary guard of z.
 9: at most one c=2 ordinary B guard with a z neighbor (not used; placeholder zero).
 10,11: currently unused zero (stable schema).
 """
 a,u,z,b,s,t=prof;g=[0]*NEXTRA
 if br=='MM' and not u and role in A:g[0]=int(c==1)
 bothA=br in ('AA','AM','MM')
 if bothA:
  if role in A:
   if i>=2:
    if role==3:g[1]=-1
    if role==2:g[2]=-1
    if e==0:g[3]=-1
  elif role in B and c==2:
   g[1]=n[3];g[2]=n[2]
   # Ordinary B guard with one marked neighbor must have >=1 marked A neighbor,
   # else its at most one A-A edge gives T<=1.
   g[3]=2-int(i==0 and e==1)
  elif role in P and sum(n[:5])==1:
   g[1]=n[3];g[2]=n[2]
 if role==1:g[4]=-(s-2*b-n[3]);g[6]=-max(0,a+u+z-b-1)
 if role==2:g[5]=-(s-2*b-n[3]);g[7]=-max(0,a+u+z-b-1)
 if role in B and c+e==3:
  g[4]=2*n[1];g[5]=2*n[2];g[6]=n[1];g[7]=n[2]
 if br=='AM' and z and role in B and (i,c,e)==(0,2,1):g[8]=n[2]
 return tuple(g)

def rhs_extra(prof,br):
 a,u,z,b,s,t=prof;r=[0]*NEXTRA
 r[0]=int(br=='MM' and not u);r[8]=int(br=='AM' and z>0)
 return tuple(r)

def balances(role,n,common=(0,0)):
 v=[0]*NBAL
 for j in range(10):
  if j==role or not n[j]:continue
  # No partner-edge balance (P options have n[8]=n[9]=0).
  if role<j:v[PAIR_INDEX[(role,j)]]=n[j]
  else:v[PAIR_INDEX[(j,role)]]=-n[j]
 if role in W:
  side=int(role in B);e=n[8]+n[9]
  if e==2:v[45+side]=v[47+side]=1
  if e:v[49+GROUP[role]]=1
 elif role in P:
  off=45+2*(role-8);v[off]=-common[0];v[off+1]=-common[1]
 return tuple(v)

def grouped(n):return (n[3],sum(n[:3])+n[4],n[6],n[5]+n[7])

# local option: (rank cap, role, group-neighbor counts, marker e, balances, extras)
def options(h,prof,br):
 slots,N=shape(h,prof)
 if structural(prof,br):return slots,N,None
 a,u,z,b,s,t=prof;tight3=a+u+b
 allowedA=sum(br[j]!='B' for j in range(2));allowedB=sum(br[j]!='A' for j in range(2))
 out=[set() for _ in slots]
 for role,num in enumerate(slots[:10]):
  if not num:continue
  caps=neighbors_bounds(slots,role,br,prof)
  for n in product(*(range(k+1) for k in caps)):
   na=sum(n[:5]);nb=sum(n[5:8]);e=n[8]+n[9]
   if role in W:
    side=int(role in B);i,c=(na,nb) if not side else (nb,na);d=i+c+e
    if d<3 or c<i+side or c+e<2 or (side and c<2):continue
    if role in FIXED:
     if (i,c,e)!=FIXED[role]:continue
    elif c+e<3 or ((i+e>=2)!=(role in (3,6))):continue
    if tight3==2 and d==3 and role not in TIGHT3:continue
    tied=not side and c==i
    if tied and (n[1]!=u-int(role==1) or n[2]!=z-int(role==2) or n[5]):continue
    if side and c==i+1 and (n[1] or n[2]):continue
    if role==6 and ((c==i+1 and not n[0]) or not (n[0]+n[1]+n[2])):continue
    if tied and role==3:
     g0=a+u+z-b;gmax=min(c,5-(a+u+z+b))
     if gmax<g0 or (gmax==g0 and s>t+c-g0+1):continue
    if a==u==1:
     if role==1 and (n[3]!=1 or n[7]!=1):continue
     if role in B and n[1] and (role!=7 or (i,c,e)!=(1,3,0)):continue
    ma=sum(n[k] for k in P if br[k-8]!='B');mb=sum(n[k] for k in P if br[k-8]!='A')
    E1=sidecap(sidecounts(n,0),0,1 if not side else 0,ma)
    E2=sidecap(sidecounts(n,1),1,1 if side else 0,mb)
    cap=min(h+1,C(d,2),crosscap(n,role,tight3)+E1+E2+C(e,2))
    if role==1 and (z or a):cap=min(cap,2)
    if role==2:cap=min(cap,4 if u else 5 if z>=2 else 6)
    if d==4 and sum(n[j] for j in TIGHT)>0:cap=min(cap,5)
    if d==4 and sum(n[j] for j in TIGHT3)>=2:cap=min(cap,4)
    if cap<2:continue
    out[role].add((cap,role,grouped(n),e,balances(role,n),extras(prof,br,role,n,i,c,e)))
   else:
    if (na>0)!=(br[role-8]!='B') or (nb>0)!=(br[role-8]!='A'):continue
    # Common W neighbors must have e=2, hence be heavy; respect other endpoint's side.
    maxA=n[3] if br[1-(role-8)]!='B' else 0
    maxB=n[6] if br[1-(role-8)]!='A' else 0
    E1=sidecap(sidecounts(n,0),0,2,0);E2=sidecap(sidecounts(n,1),1,2,0)
    base=1+crosscap(n,role,tight3)+E1+E2
    for ka,kb in product(range(maxA+1),range(maxB+1)):
     cap=min(h+1,C(na+nb+1,2)+1,base+ka+kb)
     if cap<2:continue
     out[role].add((cap,role,grouped(n),0,balances(role,n,(ka,kb)),extras(prof,br,role,n,0,0,0)))
 # Joint failure of both endpoints is subtracted using their union of W neighbors.
 for g in product(*(range(x+1) for x in N)):
  if sum(g)<1:continue
  if br=='AA' and (g[2] or g[3]):continue
  if br=='BB' and (g[0] or g[1]):continue
  if br in ('AB','AM','BM','MM') and (sum(g[:2])==0 or sum(g[2:])==0):continue
  v=[0]*NBAL;v[49:53]=[-x for x in g]
  out[10].add((0,10,g,0,tuple(v),(0,)*NEXTRA))
 return slots,N,tuple(tuple(sorted(x)) for x in out)

@lru_cache(None)
def families(N):
 q=(sum(N)+1)//2
 return tuple((p,*x) for p in (0,1) for x in product(*(range(n+1) for n in N)) if q<p+sum(x)<=q+3)

def family_den(N,f):
 p,*x=f;q=(sum(N)+1)//2
 d=p+sum(x)-q
 for n,k in zip(N,x):d*=C(n,k)
 return d

def sample_num(N,role,ns,e,f):
 p,*xs=f
 if role>=8 and not p:return 0
 N=list(N)
 if role in W:
  j=GROUP[role];N[j]-=1;xs[j]-=1
  lim=1-e*(1-p)
  if lim<0:return 0
 else:lim=0
 # selected center, all outside W neighbors at most lim
 res=1
 for n,a,x in zip(N,ns,xs):res*=C(n-a,x-a)
 if lim:
  for j,a in enumerate(ns):
   if not a:continue
   r=a
   for k,(n,b,x) in enumerate(zip(N,ns,xs)):r*=C(n-b,x-b+int(j==k))
   res+=r
 return -res if role==10 else res

def capok(h,slots,rows):
 if any(n and not r for n,r in zip(slots,rows)):return False
 caps=sorted(max(x[0] for x in r) for n,r in zip(slots[:10],rows[:10]) for _ in range(n))
 return all(c>=r for c,r in zip(caps,range(2,h+2)))

def exact_gap(h,prof,br,slots,N,rows,cert):
 rw,sw,ew,bw=cert
 assert len(rw)==h-1 and len(ew)==NEXTRA and len(bw)==NBAL
 assert all(type(x)==int and x>=0 for x in rw+ew) and all(type(x)==int for x in bw)
 fam=families(N);seen=set();ds=[]
 for j,w in sw:
  assert type(j)==type(w)==int and 0<=j<len(fam) and w>0 and j not in seen;seen.add(j);ds.append(family_den(N,fam[j]))
 L=lcm(*ds) if ds else 1;sample=[(fam[j],w*(L//d)) for (j,w),d in zip(sw,ds)]
 rank=[0]*(h+2)
 for r,w in enumerate(rw,3):rank[r]=rank[r-1]+w
 target=L*(sum((h+2-r)*w for r,w in enumerate(rw,3))+sum(w for j,w in sw)+sum(w*k for w,k in zip(ew,rhs_extra(prof,br))))
 value=0
 for n,opts in zip(slots,rows):
  if not n:continue
  best=None
  for cap,role,ns,e,bal,extra in opts:
   v=L*(rank[cap]+sum(x*y for x,y in zip(bal,bw))+sum(x*y for x,y in zip(extra,ew)))
   v+=sum(w*sample_num(N,role,ns,e,f) for f,w in sample)
   if best is None or v>best:best=v
  assert best is not None;value+=n*best
 return value-target
