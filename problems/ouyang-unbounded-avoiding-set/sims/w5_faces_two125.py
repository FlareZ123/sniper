#!/usr/bin/env python3
"""Exact W5 face gluing with row census and interior full-right forcing.
Usage: python3 w5_faces_two125.py small.txt rows1.txt rows2.txt w1 w2 n2 limit [start [A]]
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from functools import lru_cache
from math import comb
import sys
P=list(combinations(range(4),2)); PI={e:i for i,e in enumerate(P)}
T=[tuple(j for j in range(4) if j!=i) for i in range(4)]
TP=[tuple(PI[e] for e in combinations(t,2)) for t in T]
S4=tuple(tuple(int(i==j) for j in range(4)) for i in range(4))

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def neg(a):return tuple(-x for x in a)
def comp(n,k):
 if k==1:
  yield (n,);return
 for i in range(n+1):
  for v in comp(n-i,k-1):yield (i,)+v

def liftmode(i,r,t,W):
 if W is None:return (r,t,None,None,None)
 left=tuple(tuple(0 if k==i else v[T[i].index(k)] for k in range(4)) for v in W)
 R=defaultdict(set)
 for u in left:
  for j in T[i]:R[add(u,S4[j])].add(j)
 pair=tuple(tuple(sorted(v for v,J in R.items() if J==set(P[e]))) for e in TP[i])
 return (r,t,left,pair,tuple(sorted((v,tuple(sorted(J))) for v,J in R.items())))

@lru_cache(None)
def disconnected_two(r,b):
 # A min-two profile has at most two nonempty components. Each inherits
 # positive score and all pair supports; both have a unique pair.
 if 2*sum(r)+b>ROWW:return True # incomplete component library
 for r0 in product(*(range(1,k) for k in r)):
  r1=tuple(x-y for x,y in zip(r,r0))
  for b0 in range(2,b-1):
   if IDX.get((r0,b0)) and IDX.get((r1,b-b0)):return True
 return False

@lru_cache(None)
def modes(i,xx,y):
 out=[]
 # Exact row census for min pair count 1 within 2*a2+b <= ROWW.
 for r in product(*(range(1,z+2) for z in xx)):
  a=sum(r)
  for b in range(2,3+y):
   if (a,b) in {(3,2),(4,2),(3,4)}:continue
   for W in IDX.get((r,b),()):out.append(liftmode(i,r,b,W))
   if min(r)==1 and 2*a+b<=ROWW:continue
   mx=(2*a+3*b)//2
   if min(r)==2 and 2*a+b<=ROW2W and mx<=ROW2N and not disconnected_two(r,b):continue
   if max(13,a+b+1) <= mx:
    out.append(liftmode(i,r,b,None))
 return out

def exact_overlaps(tup,known,required,pairpins):
 # If two known faces meet, both zero-coordinate left slices coincide.
 # Otherwise their shifts in each other's missing coordinate are positive.
 # Every nonempty shared exposed pair face has a degree-two right, by
 # private uniqueness. Thus required intersections cannot be disjoint.
 fixed={(i,j):opts for i,j,opts in required}
 choices=[]
 for i,j in combinations(known,2):
  if (i,j) in fixed:
   choices.append([(i,j,d) for d in fixed[i,j]]);continue
  V={v for v in tup[i][2] if v[j]==0};W={v for v in tup[j][2] if v[i]==0}
  d=sub(min(V),min(W));L=[(i,j,None)]
  if V=={add(v,d) for v in W}:L.append((i,j,d))
  choices.append(L)
 for choice in product(*choices):
  req=[];pins=defaultdict(set);disjoint=set()
  for i,j in pairpins:pins[i].add(j)
  for i,j,d in choice:
   if d is None:disjoint.add((i,j));disjoint.add((j,i))
   else: req.append((i,j,d));pins[i].add(j);pins[j].add(i)
  yield req,pins,disjoint

def force_bounds(U,exposed,faces,lo,H,nmax,qmax):
 # All nonfull interior nonprivate rights consume one of H remaining
 # degree-two/three counts. Give each component the entire H budget
 # (relaxation); only branch for small H. Known boundary-private points
 # force all their other rights to be nonprivate.
 private={sub(r,S4[J[0]]) for r,J in exposed.items() if len(J)==1}
 fpoints=set().union(*faces.values())
 def getR(V):
  R=defaultdict(set)
  for v in V:
   for j,e in enumerate(S4):R[add(v,e)].add(j)
  return R
 def visit(V,exceptions):
  if len(V)>nmax:return None
  R=getR(V)
  if any(R[r]!=set(J) for r,J in exposed.items()):return None
  for i,F in faces.items():
   if any(v[i]+lo[i]==0 and v not in F for v in V):return None
  q={v for v in V if all(len(R[add(v,e)])>=2 for e in S4)}
  if len(q)>qmax:return None
  interior=lambda v:all(a+b>0 for a,b in zip(v,lo))
  def result():
   Q=frozenset(v for v in q if interior(v));I=frozenset(v for v in V if interior(v))
   return (len(q&fpoints),len(Q),len(fpoints),len(I),Q,I)
  if H>3:return result()
  todo=[r for r,J in R.items() if len(J)<4 and r not in exceptions and interior(r) and (len(J)>=2 or any(sub(r,S4[j]) in private for j in J))]
  if not todo:return result()
  r=max(todo,key=lambda w:len(R[w]));ans=[]
  a=visit(V|{sub(r,e) for e in S4},exceptions)
  if a is not None:ans.append(a)
  if len(exceptions)<H:
   a=visit(V,exceptions|{r})
   if a is not None:ans.append(a)
  if not ans:return None
  return tuple(min(a[i] for a in ans) for i in range(4))+(frozenset.intersection(*(a[4] for a in ans)),frozenset.intersection(*(a[5] for a in ans)))
 return visit(U,set())

def union_lower(S,T,zS,zT,loS,loT):
 # Relative points in one component are always distinct. A cross-component
 # coincidence is impossible if a fixed coordinate is below the other
 # point's lower bound, or fixed coordinates differ. Maximum bipartite
 # matching in the remaining possible-coincidence graph upper-bounds all
 # actual coincidences, even with no shared-translation constraints.
 def possible(u,v):
  for k in range(4):
   if k in zS and u[k]+zS[k]<v[k]+loT[k]:return False
   if k in zT and v[k]+zT[k]<u[k]+loS[k]:return False
  return True
 graph={u:[v for v in T if possible(u,v)] for u in S};matched={}
 def aug(u,seen):
  for v in graph[u]:
   if v in seen:continue
   seen.add(v)
   if v not in matched or aug(matched[v],seen):matched[v]=u;return True
  return False
 for u in S:aug(u,set())
 return len(S)+len(T)-len(matched)

def feasible(x,y,A,B,C):
 M=[modes(i,tuple(x[e] for e in TP[i]),y[i]) for i in range(4)]
 if not all(M):return False,None
 nmin=24+A+B+C
 # Propagate mandatory intersections from minimum pair counts before
 # Cartesian enumeration. A fixed face shift gives its simplex size bound.
 for _ in range(4):
  old=[len(m) for m in M]
  minimum=[tuple(min(t[0][j] for t in m) for j in range(3)) for m in M]
  for i in range(4):
   keep=[]
   for mi in M[i]:
    if mi[2] is None:keep.append(mi);continue
    pins=0;ok=True
    for j in range(4):
     if j==i:continue
     e=PI[tuple(k for k in range(4) if k not in (i,j))]
     ii=TP[i].index(e);jj=TP[j].index(e)
     need=mi[0][ii]+minimum[j][jj]-x[e]-1
     if need>0:
      pins+=1
      if sum(v[j]==0 for v in mi[3][ii])<need:ok=False;break
    if ok and pins==3:
     m=sum(mi[2][0]);ok=comb(m+3,3)-comb(m+2,2)+len(mi[2])>=nmin
    if ok:keep.append(mi)
   M[i]=keep
   if not keep:return False,None
  if old==[len(m) for m in M]:break
 # Backtrack in increasing mode-list size. Cache pair consistency locally.
 order=sorted(range(4),key=lambda i:len(M[i]));chosen={};cache={}
 def info(i,j,mi,mj):
  if i>j:i,j,mi,mj=j,i,mj,mi
  key=(i,j,id(mi),id(mj))
  if key in cache:return cache[key]
  e=PI[tuple(k for k in range(4) if k not in (i,j))]
  ii=TP[i].index(e);jj=TP[j].index(e)
  need=mi[0][ii]+mj[0][jj]-x[e]-1
  if need<=0:return ((),())
  pins=[];req=[]
  if mi[2] is not None:
   R=[v for v in mi[3][ii] if v[j]==0]
   if len(R)<need:cache[key]=None;return None
   pins.append((i,j))
  if mj[2] is not None:
   Q=[v for v in mj[3][jj] if v[i]==0]
   if len(Q)<need:cache[key]=None;return None
   pins.append((j,i))
  if mi[2] is not None and mj[2] is not None:
   opts=Counter(sub(a,b) for a in R for b in Q)
   V={v for v in mi[2] if v[j]==0};W={v for v in mj[2] if v[i]==0}
   # Since the required overlap pins both missing coordinates, the two
   # exposed left slices must agree in the actual placement.
   opts=tuple(z for z,k in opts.items() if k>=need and V=={add(v,z) for v in W})
   if not opts:cache[key]=None;return None
   req.append((i,j,opts))
  cache[key]=(tuple(pins),tuple(req));return cache[key]
 def tuples(k,pins,req):
  if k==4:
   yield tuple(chosen[i] for i in range(4)),pins,req;return
  i=order[k]
  for mi in M[i]:
   pp=list(pins);rr=list(req);ok=True
   for j,mj in chosen.items():
    c=info(i,j,mi,mj)
    if c is None:ok=False;break
    pp.extend(c[0]);rr.extend(c[1])
   if ok:
    chosen[i]=mi;yield from tuples(k+1,pp,rr);del chosen[i]
 for tup,pairpins,req in tuples(0,[],[]):
  # A disconnected (2,2,2;6) face is exactly two minimal honeycombs.
  # For min-honeycomb copies each shared pair-right identifies the
  # fourth-right of both centers. Distinct centers are nonprivate.
  # A single component contributes at most one right per pair support.
  mult=[1 if t[0]==(1,1,1) and t[1]==3 and t[2] is not None else
        2 if t[0]==(2,2,2) and t[1]==6 and t[2] is None and ROW2W>=18 and ROW2N>=15 else 0 for t in tup]
  cq=[0]*4
  for i,j in combinations(range(4),2):
   if not mult[i] or not mult[j]:continue
   e=PI[tuple(k for k in range(4) if k not in (i,j))]
   need=mult[i]+mult[j]-x[e]-1
   if need>0:cq[i]=max(cq[i],need);cq[j]=max(cq[j],need)
  if sum(cq)>C-A:continue
  known=[i for i in range(4) if tup[i][2] is not None]
  for req,pins,disjoint in exact_overlaps(tup,known,req,pairpins):
   adj=defaultdict(list)
   for i,j,d in req:adj[i].append((j,d));adj[j].append((i,neg(d)))
   left=set(known);fixedM=None;minM=0;components=[];valid=True;distinct_q=0;geometry=[];excounts=Counter()
   while left and valid:
    root=min(left);delta={root:(0,0,0,0)};stack=[root]
    while stack and valid:
     i=stack.pop()
     for j,d in adj[i]:
      v=add(delta[i],d)
      if j in delta:
       if delta[j]!=v:valid=False;break
      else:delta[j]=v;stack.append(j)
    if not valid:break
    left-=delta.keys();lower=tuple(max(-d[k]+int((i,k) in disjoint) for i,d in delta.items()) for k in range(4))
    z={}
    for i,d in delta.items():
     for k in {i}|pins[i]:
      if k in z and z[k]!=-d[k]:valid=False;break
      z[k]=-d[k]
    if not valid or any(v<lower[k] for k,v in z.items()):valid=False;break
    lo=tuple(z.get(k,lower[k]) for k in range(4))
    m=sum(tup[root][2][0])+sum(lo)
    if len(z)==4:
     if fixedM is not None and fixedM!=m:valid=False;break
     fixedM=m
    minM=max(minM,m)
    # Place known faces in this component with common translate omitted.
    U=set(add(v,delta[i]) for i in delta for v in tup[i][2])
    actual=defaultdict(set)
    for v in U:
     for j in range(4):actual[add(v,S4[j])].add(j)
    exposed={}
    for i,d in delta.items():
     for v,J in tup[i][4]:
      w=add(v,d)
      if actual[w]!=set(J):valid=False;break
      exposed[w]=J
    if not valid:break
    if sum(len(J)>=2 for J in exposed.values())>=len(U):valid=False;break
    nonprivate=[v for v in U if all(len(actual[add(v,s)])>=2 for s in S4)]
    if len(nonprivate)>C-A:valid=False;break
    distinct_q+=sum(all(v[j]+lo[j]>0 for j in known if j not in delta) for v in nonprivate)
    if distinct_q>C-A:valid=False;break
    components.append((delta,z,lower))
    excounts.update(J for J in exposed.values() if len(J)>=2)
    geometry.append((U,exposed,{i:{add(v,d) for v in tup[i][2]} for i,d in delta.items()},lo,z))
   if not valid or fixedM is not None and fixedM<minM:continue
   caps={P[e]:1+x[e] for e in range(6)}
   caps.update({T[i]:2+y[i] for i in range(4)})
   if any(excounts[J]>cap for J,cap in caps.items()):continue
   H=sum(caps.values())-sum(excounts.values())
   nmax=(72+2*A+3*B+4*C)//3
   # Known faces in different overlap components are disjoint; their
   # exposed rights are disjoint as well. Interior sites cannot coincide
   # with known boundary sites. Sum boundary bounds and take maximum
   # interior bound (interior sets across components may coincide).
   qbd=0;qin=0;nbd=0;nin=0
   forced=[]
   for U,exposed,faces,lo,pins_fixed in geometry:
    z=force_bounds(U,exposed,faces,lo,H,nmax,C-A)
    if z is None:valid=False;break
    qbd+=z[0];qin=max(qin,z[1]);nbd+=z[2];nin=max(nin,z[3]);forced.append((z[4],z[5],pins_fixed,lo))
    if qbd+qin>C-A or nbd+nin>nmax:valid=False;break
   if not valid:continue
   for (q0,i0,z0,l0),(q1,i1,z1,l1) in combinations(forced,2):
    qin=max(qin,union_lower(q0,q1,z0,z1,l0,l1));nin=max(nin,union_lower(i0,i1,z0,z1,l0,l1))
   if qbd+qin>C-A or nbd+nin>nmax:continue
   # If the total deficit is fixed, all known faces have bounded placements.
   # Enumerate their common translations exactly and use the maximum allowed
   # number of occupied sites (all unknown-face/interior sites may be present).
   if fixedM is not None:
    if fixedM<0:continue
    nmin=24+A+B+C
    if comb(fixedM+3,3)<nmin:continue
    if fixedM<=12:
     placements=[]
     for delta,z,low in components:
      root=min(delta);base=sum(tup[root][2][0]); free=[k for k in range(4) if k not in z]
      v0=tuple(z.get(k,low[k]) for k in range(4)); rem=fixedM-base-sum(v0)
      if rem<0 or (not free and rem):valid=False;break
      L=[]
      for zz in comp(rem,len(free)) if free else [()]:
       v=list(v0)
       for k,a in zip(free,zz):v[k]+=a
       L.append({i:tuple(sorted(add(add(w,delta[i]),v) for w in tup[i][2])) for i in delta})
      placements.append(L)
     if not valid:continue
     for plc in product(*placements):
      F={i:set(W) for d in plc for i,W in d.items()};U=set().union(*F.values()) if F else set()
      if any({w for w in U if w[i]==0}!=W for i,W in F.items()):continue
      allowed=sum(all(v[i]!=0 or v in W for i,W in F.items()) for v in comp(fixedM,4))
      if allowed<nmin:continue
      # all known face vertices and their exposed neighborhoods exact
      actual=defaultdict(set)
      for v in U:
       for j in range(4):actual[add(v,S4[j])].add(j)
      q=sum(all(len(actual[add(v,s)])>=2 for s in S4) for v in U)
      if q>C-A:continue
      return True,(tuple((t[0],t[1],t[2] is not None) for t in tup),fixedM,allowed)
     continue
   return True,(tuple((t[0],t[1],t[2] is not None) for t in tup),fixedM,None)
 return False,None

from itertools import permutations
VERTPERM=list(permutations(range(4)))
PERM=[tuple(PI[tuple(sorted((p[i],p[j])))] for i,j in P) for p in VERTPERM]
def canonx(x):return x==min(tuple(x[e] for e in p) for p in PERM)

def scan(limit,start=8):
 count=Counter(); survivors=[]
 for L in range(start,limit+1):
  for A in range(L//2+1):
   if len(sys.argv)>9 and A!=int(sys.argv[9]):continue
   print('start',L,A,flush=True)
   for B in range(L-2*A+1):
    C=L-A-B
    if C<A or A+B<4:continue
    for x in comp(A,6):
     if not canonx(x):continue
     aut=[p for p,pe in zip(VERTPERM,PERM) if tuple(x[e] for e in pe)==x]
     for y in comp(B,4):
      orb={tuple(y[i] for i in p) for p in aut}
      if y!=min(orb):continue
      if any(sum(x[e] for e in TP[i])+2*y[i]<2 for i in range(4)):continue
      count[L]+=len(orb)
      ok,why=feasible(x,y,A,B,C)
      if ok:survivors.extend((L,A,B,C,x,yy,why) for yy in sorted(orb));print('survivor',survivors[-1], 'orbit',len(orb),flush=True)
  print('L',L,'tested',count[L],'survivors',sum(t[0]==L for t in survivors),flush=True)
 return count,survivors

if __name__=='__main__':
 ROWW=int(sys.argv[4]);ROW2W=int(sys.argv[5]);ROW2N=int(sys.argv[6]); IDX=defaultdict(set)
 for path in sys.argv[1:4]:
  for line in open(path):
   n,r0,r1,r2,b,*coords=map(int,line.split()); W=tuple(tuple(coords[j:j+3]) for j in range(0,len(coords),3)); assert len(W)==n; IDX[((r0,r1,r2),b)].add(W)
 print('library records',sum(map(len,IDX.values())),flush=True)
 count,survivors=scan(int(sys.argv[7]),int(sys.argv[8]) if len(sys.argv)>8 else 8)
