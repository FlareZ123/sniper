#!/usr/bin/env python3
"""Exhaustive normalized-disk collar search with chords in the singular cycle."""
from order21_cycle_agent21 import *

def chord_patterns(L,budget):
 cycle=[tuple(sorted((i,(i+1)%L))) for i in range(L)]
 opt=[e for e in combinations(range(L),2) if e not in cycle];seen=set()
 for mask in range(1,1<<len(opt)):
  cs=[e for j,e in enumerate(opt) if mask>>j&1]
  canon=min(tuple(sorted(tuple(sorted(((s*u+k)%L,(s*v+k)%L))) for u,v in cs)) for s in (-1,1) for k in range(L))
  if canon in seen:continue
  seen.add(canon);A=[0]*L
  for e in cycle+list(canon):add(A,*e)
  if not valid(A,L):continue
  E=cycle+list(canon);ix={e:i for i,e in enumerate(E)};F=[];tri=[]
  for i,j,k in combinations(range(L),3):
   if A[i]>>j&1 and A[i]>>k&1 and A[j]>>k&1:
    F.append((1<<ix[i,j])|(1<<ix[i,k])|(1<<ix[j,k]));tri.append((i,j,k))
  basis={}
  for x in F:
   while x:
    t=x.bit_length()-1
    if t not in basis:basis[t]=x;break
    x^=basis[t]
  x=(1<<L)-1
  while x and x.bit_length()-1 in basis:x^=basis[x.bit_length()-1]
  if not x:continue # a mod-two filling would contradict the disk architecture
  ear=sum(bool(A[(i-1)%L]>>((i+1)%L)&1) for i in range(L))
  if L+2*ear>budget:continue
  yield canon,A,tri

def lifted_regions(L,chords,tri):
 # Fix the first chord's first endpoint in sheet 0, by cyclic rotation of the 3-sheet disk boundary.
 ops=[[(u+i*L,v+j*L) for i in (range(3) if k else [0]) for j in range(3)] for k,(u,v) in enumerate(chords)]
 for lifts in product(*ops):
  regions=[list(range(3*L))]
  for u,v in lifts:
   for k,r in enumerate(regions):
    if u not in r or v not in r:continue
    i,j=sorted((r.index(u),r.index(v)))
    if j-i==1 or j-i==len(r)-1:continue
    regions[k:k+1]=[r[i:j+1],r[j:]+r[:i+1]];break
   else:break
  else:
   ts=sorted(tuple(sorted(x%L for x in r)) for r in regions if len(r)==3)
   if ts!=sorted(tri):continue
   yield tuple(tuple(x%L for x in r) for r in regions if len(r)>3)

def collar_assignments(regions,A,L,budget):
 corners=[[] for _ in range(L)]
 for r,p in enumerate(regions):
  for j,i in enumerate(p):
   u,v=p[j-1],p[(j+1)%len(p)]
   # Suppression possible only if the two neighboring C-labels are nonadjacent
   # and their only common C-neighbor is i. Otherwise a square or K4 results.
   allow=u!=v and not (A[u]>>v&1) and (A[u]&A[v])==(1<<i)
   corners[i].append((r,j,(min(u,v),max(u,v)),allow))
 by=[]
 for i,ls in enumerate(corners):
  opts=[]
  for vals in product(*[list(range(-1,8)) if c[-1] else list(range(8)) for c in ls]):
   d=A[i].bit_count()+sum(1 if v<0 else 2+v for v in vals)
   if not 7<=d<=9:continue
   if A[(i-1)%L]>>((i+1)%L)&1 and d<8:continue
   skip=[c[2] for c,v in zip(ls,vals) if v<0]
   if len(set(skip))!=len(skip):continue
   opts.append((defect(d),vals))
  if not opts:return
  by.append(opts)
 v=[[0]*len(p) for p in regions]
 # deterministic order by number of choices (not a mathematical restriction)
 order=sorted(range(L),key=lambda i:len(by[i]))
 mins=[0]*(L+1)
 for j in reversed(range(L)):mins[j]=mins[j+1]+min(c for c,_ in by[order[j]])
 def rec(j,left):
  if j==L:
   yield tuple(tuple(x) for x in v);return
  i=order[j]
  for c,vals in by[i]:
   if c+mins[j+1]>left:continue
   for (r,k,_,_),val in zip(corners[i],vals):v[r][k]=val
   yield from rec(j+1,left-c)
 yield from rec(0,budget)

