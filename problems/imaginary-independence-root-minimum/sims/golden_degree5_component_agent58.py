#!/usr/bin/env python3
# Exact degree-domain and component-profile exclusion. Requires numpy, networkx, g++.
# Run for r=11,12,13 and both modes K6,K6e (all six runs required).
import collections, functools, itertools, json, pathlib, subprocess, sys, tempfile
import networkx as nx
import numpy as np
R=int(sys.argv[1]) if len(sys.argv)>1 else 13
MODE=sys.argv[2] if len(sys.argv)>2 else 'K6'
assert R in (11,12,13) and MODE in ('K6','K6e')
W0,W1={13:((100000000,45145552,-39525858,-18577574),(100000000,64080299,-39465433,-26105143)),12:((100000000,3494048,-39888926,0),(10000000,211699,-3970963,209)),11:((100000000,-71343350,-38703234,33044718),(100000000,-67179308,-38969187,30033061))}[R]
D=[W0,W1]
for i in range(4):
 w=[0]*4;w[i]=100000000;D.extend([tuple(w),tuple(-x for x in w)])
for base in [W0,W1]:
 for i in range(4):
  for sign in (-1,1):
   for eps in (1000000,5000000,20000000):
    w=list(base);w[i]+=sign*eps;D.append(tuple(w))
D=list(dict.fromkeys(D))
if R==13 and MODE=='K6e':D=D[:16]
ALLOW={13:{(0,1,0),(0,1,1),(0,2,0),(1,0,0),(1,0,1),(1,1,0),(2,0,0)},12:{(0,1,0),(1,0,0),(1,0,1),(1,1,0)},11:{(0,1,0),(1,0,0)}}[R]
@functools.lru_cache(None)
def canon(k,code):
 es=list(itertools.combinations(range(k),2));e={p for j,p in enumerate(es) if code>>j&1}
 return min(sum((tuple(sorted((p[u],p[v]))) in e)<<j for j,(u,v) in enumerate(es)) for p in itertools.permutations(range(k)))
@functools.lru_cache(None)
def cap(t):
 k,code=t;e={p for j,p in enumerate(itertools.combinations(range(k),2)) if code>>j&1}
 return 1+max(len(s) for j in range(k+1) for s in itertools.combinations(range(k),j) if all(p in e for p in itertools.combinations(s,2)))
def types(G):
 out=[]
 for v in G:
  p=list(G[v]); k=len(p);z=sum(G.has_edge(p[i],p[j])<<b for b,(i,j) in enumerate(itertools.combinations(range(k),2)))
  out.append((k,canon(k,z)))
 return out
def block(h):
 a=h[(5,1023)]//6;b=h[(5,511)]//4;c=(sum(v for t,v in h.items() if cap(t)==5)-6*b)//5
 assert h[(5,1023)]==6*a and h[(5,511)]==4*b and sum(v for t,v in h.items() if cap(t)==5)==6*b+5*c
 return a,b,c
def X(v):a,b,c,d=v;return(-d,a,b-3*d,c)
B=[[(1,0,0,0)]]
for d in range(1,R+1):B[0].append(tuple(a+b for a,b in zip(B[0][-1],X(B[0][-1]))))
for j in range(1,7):B.append([X(v) for v in B[j-1]])
core=tuple(60*x for x in B[0][R])
def dot(a,b):return sum(x*y for x,y in zip(a,b))
C0=np.array([dot(core,w) for w in D],dtype=np.int64)
assert (26-R)*64*60*4*max(abs(x) for w in D for x in w)*max(abs(x) for v in B for a in v for x in a)<2**62
TMP=tempfile.TemporaryDirectory();work=pathlib.Path(TMP.name);src=pathlib.Path(__file__).resolve().parent
for name in ('profile','graphs'):
 subprocess.run(['g++','-O3','-std=c++17',str(src/f'golden_degree5_{name}_agent58.cpp'),'-o',str(work/name)],check=True)
proc=subprocess.Popen([str(work/'profile')],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1);nodes=0;calls=0
@functools.lru_cache(None)
def support(t,w,d=-1,nd=()):
 global nodes,calls
 print(R,*t,d,int(bool(nd)),*w,*nd,file=proc.stdin,flush=True)
 s=proc.stdout.readline().split();nodes+=int(s[1]);calls+=1
 if s[0]=='INF':return 2**55
 return int(s[0])
