import itertools,networkx as nx
from functools import lru_cache
N=22;M=20

def parts(n,lo=3):
 if not n:yield ();return
 for k in range(lo,n+1):
  for p in parts(n-k,k):yield (k,)+p

def graphs():
 for a in range(1,N):
  for b in range(a,N-a+1):
   for cs in parts(N-a-b):
    g=nx.disjoint_union_all([nx.path_graph(a),nx.path_graph(b),*[nx.cycle_graph(c) for c in cs]])
    assert len(g)==N and g.number_of_edges()==M
    yield g, (a,b),cs

@lru_cache(None)
def triples(a,b,bound):
 return [(c,r) for c in range(max(a,b)-1,min(a,b)+1) for r in range(a+b-c,min(4,c+2)+1) if 2**r-2**a-2**b+2**c<=bound and 2**(1+c)-2**a-2**b+2**(r-1)<=bound]

@lru_cache(None)
def triple_options(dims,bounds):
 lb=max(0,sum(sorted(dims)[1:])-4);hi=min(dims);opts=[]
 for t,tp in itertools.product(range(lb,hi+1),repeat=2):
  if t+tp<sum(dims)-4:continue
  ok=True
  for i,h in enumerate(dims):
   if h!=3:continue
   a,b=[dims[j] for j in range(3) if j!=i];r=tp+1;bound=bounds[i]
   if not a+b-t<=r<=min(4,t+2) or 2**r-2**a-2**b+2**t>bound or 2**(1+t)-2**a-2**b+2**tp>bound:ok=False;break
  if ok:opts.append((2**t-1,2**tp-1))
 return opts

def cases(g,enumerate_labels=False):
 es=sorted(tuple(sorted(e)) for e in g.edges);nb=[sum(1<<j for j in g[i]) for i in g];full=(1<<N)-1;idx={e:i for i,e in enumerate(es)}
 @lru_cache(None)
 def cliques(s):
  v=(s&-s);n=nb[v.bit_length()-1]&s;out=[v];z=n
  while z:
   if all((z^(1<<i))&~nb[i]==0 for i in range(N) if z>>i&1):out.append(z|v)
   z=(z-1)&n
  return out
 @lru_cache(None)
 def cover(s):return 0 if not s else 1+min(cover(s^t) for t in cliques(s))
 nons=[];cov=[];eligible=[];forces=[]
 for i,(u,v) in enumerate(es):
  non=full&~((1<<u)|(1<<v)|nb[u]|nb[v]);k=cover(non);nons.append(non);cov.append(k);eligible.append(k<=8)
  forces.append({idx[tuple(sorted((a,w)))] for a,b in [(u,v),(v,u)] for w in set(g[a])-{b}-set(g[b])})
 opts=[]
 for cc in nx.connected_components(g):
  eds=[i for i,(a,b) in enumerate(es) if a in cc];triangles=len(cc)==3 and len(eds)==3
  best={}
  for vs in itertools.product(*[(1,2,3) if eligible[i] else (1,2) for i in eds]):
   d=dict(zip(eds,vs));h=sum(1<<i for i in eds if d[i]==3)
   if any(d[j]!=1 for i in eds if d[i]==3 for j in forces[i]):continue
   up=2*sum(2**x-1 for x in vs)
   if triangles:
    ps=triple_options(vs,tuple(8-cov[i] for i in eds))
    if not ps:continue
    up-=min(a+b for a,b in ps)
   if up>best.get(h,(-1,None))[0]:best[h]=(up,vs)
  opts.append((eds,best))
 ub=sum(max(v[0] for v in x.values()) for _,x in opts)
 if ub<150:return ub,[],es,cov
 if not enumerate_labels:return ub,[True],es,cov
 rem=[sum(max(v[0] for v in x.values()) for _,x in opts[i:]) for i in range(len(opts)+1)]
 result=[]
 def rec(i,up,h,ds):
  if up+rem[i]<150:return
  if i==len(opts):result.append((h,up,ds));return
  eds,x=opts[i]
  for h1,(v,vs) in x.items():rec(i+1,up+v,h|h1,ds+list(zip(eds,vs)))
 rec(0,0,0,[])
 return ub,result,es,cov
if __name__=='__main__':
 import time
 start=time.time();total=0;surv=0;cs=0
 for g,ps,cyc in graphs():
  total+=1;ub,labels,es,cov=cases(g)
  if labels:
   print(ps,cyc,'ub',ub,'labels',len(labels),'cover',cov,flush=True);surv+=1;cs+=len(labels)
 print('total',total,'surv',surv,'cases',cs,'secs',time.time()-start)
