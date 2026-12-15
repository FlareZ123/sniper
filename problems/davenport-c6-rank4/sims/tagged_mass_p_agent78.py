#!/usr/bin/env python3
"""New tagged mass-p terminal gates: second-majority splits, and triple marks."""
from actual_parity_pool_agent78 import *
from itertools import product,combinations
from functools import lru_cache

@lru_cache(None)
def pair_systems(E,groups,C,degree=4,signshift=0):
 """groups=(binary type, count, affine scalar vector), N=p-C common pairs.
 degree is m-p+4; endpoint sign = (-1)^(r+signshift)."""
 ns=tuple(n for t,n,v in groups);ts=tuple(t for t,n,v in groups)
 assert all(n>0 for n in ns)
 rows=tuple(x for x in product(*(range(n+1) for n in ns)) if x<tuple(n-a for n,a in zip(ns,x)))
 assert rows[0]==(0,)*len(ns)
 forms=tuple(tuple(sum(a*v[j] for a,(t,n,v) in zip(x,groups)) for j in range(len(groups[0][2]))) for x in rows)
 freq=list(product(*(range(n+1) for n in ns)))
 out=[];seen=set()
 for Q,G in qs(E):
  d=degree-len(Q)
  if d<0 or len(Q)<1:continue
  cols=tuple(j for j in freq if sum(j)%2==(len(Q)+signshift)%2 and any(G[w]+sum(abs(k-n*bit(w,t)) for k,n,t in zip(j,ns,ts))<=d for w in range(16)))
  if cols in seen:continue
  seen.add(cols)
  M=tuple(tuple(prod(kraw(n,k,a) for n,k,a in zip(ns,j,x)) for j in cols) for x in rows)
  out.append((Q,C,forms,M))
 return tuple(sorted(out,key=lambda a:len(a[3][0])))

def affine_engine(options,forbid,total,initial=(),p=0,node_limit=5000,leaf_limit=1000):
 """Each scalar in the model is a coordinate of T. All row projections are linear forms.
 All projections are doubled (majority pair scalar 2); missing sum is 2h, h=1..C-1."""
 f=Field(p);l=len(forbid)
 T=tuple(tuple(f.num(int(j==i+1)) for j in range(l+1)) for i in range(l))
 for L0 in (total,)+tuple(initial):
  L=f.lin(L0[1:],T);L=(f.norm(L[0]+L0[0]),*L[1:]);U=f.restrict(T,L)
  if U is False:return True,Counter(),set().union(*(primes(x) for x in f.bad)),[]
  if U is not None:T=U
 seen={};stats=Counter();unres=[]
 def visit(T):
  if not f.cond(T,forbid):return True
  if T in seen:return seen[T]
  if stats['nodes']>=node_limit:stats['budget']+=1;return False
  stats['nodes']+=1;stats[len(T[0])-1]+=1
  best=None;cache={}
  for Q,C,forms,M in options:
   # forms include constant coefficient in position zero
   key=(C,forms)
   if key not in cache:
    opts={};row_bad={}
    for i,x in enumerate(forms):
     ff=Field(p);H=set();L=ff.lin(x[1:],T);L=(ff.norm(L[0]+x[0]),*L[1:]);missing=False
     for h in range(1,C):
      U=ff.restrict(T,(ff.norm(L[0]-2*h),*L[1:]))
      if U is None:missing=True;break
      if U is not False and f.cond(U,forbid):H.add(U)
     if not missing:opts[i]=H;row_bad[i]=ff.bad
    assert 0 in opts and not opts[0]
    order=sorted(opts,key=lambda i:(len(opts[i]),i!=0,i));cache[key]=(opts,row_bad,order)
   else:opts,row_bad,order=cache[key]
   if p:w=dual(M,order,p)
   else:
    u=dual(M,order,65537);w=dual(M,[i for i in order if i in u]) if u else None
    if u and not w:w=dual(M,order)
   if not w:continue
   H=set().union(*(opts[i] for i in w))
   if best is None or len(H)<len(best[0]):best=(H,w,row_bad)
   if not H or len(H)<=1:break
  if best is None:
   stats['unresolved']+=1
   if len(unres)<leaf_limit:unres.append(T)
   seen[T]=False;return False
  H,w,row_bad=best;f.exclude(w[0]);f.bad.update(*(row_bad[i] for i in w));stats['duals']+=1;stats['branches']+=len(H)
  good=True
  for U in sorted(H):
   assert len(U[0])<len(T[0]);good=visit(U) and good
  seen[T]=good;return good
 ok=visit(T);bad=set().union(*(primes(x) for x in f.bad)) if f.bad else set()
 return ok,stats,bad,unres

FAILED={
 (0,38):((-1,0,1,-1),0,0), (0,39):((-1,0,1,-1),0,2),
 (2,58):((-1,-1,0,1),0,0),(2,60):((-1,-1,0,1),0,3),
 (2,91):((0,-1,-1,1),2,2),(2,92):((0,-1,-1,1),2,3),
 (2,112):((1,-1,-1,0),2,0),(2,114):((1,-1,-1,0),2,2)}

