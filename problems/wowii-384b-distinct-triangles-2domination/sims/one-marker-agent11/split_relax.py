"""One-marker relaxation split by A-heavy internal degree.
Requires strong_relax's prior necessary facts; all accepted exclusions exact.
"""
from itertools import product,combinations,combinations_with_replacement
from functools import lru_cache
from math import comb,lcm
C=lambda n,k:comb(n,k) if 0<=k<=n else 0
A=tuple(range(6)); B=(6,7,8); W=tuple(range(9)); P=(9,10); UNION=11
GROUP=(2,2,2,0,1,2,4,3,4)
TIGHT3=(0,1,6); TIGHT=(0,1,2,6)
FIXED={0:(1,2,0),1:(1,1,1),2:(2,2,0),6:(1,2,0)}
PAIRS=tuple(combinations(range(11),2));PAIR_INDEX={x:i for i,x in enumerate(PAIRS)};BASEBAL=len(PAIRS);NBAL=BASEBAL+4+5
AP=tuple(combinations_with_replacement((1,2,3,4),2));NEXTRA=10+len(AP)

@lru_cache(None)
def sidecap(v,used,M):
 H,LH,O,L,U,Z=v
 ow=1-int(used!=0);lr=1-int(used==1);zr=2-int(used==1);uw=1-int(used==1);up=1-int(used==2)
 R=LH*(lr+M)+O*ow+L*lr+Z*zr+U*(uw+min(up,M))
 V=LH*(min(lr,H)+M)+O*min(ow,H+M)+L*min(lr,H)+Z*min(zr,H)+U*(min(uw,H)+min(up,M))
 nn=LH+O+L+U+Z
 return C(H,2)+H*M+min((R+V)//2,C(nn,2)+V)

def sidecounts(n,side):return (n[3],n[4],n[5],n[0],n[1],n[2]) if side==0 else (n[7],0,n[8],n[6],0,0)

def crosscap(n,role,tight3):
 na=sum(n[:6]);nb=sum(n[6:9]);raw=na*nb-(n[1]+n[2]+(n[0] if tight3==2 else 0))*n[6]
 a=sum(n[j]*min(nb,max(0,FIXED[j][1]-int(role in B))) for j in (0,1,2))+sum(n[3:6])*nb
 b=n[6]*min(na,2-int(role in A))+(n[7]+n[8])*na
 return min(raw,a,b)

def shape(h,prof,k):
 a,u,z,b,s,t=prof;q=(h-1)//2
 return (a,u,z,k,s-k,q-a-u-z-s,b,t,q-1-b-t,1,1,1),(k,s-k,q-s,t,q-1-t)

def structural(prof,br,k):
 a,u,z,b,s,t=prof
 if not 0<=k<=s:return True
 if br=='AA' and k+z>2*b+int(a+u+b<2):return True
 if br=='AM' and k+z>2*b+2*(2-a-u-b)+min(t,2*a)+1+int(a+u+b<2):return True
 if br=='MM' and k+z>2*b+2*(2-a-u-b)+2*t+2:return True
 return False

def neighbors_bounds(slots,role,br,prof):
 a,u,z,b,s,t=prof;caps=list(slots[:11]);caps[role]-=1
 if role in W:
  side=int(role in B)
  for j in P:
   if br[j-9]==('B' if side==0 else 'A'):caps[j]=0
  if role in (0,2,6):caps[9]=caps[10]=0
  if a+u+b==2 and role in TIGHT3:
   for j in TIGHT3:caps[j]=0
  if role in (1,2):caps[6]=0
  if role==6:caps[1]=caps[2]=0
 else:
  side=br[role-9]
  if side=='A':
   for j in B:caps[j]=0
  elif side=='B':
   for j in A:caps[j]=0
  for j in (0,2,6):caps[j]=0
  caps[9]=caps[10]=0
 return caps

def extras(prof,br,slots,role,n,i,c,e):
 a,u,z,b,s,t=prof;g=[0]*NEXTRA
 if br=='MM' and not u and role in A:g[0]=int(c==1)
 bothA=br in ('AA','AM','MM')
 if bothA:
  if role in A and i>=2:
   if role==3:g[1]=-1
   if role==2:g[2]=-1
   if e==0:g[3]=-1
  elif role in B and c==2:
   g[1]=n[3];g[2]=n[2];g[3]=2-int(i==0 and e==1)
  elif role in P and sum(n[:6])==1:g[1]=n[3];g[2]=n[2]
 if role==1:g[4]=-(s-2*b-n[3]-n[4]);g[6]=-max(0,a+u+z-b-1)
 if role==2:g[5]=-(s-2*b-n[3]-n[4]);g[7]=-max(0,a+u+z-b-1)
 if role in B and c+e==3:
  g[4]=2*n[1];g[5]=2*n[2];g[6]=n[1];g[7]=n[2];g[9]=n[3]+n[4]
 if br=='AM' and z and role in B and (i,c,e)==(0,2,1):g[8]=n[2]
 if role in (3,4) and c==i:
  g[9]=-max(0,a+u+z-b,(s-1-n[3]-n[4]-2*b+1)//2)
 for idx,(j,k) in enumerate(AP,10):
  # Every pair of addable A vertices needs an internal edge or B guard.
  if role in A:
   if j==k and role==j:g[idx]=n[j]
   elif j!=k and role==j:g[idx]=2*n[k]
  elif role in B:
   if c+e==2:
    g[idx]=2*(C(slots[j],2)-C(slots[j]-n[j],2)) if j==k else 2*(slots[j]*slots[k]-(slots[j]-n[j])*(slots[k]-n[k]))
   elif c+e==3:g[idx]=2*C(n[j],2) if j==k else 2*n[j]*n[k]
 return tuple(g)

def rhs_extra(prof,br,slots):
 a,u,z,b,s,t=prof;r=[0]*NEXTRA;r[0]=int(br=='MM' and not u);r[8]=int(br=='AM' and z>0)
 for idx,(j,k) in enumerate(AP,10):r[idx]=2*C(slots[j],2) if j==k else 2*slots[j]*slots[k]
 return tuple(r)

def balances(role,n,common=(0,0)):
 v=[0]*NBAL
 for j in range(11):
  if j==role or not n[j]:continue
  if role<j:v[PAIR_INDEX[(role,j)]]=n[j]
  else:v[PAIR_INDEX[(j,role)]]=-n[j]
 if role in W:
  side=int(role in B);e=n[9]+n[10]
  if e==2:v[BASEBAL+side]=v[BASEBAL+2+side]=1
  if e:v[BASEBAL+4+GROUP[role]]=1
 elif role in P:
  off=BASEBAL+2*(role-9);v[off]=-common[0];v[off+1]=-common[1]
 return tuple(v)

def grouped(n):return (n[3],n[4],sum(n[:3])+n[5],n[7],n[6]+n[8])

def options(h,prof,br,k):
 slots,N=shape(h,prof,k)
 if structural(prof,br,k):return slots,N,None
 a,u,z,b,s,t=prof;tight3=a+u+b
 out=[set() for _ in slots]
 for role,num in enumerate(slots[:11]):
  if not num:continue
  caps=neighbors_bounds(slots,role,br,prof)
  for n in product(*(range(v+1) for v in caps)):
   na=sum(n[:6]);nb=sum(n[6:9]);e=n[9]+n[10]
   if role in W:
    side=int(role in B);i,c=(na,nb) if not side else (nb,na);d=i+c+e
    if d<3 or c<i+side or c+e<2 or (side and c<2):continue
    if role in FIXED:
     if (i,c,e)!=FIXED[role]:continue
    elif c+e<3 or ((i+e>=2)!=(role in (3,4,7))):continue
    if role==3 and i<2 or role==4 and i>=2:continue
    if tight3==2 and d==3 and role not in TIGHT3:continue
    tied=not side and c==i
    if tied and (n[1]!=u-int(role==1) or n[2]!=z-int(role==2) or n[6]):continue
    if side and c==i+1 and (n[1] or n[2]):continue
    if role==7 and ((c==i+1 and not n[0]) or not (n[0]+n[1]+n[2])):continue
    if tied and role in (3,4):
     g0=a+u+z-b;gmax=min(c,5-(a+u+z+b))
     if gmax<g0 or (gmax==g0 and s>t+c-g0+1):continue
     if gmax<max(0,(s-1-n[3]-n[4]-2*b+1)//2):continue
    if a==u==1:
     if role==1 and (n[3]+n[4]!=1 or n[8]!=1):continue
     if role in B and n[1] and (role!=8 or (i,c,e)!=(1,3,0)):continue
    ma=sum(n[j] for j in P if br[j-9]!='B');mb=sum(n[j] for j in P if br[j-9]!='A')
    E1=sidecap(sidecounts(n,0),1 if not side else 0,ma);E2=sidecap(sidecounts(n,1),1 if side else 0,mb)
    cap=min(h+1,C(d,2),crosscap(n,role,tight3)+E1+E2+C(e,2))
    if role==1 and (z or a):cap=min(cap,2)
    if role==2:cap=min(cap,4 if u else 5 if z>=2 else 6)
    if d==4 and sum(n[j] for j in TIGHT)>0:cap=min(cap,5)
    if d==4 and sum(n[j] for j in TIGHT3)>=2:cap=min(cap,4)
    if cap<2:continue
    out[role].add((cap,role,grouped(n),e,balances(role,n),extras(prof,br,slots,role,n,i,c,e)))
   else:
    if (na>0)!=(br[role-9]!='B') or (nb>0)!=(br[role-9]!='A'):continue
    maxA=n[3]+n[4] if br[1-(role-9)]!='B' else 0;maxB=n[7] if br[1-(role-9)]!='A' else 0
    E1=sidecap(sidecounts(n,0),2,0);E2=sidecap(sidecounts(n,1),2,0)
    base=1+crosscap(n,role,tight3)+E1+E2
    for ka,kb in product(range(maxA+1),range(maxB+1)):
     cap=min(h+1,C(na+nb+1,2)+1,base+ka+kb)
     if cap<2:continue
     out[role].add((cap,role,grouped(n),0,balances(role,n,(ka,kb)),extras(prof,br,slots,role,n,0,0,0)))
 for g in product(*(range(v+1) for v in N)):
  if sum(g)<1:continue
  if br=='AA' and (g[3] or g[4]):continue
  if br=='BB' and sum(g[:3]):continue
  if br in ('AB','AM','BM','MM') and (sum(g[:3])==0 or sum(g[3:])==0):continue
  v=[0]*NBAL;v[BASEBAL+4:]=[-x for x in g];out[UNION].add((0,UNION,g,0,tuple(v),(0,)*NEXTRA))
 return slots,N,tuple(tuple(sorted(x)) for x in out)

@lru_cache(None)
def families(N):
 q=(sum(N)+1)//2
 return tuple((p,*x) for p in (0,1) for x in product(*(range(n+1) for n in N)) if q<p+sum(x)<=q+3)

def family_den(N,f):
 p,*x=f;q=(sum(N)+1)//2;d=p+sum(x)-q
 for n,k in zip(N,x):d*=C(n,k)
 return d

def sample_num(N,role,ns,e,f):
 p,*xs=f
 if role>=9 and not p:return 0
 N=list(N)
 if role in W:
  j=GROUP[role];N[j]-=1;xs[j]-=1;lim=1-e*(1-p)
  if lim<0:return 0
 else:lim=0
 res=1
 for n,a,x in zip(N,ns,xs):res*=C(n-a,x-a)
 if lim:
  for j,a in enumerate(ns):
   if not a:continue
   r=a
   for k,(n,b,x) in enumerate(zip(N,ns,xs)):r*=C(n-b,x-b+int(j==k))
   res+=r
 return -res if role==UNION else res

def capok(h,slots,rows):
 if any(n and not r for n,r in zip(slots,rows)):return False
 caps=sorted(max(x[0] for x in r) for n,r in zip(slots[:11],rows[:11]) for _ in range(n))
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
 target=L*(sum((h+2-r)*w for r,w in enumerate(rw,3))+sum(w for j,w in sw)+sum(w*k for w,k in zip(ew,rhs_extra(prof,br,slots))))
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
