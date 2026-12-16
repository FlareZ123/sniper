"""Additional necessary rank constraints; levels 4 and 5 extend the
immutable level-3 matrix.  Only exact Farkas certificates close leaves."""
from collections import defaultdict
from itertools import combinations
import numpy as np
from scipy.sparse import csr_matrix,hstack,vstack
import StrictSeedSixRank25 as base
import StrictSeedComponentRank73 as core


def matrix(line,level=4):
 if level<=3:return core.matrix(line,level)
 if level not in (4,5,6):raise ValueError(level)
 S,A,adj,caps,forb=base.parse_line(line)
 v,M,b,names=core.matrix(line,3);v=list(v);names=list(names);ix={x:i for i,x in enumerate(v)};rows=[];rhs=[];newnames=[]
 masks=[m for m in range(63) if A>>m&1];known={m for m in masks if S>>m&1};E,L,ED,IND,COMP=core.E,core.L,core.ED,core.IND,core.COMP
 ep=[x[1:] for x in v if x[0]=='e'];triangles=[x[1:] for x in v if x[0]=='t'];ep_set=set(ep)
 def allowed(s,t):return tuple(sorted((s,t))) in ep_set
 def ns(s):return ('n',s)
 def es(s,t):return ('e',*sorted((s,t)))
 def ts(a,b,c):return ('t',*sorted((a,b,c)))
 def var(k):
  if k not in ix:ix[k]=len(v);v.append(k)
  return ix[k]
 def add(d,bv=0,name=''):
  d={var(k):int(val) for k,val in d.items() if val}
  if d or bv<0:rows.append(d);rhs.append(int(bv));newnames.append(name)
 # The fixed link vertices have degree 3 in the base cone, hence need >=3
 # outside neighbors under the already-proved minimum-degree-six reduction.
 for a in range(6):
  add({ns(s):-1 for s in masks if s>>a&1},-3,f'fixed link minimum degree {a}')
 # Common-neighbor forest of each nonedge in L is itself nonempty (center).
 # The induced outside portion is a forest, and if a known mask is present
 # its number of components is at least one even when no vertex is marked.
 for a,c in combinations(range(6),2):
  if L[a]>>c&1:continue
  W={s for s in masks if s>>a&1 and s>>c&1}
  if W&known:
   row={ns(s):-1 for s in W}
   for s,t in ep:
    if s in W and t in W:row[es(s,t)]=1
   add(row,-1,f'nonempty outside forest {a},{c}')
 # If cap(s)=1 and cap(t)=1, an edge can occur only when both vertices
 # are present.  Base already has both inequalities.  Distinct triangles
 # are bounded by each edge even when a third type repeats, by its actual
 # finite capacity; this also handles repeated singleton/empty masks.
 from collections import Counter
 for tr in triangles:
  mult=Counter(tr)
  for i,j in ((0,1),(0,2),(1,2)):
   a,c=tr[i],tr[j];k=3-i-j;u=tr[k]
   cap=caps[u]-(u==a)-(u==c)
   if caps[u]>=6:continue
   pair_mult=sum(tuple(sorted((tr[h],tr[l])))==tuple(sorted((a,c))) for h,l in ((0,1),(0,2),(1,2)))
   add({ts(*tr):pair_mult,es(a,c):-max(0,cap)},0,f'repeated type triangle cap {tr},{a},{c}')
 # An edge xy of two known forced-adjacent mask types has exactly n_s*n_t
 # realizations. Its outside triangle count with any known distinct mask
 # u joined to both is at least n_s*n_t. Base includes this; tighten when
 # two types repeat and every internal edge of that small type joins every
 # vertex in the other type.  For type s with internal edges and t != s,
 # number of s,s,t triangles >= e_ss when t is known and forced.
 for s,t,u in triangles:
  if s==t!=u and u in known and not IND[s&u]:
   add({es(s,s):1,ts(s,t,u):-1},0,f'repeated forced triangle {s},{u}')
  if s!=t==u and s in known and not IND[s&t]:
   add({es(t,t):1,ts(s,t,u):-1},0,f'repeated forced triangle {s},{t}')
 # A stronger link-codegree incidence at the base edge a,c: if all common
 # outside types are known, the ordinary cover row is enough. Here use
 # that the common-neighbor graph is independent and each present type
 # with only one possible common neighbor type limits total cardinality.
 # No further constraints assumed for arbitrary multiplicity.
 def rank_basis(Q,order):
  # Restrict to base cone on Q and keep vertices touching Q, with original
  # types retained. Choose root component and pivot by the order on Q.
  restricted={s:s&Q for s in masks if s&Q}
  coords={}
  for s,r in restricted.items():
   groups=core.components(r);root=next(g for g in groups if g>>(next(a for a in order if r>>a&1))&1)
   for g in groups:
    for a in core.bits(g):coords[s,a]=None if g==root else ('c',s,g)
  def pivot(s,t):
   I=s&t&Q
   return next((a for a in order if I>>a&1),None)
  def diff(s,a,c):
   x=coords[s,a] if a is not None else None;y=coords[s,c] if c is not None else None
   return set() if x==y else {r for r in (x,y) if r is not None}
  usage=defaultdict(list);tag=(Q,tuple(order))
  def allocate(item,demand,resources):
   row={demand:1}
   for res in sorted(resources):
    z=('extra-rank',tag,item,res);row[z]=-1;usage[res].append(z)
   add(row,0,'extra pivot item '+str((tag,item)))
  for s,t in ep:
   if s not in restricted or t not in restricted:continue
   shared=s&t&Q
   if shared.bit_count()<2:continue
   p=pivot(s,t)
   for a in core.bits(shared):
    if a==p:continue
    allocate(('edge',s,t,a),es(s,t),diff(s,a,p)|diff(t,a,p))
  for s,t,u in triangles:
   if s not in restricted or t not in restricted or u not in restricted:continue
   p=pivot(s,t);q=pivot(t,u);r=pivot(u,s)
   resources=diff(s,p,r)|diff(t,q,p)|diff(u,r,q)
   for a,c,pc in ((s,t,p),(t,u,q),(u,s,r)):
    if pc is None:resources.add(es(a,c))
   allocate(('triangle',s,t,u),ts(s,t,u),resources)
  for res,zs in sorted(usage.items()):
   row={z:1 for z in zs};row[ns(res[1]) if res[0]=='c' else res]=-1
   add(row,0,'extra pivot cap '+str((tag,res)))
 if level>=5:
  for start in range(1,6):rank_basis(63,tuple((start+i)%6 for i in range(6)))
  for a in range(6):
   Q=63^(1<<a);rank_basis(Q,tuple(core.bits(Q)))
 if level>=6:
  for a,c in combinations(range(6),2):
   Q=63^(1<<a)^(1<<c);rank_basis(Q,tuple(core.bits(Q)))
  for Q in range(1,63):
   if Q.bit_count()==3:rank_basis(Q,tuple(core.bits(Q)))
 ni=len(v)-M.shape[1]
 if ni:M=hstack([M,csr_matrix((M.shape[0],ni))],format='csr')
 rr=[];cc=[];dd=[]
 for i,d in enumerate(rows):
  for j,w in sorted(d.items()):rr.append(i);cc.append(j);dd.append(w)
 K=csr_matrix((np.array(dd,dtype=np.int64),(rr,cc)),shape=(len(rows),len(v)))
 return v,vstack([M,K],format='csr'),np.r_[b,np.array(rhs,dtype=float)],names+newnames

if __name__=='__main__':
 import sys,time
 line=open(sys.argv[1]).read().splitlines()[int(sys.argv[2])]
 for level in (4,5,6):
  st=time.monotonic();v,M,b,names=matrix(line,level);c,status=core.cert_matrix(M,b);print(level,M.shape,status,len(c or []),round(time.monotonic()-st,3),flush=True)
