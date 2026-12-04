"""Exact bridge-contracted core certificate, no nonstdlib dependencies."""
from itertools import combinations, permutations
from functools import lru_cache
from math import comb
qmin={1:3,3:4,6:5,7:4,10:6}
rank={1:1,3:2,6:3,7:3,10:4}
slope={4:4,5:8,6:6,7:4,8:5,9:9,10:7}
inter={4:-7,5:-11,6:-7,7:-11,8:-9,9:-9,10:-7}

def parts(d,lo=1):
 if not d:yield ();return
 for q in qmin:
  if lo<=q<=d:
   for rest in parts(d-q,q):yield (q,)+rest

def bounds(q,m):
 e=comb(m-1,2);r=max(e,{6:7,7:4}.get(q,0));return e+rank[q]-1,r

def lower(qs,ms):
 m=1+sum(x-1 for x in ms);er=[bounds(q,x) for q,x in zip(qs,ms)];r=[v for _,v in er]
 return sum(e+(m-x)*v for (e,v),x in zip(er,ms))+sum(r[i]*r[j] for i in range(len(r)) for j in range(i)),m

def remaining(d):
 s,t=slope[d],inter[d];bad=[]
 for qs in parts(d):
  mins=[qmin[q] for q in qs];es=[min(bounds(q,x)[0]-s*(x-1) for x in range(qmin[q],max(s+3,qmin[q]+1))) for q in qs]
  def lb_one(i,m):
   vs=mins.copy();vs[i]=m;E,M=lower(qs,vs);E-=sum(bounds(q,x)[0] for q,x in zip(qs,vs))
   return E+bounds(qs[i],m)[0]-s*(m-1)+sum(es[j] for j in range(len(es)) if j!=i)-s
  caps=[]
  for i,q in enumerate(qs):
   m=max(s+2,qmin[q])
   while lb_one(i,m)<=t:m+=1
   caps.append(m-1)
  def dfs(ms):
   i=len(ms)
   if i==len(qs):
    E,M=lower(qs,ms)
    if E-s*M<=t:bad.append(tuple(zip(qs,ms)))
    return
   vs=ms+mins[i:];E,M=lower(qs,vs);E-=sum(bounds(q,x)[0] for q,x in zip(qs,vs))
   lb=E+sum(bounds(q,x)[0]-s*(x-1) for q,x in zip(qs,ms))+sum(es[i:])-s
   if lb>t:return
   lo=max(mins[i],ms[-1] if i and qs[i]==qs[i-1] else 0)
   for m in range(lo,caps[i]+1):dfs(ms+[m])
  dfs([])
 return set(bad)

def adjacency(n,E):
 adj=[0]*n
 for a,b in E:adj[a]|=1<<b;adj[b]|=1<<a
 return adj

def connected(adj,S):
 if not S:return False
 seen=S&-S;todo=seen
 while todo:
  bit=todo&-todo;todo-=bit;x=bit.bit_length()-1
  new=adj[x]&S&~seen;todo|=new;seen|=new
 return seen==S

def cyc(adj):
 n=len(adj)
 def dfs(s,v,seen):
  z=int(seen.bit_count()>=3 and (adj[v]>>s&1)!=0)
  for j in range(s+1,n):
   if adj[v]>>j&1 and not seen>>j&1:z+=dfs(s,j,seen|1<<j)
  return z
 return sum(dfs(i,i,1<<i) for i in range(n))//2

def perm_edges(E,p):return tuple(sorted((min(p[a],p[b]),max(p[a],p[b])) for a,b in E))

@lru_cache(None)
def types(q,m):
 perms=list(permutations(range(m)));out=[]
 for E in combinations(list(combinations(range(m),2)),m+rank[q]-1):
  adj=adjacency(m,E);S=(1<<m)-1
  if not connected(adj,S) or any(not connected(adj,S^(1<<i)) for i in range(m)):continue
  if cyc(adj)!=q or E!=min(perm_edges(E,p) for p in perms):continue
  autos=[p for p in perms if perm_edges(E,p)==E];seen=set();reps=[]
  for i in range(m):
   if i not in seen:reps.append(i);seen.update(p[i] for p in autos)
  out.append((E,tuple(reps)))
 return out

