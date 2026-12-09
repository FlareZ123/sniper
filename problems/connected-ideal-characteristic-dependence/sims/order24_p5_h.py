"""Necessary geometry for order-24 char-5. Uses saturated boundary data."""
import collections as C,itertools as I,json,math,networkx as nx,time,functools
from pathlib import Path
D={(0,0):5,(2,0):7,(4,0):8,(6,0):9,(0,1):9,(2,1):9,(4,1):10,(0,2):9,(2,2):10,(0,3):10}
def edge(u,v):return tuple(sorted((u,v)))
def adjlist(n,E):
 a=[0]*n
 for u,v in E:a[u]|=1<<v;a[v]|=1<<u
 return a
def bits(x):
 while x:
  z=x&-x;yield z.bit_length()-1;x^=z
def tri_list(a):
 return [(u,v,w) for u in range(len(a)) for v in bits(a[u]) if v>u for w in bits(a[u]&a[v]) if w>v]
def rank(B,p=5):
 if not B:return 0
 B=[[x%p for x in row] for row in B];r=0
 for j in range(len(B[0])):
  k=next((k for k in range(r,len(B)) if B[k][j]),None)
  if k is None:continue
  B[r],B[k]=B[k],B[r];B[r]=[(v*pow(B[r][j],-1,p))%p for v in B[r]]
  for i in range(r+1,len(B)):B[i]=[(v-B[i][j]*w)%p for v,w in zip(B[i],B[r])]
  r+=1
 return r
def cochain_data(E,cols,p=5):
 G=nx.Graph(E);T=nx.minimum_spanning_tree(G);ch=[i for i,e in enumerate(E) if not T.has_edge(*e)]
 D=[[a[k] for k in ch] for a in cols];r=len(ch);fs=[];rr=rank(D,p)
 for f in I.product(range(p),repeat=r):
  if not any(f) or any(sum(x*y for x,y in zip(a,f))%p for a in D):continue
  if rank(fs+[f],p)>len(fs):fs.append(f)
  if len(fs)==r-rr:break
 assert fs
 maps=[{E[k]:f[j] for j,k in enumerate(ch)} for f in fs]
 def nonboundary(C):return any(sum((1 if u<v else -1)*f.get(edge(u,v),0) for u,v in zip(C,C[1:]+C[:1]))%p for f in maps)
 cycles=[C for C in nx.simple_cycles(G,length_bound=6) if len(C)>=3 and nonboundary(C)]
 assert all(len(c)>=5 for c in cycles)
 forbid=set()
 for C in cycles:
  if len(C)==5:forbid.update(edge(u,v) for u,v in I.combinations(C,2) if edge(u,v) not in E)
  if len(C)==6:forbid.update(edge(C[j],C[j+3]) for j in range(3))
 return maps,cycles,forbid

def extends_cochains(E,H,tris,maps,p=5):
 extra=sorted(H-set(E));idx={e:i for i,e in enumerate(extra)}
 for f in maps:
  A=[];B=[]
  for u,v,w in tris:
   row=[0]*len(extra);val=0
   for e,sgn in [((u,v),1),((v,w),1),((u,w),-1)]:
    if e in idx:row[idx[e]]=sgn
    else:val+=sgn*f.get(e,0)
   A.append(row);B.append(row+[val])
  if rank(A,p)<rank(B,p):return False
 return True

def P(d):return (d-6)*(d-7)//2
@functools.lru_cache(None)
def ord_profiles(N,total,budget):
 # sorted ordinary degrees, at least 5, at most 11 (link argument).
 ans=[]
 def rec(d,lo,s,p):
  m=N-len(d)
  if p>budget or not m*lo<=s<=11*m:return
  if not m:
   ans.append((tuple(d),budget-p));return
  for x in range(lo,12):rec(d+[x],x,s-x,p+P(x))
 rec([],5,total,0)
 return tuple(ans)
