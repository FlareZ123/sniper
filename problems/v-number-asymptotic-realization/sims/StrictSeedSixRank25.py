import numpy as np
from scipy.optimize import linprog
from scipy.sparse import lil_matrix,csr_matrix
from itertools import combinations
from fractions import Fraction
import sys

def data(typ=0):
 E=[(0,1),(0,5),(1,2),(2,3),(3,4),(4,5)] if typ!=1 else [(0,1),(0,4),(0,5),(1,2),(2,3),(3,4),(3,5)]
 L=[0]*6
 for a,b in E:L[a]|=1<<b;L[b]|=1<<a
 edges=[sum(bool(s>>a&1 and s>>b&1) for a,b in E) for s in range(64)]
 ind=[any(not (L[a]>>b&1) for a,b in combinations([i for i in range(6) if s>>i&1],2)) for s in range(64)]
 comps=[s.bit_count()-edges[s] for s in range(64)]
 return E,L,edges,ind,comps

def make_lp(A,S,typ=0,allsub=False,tri=True,forced_forest=True,forbidden=None,caps=None,agg=False):
 E,L,edges,ind,comps=data(typ)
 internal=21 if typ==2 else -1
 masks=[m for m in range(64) if A>>m&1]; known=set(m for m in masks if S>>m&1);N=len(masks)
 allowed=lambda s,t:edges[s&t]==0 and (s!=t or s.bit_count()<2 or s==internal) and not(internal>=0 and not(s&internal) and not(t&internal)) and (forbidden is None or tuple(sorted((s,t))) not in forbidden)
 forced=lambda s,t:not ind[s&t]
 v=[('n',s) for s in masks]
 ep=[]
 for i,s in enumerate(masks):
  for t in masks[i:]:
   if allowed(s,t): ep.append((s,t));v.append(('e',s,t))
 ep_set=set(ep)
 triples=[]
 if tri:
  # only distinct types for simplicity except small mask duplicate; allow repeats if eligible
  from itertools import combinations_with_replacement
  for a,b,c in combinations_with_replacement(masks,3):
   if ((a,b) in ep_set and (a,c) in ep_set and (b,c) in ep_set and not (a&b&c)):
    triples.append((a,b,c));v.append(('t',a,b,c))
 ix={x:i for i,x in enumerate(v)};rows=[];rhs=[];names=[]
 def add(d,bv=0,name=''):
  d={ix[k]:val for k,val in d.items() if val}
  if d or bv<0: rows.append(d);rhs.append(bv);names.append(name)
 def ns(s):return ('n',s)
 def es(s,t):return ('e',*sorted((s,t)))
 def ts(a,b,c):return ('t',*sorted((a,b,c)))
 def ec(s,cond):
  return {es(s,t):-(2 if s==t else 1) for t in masks if allowed(s,t) and cond(t)}
 def tcoef(d,subset):
  for a,b,c in triples:
   if a in subset and b in subset and c in subset:d[ts(a,b,c)]=1
 # n lower, and simple universal caps
 for s in masks:
  if s in known:add({ns(s):-1},-2 if s==internal else -1,f'present {s}')
  if s.bit_count()==0:add({ns(s):1},3,'empty cap')
  if s.bit_count()==1:add({ns(s):1},2,'singleton cap')
  if edges[s] and not ind[s]:add({ns(s):1},1,'adj pair cap')
  if caps and caps[s]<6:add({ns(s):1},caps[s],f'cap {s}')
  d=ec(s,lambda t:True);d[ns(s)]=6-s.bit_count();add(d,0,f'deg {s}')
  for c in range(6):
   if s>>c&1:
    d=ec(s,lambda t:t>>c&1);d[ns(s)]=2-(L[c]&s).bit_count();add(d,0,f'codeg {s},{c}')
  for a,c in combinations(range(6),2):
   if not ((s>>a&1) or (s>>c&1) or (L[a]>>c&1)):
    d=ec(s,lambda t:t>>a&1 and t>>c&1);d[ns(s)]=2-(L[a]&L[c]&s).bit_count();add(d,0,f'I3 {s},{a},{c}')
 for s,t in ep:
  if forced(s,t):
   if s!=t:
    if t in known:add({ns(s):2 if t==internal else 1,es(s,t):-1},0,f'force {s},{t}')
    if s in known:add({ns(t):2 if s==internal else 1,es(s,t):-1},0,f'force {t},{s}')
    if s in known and t in known:add({ns(s):2 if t==internal else 1,ns(t):2 if s==internal else 1,es(s,t):-1},2 if internal in (s,t) else 1,f'force product {s},{t}')
  if s.bit_count()<=1:add({es(s,t):1,ns(t):-(3 if s==0 else 2)},0,'small cap edge')
  if t.bit_count()<=1:add({es(s,t):1,ns(s):-(3 if t==0 else 2)},0,'small cap edge')
  if s==t:
   if s==internal:
    add({es(s,t):1,ns(s):-1},-1,'internal forest');add({es(s,t):-1},-1,'internal edge present')
   else:add({es(s,t):2,ns(s):-(2 if s==0 else 1)},0,'same small cap edge')
  if caps and s!=t:
   if caps[s]<6:add({es(s,t):1,ns(t):-caps[s]},0,f'edge cap {s},{t}')
   if caps[t]<6:add({es(s,t):1,ns(s):-caps[t]},0,f'edge cap {t},{s}')
  if tri and (s&t).bit_count()<2:
   d={es(s,t):2-(s&t).bit_count()}
   for a,b,c in triples:
    mult=sum((min(x,y),max(x,y))==(s,t) for x,y in [(a,b),(a,c),(b,c)])
    if mult:d[ts(a,b,c)]=-mult
   add(d,0,f'edge codeg {s},{t}')
 # each link edge and independent triple must be covered by at least one outside mask
 for a,c in E:add({ns(s):-1 for s in masks if s>>a&1 and s>>c&1},-1,'link edge cover')
 for a,c,g in combinations(range(6),3):
  if not (L[a]>>c&1 or L[a]>>g&1 or L[c]>>g&1):add({ns(s):-1 for s in masks if all(s>>i&1 for i in (a,c,g))},-1,'link triple cover')
 # Full or subset relative rank; empty masks can give separate components, so use comp=0 not -1 at s=0.
 # If no empty type, exact rank; if empty present and at least one known nonempty, and all types in subset,
 # forced adjacency connects all empties, allowing -1.
 subsets=[set(masks)]
 if allsub and N<=18:
  for u in range(1,1<<N):subsets.append(set(masks[i] for i in range(N) if u>>i&1))
 else:
  for a in range(6):subsets.append(set(s for s in masks if s>>a&1));subsets.append(set(s for s in masks if not(s>>a&1)))
  for a,c in combinations(range(6),2):subsets.append(set(s for s in masks if s>>a&1 and s>>c&1));subsets.append(set(s for s in masks if not(s>>a&1 or s>>c&1)))
 for subset in subsets:
  if not subset:continue
  d={ns(s):1-comps[s] if s or subset&known-{0} else 0 for s in subset}
  for s,t in ep:
   if s in subset and t in subset:d[es(s,t)]=(s&t).bit_count()-1
  if tri:tcoef(d,subset)
  add(d,0,'relative rank '+str(sorted(subset)))
  if agg and subset==set(masks):
   d={ns(s):3*(1-comps[s] if s or subset&known-{0} else 0) for s in subset}
   for s,t in ep:
    j=(s&t).bit_count();d[es(s,t)]=3*(j-1)+max(0,2-j)
   add(d,0,'aggregated triangle rank')
 # Pair-link forests
 for a,c in combinations(range(6),2):
  if L[a]>>c&1:continue
  R=L[a]&L[c];W=set(s for s in masks if s>>a&1 and s>>c&1)
  d={ns(s):(s&R).bit_count()-1 for s in W}
  for s,t in ep:
   if s in W and t in W:d[es(s,t)]=1
  # graph contains center and common link star; at most n(W) edges + attachments
  add(d,0,f'link pair forest {a},{c}')
 # Pair common-neighbor forests using forced common neighbor types and fixed link marks.
 if forced_forest:
  def forest(R,W,name):
   # if R nonempty or W contains a known type, nonempty graph
   c=1 if R or W&known else 0
   d={ns(s):(s&R).bit_count()-1 for s in W}
   for s,t in ep:
    if s in W and t in W:d[es(s,t)]=1
   add(d,comps[R]-c,name)
  for s in sorted(known):
   for a in range(6):
    R=s&L[a];W=set(t for t in masks if t!=s and t>>a&1 and forced(s,t))
    forest(R,W,f'link-outside forest {a},{s}')
  for s,t in combinations(sorted(known),2):
   R=s&t;W=set(u for u in masks if u not in (s,t) and forced(s,u) and forced(t,u))
   forest(R,W,f'outside pair forest {s},{t}')
 # Common witnesses with a fixed representative of each known type.
 for s in masks:
  for t in sorted(known-{s}):
   if not allowed(s,t):
    for c in range(6):
     if (s|t)>>c&1:continue
     d=ec(s,lambda u:bool(u>>c&1) and allowed(t,u));d[ns(s)]=2-(s&t&L[c]).bit_count();add(d,0,f'pair I3 {s},{t},{c}')
   elif forced(s,t):
    d=ec(s,lambda u:allowed(t,u));d[ns(s)]=2-(s&t).bit_count();add(d,0,f'forced edge local {s},{t}')
  for t,u in combinations(sorted(known-{s}),2):
   if allowed(s,t) or allowed(s,u) or allowed(t,u):continue
   d=ec(s,lambda w:allowed(t,w) and allowed(u,w));d[ns(s)]=2-(s&t&u).bit_count();add(d,0,f'triple I3 {s},{t},{u}')
 if tri:
  for a,b,c in triples:
   if internal>=0 and (a,b,c).count(internal)==2:
    u=next(x for x in (a,b,c) if x!=internal)
    if not(u&internal):
     add({ns(u):1,ts(a,b,c):-1},0,'fixed internal edge triangle')
     if u in known:add({es(internal,internal):1,ts(a,b,c):-1},0,'all internal edges triangle')
   # Distinct-type forced common vertex: all edges of the other pair lift.
   if a<b<c:
    for x,y,z in [(a,b,c),(a,c,b),(b,c,a)]:
     if z in known and forced(x,z) and forced(y,z):add({es(x,y):1,ts(x,y,z):-1},0,f'forced triangle {x},{y},{z}')
     if caps and caps[z]<6:add({ts(x,y,z):1,es(x,y):-caps[z]},0,f'triangle cap {x},{y},{z}')
 # constraints for all known required type pairs codegree: included via t already.
 # Need 3*t<=? no upper bound from rank covers.
 mat=lil_matrix((len(rows),len(v)),dtype=float)
 for i,r in enumerate(rows):
  for j,val in r.items():mat[i,j]=val
 return v,csr_matrix(mat),np.array(rhs,dtype=float),names

