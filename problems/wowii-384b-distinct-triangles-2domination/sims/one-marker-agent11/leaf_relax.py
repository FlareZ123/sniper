"""Leaf-aware lift of the internal-degree-split one-marker relaxation."""
import split_relax as S
from itertools import product
from functools import lru_cache
from math import lcm
C=S.C;A=S.A;B=S.B;W=S.W;P=S.P;UNION=S.UNION;ANCHOR=12;GROUP=S.GROUP
NBAL=S.NBAL+12
# 6 actual A guard capacities, e=0 guard, A+pair blocker, 10 pair-cover inequalities,
# 4 named-anchor pair covers.
NEXTRA=S.NEXTRA+8+len(S.AP)+4

def neighbors(r):
 cap,role,ns,e,bal,ext=r
 assert role!=UNION
 n=[0]*11
 for j in range(11):
  if j==role:continue
  if j>role:n[j]=bal[S.PAIR_INDEX[(role,j)]]
  else:n[j]=-bal[S.PAIR_INDEX[(j,role)]]
 if role in W:
  g=GROUP[role]
  n[role]=ns[g]-sum(n[j] for j in W if j!=role and GROUP[j]==g)
 assert min(n)>=0
 return tuple(n)

def leaf_extra(prof,br,slots,role,n,anchor,bit,here):
 a,u,z,b,s,t=prof;out=[0]*(NEXTRA-S.NEXTRA)
 if role==UNION:return tuple(out)
 na=sum(n[:6]);nb=sum(n[6:9]);e=n[9]+n[10]
 side=int(role in B);i,c=(na,nb) if not side else (nb,na)
 bothA=all(br[j]!='B' or anchor==P[j] for j in range(2))
 bothB=all(br[j]!='A' or anchor==P[j] for j in range(2))
 if bothA:
  if role in A and i+here>=2:
   out[role]=-1;out[6]=-int(e==0)
  elif role in B and c+here==2:
   for j in A:out[j]=n[j]
   out[6]=2-int(i==0 and e==1)
  elif role in P and not here and na==1:
   for j in A:out[j]=n[j]
 if bothB and role in A:out[7]=int(c+here<2)
 for idx,(j,k) in enumerate(S.AP,8):
  if role in A:
   if j==k and role==j:out[idx]=n[j]
   elif j!=k and role==j:out[idx]=2*n[k]
  elif role in B:
   if c+e+here==2:
    out[idx]=2*(C(slots[j],2)-C(slots[j]-n[j],2)) if j==k else 2*(slots[j]*slots[k]-(slots[j]-n[j])*(slots[k]-n[k]))
   elif c+e+here==3:out[idx]=2*C(n[j],2) if j==k else 2*n[j]*n[k]
 if anchor in A:
  for idx,j in enumerate((1,2,3,4),8+len(S.AP)):
   pop=slots[j]-int(j==anchor)
   if here and role in A and i+e>=1:out[idx]=n[j]-pop
   elif role in B:
    if c+e==2:out[idx]=pop if bit else n[j]
    elif c+e==3 and bit:out[idx]=n[j]-int(j==anchor)
 return tuple(out)

def rhs_extra(prof,br,slots,anchor):
 # Recover original class populations from the split anchor slot.
 base=list(slots[:12]);base[anchor]+=slots[ANCHOR] if anchor in W else 0
 extra=[0]*(NEXTRA-S.NEXTRA)
 extra[7]=int(all(br[j]!='A' or anchor==P[j] for j in range(2)))
 for idx,(j,k) in enumerate(S.AP,8):extra[idx]=2*C(base[j],2) if j==k else 2*base[j]*base[k]
 return S.rhs_extra(prof,br,base)+tuple(extra)

