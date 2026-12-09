import itertools,networkx as nx,functools
from mu5deg2 import graphs,cases,N,M
BAD8={(1,1,1,2,2,2,4,4),(1,1,1,2,2,3,3,4),(1,1,1,2,3,3,3,3),(1,1,2,2,2,2,3,4),(1,1,2,2,2,3,3,3),(1,2,2,2,2,2,3,3)}
BAD7={(1,1,3,3,3,3,3),(1,2,2,3,3,3,3),(2,2,2,2,3,3,3)}

def checks(g,es):
 nb=[0]*N;full=(1<<N)-1
 for u,v in es:nb[u]|=1<<v;nb[v]|=1<<u
 @functools.lru_cache(None)
 def cliques(s):
  v=s&-s;n=nb[v.bit_length()-1]&s;out=[v];z=n
  while z:
   if all((z^(1<<i))&~nb[i]==0 for i in range(N) if z>>i&1):out.append(z|v)
   z=(z-1)&n
  return out
 @functools.lru_cache(None)
 def cover(s):return 0 if not s else 1+min(cover(s^t) for t in cliques(s))
 def partitions(s,k):
  if not s:
   if k==0:yield ()
   return
  if k==0 or cover(s)>k or s.bit_count()<k:return
  for t in cliques(s):
   for p in partitions(s^t,k-1):yield (t,)+p
 out=[]
 for i,(u,v) in enumerate(es):
  non=full&~((1<<u)|(1<<v)|nb[u]|nb[v]);emask=sum(1<<j for j,(a,b) in enumerate(es) if non>>a&1 and non>>b&1)
  ps=set()
  for k in range(cover(non),9):
   for p in partitions(non,k):
    m={v:b for b,t in enumerate(p) for v in range(N) if t>>v&1};cross=[(a,b) for a,b in es if a in m and b in m and m[a]!=m[b]]
    inside=sum(1<<j for j,(a,b) in enumerate(es) if a in m and b in m and m[a]==m[b]);bad=0
    if k in (7,8) and len(m)>=17:
     for rem in itertools.combinations(m,len(m)-17):
      if any(a not in rem and b not in rem for a,b in cross):continue
      sizes=sorted((t&~sum(1<<x for x in rem)).bit_count() for t in p)
      sizes=tuple(x for x in sizes if x)
      if sizes not in BAD7 and sizes not in BAD8:continue
      bad|=sum(1<<j for j,(a,b) in enumerate(es) if a in m and b in m and a not in rem and b not in rem and m[a]==m[b])
    ps.add((inside,bad))
  pairs=set((emask&~(a|c))|b|e for a,b in ps for c,e in ps)
  mins=[]
  for mask in sorted(pairs,key=int.bit_count):
   if not any((old&mask)==old for old in mins):mins.append(mask)
  out.append(mins)
 return out

def canonical_mask(g,es,h):
 # path or cycle local signature, invariant up to all automorphisms; sort components.
 idx={e:i for i,e in enumerate(es)};cs=[]
 for cc in nx.connected_components(g):
  if len(cc)==1:cs.append(('P',(0,)));continue
  iscycle=all(g.degree(v)==2 for v in cc);start=min(cc) if iscycle else min(v for v in cc if g.degree(v)==1)
  path=[start];last=None;u=start
  while True:
   nxt=[v for v in g[u] if v!=last and v!=start]
   if not nxt:break
   v=min(nxt);path.append(v);last,u=u,v
  if iscycle:path.append(start)
  bs=tuple((h>>idx[tuple(sorted((u,v)))])&1 for u,v in zip(path,path[1:]))
  if iscycle:
   rev=bs[::-1];bs=min([bs[i:]+bs[:i] for i in range(len(bs))]+[rev[i:]+rev[:i] for i in range(len(bs))])
  else:bs=min(bs,bs[::-1])
  cs.append(('C' if iscycle else 'P',bs))
 return tuple(sorted(cs))

def joint_case(g,es,cov,h):
 from mu5deg2 import triple_options
 idx={e:i for i,e in enumerate(es)}
 forces=[{idx[tuple(sorted((a,w)))] for a,b in [(u,v),(v,u)] for w in set(g[a])-{b}-set(g[b])} for u,v in es]
 lows=set(j for i in range(M) if h>>i&1 for j in forces[i]);vals=[]
 for cc in nx.connected_components(g):
  eds=[i for i,(a,b) in enumerate(es) if a in cc];triangles=len(cc)==3 and len(eds)==3;best=-10000;mx={}
  for vs in itertools.product(*[(3,) if h>>i&1 else (1,) if i in lows else (1,2) for i in eds]):
   up=2*sum(2**x-1 for x in vs)
   if triangles:
    ps=triple_options(vs,tuple(8-cov[i] for i in eds))
    if not ps:continue
    up-=min(a+b for a,b in ps)
   best=max(best,up)
   for i,x in zip(eds,vs):mx[i,x]=max(mx.get((i,x),-10000),up)
  vals.append((best,mx))
 up=sum(v for v,mx in vals);assert up>=150
 rel=[0]*M
 for v,mx in vals:
  for (i,x),b in mx.items():
   if up-v+b>=150:rel[i]|=1<<(2**x-1)
 assert all(rel)
 return up-150,rel

if __name__=='__main__':
 import time
 start=time.time();total=surv=0;graphcount=0;outfile=open('cases22.txt','w')
 for g,ps,cyc in graphs():
  ub,labels,es,cov=cases(g)
  if not labels:continue
  graphcount+=1
  ub,labels,es,cov=cases(g,True)
  ck=checks(g,es);print(ps,cyc,'checks',list(map(len,ck)),'labels',len(labels),flush=True)
  good=[];seen=set()
  for h,up,ds in labels:
   if any(h>>i&1 and not any(not h&m for m in masks) for i,masks in enumerate(ck)):continue
   key=canonical_mask(g,es,h)
   if key in seen:continue
   seen.add(key);good.append((h,up,ds))
  print('surv',len(good), 'patterns', [canonical_mask(g,es,h) for h,up,ds in good[:10]],flush=True)
  if good:
   for h,up,ds in good:
    holes,rel=joint_case(g,es,cov,h);outfile.write(f'{graphcount} {h} {holes} '+' '.join(f'{u} {v} {r}' for (u,v),r in zip(es,rel))+'\n');outfile.flush()
   surv+=1
  total+=len(good)
 print('graph survivors',surv,'cases',total,'initial',graphcount,'secs',time.time()-start)
 assert (surv,total,graphcount)==(4,14,10)
