#!/usr/bin/env python3
import itertools,collections,functools

def maskgraph(n,E):
 N=[0]*n
 for a,b in E:N[a]|=1<<b;N[b]|=1<<a
 return N

def edges(N):return [(a,b) for a in range(len(N)) for b in range(a+1,len(N)) if N[a]>>b&1]

def code(N,perm):
 z=0
 for j,b in enumerate(perm):
  for a in perm[:j]:z=(z<<1)|(N[a]>>b&1)
 return z

def rootcode(N,v):
 n=len(N);A=[i for i in range(n) if N[v]>>i&1];B=[i for i in range(n) if i!=v and not N[v]>>i&1]
 return min(code(N,a+b+(v,)) for a in itertools.permutations(A) for b in itertools.permutations(B))

def matchings(V,H):
 if not V:yield ();return
 a,*T=V
 for b in T:
  if H[a]>>b&1:
   for M in matchings([x for x in T if x!=b],H):yield ((min(a,b),max(a,b)),)+M

def reconstruct(H,F,c):
 n=len(H)+1;X={i for i,x in enumerate(H) if x.bit_count()==n//2+1};Y=set(range(n-1))-X;G=list(H)+[0]
 for u,v in F:G[u]^=1<<v;G[v]^=1<<u
 for v in Y|{c}:G[v]|=1<<(n-1);G[-1]|=1<<v
 assert all(z.bit_count()==n//2 for z in G)
 return G

def solve(H):
 n=len(H)+1;d=n//2;X=[i for i,x in enumerate(H) if x.bit_count()==d+1];E=edges(H);ei={e:i for i,e in enumerate(E)};groups={};root_to_graph={};allroot={}
 for c in X:
  for a,b in itertools.combinations([x for x in range(n-1) if H[c]>>x&1],2):
   for M in matchings([i for i in range(n-1) if i not in (a,b,c)],H):
    F=tuple(sorted((tuple(sorted((a,c))),tuple(sorted((b,c))))+M));G=reconstruct(H,F,c);rt=rootcode(G,n-1)
    if rt not in root_to_graph:
     rc=[rootcode(G,v) for v in range(n)];canon=min(rc);root_to_graph.update({r:canon for r in rc});allroot[canon]=collections.Counter(rc)
    canon=root_to_graph[rt]
    groups.setdefault(canon,[]).append((F,rt))
 print('H complement',edges([((1<<(n-1))-1)^(1<<i)^H[i] for i in range(n-1)]),'F count',sum(map(len,groups.values())),'groups',len(groups),flush=True)
 results=[]
 for Gcode,L in sorted(groups.items()):
  quota=allroot[Gcode];types=sorted(quota);ix={r:i for i,r in enumerate(types)}
  fs=[(tuple(ei[e] for e in F),ix[rt],F) for F,rt in L]
  byedge=[[j for j,(ee,_,_) in enumerate(fs) if i in ee] for i in range(len(E))];calls=0
  @functools.lru_cache(None)
  def dfs(res,qs):
   nonlocal calls;calls+=1
   if not any(res):return () if not any(qs) else None
   def avail(j):
    ee,t,_=fs[j];return qs[t]>0 and all(res[i] for i in ee)
   options=[([j for j in byedge[i] if avail(j)],i) for i,x in enumerate(res) if x]
   opts,_=min(options,key=lambda z:len(z[0]))
   for j in opts:
    ee,t,_=fs[j];rr=list(res);qq=list(qs);qq[t]-=1
    for i in ee:rr[i]-=1
    sol=dfs(tuple(rr),tuple(qq))
    if sol is not None:return (j,)+sol
   return None
  sol=dfs((2,)*len(E),tuple(quota[t] for t in types));print(' G',Gcode,'F',len(fs),'quota',dict(quota),'states',calls,'SAT',sol is not None,flush=True)
  if sol is not None:
   FF=[fs[j][2] for j in sol];c0=next(c for c in X if sum(c in e for e in FF[0])==2);G=reconstruct(H,FF[0],c0)
   assert collections.Counter(e for F in FF for e in F)==collections.Counter({e:2 for e in E})
   assert collections.Counter(rootcode(reconstruct(H,F,next(c for c in X if sum(c in e for e in F)==2)),n-1) for F in FF)==quota
   print('  Gedges',edges(G),'F list',FF,flush=True);results.append((G,FF))
 return results

def paths_comp(sizes,cycles=()):
 n=sum(sizes)+sum(cycles);E=[];b=0
 for s in sizes:E.extend((b+i,b+i+1) for i in range(s-1));b+=s
 for s in cycles:E.extend((b+i,b+(i+1)%s) for i in range(s));b+=s
 K=maskgraph(n,E);return [((1<<n)-1)^(1<<i)^K[i] for i in range(n)]
if __name__=='__main__':
 for H in (paths_comp((2,5)),paths_comp((3,4)),paths_comp((2,2),(3,))):solve(H)
