#!/usr/bin/env python3
"""Exact necessary-profile checker for small W5 tetrahedral faces.
No solver or floating point. Unknown large triangular shapes are allowed.
Usage: python3 w5_faces125.py triangle_records.txt 14
"""
from collections import Counter, defaultdict
from itertools import combinations, product, permutations
from functools import lru_cache
from math import comb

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

# A mode is (pair counts, triple count, left deficits, degree2-right sets,
# all exposed right supports). None for geometric data permits unknown shapes.
def liftmode(i,r,t,W):
 if W is None:return (r,t,None,None,None)
 left=tuple(tuple(0 if k==i else v[T[i].index(k)] for k in range(4)) for v in W)
 R=defaultdict(set)
 for u in left:
  for j in T[i]:R[add(u,S4[j])].add(j)
 pair=tuple(tuple(sorted(v for v,J in R.items() if J==set(P[e]))) for e in TP[i])
 return (r,t,left,pair,tuple(sorted((v,tuple(sorted(J))) for v,J in R.items())))

@lru_cache(None)
def modes(i,xx,y):
 out=[]
 for r,t,W in LIB:
  if t<=2+y and all(a<=b+1 for a,b in zip(r,xx)):
   out.append(liftmode(i,r,t,W))
 # Keep an unrestricted mode for every larger n consistent with incidence.
 for r in product(*(range(1,z+2) for z in xx)):
  a=sum(r)
  for b in range(2,3+y):
   if (a,b) in {(3,2),(4,2),(3,4)}:continue
   if max(13,a+b+1) <= (2*a+3*b)//2:
    out.append(liftmode(i,r,b,None))
 return out

def feasible(x,y,A,B,C):
 M=[modes(i,tuple(x[e] for e in TP[i]),y[i]) for i in range(4)]
 if not all(M):return False,None
 for tup in product(*M):
  known=[i for i in range(4) if tup[i][2] is not None]
  req=[]; pins=defaultdict(set); bad=False
  for i,j in P:
   e=PI[tuple(k for k in range(4) if k not in (i,j))]
   ii=TP[i].index(e);jj=TP[j].index(e)
   ri=tup[i][0][ii];rj=tup[j][0][jj];need=ri+rj-x[e]-1
   if need<=0:continue
   if i in known:
    R=[v for v in tup[i][3][ii] if v[j]==0]
    if len(R)<need:bad=True;break
    pins[i].add(j)
   if j in known:
    Q=[v for v in tup[j][3][jj] if v[i]==0]
    if len(Q)<need:bad=True;break
    pins[j].add(i)
   if i in known and j in known:
    # g_j - g_i = r_i - r_j. Need distinct common rights.
    opts=Counter(sub(a,b) for a in R for b in Q)
    opts=tuple(z for z,k in opts.items() if k>=need)
    if not opts:bad=True;break
    req.append((i,j,opts))
  if bad:continue
  for choice in product(*(opts for i,j,opts in req)):
   adj=defaultdict(list)
   for (i,j,_),d in zip(req,choice):adj[i].append((j,d));adj[j].append((i,neg(d)))
   left=set(known);fixedM=None;minM=0;components=[];valid=True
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
    left-=delta.keys();lower=tuple(max(-d[k] for d in delta.values()) for k in range(4))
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
    q=sum(all(len(actual[add(v,s)])>=2 for s in S4) for v in U)
    if q>C-A:valid=False;break
    components.append((delta,z,lower))
   if not valid or fixedM is not None and fixedM<minM:continue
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
      actual=defaultdict(set)
      for v in U:
       for j in range(4):actual[add(v,S4[j])].add(j)
      q=sum(all(len(actual[add(v,s)])>=2 for s in S4) for v in U)
      if q>C-A:continue
      return True,(tuple((t[0],t[1],t[2] is not None) for t in tup),fixedM,allowed)
     continue
   return True,(tuple((t[0],t[1],t[2] is not None) for t in tup),fixedM,None)
 return False,None

PERM=[tuple(PI[tuple(sorted((p[i],p[j])))] for i,j in P) for p in permutations(range(4))]
def canonx(x):return x==min(tuple(x[e] for e in p) for p in PERM)

def scan(limit):
 count=Counter(); survivors=[]
 for L in range(8,limit+1):
  for A in range(L//2+1):
   for B in range(L-2*A+1):
    C=L-A-B
    if C<A or A+B<4:continue
    for x in comp(A,6):
     if not canonx(x):continue
     for y in comp(B,4):
      if any(sum(x[e] for e in TP[i])+2*y[i]<2 for i in range(4)):continue
      count[L]+=1
      ok,why=feasible(x,y,A,B,C)
      if ok:survivors.append((L,A,B,C,x,y,why));print('survivor',survivors[-1],flush=True)
  print('L',L,'tested',count[L],'survivors',sum(t[0]==L for t in survivors),flush=True)
 return count,survivors

if __name__=='__main__':
 import sys
 LIB=[]
 for line in open(sys.argv[1]):
  n,r0,r1,r2,b,*coords=map(int,line.split()); W=tuple(tuple(coords[j:j+3]) for j in range(0,len(coords),3)); assert len(W)==n; LIB.append(((r0,r1,r2),b,W))
 print('library records',len(LIB),flush=True)
 assert len(LIB)==1067
 count,survivors=scan(int(sys.argv[2]) if len(sys.argv)>2 else 14)
 expected={8:117,9:266,10:560,11:1100,12:2041,13:3605,14:6111}
 for L,n in count.items():
  if L in expected:assert n==expected[L],(L,n,expected[L])
 assert not any(t[0]<=13 for t in survivors)
 if 14 in count:assert sum(t[0]==14 for t in survivors)==6
