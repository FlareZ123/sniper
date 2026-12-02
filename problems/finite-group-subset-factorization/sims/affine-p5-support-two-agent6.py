#!/usr/bin/env python3
"""Exact small-plane certificate: four-point fibers and (3,2) projection supports."""
import itertools as it
from collections import Counter
p=5;V=list(it.product(range(p),repeat=2));I=(1,0,0,1)
add=lambda a,b:((a[0]+b[0])%p,(a[1]+b[1])%p)
sub=lambda a,b:((a[0]-b[0])%p,(a[1]-b[1])%p)
act=lambda a,v:((a[0]*v[0]+a[1]*v[1])%p,(a[2]*v[0]+a[3]*v[1])%p)
mm=lambda a,b:tuple((a[2*i]*b[j]+a[2*i+1]*b[2+j])%p for i in range(2) for j in range(2))
inv=lambda a:(a[3],-a[1]%p,-a[2]%p,a[0])
direction=lambda v:(0,1) if not v[0] else (1,v[1]*pow(v[0],-1,p)%p)
D=[(0,1)]+[(1,t) for t in range(p)]
def order(a):
 x=I
 for n in range(1,121):
  x=mm(x,a)
  if x==I:return n
 raise AssertionError(a)
Q={I}
while True:
 R=Q|{mm(a,b) for a in Q for b in [(0,1,4,0),(0,2,2,0)]}
 if R==Q:break
 Q=R
assert len(Q)==8
SL=[a for a in it.product(range(p),repeat=4) if (a[0]*a[3]-a[1]*a[2])%p==1]
H=[a for a in SL if all(mm(mm(a,q),inv(a)) in Q for q in Q)]
assert len(H)==24 and {order(a) for a in H}=={1,2,3,4,6}
def masks(ts):return sum(1<<D.index(d) for d in {direction(sub(a,b)) for a,b in it.permutations(ts,2)})
def packings(S,maxsize):
 diff={sub(a,b) for a,b in it.permutations(S,2)};result=[]
 def dfs(T,C):
  if len(T)>=5:result.append(tuple(T))
  if len(T)==maxsize:return
  for i,b in enumerate(C):dfs(T+[b],[c for c in C[i+1:] if sub(c,b) not in diff])
 dfs([(0,0)],[v for v in V if v!=(0,0) and v not in diff]);return result
# Every noncollinear four-set has a noncollinear triple; normalize it to a standard triangle.
reps=set()
for v in V:
 if v in [(0,0),(1,0),(0,1)]:continue
 S=[(0,0),(1,0),(0,1),v];can=[]
 for a,b,c in it.permutations(S,3):
  x,y=sub(b,a),sub(c,a);det=(x[0]*y[1]-x[1]*y[0])%p
  if not det:continue
  q=pow(det,-1,p)
  can.append(tuple(sorted(((q*(y[1]*(z[0]-a[0])-y[0]*(z[1]-a[1])))%p,(q*(-x[1]*(z[0]-a[0])+x[0]*(z[1]-a[1])))%p) for z in S)))
 reps.add(min(can))
reps.add(tuple((0,i) for i in range(4)));assert len(reps)==5
counts=[]
for S in sorted(reps):
 T=packings(S,6);n5=sum(len(t)==5 for t in T);n6=sum(len(t)==6 for t in T);mask=0
 for t in T:
  if len(t)==5:mask|=masks(t)
 assert n6==0 and mask!=63
 counts.append((n5,n6,mask));print('four-set',S,'n5',n5,'n6',n6,'direction-mask',mask)
assert [x[0] for x in counts]==[625,2,2,1,0]
# Noncollinear three-point fiber S, and two-point other fiber {0,r}.
S=[(0,0),(1,0),(0,1)];T0=packings(S,5);assert len(T0)==228
T=sorted({tuple(sorted(add(t,u) for t in ts)) for ts in T0 for u in V});assert len(T)==1140
index={ts:i for i,ts in enumerate(T)};Dmask=[masks(ts) for ts in T]
full=set(V);complements=[full-{add(s,t) for s in S for t in ts} for ts in T]
A=[(a,order(a)) for a in SL if order(a) in (2,3,4,6)]
assert Counter(n for a,n in A)=={2:1,3:20,4:30,6:20}
stat=Counter()
for r in V[1:]:
 U=[]
 for P in complements:
  # Pairing along the five-cycles of translation by r: paths have forced first edge.
  P=set(P);pairs=[];ok=True
  while P:
   x=next((x for x in P if sub(x,r) not in P),None)
   if x is None or add(x,r) not in P:ok=False;break
   pairs.append(x);P.remove(x);P.remove(add(x,r))
  U.append(tuple(pairs) if ok else None)
 for a,n in A:
  ai=inv(a);f=[index.get(tuple(sorted(act(ai,t) for t in u)),-1) if u is not None else -1 for u in U]
  good=[];mask=0
  for i in range(len(T)):
   j=i
   for _ in range(n):
    if j<0:break
    j=f[j]
   if j==i:good.append(i);mask|=Dmask[i]
  assert not good or mask!=63,(r,a,n,len(good))
  stat[(n,'replace' if good else 'none')]+=1
assert stat=={(2,'replace'):18,(2,'none'):6,(3,'none'):480,(4,'replace'):324,(4,'none'):396,(6,'none'):480}
print('PASS: all four-point fibers; all 1704 triangle/pair cases',sorted(stat.items()))
