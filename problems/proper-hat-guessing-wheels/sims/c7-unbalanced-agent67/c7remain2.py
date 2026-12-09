#!/usr/bin/env python3
import itertools as I, sys, pickle
from functools import lru_cache
Q=range(5);N=7;E=list(I.combinations(Q,2));
RECT_REPS=(51,85,204)
FIVE_REPS=(61,62,91,94,107,109,124,279,283,327,345,369,372,433,440,465,468,472,1166,2190)
def orbit(m):
 return {sum(1<<(4*p[j]+p[i] if tr else 4*p[i]+p[j]) for i,j in I.product(range(4),repeat=2) if m>>(4*i+j)&1) for p in I.permutations(range(4)) for tr in (0,1)}
RECT=set().union(*(orbit(m) for m in RECT_REPS))
FIVE=set().union(*(orbit(m) for m in FIVE_REPS))|{m for m in range(65536) if m.bit_count()==5 and any(m&v==v for v in RECT)}
assert len(RECT)==36 and len(FIVE)==1152

def v(i,a,c,b):return 1+((i%N*5+a)*5+c)*5+b
nv=N*125;cs=[];T={};
def new():
 global nv
 nv+=1;return nv
def add(*ls):
 if any(x is True for x in ls):return
 cs.append([x for x in ls if x is not False])
def neg(x):return not x if isinstance(x,bool) else -x
def threshold(lits,k):
 # exact threshold on small list
 z=new()
 for S in I.combinations(lits,k):add(z,*[-x for x in S])
 for S in I.combinations(lits,len(lits)-k+1):add(-z,*S)
 return z

def counter(lits,k):
 D={(0,0):True}
 for j,l in enumerate(lits,1):
  D[j,0]=True
  for r in range(1,min(k,j)+1):
   a=D.get((j-1,r),False);b=D.get((j-1,r-1),False);t=new();D[j,r]=t
   add(neg(a),t);add(-l,neg(b),t);add(-t,a,l);add(-t,a,b)
 return [D[len(lits),r] for r in range(1,k+1)]

@lru_cache(None)
def bdd(kind):
 def ok(m):
  k=m.bit_count()
  return k==4 and m in RECT or k==5 and m in FIVE or k==6
 layer=[int(ok(m)) for m in range(65536)];nodes={};desc={};k=2
 for j in reversed(range(16)):
  half=1<<j;nxt=[]
  for lo,hi in zip(layer[:half],layer[half:]):
   if lo==hi:nxt.append(lo);continue
   tag=(j,lo,hi)
   if tag not in nodes:nodes[tag]=k;desc[k]=tag;k+=1
   nxt.append(nodes[tag])
  layer=nxt
 return layer[0],desc

def add_bdd(i,b):
 root,D=bdd('good');p=[a for a in Q if a!=b];x=[v(i,a,c,b) for a,c in I.product(p,repeat=2)]
 z={k:new() for k in D}
 def V(k):return bool(k) if k<2 else z[k]
 for k,(j,lo,hi) in D.items():
  t=V(k);a=V(lo);c=V(hi);h=x[j]
  add(-t,h,a);add(t,h,neg(a));add(-t,-h,c);add(t,-h,neg(c))
 add(V(root))
 return x

@lru_cache(None)
def graph_bad(t):
 # exact overlap graph recurrence
 from overlap import graph,ind
 Tr=[]
 for g in range(1024):
  good=[s for s in range(32) if ind(g,s)];opts=[]
  for c in Q:
   elig=31^(1<<c);a=[s for s in good if s&~elig==0];opts.append([elig^s for s in a if all(s==u or s&u!=s for u in a)])
  Tr.append(set(map(graph,I.product(*opts))))
 assert sum(map(len,Tr))==67153
 K=[sum(1<<h for h in range(1024) if not g&h) for g in range(1024)]
 for j in range(t):
  nxt=[]
  for g in range(1024):
   x=0
   for h in Tr[g]:x|=K[h]
   nxt.append(x)
  K=nxt
 assert sum(x.bit_count() for x in K)=={1:344906,2:603096}[t]
 bad=[]
 for g,h in I.product(range(1024),repeat=2):
  if K[g]>>h&1:continue
  if all(K[g^(1<<i)]>>h&1 for i in range(10) if g>>i&1) and all(K[g]>>(h^(1<<i))&1 for i in range(10) if h>>i&1):bad.append((g,h))
 assert len(bad)=={1:840,2:1490}[t]
 return bad

