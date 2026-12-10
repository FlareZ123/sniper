"""Component-resolved triangle-rank certificates for plain C6 strict seeds.
Uses A25's exact support census and necessary base inequalities, adds new
pivot-resource allocation constraints; a numerical LP only proposes a Farkas
certificate, accepted solely by exact integer replay.
"""
import os
os.environ['OPENBLAS_NUM_THREADS']='1';os.environ['OMP_NUM_THREADS']='1';os.environ['MKL_NUM_THREADS']='1'
from itertools import combinations
from collections import defaultdict
from fractions import Fraction
from math import lcm,gcd
from functools import reduce
import numpy as np
from scipy.sparse import csr_matrix,hstack,vstack
from scipy.optimize import linprog
import StrictSeedSixRank25 as base

E,L,ED,IND,COMP=base.data(0)

def bits(s):
 return [i for i in range(6) if s>>i&1]

def components(s):
 groups=[]
 while s:
  b=s&-s;fr=b
  while fr:
   i=(fr&-fr).bit_length()-1;fr&=fr-1
   new=L[i]&s&~b;b|=new;fr|=new
  groups.append(b);s&=~b
 return groups

GROUPS={s:components(s) for s in range(64)}
COORD={(s,a): (None if i==0 else ('c',s,c)) for s in range(1,64) for i,c in enumerate(GROUPS[s]) for a in bits(c)}

def diff_resources(s,a,b):
 """Resources of b_s(a)-b_s(b), where None is the zero root coordinate."""
 if a is None and b is None:return set()
 x=None if a is None else COORD[s,a];y=None if b is None else COORD[s,b]
 if x==y:return set()
 return {r for r in (x,y) if r is not None}

def edgekey(s,t):return ('e',*sorted((s,t)))

def pivot(s,t):
 j=s&t;return (j&-j).bit_length()-1 if j else None

def arc_marks(a,b):
 arcs=[]
 for step in (1,-1):
  x=a;ar=1<<a
  while x!=b:x=(x+step)%6;ar|=1<<x
  arcs.append(ar)
 return arcs

def strengthen(A,S,forbidden,caps,tri=True,mode=2):
 # mode 1: component ranks + arc forests; mode 2: actual-neighbor forest constraints too.
 v,M,b,names=base.make_lp(A,S,0,tri=tri,agg=True,forbidden=forbidden,caps=caps)
 v=list(v);names=list(names);ix={x:i for i,x in enumerate(v)};rows=[];rhs=[];newnames=[]
 masks=[m for m in range(64) if A>>m&1];known={m for m in masks if S>>m&1}
 ep=[x[1:] for x in v if x[0]=='e'];triangles=[x[1:] for x in v if x[0]=='t'];ep_set=set(ep)
 def allowed(s,t):return tuple(sorted((s,t))) in ep_set
 def forced(s,t):return not IND[s&t]
 def var(k):
  if k not in ix:ix[k]=len(v);v.append(k)
  return ix[k]
 def add(d,bv=0,name=''):
  d={var(k):int(val) for k,val in d.items() if val}
  if d or bv<0:rows.append(d);rhs.append(int(bv));newnames.append(name)
 def ns(s):return ('n',s)
 def es(s,t):return edgekey(s,t)
 def ts(a,b,c):return ('t',*sorted((a,b,c)))
 # Component-resolved pivot-resource allocation. Each independent residual
 # column must match a different basis row; group by mask/edge type.
 usage=defaultdict(list)
 def allocate(item,demand,resources):
  row={demand:1}
  for res in sorted(resources):
   z=('alloc',item,res);row[z]=-1;usage[res].append(z)
  add(row,0,'component allocation '+str(item))
 for s,t in ep:
  if not s or not t:continue
  shared=bits(s&t)
  if len(shared)<2:continue
  p=shared[0]
  for a in shared[1:]:
   resources=diff_resources(s,a,p)|diff_resources(t,a,p)
   allocate(('edge',s,t,a),es(s,t),resources)
 if tri:
  for s,t,u in triangles:
   if not s or not t or not u:continue
   p=pivot(s,t);q=pivot(t,u);r=pivot(u,s)
   resources=diff_resources(s,p,r)|diff_resources(t,q,p)|diff_resources(u,r,q)
   for a,c,pc in ((s,t,p),(t,u,q),(u,s,r)):
    if pc is None:resources.add(es(a,c))
   allocate(('triangle',s,t,u),ts(s,t,u),resources)
 for res,zs in sorted(usage.items()):
  row={z:1 for z in zs};cap=ns(res[1]) if res[0]=='c' else res
  row[cap]=-1;add(row,0,'component capacity '+str(res))
 # Arc-forest orientation: each tree contains at most one arc-completing
 # vertex, and orient toward it (or an arbitrary root). Aggregate orientations.
 for a,c in combinations(range(6),2):
  if L[a]>>c&1:continue
  W={s for s in masks if s>>a&1 and s>>c&1};arcs=arc_marks(a,c)
  mark={s for s in W if any(s&ar==ar for ar in arcs)}
  outgoing=defaultdict(list)
  for s,t in ep:
   if s not in W or t not in W:continue
   row={es(s,t):1}
   for q in sorted({s,t}-mark):
    z=('orient',a,c,s,t,q);outgoing[q].append(z);row[z]=-1
   add(row,0,f'arc forest edge {a},{c},{s},{t}')
  for s,zs in sorted(outgoing.items()):
   row={z:1 for z in zs};row[ns(s)]=-1;add(row,0,f'arc forest cap {a},{c},{s}')
 # Sum actual common-neighbor forest inequalities over each mask class.
 # Each triangle is counted once for each occurrence of the designated type
 # whose other two vertices satisfy the witness predicate.
 if mode>=2:
  def forest_actual(s,R,cond,guaranteed,name):
   row={ns(s):-(COMP[R]-(1 if R or guaranteed else 0))}
   for t in masks:
    if allowed(s,t) and cond(t):row[es(s,t)]=(2 if s==t else 1)*((t&R).bit_count()-1)
   for tr in triangles:
    cnt=sum(tr[i]==s and all(cond(tr[j]) for j in range(3) if j!=i) for i in range(3))
    if cnt:row[ts(*tr)]=cnt
   add(row,0,name)
  for s in masks:
   for a in range(6):
    if s>>a&1:continue
    R=s&L[a]
    # If a second missed nonadjacent link color exists, I3 supplies a common
    # outside neighbor (C6 nonadjacent pair has at most one link neighbor).
    guarantee=any(c!=a and not(s>>c&1) and not(L[a]>>c&1) for c in range(6))
    forest_actual(s,R,lambda t:bool(t>>a&1),guarantee,f'actual link forest {s},{a}')
   for t in sorted(known-{s}):
    R=s&t
    cond=lambda u: u!=t and forced(t,u) and allowed(t,u)
    guarantee=any(u in known and u!=s and cond(u) and forced(s,u) and allowed(s,u) for u in masks)
    forest_actual(s,R,cond,guarantee,f'actual outside forest {s},{t}')
 # Stack exact integer rows, maintaining deterministic order for replay.
 ni=len(v)-M.shape[1]
 if ni:M=hstack([M,csr_matrix((M.shape[0],ni))],format='csr')
 rr=[];cc=[];dd=[]
 for i,d in enumerate(rows):
  for j,w in sorted(d.items()):rr.append(i);cc.append(j);dd.append(w)
 K=csr_matrix((np.array(dd,dtype=np.int64),(rr,cc)),shape=(len(rows),len(v)))
 return v,vstack([M,K],format='csr'),np.r_[b,np.array(rhs,dtype=float)],names+newnames