def setup(E,mm,g,e,other_split=False,prime_min=7):
 # Variable coordinates: minority doubled singleton/pair scalar t, exceptional
 # doubled singleton rho, plus arbitrary endpoint u if exceptional minor mass1.
 B=[i for i,m in enumerate(mm) if m<0];minor=[i for i,m in enumerate(mm) if m>=0];c=sum(mm[i] for i in minor)
 assert g in B and mm[e]!=0 and c<=2
 arbitrary=(e in minor and mm[e]==1) or (e in B and e!=g)
 l=len(minor)+1+int(arbitrary)
 v0=(1,)+(0,)*l
 def basis(j):return (0,)+tuple(int(i==j) for i in range(l))
 def scale(v,s):return tuple(x*s for x in v)
 def add(v,u):return tuple(x+y for x,y in zip(v,u))
 t={i:(v0 if i in B else basis(minor.index(i))) for i in range(len(E))};rho=basis(len(minor));u=basis(len(minor)+1) if arbitrary else None
 # Doubled scalar sum of residual leftovers = 2c (all majority pairs removed).
 # Minority pair sum = 2t, singleton t except exceptional rho.
 total=scale(v0,-2*c)
 for i in range(len(E)):
  total=add(total,rho if i==e else t[i])
  if i in minor:total=add(total,scale(t[i],2*mm[i]))
 forbid=((0,1),)*len(minor)+((),)+((),)*int(arbitrary)
 initial=[]
 # If c=2 and defect in B, concentration forces it pure (including arbitrary triple).
 if c==2 and e in B:
  initial.append(add(rho,scale(v0,-1)))
  if arbitrary:initial.append(add(u,scale(v0,-1)))
 # Largest majority has at least ceil((p-c)/|B|) pairs; extra second majority
 # split only for the eight old failed patterns, where cap forces both active.
 smax=min(4,(prime_min-c+len(B)-1)//len(B));assert smax>=2
 opts=[]
 for s in range(0,min(smax,1 if other_split else 2)+1):
  for z in ((1,) if other_split else (0,)):
   if z and len(B)!=2:continue
   # If exceptional e in B and not g, splitting one actual pair is always feasible
   # because e active, but cannot split a second arbitrary pair; allow one extra.
   for e_split in ((0,1) if e in B and e!=g else (0,)):
    C=c+s+z+e_split
    if not 1<=C<=prime_min:continue
    if s+z+e_split>prime_min-c:continue
    for rs in product(*(range(mm[i]+1) for i in minor)):
     groups=[]
     def group(t,n,v):
      if not n:return
      # Split equal groups into chunks of size <p (always <=5).
      while n>5:groups.append((t,5,v));n-=5
      if n:groups.append((t,n,v))
     for i in range(len(E)):
      nsplit=s*(i==g)+z*(i in B and i!=g)+e_split*(i==e)
      if i in minor:
       j=minor.index(i);m=mm[i];r=rs[j]
       group(0,m-r,scale(t[i],2));nsplit=r
      if i==e:
       group(E[i],1,rho)
       if arbitrary and nsplit:
        group(E[i],1,u);group(E[i],1,add(scale(t[i],2),scale(u,-1)));nsplit-=1
       group(E[i],2*nsplit,t[i])
      else:group(E[i],2*nsplit+1,t[i])
     if not 1<=C<=prime_min:continue
     # Check total scalar relation of each model (literal coefficient identity).
     S=scale(v0,-2*C)
     for ty,n,v in groups:S=add(S,scale(v,n))
     assert S==total,(S,total,mm,g,e,s,z,e_split,rs)
     opts.extend(pair_systems(E,tuple(groups),C,4,0))
 # Sort by matrix width, then prefer fewer rows and smaller pool hole set.
 opts.sort(key=lambda a:(len(a[3][0]),len(a[3]),a[1]))
 return opts,forbid,total,tuple(initial)

def solve_failed(shape,index,p=0,node_limit=5000):
 E=SHAPES[shape];mm,g,e=FAILED[shape,index];o,f,T,I=setup(E,mm,g,e,True)
 return affine_engine(o,f,T,I,p,node_limit)

TRIPLES=((4,5,6),(4,5,8),(4,8,12),(4,8,13))
def patterns(E):
 seen=set();n=len(E)
 for k in range(1,n+1):
  for B in combinations(range(n),k):
   minor=[i for i in range(n) if i not in B]
   for ms in product(range(3),repeat=len(minor)):
    c=sum(ms)
    if c>2 or (k==1 and c<=1):continue
    mm=tuple(-1 if i in B else ms[minor.index(i)] for i in range(n))
    for g in B:
     for e in range(n):
      if mm[e]==0:continue
      a=[]
      for perm in symmetries(E):
       v=[0]*n
       for i,j in enumerate(perm):v[j]=mm[i]
       a.append((tuple(v),perm[g],perm[e]))
      seen.add(min(a))
 return sorted(seen,key=lambda x:(sum(max(0,m) for m in x[0]),x))

def triple_cases():
 for E in TRIPLES:
  for i,P in enumerate(patterns(E)):yield E,i,P


from itertools import combinations_with_replacement
@lru_cache(None)
def multisets(m):
 out=[]
 for a in combinations_with_replacement(range(5),2*m+1):
  if not any(a):continue
  if any((x+y)%5==0 for x,y in combinations(a,2)):continue
  M=max(a.count(t) for t in range(1,5));d=m-max(0,M-m-1)
  if d<=1:out.append((a,d))
 return out

def canonical(E):
 seen=set();raw=0
 for ms in compositions(5):
  if max(ms)>3:continue
  for z in product(*(multisets(m) for m in ms)):
   if sum(d for a,d in z)>1:continue
   a=tuple(a for a,d in z)
   if sum(map(sum,a))%5:continue
   raw+=1;orb=[]
   for s in range(1,5):
    b=tuple(tuple(sorted(s*x%5 for x in t)) for t in a)
    for perm in symmetries(E):
     q=[None]*3
     for i,j in enumerate(perm):q[j]=b[i]
     orb.append(tuple(q))
   seen.add(min(orb))
 return raw,sorted(seen)

@lru_cache(None)
def matrices(E,groups,r):
 # Count vectors on actual projection-equal groups, each group size <=4.
 ns=tuple(n for t,n,a in groups);ts=tuple(t for t,n,a in groups);sc=tuple(a for t,n,a in groups)
 xs=tuple(x for x in product(*(range(n+1) for n in ns)) if x<tuple(n-a for n,a in zip(ns,x)) and sum(a*b for a,b in zip(x,sc))%5==0)
 assert xs[0]==(0,)*len(ns)
 freq=list(product(*(range(n+1) for n in ns)))
 seen=set();out=[]
 for Q,G in qs(E):
  if len(Q)!=r:continue
  cols=tuple(j for j in freq if sum(j)%2==r%2 and any(G[w]+sum(abs(k-n*bit(w,t)) for k,n,t in zip(j,ns,ts))<=4-r for w in range(16)))
  if cols in seen:continue
  seen.add(cols)
  M=tuple(tuple(prod(kraw(n,k,a) for n,k,a in zip(ns,j,x)) for j in cols) for x in xs)
  out.append((Q,M))
 return sorted(out,key=lambda a:len(a[1][0]))

def check(E,a):
 groups=[]
 for t,b in zip(E,a):
  for s,n in sorted(Counter(b).items()):
   while n>4:groups.append((t,4,s));n-=4
   if n:groups.append((t,n,s))
 # r=3 first, then r=2 or r=1 only if necessary.
 for r in (3,2,1,0):
  for Q,M in matrices(E,tuple(groups),r):
   if dual(M,range(len(M)),5):return r
 return None


def run_eight():
 nr=nm=0
 for shape,index in FAILED:
  z=solve_failed(shape,index);assert z[0] and not z[3],(shape,index,z)
  nr+=1;print('FOUR',shape,index,z[:3],flush=True)
  for p in sorted(q for q in z[2] if q>=7):
   zz=solve_failed(shape,index,p);assert zz[0] and not zz[3],(shape,index,p,zz)
   nm+=1;print('FIELD',p,zz[:2],flush=True)
  pair_systems.cache_clear()
 assert nr==8
 print('FOUR PASS',nr,nm,flush=True)

def run_triples():
 A=list(triple_cases());assert [len(patterns(E)) for E in TRIPLES]==[14,40,14,14] and len(A)==82
 nr=nm=0
 for E,i,P in A:
  o,f,T,I=setup(E,*P);z=affine_engine(o,f,T,I);assert z[0] and not z[3],(E,i,z)
  nr+=1;print('TRIPLE',E,i,P,z[:3],flush=True)
  for p in sorted(q for q in z[2] if q>=7):
   zz=affine_engine(o,f,T,I,p);assert zz[0] and not zz[3],(E,i,p,zz)
   nm+=1;print('FIELD',p,zz[:2],flush=True)
  pair_systems.cache_clear()
 print('TRIPLE PASS',nr,nm,flush=True)

def run_p5():
 N=0
 for E,n in zip(TRIPLES,(68,196,68,68)):
  raw,A=canonical(E);assert raw==1536 and len(A)==n;cnt=Counter()
  for a in A:
   z=check(E,a);assert z is not None,(E,a);cnt[z]+=1;matrices.cache_clear()
  N+=n;print('P5',E,raw,n,dict(cnt),flush=True)
 assert N==400;print('P5 PASS',N,flush=True)

if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('part',choices=('four','triple','p5','all'));a=ap.parse_args()
 if a.part in ('four','all'):run_eight()
 if a.part in ('triple','all'):run_triples()
 if a.part in ('p5','all'):run_p5()
