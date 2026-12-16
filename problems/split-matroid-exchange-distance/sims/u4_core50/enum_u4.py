#!/usr/bin/env python3
"""Finite graph enumeration for the four-singleton core, no SMT dependency.
Relabel X rows within equal singleton-count classes and singleton labels within
those holders. The exact filters are necessary for minimal counterexamples.
"""
import itertools as it
import functools as ft
import json,sys,time
from collections import Counter,defaultdict
from packing_u4 import check_graph

PATS=[(1,1,1,1),(2,1,1),(2,2),(3,1)]
def xholders(p):return tuple(i for i,s in enumerate(p) for _ in range(s))
def deg(n,s):return tuple(3-s.count(i) for i in range(n))
@ft.lru_cache(None)
def graphs(d):
 """All loopless multigraphs with prescribed degree sequence, multiplicity<=3.
 At first row, choose multiset of higher-index neighbors; decrement later degrees.
 """
 n=len(d)
 if not n:return ((),)
 res=[]
 for nb in it.combinations_with_replacement(range(1,n),d[0]):
  e=list(d[1:]);valid=True
  for j in nb:
   e[j-1]-=1
   if e[j-1]<0:valid=False;break
  if not valid:continue
  left=tuple((0,j,k) for j,k in sorted(Counter(nb).items()))
  for g in graphs(tuple(e)):res.append(left+tuple((i+1,j+1,k) for i,j,k in g))
 return tuple(res)

def repgraphs(d):
 gs=graphs(d); groups=[tuple(i for i,t in enumerate(d) if t==k) for k in range(4)]
 ps=[]
 for zz in it.product(*(it.permutations(a) for a in groups)):
  p=list(range(len(d)))
  for a,b in zip(groups,zz):
   for i,j in zip(a,b):p[i]=j
  ps.append(p)
 def image(g,p):return tuple(sorted((min(p[i],p[j]),max(p[i],p[j]),k) for i,j,k in g))
 seen=set();reps=[]
 for g in gs:
  if g in seen:continue
  reps.append(g)
  for p in ps:seen.add(image(g,p))
 assert len(seen)==len(gs)
 return reps

class G:
 def __init__(self,n,edges):
  self.n=n;self.edges=edges;self.adj=[0]*n;self.dup=0;self.double=[];self.mult={}
  for i,j,k in edges:
   self.adj[i]|=1<<j;self.adj[j]|=1<<i;self.mult[i,j]=k
   if k==3:self.dup|=(1<<i)|(1<<j)
   if k==2:self.double.append((i,j))
  self.doublespare=[];self.motifs=set()
  for i,j in self.double:
   a=self.adj[i]&~(1<<j);b=self.adj[j]&~(1<<i)
   self.doublespare.append((a,b))
   if a and b and a!=b:self.motifs.add(tuple(sorted((a.bit_length()-1,b.bit_length()-1))))
  self.trip=[]
  for t in it.combinations(range(n),3):
   mask=sum(1<<i for i in t)
   if all(not self.adj[i]&~mask for i in t):self.trip.append(mask)
  self.cuts=[]
  for mask in range(1,1<<(n-1)):
   v=[0,0]
   for i,j,k in edges:
    if (mask>>i&1)==(mask>>j&1):v[mask>>i&1]+=k
   self.cuts.append((sum(v),min(v)==0))
  self.nondup=n-self.dup.bit_count()
 def cases(self,other,allowed,otherO,ss):
  # For chosen O, every HH edge is same-blocker (M) or a two-sided B edge.
  # The M and B supports are matchings. A B edge must be a single edge with
  # both reverse O endpoints, and the opposite double-pair motif.
  # The singleton witnesses are checked separately via allowed masks.
  O=allowed;H=((1<<self.n)-1)^O
  o=O.bit_count();j=sum(O>>a&1 for a in ss)
  bound=4+4*o-2*j
  if self.nondup>min(10,bound):return
  equality=self.nondup==bound
  cap=0
  mandatory=[];choice=[];mm=0;bb=0;M=[];B=[]
  for i,k,m in self.edges:
   mask=(1<<i)|(1<<k)
   if (mask&O)==mask:cap+=m;continue
   if mask&O:continue
   same=bool(other.adj[i]>>k&1)
   distinct=m==1 and (mask&otherO)==mask and (i,k) in other.motifs
   if equality and not (self.dup&mask):same=same and m==2
   if not same and not distinct:return
   if same and distinct:choice.append((i,k,mask,m));continue
   if same:
    if mm&mask:return
    mm|=mask;M.append((i,k))
   else:
    if bb&mask:return
    bb|=mask;B.append((i,k))
  if len(B)>cap:return
  def choose(c,mm,bb):
   if c==len(choice):
    if equality and ((H&~self.dup)&~mm):return
    yield tuple(M),tuple(B);return
   i,k,mask,m=choice[c]
   if not mm&mask:
    M.append((i,k));yield from choose(c+1,mm|mask,bb);M.pop()
   if not bb&mask and len(B)<cap:
    B.append((i,k));yield from choose(c+1,mm,bb|mask);B.pop()
  yield from choose(0,mm,bb)
 def demand(self,targetO):
  # Parallel-label incidence injection, two labels must both map into the core.
  return sum(2+int(not a or bool(a&targetO))+int(not b or bool(b&targetO)) for a,b in self.doublespare)