@functools.lru_cache(None)
def table(t):return np.array([[support(t,w,d) for w in D] for d in range(R)],dtype=np.int64)
@functools.lru_cache(None)
def intervals(w):
 a=np.zeros((7,R,R),dtype=np.int64)
 for j in range(1,7):
  for l in range(R):
   for u in range(l,R):a[j,l,u]=min(60*dot(w,B[j][p]) for p in range(l,u+1))
 return a
M=np.stack([intervals(w) for w in D],axis=-1)
def graph(n,z):
 G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from(p for i,p in enumerate(itertools.combinations(range(n),2)) if z>>i&1);return G
def gc(G):return sum(G.has_edge(u,v)<<i for i,(u,v) in enumerate(itertools.combinations(range(len(G)),2)))
@functools.lru_cache(None)
def extend(t,num):
 k,code=t;old=list(itertools.combinations(range(k),2));new=list(itertools.combinations(range(k+num),2));z=sum(1<<new.index(p) for j,p in enumerate(old) if code>>j&1);return k+num,canon(k+num,z)
@functools.lru_cache(None)
def scores(t):return np.array([support(t,w) for w in D[:2]],dtype=np.int64)
def gen():
 K6=nx.complete_graph(6);cases=[];hcount=collections.defaultdict(set)
 for line in subprocess.check_output([str(work/'graphs'),str(20-R)],text=True).splitlines():
  g=graph(20-R,int(line));E=nx.disjoint_union(K6,g)
  if MODE=='K6':candidates=[((int(line),),E)]
  else:
   E.remove_edge(0,1);opts=[-1]+[i for i in range(6,26-R) if E.degree(i)<5];candidates=[]
   t=types(E);h0=collections.Counter(t);s0=C0[:2]+sum(n*scores(u) for u,n in h0.items())
   for x,y in itertools.combinations_with_replacement(opts,2):
    if x==y and x>=0 and E.degree(x)>3:continue
    h=h0.copy();s=s0.copy()
    change=collections.Counter([i for i in (x,y) if i>=0])
    if x>=0:change[0]+=1
    if y>=0:change[1]+=1
    for i,num in change.items():
     u=t[i];v=extend(u,num);h[u]-=1;h[v]+=1;s+=scores(v)-scores(u)
    if (s>0).any():continue
    h=+h;b=block(h)
    if b not in ALLOW or b[0]:continue
    F=E.copy()
    if x>=0:F.add_edge(0,x)
    if y>=0:F.add_edge(1,y)
    assert h==collections.Counter(types(F))
    candidates.append(((int(line),x,y),F))
  for key,F in candidates:
   h=collections.Counter(types(F));b=block(h)
   if b not in ALLOW or (MODE=='K6e' and b[0]):continue
   if any(dot(core,w)+sum(n*support(t,w) for t,n in h.items())>0 for w in D[:2]):continue
   hcount[b].add(tuple(sorted(h.items())));cases.append((key,F,b))
 print('initial graphs',len(cases),'histograms',{b:len(v) for b,v in hcount.items()},flush=True)
 expected={(13,'K6'):(158,{(1,0,0):142,(1,0,1):12,(1,1,0):3,(2,0,0):1}),(13,'K6e'):(16,{(0,1,0):10}),(12,'K6'):(2304,{(1,0,0):2078,(1,0,1):13}),(12,'K6e'):(6,{(0,1,0):6}),(11,'K6'):(536,{(1,0,0):426}),(11,'K6e'):(101,{(0,1,0):12})}
 assert (len(cases),{b:len(v) for b,v in hcount.items()})==expected[R,MODE]
 return cases

def root_filter(E):
 T=np.stack([table(t) for t in types(E)],axis=0);n=len(E);valid=np.ones((n,R),dtype=bool)
 while valid.any(axis=1).all():
  L=np.where(valid[:,:,None],T,2**55).min(axis=1)
  keep=valid&np.all(T+L.sum(axis=0)+C0-L[:,None,:]<=0,axis=2)
  if np.array_equal(keep,valid):break
  valid=keep
 return T,valid

