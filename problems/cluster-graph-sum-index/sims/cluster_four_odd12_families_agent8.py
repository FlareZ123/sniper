# Agent 8: reduce all 12-color ordinary cross palettes to rank <=2.
# Usage: python3 cluster_four_odd12_families_agent8.py spaces.txt > families.txt
from itertools import combinations
from math import gcd
from functools import reduce
from fractions import Fraction
import sys

def det(a,b):return a[0]*b[1]-a[1]*b[0]
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def mul(a,k):return (a[0]*k,a[1]*k)
def dot(a,b):return a[0]*b[0]+a[1]*b[1]

def feasible(P):
 low=Fraction(0); high=None
 for p,q in zip(P,P[1:]):
  a,b=sub(q,p)
  if b==0:
   if a<=0:return False
  elif b>0:low=max(low,Fraction(-a,b))
  else:
   h=Fraction(a,-b);high=h if high is None else min(high,h)
  if high is not None and low>=high:return False
 return True

def norm1(P):
 a=tuple(x-P[0] for x in P); g=reduce(gcd,a);return tuple(x//g for x in a)

def canon(P):
 P=tuple(sub(p,P[0]) for p in P);G=[sub(q,p) for p,q in zip(P,P[1:])];v=next((x for x in G if x!=(0,0)),None)
 if v is None:return None
 w=next((x for x in G if det(v,x)),None)
 if w is None:raise ValueError('rank one in canon')
 D=det(v,w);s=1 if D>0 else -1
 Q=tuple((s*det(p,w),s*det(v,p)) for p in P); g=reduce(gcd,(x for p in Q for x in p)); Q=tuple((a//g,b//g) for a,b in Q)
 return Q if feasible(Q) else None

def pads(P,extra=None):
 if extra is None:Q=tuple((x,0) for x in P);extra=(0,1)
 else:Q=P
 for i in range(len(Q)+1):
  p=canon(Q[:i]+(extra,)+Q[i:])
  if p is not None:yield p

rows=[]
for ln in open(sys.argv[1]):
 n,d,*a=map(int,ln.split());rows.append((n,d,tuple(tuple(a[j*d:(j+1)*d]) for j in range(n))))
full1={tuple(x[0] for x in P) for n,d,P in rows if n==12 and d==1}
full2={P for n,d,P in rows if n==12 and d==2}
patterns={tuple(x[0] for x in P) for n,d,P in rows if n<=11 and d==1}
rank1_11={p for p in patterns if len(p)==11};rank2_11=[P for n,d,P in rows if n==11 and d==2]
assert len(full1)==80 and len(full2)==230 and len(rank1_11)==16 and len(rank2_11)==33 and all(d<=2 for n,d,P in rows)
padded_rank1=set();padded_formal=set();scalar_anchors=set();maps=0;formal=0;special=0
for P in rank2_11:
 for T in patterns:
  for missing in range(-1,len(T)):
   J=[j for j in range(len(T)) if j!=missing]
   L=T[J[-1]]-T[J[0]]
   for I in combinations(range(11),len(J)):
    maps+=1
    p=P[I[0]];v=sub(P[I[-1]],p);rs=[]
    for i,j in zip(I[1:-1],J[1:-1]):
     r=sub(mul(sub(P[i],p),L),mul(v,T[j]-T[J[0]]))
     if r!=(0,0):rs.append(r)
    if not rs:
     assert missing>=0 and len(T)==9
     formal+=1
     q=add(mul(p,L),mul(v,T[missing]-T[J[0]]));Pscaled=tuple(mul(x,L) for x in P)
     padded_formal.update(pads(Pscaled,q))
    else:
     a,b=rs[0]
     if a*b>=0:continue
     g=gcd(a,b);z=(abs(b)//g,abs(a)//g)
     if any(dot(r,z)!=0 for r in rs[1:]):continue
     Q=tuple(dot(x,z) for x in P)
     if any(a>=b for a,b in zip(Q,Q[1:])):continue
     special+=1;scalar_anchors.add(norm1(Q))
for P in rank1_11|scalar_anchors:padded_rank1.update(pads(P))
all2=full2|padded_rank1|padded_formal
print('full1',len(full1),'full2',len(full2),'patterns',len(patterns),'map checks',maps,'formal',formal,'special',special,'scalar anchors',len(scalar_anchors),'new scalar anchors',len(scalar_anchors-rank1_11),'padded1',len(padded_rank1),'padded formal',len(padded_formal),'all rank2',len(all2),file=sys.stderr)
assert (maps,formal,special,len(scalar_anchors),len(padded_rank1),len(padded_formal),len(all2))==(170775,22,1394,25,420,12,650)
for P in sorted(full1):print(1,*P)
for P in sorted(all2):print(2,*(x for p in P for x in p))