def options(h,prof,br,k,anchor):
 slots,N,rows=S.options(h,prof,br,k)
 assert anchor in (*W,*P) and slots[anchor]>0 and rows is not None
 newslots=list(slots)+[0];newN=list(N)
 if anchor in W:
  newslots[anchor]-=1;newslots[ANCHOR]=1;g=GROUP[anchor];newN[g]-=1;newN.append(1)
 out=[set() for _ in newslots]
 for role,opts in enumerate(rows):
  for r in opts:
   cap,_,ns,e,bal,extra=r
   if role==UNION:
    if anchor not in W:
     out[role].add((cap,role,ns,e,bal+(0,)*12,extra+(0,)*(NEXTRA-S.NEXTRA)));continue
    for bit in (0,1):
     if not 0<=ns[g]-bit<=newN[g]:continue
     nx=list(ns);nx[g]-=bit;nx.append(bit);v=[0]*12;v[UNION]=-bit
     out[role].add((cap,role,tuple(nx),e,bal+tuple(v),extra+(0,)*(NEXTRA-S.NEXTRA)))
    continue
   n=neighbors(r);na=sum(n[:6]);nb=sum(n[6:9]);i,c=(nb,na) if role in B else (na,nb)
   if anchor in P:
    here=int(role==anchor);x=leaf_extra(prof,br,slots,role,n,anchor,0,here)
    out[role].add((cap,role,ns,e,bal+(0,)*12,extra+x));continue
   # Unanchored copy of the role.
   if newslots[role]:
    for bit in (0,1):
     if not 0<=n[anchor]-bit<=slots[anchor]-1-int(role==anchor):continue
     # If a B heavy's only A-tight guard is the leaf anchor it can be added to A.
     if role==7 and anchor in (0,1,2):
      if n[0]+n[1]+n[2]-bit<1:continue
      if c==i+1 and n[0]-int(anchor==0 and bit)<1:continue
     nx=list(ns);nx[g]-=bit;nx.append(bit);v=[0]*12;v[role]=bit
     x=leaf_extra(prof,br,slots,role,n,anchor,bit,0)
     out[role].add((cap,role,tuple(nx),e,bal+tuple(v),extra+x))
   # Anchored copy, one singleton sample stratum.
   if role==anchor:
    if role in B and i+e+1>=2:
     if n[0]+n[1]+n[2]<1:continue
     if c==i+1 and not n[0]:continue
    nx=tuple(ns)+(0,);v=[-x for x in n]+[int(e>0)]
    x=leaf_extra(prof,br,slots,role,n,anchor,0,1)
    out[ANCHOR].add((cap,ANCHOR,nx,e,bal+tuple(v),extra+x))
 return tuple(newslots),tuple(newN),tuple(tuple(sorted(x)) for x in out)

@lru_cache(None)
def families(N):return S.families(N)
def family_den(N,f):return S.family_den(N,f)

def sample_num(N,role,ns,e,f,anchor):
 p,*xs=f
 if role in P or role==UNION:
  if not p or (anchor in P and (role==anchor or role==UNION)):return 0
  lim=0
 else:
  lim=1-int(role==ANCHOR)-e*(1-p)
  if lim<0:return 0
  N=list(N);j=len(N)-1 if role==ANCHOR else GROUP[role];N[j]-=1;xs[j]-=1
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
 caps=sorted(max(x[0] for x in r) for j,(n,r) in enumerate(zip(slots,rows)) if j!=UNION for _ in range(n))
 return len(caps)==h and all(c>=r for c,r in zip(caps,range(2,h+2)))

def exact_gap(h,prof,br,slots,N,rows,cert,anchor):
 rw,sw,ew,bw=cert
 assert len(rw)==h-1 and len(ew)==NEXTRA and len(bw)==NBAL
 assert all(type(x)==int and x>=0 for x in rw+ew) and all(type(x)==int for x in bw)
 fam=families(N);seen=set();ds=[]
 for j,w in sw:
  assert type(j)==type(w)==int and 0<=j<len(fam) and w>0 and j not in seen;seen.add(j);ds.append(family_den(N,fam[j]))
 L=lcm(*ds) if ds else 1;sample=[(fam[j],w*(L//d)) for (j,w),d in zip(sw,ds)]
 rank=[0]*(h+2)
 for r,w in enumerate(rw,3):rank[r]=rank[r-1]+w
 target=L*(sum((h+2-r)*w for r,w in enumerate(rw,3))+sum(w for j,w in sw)+sum(w*k for w,k in zip(ew,rhs_extra(prof,br,slots,anchor))))
 value=0
 for n,opts in zip(slots,rows):
  if not n:continue
  best=None
  for cap,role,ns,e,bal,extra in opts:
   v=L*(rank[cap]+sum(x*y for x,y in zip(bal,bw))+sum(x*y for x,y in zip(extra,ew)))
   v+=sum(w*sample_num(N,role,ns,e,f,anchor) for f,w in sample)
   if best is None or v>best:best=v
  assert best is not None;value+=n*best
 return value-target