def generate(case,graphs=True):
 for i,a,c in I.product(range(N),Q,Q):
  row=[v(i,a,c,b) for b in Q if b!=a and b!=c];add(*row)
  for x,y in I.combinations(row,2):add(-x,-y)
 for i in range(N):
  for a,b in I.product(Q,Q):
   if a==b:continue
   for side in ('L','R'):
    hs=[v(i,a,c,b) for c in Q if c!=b] if side=='L' else [v(i,c,a,b) for c in Q if c!=b]
    for k in (1,2,3):T[i,side,a,b,k]=threshold(hs,k)
 for i,a,b in I.product(range(N),Q,Q):
  if a==b:continue
  p=lambda k:T[i,'R',b,a,k];r=lambda k:T[(i+1)%N,'L',a,b,k]
  add(p(2),r(2));add(-p(2),-r(2))
 for i,side,a in I.product(range(N),('L','R'),Q):
  hs=[T[i,side,a,b,2] for b in Q if b!=a]
  for S in I.combinations(hs,3):add(*S);add(*[-x for x in S])
 for i in range(N):
  five=[]
  for b in Q:
   h=add_bdd(i,b);cnt=counter(h,6);five.append(cnt[4]);six=cnt[5]
   if 'rect' in sys.argv:
    for a,c in I.product(Q,Q):
     if b in (a,c):continue
     # every 4/5-hit mask in exact C7 domain having two heavy rows and columns
     # and >=3 heavy rectangle hits contains the whole rectangle.
     add(-T[i,'L',a,b,2],-T[i,'R',c,b,2],v(i,a,c,b),six)
  for x,y in I.combinations(five,2):add(x,y)
 for i,a,b,c in I.product(range(N),Q,Q,Q):
  if a==b or b==c:continue
  p=lambda k:T[(i-1)%N,'R',b,a,k];r=lambda k:T[(i+1)%N,'L',b,c,k]
  z=v(i,a,c,b)
  add(p(1),r(2),z);add(p(2),r(1),z)
  # balanced complementary triple cannot have its excluded endpoint pairs disjoint: two Petersen steps.
  for x,y in I.product(Q,Q):
   if x==a or y==c or len({a,x,c,y})!=4:continue
   add(z,p(2),r(2),-v(i-1,x,b,a),-v(i+1,b,y,c))
 # literal proper worlds
 for w in I.product(Q,repeat=N):
  if all(w[i]!=w[(i+1)%N] for i in range(N)):add(*(v(i,w[i-1],w[(i+1)%N],w[i]) for i in range(N)))
 # simultaneous prefix factorization at every center (all literal worlds).
 if 'factor' in sys.argv:
  for i,b in I.product(range(N),Q):
   F={}
   for side,a,z,t in I.product((-1,1),Q,Q,Q):
    if a==b or z==t:continue
    L=new();F[side,a,z,t]=L
    for u in Q:
     if u in (a,z):continue
     if side==-1:hs=[v(i-1,u,b,a),v(i-2,z,a,u),v(i-3,t,u,z)]
     else:hs=[v(i+1,b,u,a),v(i+2,a,z,u),v(i+3,u,t,z)]
     add(*hs,L)
   for a,c,z,t in I.product(Q,Q,Q,Q):
    if b in (a,c) or z==t:continue
    add(v(i,a,c,b),-F[-1,a,z,t],-F[1,c,t,z])
 # normalize unbalanced p=0,r=2, exact hits y
 ys={0,2} if case==0 else {2,3}
 for x in Q:
  if x!=0:add(-v(0,x,1,0))
 for y in Q:
  if y!=1:add(v(1,0,y,1) if y in ys else -v(1,0,y,1))
 # actual boundary overlap graphs, necessary by exact continuation theorem
 if graphs:
  G={}
  def gs(i,side,a,b):
   i%=N;key=(i,side,a,b)
   if key in G:return G[key]
   g=[new() for _ in E];G[key]=g
   for e,(c,d) in enumerate(E):
    for x in Q:
     if x in (a,c,d):continue
     if side=='L':hits=[v(i,x,b,a),v(i-1,c,a,x),v(i-1,d,a,x)]
     else:hits=[v(i,b,x,a),v(i+1,a,c,x),v(i+1,a,d,x)]
     add(*hits,g[e])
   return g
  def join(i,j,a,b,c=None):
   L=gs(i,'L',a,b if c is None else c);R=gs(j,'R',b,a if c is None else c)
   guard=[] if c is None else [v(i+1,a,b,c)]
   for g,h in graph_bad(2 if c is None else 1):add(*guard,*[-L[e] for e in range(10) if g>>e&1],*[-R[e] for e in range(10) if h>>e&1])
  for i,a,b in I.product(range(N),Q,Q):
   if a!=b:join(i,i+1,a,b)
  for i,a,b,c in I.product(range(N),Q,Q,Q):
   if c!=a and c!=b:join(i,i+2,a,b,c)
 if 'sparse' in sys.argv:
  # exact chosen sparse minimal subtrajectory for normalized unbalanced edge. 60 split states.
  B=set(Q)-{1}-ys
  states=[]
  for E0 in I.combinations(Q,2):
   C=set(Q)-set(E0)
   for H in I.combinations(sorted(C),2):
    for u in E0:
     w=next(x for x in E0 if x!=u);j=next(x for x in C if x not in H)
     cols={x:u for x in H};cols[j]=w
     states.append((set(E0),set(H),cols))
  assert len(states)==60
  opts=[{j:new() for j,(A,H,P) in enumerate(states) if t!=0 or A==B if t!=3 or 0 in H} for t in range(4)]
  for t,sel in enumerate(opts):
   add(*sel.values())
   for x,y in I.combinations(sel.values(),2):add(-x,-y)
  for j,z in opts[0].items():
   A,H,P=states[j]
   for c,u in P.items():add(-z,-v(2,1,c,u))
  for t in range(3):
   for j,z in opts[t].items():
    A,H,P=states[j]
    for k,w in opts[t+1].items():
     C,J,R=states[k]
     if C!=H:add(-z,-w);continue
     for c,b in R.items():add(-z,-w,-v(3+t,P[b],c,b))
  for j,z in opts[3].items():
   A,H,P=states[j]
   for c,u in P.items():
    if c!=0:add(-z,v(6,u,0,c))
  # actual losing dense reverse prefix from a=0 with b=1 fixed. R_t at each paired cut.
  # Start at a, process f6, then f5, f4, f3: corresponding sparse t=3,2,1,0.
  D={}
  for t in range(4):
   for u,c in I.product(Q,Q):
    if u!=c:D[t,u,c]=new()
  for u,c in I.product(Q,Q):
   if u==0 or u==c:continue
   add(v(6,c,0,u),D[0,u,c]) # a misses on every u by normalization
  for t in range(1,4):
   for u,b,c in I.product(Q,Q,Q):
    if u==b or b==c:continue
    add(-D[t-1,u,b],v(6-t,c,u,b),D[t,b,c])
  for t,sel in enumerate(opts):
   for j,z in sel.items():
    A,H,P=states[j]
    for c,u in P.items():add(-z,-D[3-t,c,u])

if __name__=='__main__':
 case=int(sys.argv[1]);generate(case,'nograph' not in sys.argv)
 out=f'c7remain{case}'+('_nog' if 'nograph' in sys.argv else '')+('_sparse' if 'sparse' in sys.argv else '')+('_rect' if 'rect' in sys.argv else '')+('_fact' if 'factor' in sys.argv else '')+'.cnf'
 with open(out,'w') as f:
  print('p cnf',nv,len(cs),file=f)
  for cl in cs:print(*cl,0,file=f)
 print(out,nv,len(cs),flush=True)
