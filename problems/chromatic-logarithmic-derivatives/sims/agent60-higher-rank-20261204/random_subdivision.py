from functools import lru_cache
import itertools, math, random, json, time

def add(a,b):return (a[0]+b[0],a[1]+b[1],a[2]+b[2])
def mul(a,b):return (a[0]*b[0],a[1]*b[0]+a[0]*b[1],a[2]*b[0]+2*a[1]*b[1]+a[0]*b[2])
def div(a,b):
 c=(1/b[0],-b[1]/b[0]**2,2*b[1]**2/b[0]**3-b[2]/b[0]**2)
 return mul(a,c)

def canonical(l):
 d={};r=[]
 for x in l:
  if x not in d:d[x]=len(d)
  r.append(d[x])
 return tuple(r)
@lru_cache(None)
def join(a,b):
 p=list(range(len(a)))
 def find(x):
  while p[x]!=x:x=p[x]
  return x
 for labels in [a,b]:
  m={}
  for i,x in enumerate(labels):
   if x in m:p[find(i)]=find(m[x])
   else:m[x]=i
 return canonical([find(x) for x in range(len(p))])
@lru_cache(None)
def edgejoin(a,i,j):
 b=list(a);x=b[j];y=b[i]
 return canonical([y if k==x else k for k in b])

def prep(G):
 n=len(G);adj=[set(a) for a in G];active=set(range(n));bags=[];order=[]
 while active:
  def key(v):
   nb=adj[v];fill=sum(w not in adj[u] for u,w in itertools.combinations(nb,2))
   return (fill,len(nb),v)
  v=min(active,key=key);nb=set(adj[v]);bags.append(nb|{v});order.append(v)
  for u,w in itertools.combinations(nb,2):adj[u].add(w);adj[w].add(u)
  for u in nb:adj[u].remove(v)
  active.remove(v)
 pos={v:i for i,v in enumerate(order)};children=[[] for _ in bags]
 for i,B in enumerate(bags):
  nb=B-{order[i]}
  if nb:children[min(pos[v] for v in nb)].append(i)
 owned=set()
 def dfs(i,parent):
  B=bags[i];BB=tuple(sorted(B));E=[]
  for u,v in itertools.combinations(BB,2):
   if v in G[u] and (u,v) not in owned:owned.add((u,v));E.append((u,v))
  cs=[dfs(j,B) for j in children[i]]
  sep=tuple(sorted(B&parent)) if parent else ()
  return (BB,sep,E,cs)
 return max(map(len,bags))-1,dfs(n-1,None)

def random_regular(n,seed):
 rng=random.Random(seed)
 while True:
  s=list(range(n))*3;rng.shuffle(s);adj=[set() for _ in range(n)];ok=True
  for u,v in zip(s[::2],s[1::2]):
   if u==v or v in adj[u]:ok=False;break
   adj[u].add(v);adj[v].add(u)
  if not ok:continue
  seen={0};todo=[0]
  while todo:
   for v in adj[todo.pop()]:
    if v not in seen:seen.add(v);todo.append(v)
  if len(seen)==n:return adj

def edges(G):return [(u,v) for u,nb in enumerate(G) for v in sorted(nb) if u<v]

def evalZ(tree,L,y):
 q=(-y,-1.,0.);ONE=(1.,0.,0.)
 def go(tree):
  B,sep,E,children=tree;k=len(B);idx={v:i for i,v in enumerate(B)}
  dp={tuple(range(k)):ONE}
  for u,v in E:
   ell=L[(u,v)];d=((1+y)**ell-1,ell*(1+y)**(ell-1),ell*(ell-1)*(1+y)**(ell-2))
   w=div(q,d);new=dict(dp)
   for a,c in dp.items():
    z=edgejoin(a,idx[u],idx[v]);new[z]=add(new.get(z,(0.,0.,0.)),mul(c,w))
   dp=new
  for child in children:
   cB,csep,_,_=child;cdp=go(child);emb=[]
   for a,c in cdp.items():
    x=list(range(k)); reps={}
    for i,v in enumerate(csep):
     if a[i] not in reps:reps[a[i]]=idx[v]
     x[idx[v]]=reps[a[i]]
    emb.append((canonical(x),c))
   new={}
   for a,ca in dp.items():
    for b,cb in emb:
     c=join(a,b);new[c]=add(new.get(c,(0.,0.,0.)),mul(ca,cb))
   dp=new
  keep=[idx[v] for v in sep];new={}
  for a,c in dp.items():
   labels={a[i] for i in keep};gone=len(set(a)-labels);s=canonical([a[i] for i in keep])
   for _ in range(gone):c=mul(c,q)
   new[s]=add(new.get(s,(0.,0.,0.)),c)
  return new
 return go(tree)[()]

def curvature(tree,L,y):
 Z=evalZ(tree,L,y)
 if Z[0]==0:return float('nan')
 a=Z[2]/Z[0]-(Z[1]/Z[0])**2
 for ell in L.values():
  d=(1+y)**ell-1;d1=ell*(1+y)**(ell-1);d2=ell*(ell-1)*(1+y)**(ell-2)
  a+=d2/d-(d1/d)**2+1/y**2
 return a

def main():
 random.seed(40526);best=-1e9
 for n in [14,16,18,20,22,24,26,28,30]:
  for seed in range(50):
   G=random_regular(n,seed)
   width,tree=prep(G)
   if width>5:continue
   E=edges(G);r=len(E)-n+1;M=50+r-1
   if M<len(E):continue
   for rep in range(8):
    lengths=[M//len(E)]*len(E)
    for i in random.sample(range(len(E)),M%len(E)):lengths[i]+=1
    L=dict(zip(E,lengths))
    for y in [.15,.2,.25,.3,.4,.5,.65,.8,1.]:
     a=curvature(tree,L,y)
     if a>best:
      best=a;print('BEST',best,'n',n,'seed',seed,'rep',rep,'y',y,'width',width,flush=True)
     if a>.0001:
      print('WITNESS',json.dumps({'edges':E,'lengths':lengths,'y':y,'curvature':a}),flush=True);return
   if seed%10==0:print('DONE',n,seed,'best',best,'cache',join.cache_info(),flush=True)
if __name__=='__main__':main()