def degree_options(n,E,caps,S,T):
 r=max(max(e) for e in E)+1;budget=90-7*S-13*T;total=6*n-6+2*S+4*T
 q3=C.Counter(v for e in E if caps[e]==3 for v in e);q4=C.Counter(v for e in E if caps[e]==4 for v in e)
 opts=[]
 for v in range(r):
  q,w=q3[v],q4[v];lo=D[(q,w)];hi=(n-1-(q+2*w)//2)//2
  opts.append(range(lo,hi+1))
 ds=[]
 def rec(d,p):
  if p>budget:return
  if len(d)==r:
   rem=total-sum(d);z=max(0,6*(n-r)-rem)
   if p+z<=budget and rem<=11*(n-r):
    prof=ord_profiles(n-r,rem,budget-p)
    if prof:ds.append((tuple(d),prof))
   return
  for x in opts[len(d)]:rec(d+[x],p+P(x))
 rec([],0)
 return ds,tuple((q3[v],q4[v]) for v in range(r))

def fns(a,caps=None,complete=True):
 n=len(a)
 for i in range(n):
  for j in range(i):
   c=a[i]&a[j];num=c.bit_count();e=bool(a[i]>>j&1);cap=(caps.get((j,i),2) if caps else (4 if e else 2))
   if num>cap:return False
   if num>=2:
    if e:
     if any(a[k]&c for k in bits(c)):return False
    elif complete:
     if num>2:return False
     k=(c&-c).bit_length()-1
     if not(a[k]&(c^(1<<k))):return False
 return True

def enumerate_H(E,caps,forbid,maps,p,maxd):
 # Exact search of supergraphs of E with induced FNS conditions, using C4 forced diagonals.
 Z=set(E);n=max(max(e) for e in E)+1
 assert set(range(n))==set(I.chain.from_iterable(E))
 if forbid&Z:return
 pairs=list(I.combinations(range(n),2));ix={e:i for i,e in enumerate(pairs)}
 avail=sum(1<<ix[e] for e in pairs if e not in Z and e not in forbid);a=adjlist(n,E)
 def rec(avail,H):
  if any(x.bit_count()>d for x,d in zip(a,maxd)):return
  if not fns(a,caps,False):return
  # Every currently induced square has to acquire exactly one diagonal.
  for u,v in pairs:
   if a[u]>>v&1:continue
   c=a[u]&a[v]
   if c.bit_count()!=2:continue
   x,y=bits(c)
   if a[x]>>y&1:continue
   z=[ix[(u,v)],ix[edge(x,y)]]
   z=[j for j in z if avail>>j&1]
   for j in z:
    w,t=pairs[j];a[w]|=1<<t;a[t]|=1<<w
    yield from rec(avail & ~((1<<ix[(u,v)])|(1<<ix[edge(x,y)])),H|{(w,t)})
    a[w]^=1<<t;a[t]^=1<<w
   return
  # All current triangles constrain every cochain; inconsistency is monotone,
  # as previously extra variables remain the only variables used by existing triangles.
  tris=tri_list(a)
  if not extends_cochains(E,H,tris,maps,p):return
  yield frozenset(H),tuple(a),tris
  while avail:
   j=(avail&-avail).bit_length()-1;avail^=1<<j
   u,v=pairs[j];a[u]|=1<<v;a[v]|=1<<u
   yield from rec(avail,H|{(u,v)})
   a[u]^=1<<v;a[v]^=1<<u
 yield from rec(avail,Z)

def small_bound(N,s,U):
 return max((k for k in range(N//s+1) if (s-1)*k*(N-(s-1)*k)+math.comb(s-1,2)*k*k<=U),default=-1)

def allocations(total,lo,hi):
 if len(lo)==1:
  if lo[0]<=total<=hi[0]:yield (total,)
  return
 for a in range(max(lo[0],total-sum(hi[1:])),min(hi[0],total-sum(lo[1:]))+1):
  for b in allocations(total-a,lo[1:],hi[1:]):yield (a,)+b