def component_bound(G,P,T):
 # P with columns local vertex labels in G order
 a=np.zeros((len(P),len(D)),dtype=np.int64)
 for i in range(len(G)):a+=T[i,P[:,i],:]
 b=np.zeros_like(a);valid=np.ones(len(P),dtype=bool)
 for s in nx.enumerate_all_cliques(G):
  j=len(s);q=P[:,s];l=np.maximum(0,q.sum(axis=1,dtype=np.int16)-(j-1)*R);u=np.minimum(R-j,q.min(axis=1));valid&=l<=u;b+=M[j,np.minimum(l,u),u,:]
 assert valid.all();return np.maximum(a,b)

def profiles(G,T,dom,budget):
 n=len(G);P=[];S=[]
 # All vertices are symmetric in complete components; domains identical by filtering.
 if G.number_of_edges()==n*(n-1)//2:
  assert (dom==dom[0]).all();p=np.array(list(itertools.combinations_with_replacement(np.flatnonzero(dom[0]),n)),dtype=np.int16).reshape(-1,n)
  s=component_bound(G,p,T);ok=np.all(s<=budget,axis=1);return p[ok],s[ok]
 # Branch in smallest domains first; vectorized batches of prefixes, using exact local minima for the remainder.
 order=sorted(range(n),key=lambda i:(dom[i].sum(),-G.degree(i),i));mins=np.array([T[i,dom[i]].min(axis=0) for i in order]);suffix=np.zeros((n+1,len(D)),dtype=np.int64)
 for i in range(n-1,-1,-1):suffix[i]=suffix[i+1]+mins[i]
 def rec(p,score,j):
  if j==n:
   pp=p[:,np.argsort(order)];ss=component_bound(G,pp,T);ok=np.all(ss<=budget,axis=1);P.append(pp[ok]);S.append(ss[ok]);return
  i=order[j];ds=np.flatnonzero(dom[i]);q=np.repeat(p,len(ds),axis=0);z=np.tile(ds,len(p)).astype(np.int16);q=np.c_[q,z];sc=np.repeat(score,len(ds),axis=0)+T[i,z];ok=np.all(sc+suffix[j+1]<=budget,axis=1);q,sc=q[ok],sc[ok]
  for k in range(0,len(q),8192):rec(q[k:k+8192],sc[k:k+8192],j+1)
 rec(np.zeros((1,0),dtype=np.int16),np.zeros((1,len(D)),dtype=np.int64),0)
 if not P:return np.empty((0,n),dtype=np.int16),np.empty((0,len(D)),dtype=np.int64)
 return np.concatenate(P),np.concatenate(S)

def solve(E):
 T,dom=root_filter(E)
 if not dom.any(axis=1).all():return 0,'root'
 L=np.where(dom[:,:,None],T,2**55).min(axis=1);total=L.sum(axis=0)
 groups=[]
 for comp in sorted(nx.connected_components(E),key=lambda c:(len(c),min(c))):
  ids=sorted(comp);G=nx.convert_node_labels_to_integers(E.subgraph(ids),ordering='sorted');bud=-C0-total+L[ids].sum(axis=0)
  p,s=profiles(G,T[ids],dom[ids],bud)
  if not len(p):return 0,'profile'
  groups.append((p,s,G,ids))
 sizes=[len(g[0]) for g in groups]
 while True:
  ms=np.stack([s.min(axis=0) for p,s,G,ids in groups]);ts=ms.sum(axis=0)+C0
  if (ts>0).any():return 0,('sum',sizes)
  new=[];changed=False
  for i,(p,s,G,ids) in enumerate(groups):
   ok=np.all(s+ts-ms[i]<=0,axis=1)
   if not ok.any():return 0,('propagate',sizes)
   changed|=not ok.all();new.append((p[ok],s[ok],G,ids))
  groups=new
  if not changed:break
 return 1,([len(g[0]) for g in groups],sizes)

if __name__=='__main__':
 cases=gen();rem=[];counts=collections.Counter()
 for i,(z,E,b) in enumerate(cases):
  flag,why=solve(E);counts[b,flag]+=1
  if flag:rem.append(z)
  print('case',i,z,b,flag,why,'calls',calls,'nodes',nodes,flush=True)
 print('FINAL',counts,'resid',rem,flush=True)
 proc.stdin.close();assert proc.wait()==0
 assert not rem
 TMP.cleanup()
