"""Exact weighted comb separation on a supplied tree decomposition.
Integer edge weights use common denominator D. Returns minimum slack among
connected-tooth-compatible states; detects all violations at SEP points.
"""
from collections import defaultdict
from functools import lru_cache

INF=float('inf')
def put(tab,key,val):
 if val<tab.get(key,INF):tab[key]=val

def canon(h,labels,flags,c,p):
 ren={};nf=[];nl=[]
 for l in labels:
  if l==0:nl.append(0);continue
  if l not in ren:ren[l]=len(nf)+1;nf.append(flags[l-1])
  nl.append(ren[l])
 return h,tuple(nl),tuple(nf),c,p

EMPTY=((),(),(),0,0)

def introduce(tab,bag,v):
 j=sum(u<v for u in bag);out={}
 for (h,ls,fs,c,p),val in tab.items():
  for bit in (0,1):
   nh=h[:j]+(bit,)+h[j:];mask=1<<bit
   for l in range(len(fs)+2):
    if l==0:nf=fs
    elif l==len(fs)+1:nf=fs+(mask,)
    else:nf=fs[:l-1]+(fs[l-1]|mask,)+fs[l:]
    nl=ls[:j]+(l,)+ls[j:]
    put(out,canon(nh,nl,nf,c,p),val)
 return out,tuple(sorted(bag+(v,)))

def forget(tab,bag,v,D):
 j=bag.index(v);out={}
 for (h,ls,fs,c,p),val in tab.items():
  l=ls[j];nh=h[:j]+h[j+1:];nl=ls[:j]+ls[j+1:]
  if l and l not in nl:
   if fs[l-1]!=3:continue
   put(out,canon(nh,nl,fs,min(3,c+1),p^1),val-3*D)
  else:put(out,canon(nh,nl,fs,c,p),val)
 return out,bag[:j]+bag[j+1:]

def adjust(tab,bag,target,D):
 for v in set(bag)-set(target):tab,bag=forget(tab,bag,v,D)
 for v in set(target)-set(bag):tab,bag=introduce(tab,bag,v)
 assert bag==target
 return tab

def join(a,b):
 index=defaultdict(list)
 for (h,ls,fs,c,p),val in b.items():index[h,ls].append((fs,c,p,val))
 out={}
 for (h,ls,fs,c,p),val in a.items():
  for gs,d,q,w in index[h,ls]:
   key=h,ls,tuple(x|y for x,y in zip(fs,gs)),min(3,c+d),p^q
   put(out,key,val+w)
 return out

def solve(n,edges,D,bags,tree):
 bags=[tuple(sorted(b)) for b in bags];N=len(bags)
 parent=[-2]*N;parent[0]=-1;order=[0]
 for u in order:
  for v in tree[u]:
   if parent[v]==-2:parent[v]=u;order.append(v)
 assert len(order)==N
 depth=[0]*N
 for u in order[1:]:depth[u]=depth[parent[u]]+1
 assigned=[[] for _ in bags]
 for u,v,w in edges:
  a=min((i for i,b in enumerate(bags) if u in b and v in b),key=depth.__getitem__)
  assigned[a].append((bags[a].index(u),bags[a].index(v),w))
 tables={}
 for a in reversed(order):
  bag=bags[a];tab=None
  for child in tree[a]:
   if parent[child]!=a:continue
   ctab=adjust(tables.pop(child),bags[child],bag,D)
   tab=ctab if tab is None else join(tab,ctab)
  if tab is None:tab=adjust({EMPTY:0},(),bag,D)
  for i,j,w in assigned[a]:
   for key in tab:
    h,ls,*_=key
    tab[key]+=w*((h[i]!=h[j])+(ls[i]!=ls[j])*((ls[i]!=0)+(ls[j]!=0)))
  tables[a]=tab
 root=adjust(tables[0],bags[0],(),D)
 return root.get(((),(),(),3,1),INF)-D

def brute(n,edges,D):
 full=(1<<n)-1;cuts=[0]*(full+1)
 for s in range(full+1):cuts[s]=sum(w for u,v,w in edges if (s>>u^s>>v)&1)
 ans=INF
 for H in range(1,1<<(n-1)):
  mix=[s for s in range(1,full) if s&H and s&~H]
  opts=[[] for _ in range(n)]
  for s in mix:
   for i in range(n):
    if s>>i&1:opts[i].append(s)
  @lru_cache(None)
  def rec(left,k,p):
   if left.bit_count()<max(0,3-k)*2:return INF
   if not left:return 0 if k>=3 and p else INF
   b=left&-left;i=b.bit_length()-1
   best=rec(left^b,k,p)
   for T in opts[i]:
    if T&left==T:best=min(best,cuts[T]-3*D+rec(left^T,min(3,k+1),p^1))
   return best
  ans=min(ans,cuts[H]-D+rec(full,0,0))
 return ans

if __name__=='__main__':
 import networkx as nx,random
 r=random.Random(38455);count=0
 def td(n,edges):
  G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from((u,v) for u,v,w in edges)
  width,T=nx.algorithms.approximation.treewidth_min_fill_in(G)
  b=list(T.nodes());idx={x:i for i,x in enumerate(b)}
  return width,b,[[idx[v] for v in T.neighbors(u)] for u in b]
 def compare(n,E,D,b,t):
  got=solve(n,E,D,b,t);want=brute(n,E,D)
  assert min(got,0)==min(want,0),(n,got,want,E)
  return got,want
 for n in range(6,9):
  for trial in range(12):
   D=r.randint(1,4);W=defaultdict(int)
   for j in range(D):
    v=list(range(n))
    if j:
     for _ in range(r.randint(1,3)):
      k=r.randrange(n);v[k],v[(k+1)%n]=v[(k+1)%n],v[k]
    for u,v in zip(v,v[1:]+v[:1]):W[tuple(sorted((u,v)))]+=1
   E=[(*e,w) for e,w in W.items()];width,b,t=td(n,E)
   if width>3:continue
   compare(n,E,D,b,t);count+=1
 print('tour-mixture cases',count,'PASS')
 examples=[(6,[(0,1),(1,2),(2,0),(3,4),(4,5),(5,3)],[(0,3),(1,4),(2,5)]),
 (8,[(i,(i+1)%8) for i in range(8)],[(3,7),(2,6),(1,4),(0,5)]),
 (8,[(i,(i+1)%8) for i in range(8)],[(i,i+4) for i in range(4)])]
 for n,half,unit in examples:
  E=[(*e,1) for e in half]+[(*e,2) for e in unit];width,b,t=td(n,E)
  print('fractional',n,width,compare(n,E,2,b,t));count+=1
 n,half,unit=examples[0];tour=[0,1,2,5,4,3]
 for a,d in [(1,1),(2,1),(3,1),(5,1),(1,2),(7,3)]:
  W=defaultdict(int)
  for e in half:W[tuple(sorted(e))]+=a
  for e in unit:W[tuple(sorted(e))]+=2*a
  for u,v in zip(tour,tour[1:]+tour[:1]):W[tuple(sorted((u,v)))]+=2*d
  D=2*(a+d);E=[(*e,w) for e,w in W.items()];width,b,t=td(n,E)
  print('arbitrary rational',a,d,D,compare(n,E,D,b,t));count+=1
 print('total',count,'PASS')