def cert_matrix(M,b):
 # Numerical candidate only; exact integer arithmetic decides acceptance.
 K=vstack([-M.T,csr_matrix(b.reshape(1,-1))],format='csr')
 d=np.r_[np.zeros(M.shape[1]),[-1.]]
 r=linprog(np.ones(len(b)),A_ub=K,b_ub=d,bounds=(0,None),method='highs')
 if not r.success:return None,r.status
 ids=np.flatnonzero(r.x>1e-8)
 for D in (1000,100000,10000000):
  q=[Fraction(float(r.x[i])).limit_denominator(D) for i in ids]
  den=lcm(*(x.denominator for x in q));y=[x.numerator*(den//x.denominator) for x in q]
  g=reduce(gcd,y,0)
  if g==0:continue
  c=[(int(i),int(a//g)) for i,a in zip(ids,y) if a]
  if check_matrix(M,b,c):return c,0
 return None,9

def check_matrix(M,b,c):
 z=defaultdict(int);rhs=0;seen=set()
 if not c:return False
 for i,a in c:
  if type(i)!=int or type(a)!=int or not 0<=i<len(b) or a<0 or i in seen:return False
  seen.add(i)
  if b[i]!=int(b[i]):return False
  rhs+=a*int(b[i]);row=M.getrow(i)
  for j,w in zip(row.indices,row.data):
   if w!=int(w):return False
   z[int(j)]+=a*int(w)
 return rhs<0 and all(w>=0 for w in z.values())

def matrix(line,level):
 S,A,adj,caps,forb=base.parse_line(line)
 if level==0:return base.make_lp(A,S,0,tri=False,agg=True,forbidden=forb,caps=caps)
 if level==1:return strengthen(A,S,forb,caps,tri=False,mode=1)
 if level==2:return strengthen(A,S,forb,caps,tri=True,mode=1)
 if level==3:return strengthen(A,S,forb,caps,tri=True,mode=2)
 raise ValueError(level)

def propose(line,levels=(1,3)):
 for level in levels:
  v,M,b,names=matrix(line,level)
  c,status=cert_matrix(M,b)
  if c is not None:return level,c
 return None,None

if __name__=='__main__':
 import sys,time
 line=open(sys.argv[1]).read().splitlines()[int(sys.argv[2])]
 for level in (0,1,2,3):
  t=__import__('time').monotonic();v,M,b,names=matrix(line,level);c,status=cert_matrix(M,b);print(level,M.shape,status,len(c or []),round(__import__('time').monotonic()-t,3))