def solve(A,S,typ=0,**kw):
 v,M,b,names=make_lp(A,S,typ,**kw)
 r=linprog(np.zeros(len(v)),A_ub=M,b_ub=b,bounds=(0,None),method='highs')
 return r,v,M,b,names
def parse_line(line):
 a=line.split();S=int(a[0],16);A=int(a[1],16);masks=[m for m in range(64) if A>>m&1];adj={};caps={}
 for m,x in zip(masks,a[2:]):
  j,c=x.split(':');adj[m]=int(j,16);caps[m]=int(c)
 assert len(adj)==len(masks)
 forbidden={(s,t) for s in masks for t in masks if s<=t and not (adj[s]>>t&1)}
 return S,A,adj,caps,forbidden

def cert(A,S,typ,**kw):
 v,M,b,names=make_lp(A,S,typ,**kw)
 # Farkas: y >= 0, M.T y >= 0, b.y <= -1.
 from scipy.sparse import vstack
 K=vstack([-M.T,csr_matrix(b.reshape(1,-1))])
 d=np.r_[np.zeros(len(v)),[-1.]]
 r=linprog(np.ones(len(b)),A_ub=K,b_ub=d,bounds=(0,None),method='highs')
 if not r.success:return None,r.status,len(v),len(b)
 # All coefficients integral. Rationalize support, check exact (integer) certificate.
 from math import lcm,gcd
 from functools import reduce
 ids=np.flatnonzero(r.x>1e-8)
 for D in (1000,100000,10000000):
  q=[Fraction(float(r.x[i])).limit_denominator(D) for i in ids]
  den=lcm(*(x.denominator for x in q));y=[x.numerator*(den//x.denominator) for x in q]
  g=reduce(gcd,y,0)
  if g==0:continue
  y=[x//g for x in y]
  z={};rhs=0
  for i,a in zip(ids,y):
   i=int(i);a=int(a);assert a>=0 and b[i]==int(b[i]);rhs+=a*int(b[i]);row=M.getrow(i)
   for j,w in zip(row.indices,row.data):
    assert w==int(w),(i,w);z[j]=z.get(j,0)+a*int(w)
  if rhs<0 and all(w>=0 for w in z.values()):return [(int(i),int(a)) for i,a in zip(ids,y)],0,len(v),len(b)
 return None,9,len(v),len(b)