def glue(keys):
 for order in set(permutations(keys)):
  def dfs(i,n,blocks):
   if i==len(order):yield n,blocks;return
   q,m=order[i]
   for E,reps in types(q,m):
    for v in range(n):
     for root in reps:
      mp={root:v};mp.update({u:n+j for j,u in enumerate(x for x in range(m) if x!=root)})
      yield from dfs(i+1,n+m-1,blocks+[(tuple(mp[x] for x in range(m)),E)])
  q,m=order[0]
  for E,_ in types(q,m):yield from dfs(1,m,[(tuple(range(m)),E)])

@lru_cache(None)
def connected_masks(m,E):
 adj=adjacency(m,E);return [S for S in range(1,1<<m) if connected(adj,S)]

def count(n,blocks):
 inc=[[] for _ in range(n)]
 for i,(V,E) in enumerate(blocks):
  for v in V:inc[v].append(i)
 def vert(v,parent):
  a=1;b=0
  for i in inc[v]:
   if i!=parent:x,y=block(i,v);a*=x;b+=y
  return a,b
 def block(i,v):
  V,E=blocks[i];j=V.index(v);w=[1]*len(V);a=0;b=0
  for k,u in enumerate(V):
   if u!=v:w[k],y=vert(u,i);b+=y
  for S in connected_masks(len(V),E):
   z=1
   for k,x in enumerate(w):
    if S>>k&1:z*=x
   if S>>j&1:a+=z
   else:b+=z
  return a,b
 return sum(vert(0,-1))

def equality_kind(blocks):
 assert len(blocks)==3
 V=[set(x[0]) for x in blocks];pairs=[(i,j,next(iter(V[i]&V[j]))) for i,j in combinations(range(3),2) if V[i]&V[j]]
 if len(pairs)!=2:return 'common-cut'
 center=next(i for i in range(3) if sum(i in (a,b) for a,b,_ in pairs)==2)
 cut=[z for a,b,z in pairs if center in (a,b)]
 if cut[0]==cut[1]:return 'common-cut'
 D=next(i for i in range(3) if len(V[i])==4)
 dv=[z for a,b,z in pairs if D in (a,b)]
 vv,ee=blocks[D];deg=[sum(k in e for e in ee) for k in range(4)]
 return ('T' if center!=D else 'Q',tuple(sorted(deg[vv.index(z)] for z in dv)))

def main():
 expected={4:{((1,3),(3,4))},5:{((1,3),)*5,((1,3),)*4+((1,4),),((1,3),(1,3),(3,4)),((1,3),(1,3),(3,5)),((1,3),(1,4),(3,4))},6:{((3,4),(3,4)),*(( (6,m),) for m in range(5,14))},7:{((7,m),) for m in range(4,8)},8:{((1,3),(7,4))},9:{((1,3),(1,3),(7,4)),((1,3),(1,3),(7,5)),((1,3),(1,4),(7,4))},10:{((3,4),(7,4)),*(( (10,m),) for m in range(6,16))}}
 for d in slope:
  bad=remaining(d);assert bad==expected[d],(d,bad,expected[d]);print('bounds',d,len(bad))
 targets={5:{((1,3),)*5:111,((1,3),)*4+((1,4),):232,((1,3),(1,3),(3,4)):-11,((1,3),(1,3),(3,5)):18,((1,3),(1,4),(3,4)):23},9:{((1,3),(1,3),(7,4)):-9,((1,3),(1,3),(7,5)):30,((1,3),(1,4),(7,4)):30}}
 for d,cases in targets.items():
  for keys,answer in sorted(cases.items()):
   best=10**9;number=0;kinds=set()
   for n,blocks in glue(keys):
    number+=1;value=count(n,blocks)-comb(n+1,2)-slope[d]*n;best=min(best,value)
    if value<=inter[d]:
     assert value==inter[d];kinds.add(equality_kind(blocks))
   assert best==answer,(keys,best,answer)
   if answer==inter[d]:assert kinds==({('T',(2,)),('Q',(2,2))} if d==5 else {('T',(3,))}),kinds
   else:assert not kinds
   print('glue',d,keys,number,best,kinds)
if __name__=='__main__':main()