@ft.lru_cache(None)
def graphobjs(d):return tuple(G(len(d),g) for g in graphs(d))

def submasks(mask):
 q=mask
 while True:
  yield q
  if not q:return
  q=(q-1)&mask

def search(n,pattern,stop_first=True):
 xh=xholders(pattern);dx=deg(n,xh);allmask=(1<<n)-1;stats=Counter();seen=set();canon=[]
 reps=repgraphs(dx);print('n',n,'pattern',pattern,'graphs',len(graphs(dx)),'reps',len(reps),flush=True)
 # For a fixed X singleton pattern, every Y literal singleton assignment differs
 # at each holder. Enumerate all (including redundancies within grouped X rows).
 # Group by Y degree vector to reuse graph generation.
 assignments=defaultdict(list)
 for yh in it.product(*(tuple(j for j in range(n) if j!=i) for i in xh)):
  dy=deg(n,yh)
  if min(dy)<0:continue
  assignments[dy].append(yh)
 for ix,g in enumerate(reps):
  X=G(n,g);xsing=sum(1<<i for i in set(xh));xmulti=sum(1<<i for i in set(xh) if xh.count(i)>1)
  for dy,assign in assignments.items():
   ymulti=sum(1<<i for i,d in enumerate(dy) if d<=1);ysing=sum(1<<i for i,d in enumerate(dy) if d<3)
   for Y in graphobjs(dy):
    stats['graph_pairs']+=1
    if X.dup&Y.dup:continue
    if any(t in Y.trip and not t&(xmulti|ymulti) for t in X.trip):continue
    # Duplicate pair X requires the same adjacency Y, and vice versa.
    if any(k==3 and not Y.adj[i]>>j&1 for i,j,k in X.edges):continue
    if any(k==3 and not X.adj[i]>>j&1 for i,j,k in Y.edges):continue
    # Cheap graph-only bound: a cut with no possible 4 singleton mismatches.
    if any(a+b+4 < (6 if p or q else 4) for (a,p),(b,q) in zip(X.cuts,Y.cuts)):continue
    stats['structural_pairs']+=1
    for yh in assign:
     # Graph cut bound for all split-exterior cuts (one-pure strengthening).
     if any(a+b+sum((mask>>i&1)!=(mask>>j&1) for i,j in zip(xh,yh)) < (6 if p or q else 4) for mask,((a,p),(b,q)) in enumerate(zip(X.cuts,Y.cuts),1)):continue
     stats['cut_assignments']+=1
     ax=sum(1<<i for i in set(xh) if any(i==u and Y.adj[i]>>v&1 for u,v in zip(xh,yh)))&~(X.dup|Y.dup)
     ay=sum(1<<i for i in set(yh) if any(i==v and X.adj[i]>>u&1 for u,v in zip(xh,yh)))&~(X.dup|Y.dup)
     # All O rows have at least one adjacent singleton donor.
     for ox in submasks(ax):
      jx=sum(ox>>i&1 for i in xh);oxn=ox.bit_count()
      if X.nondup>4+4*oxn-2*jx:continue
      if Y.demand(ox)>3*oxn-jx:continue
      for oy in submasks(ay):
       if (ox&oy)&~(xmulti|ymulti):continue
       jy=sum(oy>>i&1 for i in yh);oyn=oy.bit_count()
       if Y.nondup>4+4*oyn-2*jy:continue
       if X.demand(oy)>3*oyn-jy:continue
       for mx,bx in X.cases(Y,ox,oy,xh):
        for my,by in Y.cases(X,oy,ox,yh):
         model=dict(s=[list(xh),list(yh)],e=[list(X.edges),list(Y.edges)],o=[[i for i in range(n) if ox>>i&1],[i for i in range(n) if oy>>i&1]],m=[list(mx),list(my)],b=[list(bx),list(by)])
         stats['graph_models']+=1
         st,found=check_graph(model,n,stop_first)
         stats.update(st)
         if found:
          print('SURVIVOR',json.dumps(dict(model=model,found=found)),flush=True)
          if stop_first:return stats,found
  print('rep',ix+1,'/',len(reps),'stats',dict(stats),flush=True)
 return stats,None
if __name__=='__main__':
 n=int(sys.argv[1]);pat=tuple(map(int,sys.argv[2]));t=time.time();s,r=search(n,pat);print('FINAL',n,pat,'seconds',round(time.time()-t,3),'stats',dict(s),'survived',r is not None,flush=True)