def region_arcs(p,val,A,L):
 br=[j for j,x in enumerate(val) if x>=0];out=[]
 def path_mask(labels,cyclic=False):
  if len(set(labels))!=len(labels):return
  U=sum(1<<x for x in labels)
  expected=set(tuple(sorted((u,v))) for u,v in zip(labels,labels[1:]))
  if cyclic:expected.add(tuple(sorted((labels[-1],labels[0]))))
  if any(bool(A[u]>>v&1)!=(tuple(sorted((u,v))) in expected) for u,v in combinations(labels,2)):return
  # A nonneighbor on C cannot have two nonadjacent common C-neighbors with x.
  for u in range(L):
   if U>>u&1:continue
   c=U&A[u]
   if c.bit_count()>2 or (c.bit_count()==2 and any(not A[x]&c for x in bits(c))):return
  return U
 if not br:
  U=path_mask(p,True)
  if U is not None:return [U]
  return
 if len(br)==1:return
 for i,j in enumerate(br):
  out.extend([1<<p[j]]*val[j])
  ell=(br[(i+1)%len(br)]-j)%len(p)
  U=path_mask([p[(j+k)%len(p)] for k in range(ell+1)])
  if U is None:return
  out.append(U)
 return out

def partitions(arcs_by_region,A,L,m):
 masks=[];ranges=[]
 for arcs in arcs_by_region:
  k=len(masks);masks.extend(arcs);ranges.append(list(range(k,len(masks))))
 B=len(masks);ops=[]
 for r in ranges:
  for i,j in combinations(r,2):
   u,v=masks[i],masks[j]
   if u&v:continue
   # Distinct connected arcs of x's C-neighborhood cannot be at distance <=2.
   bad=False
   for a in bits(u):
    if A[a]&v or any(A[a]&A[b] for b in bits(v)):bad=True;break
   if not bad:ops.append((i,j))
 p=list(range(B))
 def rec(k,used,nmerge):
  if B-nmerge-(len(ops)-k)>m:return
  if k==len(ops):
   if B-nmerge<=m:yield masks,ranges,tuple(p)
   return
  yield from rec(k+1,used,nmerge)
  u,v=ops[k]
  if not used>>u&1 and not used>>v&1:
   p[v]=u;yield from rec(k+1,used|(1<<u)|(1<<v),nmerge+1);p[v]=v
 yield from rec(0,0,0)

def forced_base(masks,ranges,p,A,L):
 roots=sorted(set(p));lab={r:L+i for i,r in enumerate(roots)};q=[lab[r] for r in p]
 a=A.copy()+[0]*len(roots);reg={}
 for j,r in enumerate(ranges):
  for i in r:
   reg[q[i]]=j
   for k in bits(masks[i]):add(a,q[i],k)
  if len(r)>1:
   for i,k in zip(r,r[1:]+r[:1]):
    if q[i]==q[k]:return
    add(a,q[i],q[k])
 for i in range(L):
  for j in bits(a[i]):
   if (a[i]&a[j]).bit_count() != (3 if singular(i,j,L) else 2):return
 if not valid(a,L,True):return
 return a,reg

def run(n,L):
 budget=n*(n-1)//2-9*n+24-5*L; m=n-L;t=time.monotonic();total=Counter()
 for chords,A,tri in chord_patterns(L,budget):
  stats=Counter();seen=set()
  for regions in lifted_regions(L,chords,tri):
   stats['lifts']+=1
   for vals in collar_assignments(regions,A,L,budget):
    stats['assignments']+=1
    arcs=[]
    for r,v in zip(regions,vals):
     x=region_arcs(r,v,A,L)
     if x is None:break
     arcs.append(x)
    else:
     key=tuple(tuple(x) for x in arcs)
     if key in seen:continue
     seen.add(key);stats['arc_lists']+=1
     for masks,ranges,p in partitions(arcs,A,L,m):
      stats['partitions']+=1
      b=forced_base(masks,ranges,p,A,L)
      if b is None:continue
      a,reg=b;stats['forced_base']+=1
      B=len(a)-L;K=n-len(a);opt=[(u,v) for u,v in chord_options(a,L) if reg[u]==reg[v]]
      ex=3*n-3-len(chords)-sum((a[i]>>L).bit_count() for i in range(L))
      e0=sum((a[i]>>L).bit_count() for i in range(L,len(a)))//2
      remain=ex-e0
      lo=max(0,remain-10*K);hi=remain-max(0,5*K-K*(K-1)//2)
      if K==0:lo=hi=remain
      if hi<lo or len(opt)<lo:continue
      for h in range(lo,min(hi,len(opt))+1):
       for extra in combinations(opt,h):
        stats['chord_sets']+=1
        b=a.copy()
        for u,v in extra:add(b,u,v)
        if any(x.bit_count()>10 or x.bit_count()+K<5 for x in b):continue
        if sum(defect(max(5,x.bit_count())) for x in b)>budget:continue
        z=complete(b,L,n,stats)
        if z:
         print('FOUND',n,L,chords,z,stats,flush=True);return z
  print('DONE PATTERN',n,L,chords,dict(stats),round(time.monotonic()-t,2),flush=True);total.update(stats)
 print('DONE ALL',n,L,dict(total),round(time.monotonic()-t,2),flush=True)
if __name__=='__main__':run(int(sys.argv[1]),int(sys.argv[2]))
