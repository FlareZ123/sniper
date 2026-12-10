"""Exact four-pole transfer over adjacent-vertex-deletion seeds.
Run with: python fourpole_transfer53.py FOUR_DATA_DIR 76
NetworkX is used only for the finite 8-node boundary connectivity table.
Every polynomial coefficient is capped at two.
"""
from pathlib import Path
from itertools import permutations, product, combinations
from collections import defaultdict, Counter
from functools import lru_cache
import networkx as nx, sys
PARS=tuple(combinations(range(4),2)); DOU=(((0,1),(2,3)),((0,2),(1,3)),((0,3),(1,2)))
MATCH=((),)+tuple((p,) for p in PARS)+DOU
MIDX={m:i for i,m in enumerate(MATCH)}
ZERO=(0,);ONE=(1,)
def trim(a):
 while len(a)>1 and a[-1]==0:a.pop()
 return tuple(a)
@lru_cache(maxsize=400000)
def mul(a,b):
 if a==ZERO or b==ZERO:return ZERO
 p=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  if x:
   for j,y in enumerate(b):
    if y:p[i+j]=min(2,p[i+j]+x*y)
 return trim(p)
@lru_cache(maxsize=400000)
def add(a,b):
 if a==ZERO:return b
 if b==ZERO:return a
 return tuple(min(2,(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)) for i in range(max(len(a),len(b))))
@lru_cache(maxsize=200000)
def power(p):return min(2,sum(x for i,x in enumerate(p) if i>=4 and i&(i-1)==0))
@lru_cache(maxsize=200000)
def pairpower(a,b):return power(mul(a,b))
def canon_match(m):return tuple(sorted(tuple(sorted(p)) for p in m))
PERMS=tuple(permutations(range(4)))
MAPS=tuple(tuple(MIDX[canon_match(tuple((perm[i],perm[j]) for i,j in m))] for m in MATCH) for perm in PERMS)
# State = (internal count, same_left, same_right, tuple(10 polys)).
# Store a minimum-order seed witness for each oriented signature.
seeds={}; descriptions={}
for f in Path(sys.argv[1]).glob('*.txt'):
 for line in f.read_text().splitlines():
  a=line.split();q,n,u,v=map(int,a[:4]);ports=tuple(map(int,a[5].rstrip(',').split(',')))
  ps=(ONE,)+tuple(tuple(map(int,s.rstrip(',').split(','))) for s in a[7:]);assert len(ps)==10
  for perm,mp in zip(PERMS,MAPS):
   s=(q,ports[perm[0]]==ports[perm[1]],ports[perm[2]]==ports[perm[3]],tuple(ps[j] for j in mp))
   if s not in seeds or n-2<seeds[s]:seeds[s]=n-2;descriptions[s]=line,perm
print('oriented seeds',len(seeds),'zero',sum(s[0]==0 for s in seeds),Counter(seeds.values()),flush=True)
# External A0,A1,B2,B3 relabel to 0,1,2,3; internal links A2-B0,A3-B1.
TRANS=[]
for i,a in enumerate(MATCH):
 for j,b in enumerate(MATCH):
  es=list(a)+[(x+4,y+4) for x,y in b];vs=set(x for e in es for x in e)
  if any((u in vs)!=(v in vs) for u,v in [(2,4),(3,5)]):continue
  es += [(u,v) for u,v in [(2,4),(3,5)] if u in vs]
  g=nx.Graph();g.add_edges_from(es);out=[];bad=False
  for comp in nx.connected_components(g):
   ends=sorted(x for x in comp if g.degree(x)==1)
   if len(ends)!=2 or any(x not in (0,1,6,7) for x in ends):bad=True;break
   out.append(tuple(x if x<2 else x-4 for x in ends))
  if not bad:TRANS.append((i,j,MIDX[canon_match(out)]))
print('transitions',len(TRANS),flush=True)
@lru_cache(maxsize=300000)
def compose(A,B):
 q=A[0]+B[0]
 if q>1 or A[2] and B[1]:return None
 a,b=A[3],B[3];q+=pairpower(a[6],b[1])
 if q>1:return None
 out=[ZERO]*10
 for i,j,k in TRANS:
  if a[i]!=ZERO and b[j]!=ZERO:out[k]=add(out[k],mul(a[i],b[j]))
 return q,A[1],B[2],tuple(out)
@lru_cache(maxsize=100000)
def close(A,cross):
 q=A[0];a=A[3]
 p=((0,3),(1,2)) if cross else ((0,2),(1,3))
 for pair in p:q+=power(a[MIDX[(pair,)]])
 for d in DOU:
  if d!=p:q+=power(a[MIDX[d]])
 return min(2,q)
z0=[s for s in seeds if s[0]==0]
comp0=sum(not (a[2] and b[1]) and pairpower(a[3][6],b[3][1])<=1 for a,b in product(z0,z0))
print('compatible zero-pairs',comp0,flush=True)
maxn=int(sys.argv[2]) if len(sys.argv)>2 else 76
allowed=sorted(seeds,key=lambda s:(seeds[s],s))
by=defaultdict(dict)
for s,n in seeds.items():by[n][s,1]=(s,)
groups=defaultdict(list)
for t in allowed:groups[t[0],t[1],t[3][1]].append(t)
@lru_cache(maxsize=50000)
def compatible(q,same_right,right):
 return sorted((t for (r,sl,left),ts in groups.items() if q+r<=1 and not(same_right and sl) and q+r+pairpower(right,left)<=1 for t in ts),key=lambda t:seeds[t])
last=0;total=0
for n in range(2,maxn+1,2):
 if n not in by:continue
 states=by[n]
 if states:last=n
 total+=len(states)
 print('n',n,'states',len(states),'zero',sum(s[0]==0 for s,k in states),flush=True)
 for (s,k),seq in states.items():
  if k>=3 and not(s[1] and s[2]):
   for cross in (False,True):
    q=close(s,cross)
    if q<=1:
     print('FOUND',q,'n',n,'blocks',len(seq),'cross',cross,flush=True)
     for t in seq:print(descriptions[t],flush=True)
     sys.exit(1)
 for (s,k),seq in states.items():
  for t in compatible(s[0],s[2],s[3][6]):
   m=n+seeds[t]
   if m>maxn:break
   if s[0]+t[0]>1:continue
   if s[2] and t[1] or s[0]+t[0]+pairpower(s[3][6],t[3][1])>1:continue
   r=compose(s,t)
   if r is not None:by[m].setdefault((r,min(3,k+1)),seq+(t,))
 del by[n]
print('NO WITNESS through',maxn,'largest surviving representative order',last,'total states',total)
if maxn>=last+max(seeds.values()):
 print('Complete recursive chain exclusion: no larger surviving representative chain.')
else:
 print('Bounded result only.')
