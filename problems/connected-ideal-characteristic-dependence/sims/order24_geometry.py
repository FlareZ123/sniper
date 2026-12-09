"""Exact order-24 singular graph geometry; saturated orientable component cases."""
import collections,itertools as I,json,math,networkx as nx,time

def edge(u,v):return tuple(sorted((u,v)))
def adjlist(n,E):
 a=[0]*n
 for u,v in E:a[u]|=1<<v;a[v]|=1<<u
 return a
def tri_list(a):
 return [(u,v,w) for u in range(len(a)) for v in range(u+1,len(a)) if a[u]>>v&1 for w in range(v+1,len(a)) if a[u]>>w&1 and a[v]>>w&1]

def fns(a,caps=None,complete=True):
 n=len(a)
 for i in range(n):
  for j in range(i):
   c=a[i]&a[j];num=c.bit_count();e=bool(a[i]>>j&1)
   cap=(caps.get((j,i),2) if caps else (4 if e else 2))
   if num>cap:return False
   if num>=2:
    if e:
     if any(a[k]&c for k in range(n) if c>>k&1):return False
    elif complete:
     if num>2:return False
     k=(c&-c).bit_length()-1
     if not(a[k]&(c^(1<<k))):return False
 return True

def rankmod(A,p):
 A=[[x%p for x in row] for row in A];rank=0
 if not A:return 0
 for j in range(len(A[0])):
  i=next((i for i in range(rank,len(A)) if A[i][j]),None)
  if i is None:continue
  A[i],A[rank]=A[rank],A[i];inv=pow(A[rank][j],-1,p);row=[x*inv%p for x in A[rank]]
  for k in range(rank+1,len(A)):
   if A[k][j]:A[k]=[(x-A[k][j]*y)%p for x,y in zip(A[k],row)]
  rank+=1
  if rank==len(A):break
 return rank

def cochain_data(E,cols,p):
 G=nx.Graph(E);T=nx.minimum_spanning_tree(G);ch=[i for i,e in enumerate(E) if not T.has_edge(*e)]
 D=[[a[k] for k in ch] for a in cols]
 r=len(ch)
 fs=[]
 # A basis of all annihilating cochains; need preserve each (not only one).
 for f in I.product(range(p),repeat=r):
  if not any(f) or any(sum(x*y for x,y in zip(a,f))%p for a in D):continue
  if rankmod(fs+[f],p)>len(fs):fs.append(f)
  if len(fs)==r-rankmod(D,p):break
 assert fs
 maps=[{E[k]:f[j] for j,k in enumerate(ch)} for f in fs]
 def nonboundary(C):
  return any(sum((1 if u<v else -1)*f.get(edge(u,v),0) for u,v in zip(C,C[1:]+C[:1]))%p for f in maps)
 cycles=[C for C in nx.simple_cycles(G,length_bound=6) if len(C)>=3 and nonboundary(C)]
 assert all(len(c)>=5 for c in cycles)
 forbid=set()
 for C in cycles:
  if len(C)==5:forbid.update(edge(u,v) for u,v in I.combinations(C,2) if edge(u,v) not in E)
  if len(C)==6:forbid.update(edge(C[j],C[j+3]) for j in range(3))
 return maps,cycles,forbid

def extends_cochains(E,H,tris,maps,p):
 extra=sorted(H-set(E));idx={e:i for i,e in enumerate(extra)}
 for f in maps:
  A=[];B=[]
  for u,v,w in tris:
   row=[0]*len(extra);val=0
   for e,sgn in [((u,v),1),((v,w),1),((u,w),-1)]:
    if e in idx:row[idx[e]]=sgn
    else:val+=sgn*f.get(e,0)
   A.append(row);B.append(row+[val])
  if rankmod(A,p)<rankmod(B,p):return False
 return True

def enumerate_H(E,caps,forbid,maps,p):
 Z=set(E);n=max(max(e) for e in E)+1
 assert set(range(n))==set(I.chain.from_iterable(E))
 if forbid&Z:return
 extra=[e for e in I.combinations(range(n),2) if e not in Z and e not in forbid]
 a=adjlist(n,E)
 # Monotone pruning: a nonsingular pair can never have >2 common
 # neighbors, regardless of adjacency; K4 is never repairable.
 def rec(start,H):
  if fns(a,caps):
   tris=tri_list(a)
   if extends_cochains(E,H,tris,maps,p):yield frozenset(H),tuple(a),tris
  for j in range(start,len(extra)):
   u,v=extra[j];a[u]|=1<<v;a[v]|=1<<u
   if fns(a,caps,False):yield from rec(j+1,H|{(u,v)})
   a[u]^=1<<v;a[v]^=1<<u
 yield from rec(0,Z)

def P(d):return (d-6)*(d-7)//2

def degree_options(n,E,caps,S,T):
 r=max(max(e) for e in E)+1;budget=90-7*S-13*T
 total=6*n-6+2*S+4*T
 q3=collections.Counter(v for e in E if caps[e]==3 for v in e)
 q4=collections.Counter(v for e in E if caps[e]==4 for v in e)
 opts=[]
 for v in range(r):
  q,w=q3[v],q4[v];lo=7 if q==2 and not w else 8 if q==4 and not w else 9 if w or q==6 else 5
  hi=(n-1-(q+2*w)//2)//2
  opts.append(range(lo,hi+1))
 ds=[]
 def rec(d,p):
  if p>budget:return
  if len(d)==r:
   rem=total-sum(d);z=max(0,6*(n-r)-rem)
   if p+z<=budget and rem<=11*(n-r):ds.append((tuple(d),budget-p-z))
   return
  for x in opts[len(d)]:rec(d+[x],p+P(x))
 rec([],0)
 return ds

def cross_bound(E,cols,H,a,tris,ds):
 n=len(a);h=[x.bit_count() for x in a];s=len(cols)
 counts=collections.Counter(e for t in tris for e in I.combinations(t,2))
 D=sum(sum(abs(x[i]*y[i]) for x,y in I.combinations(cols,2)) for i,e in enumerate(E) if not counts[e])
 U=-1;good=[]
 for d,M in ds:
  if any(x<y for x,y in zip(d,h)):continue
  # If the two marked vertices at an incidence-three degree-seven vertex
  # are adjacent, its three link paths have lengths at least 1,4,4,
  # requiring degree at least eight.
  bad=False
  for v in range(n):
   if d[v]!=7:continue
   nb=[u for e in E if v in e for u in e if u!=v]
   if len(nb)==2 and a[nb[0]]>>nb[1]&1:bad=True;break
  if bad:continue
  u=M+sum(((x-y)**2*(s-1))//(2*s) for x,y in zip(d,h))-D
  U=max(U,u);good.append((d,M))
 return U,good

def small_bound(N,s,U):
 return max((k for k in range(N//s+1) if (s-1)*k*(N-(s-1)*k)+math.comb(s-1,2)*k*k<=U),default=-1)

def small_sheet(E,caps,H,a,tris,cols,which,limit,nonboundary):
 """Necessary induced subgraph of one normalized component with <=limit ordinary vertices.
 All component boundaries saturated. Other components are aggregated (safe relaxation).
 """
 n=len(a);ed=sorted(H);ix={e:i for i,e in enumerate(ed)};col=cols[which]
 m1={e:abs(x) for e,x in zip(E,col)}
 support={u for e,x in m1.items() if x for u in e}
 t1=[m1.get(e,0) for e in ed]
 t2=[caps.get(e,2)-m1.get(e,0) for e in ed]
 trix=[tuple(ix[e] for e in I.combinations(t,2)) for t in tris]
 counts=[sum(j in t for t in trix) for j in range(len(ed))]
 possible=[k for k,t in enumerate(tris) if set(t)<=support and all(e not in m1 or m1[e] for e in I.combinations(t,2))]
 targets=set();stats=collections.Counter()
 for bits in range(1<<len(possible)):
  sel=[0]*len(ed)
  for k,j in enumerate(possible):
   if bits>>k&1:
    for i in trix[j]:sel[i]+=1
  if any(sel[i]>t1[i] or counts[i]-sel[i]>t2[i] for i,e in enumerate(ed) if e in m1):continue
  if any(0<sel[i]<counts[i] for i,e in enumerate(ed) if e not in m1):continue
  base=[t1[i]-sel[i] if e in m1 else (2-sel[i] if sel[i] else 0) for i,e in enumerate(ed)]
  free=[i for i,e in enumerate(ed) if e not in m1 and counts[i]==0 and set(e)<=support]
  for z in range(1<<len(free)):
   b=base.copy()
   for j,i in enumerate(free):
    if z>>j&1:b[i]=2
   targets.add(tuple(b))
 stats['profiles']=len(targets)
 masks=[]
 ss=sum(1<<v for v in support)
 m=ss
 while True:
  if m.bit_count()+limit-1>=5 and all((a[i]&m).bit_count()<=2 for i in range(n) if m>>i&1) and not any(all(m>>v&1 for v in C) for C in nonboundary):
   aa=[x|((1<<n) if m>>i&1 else 0) for i,x in enumerate(a)]+[m]
   if fns(aa,caps):
    em=sum(1<<i for i,(u,v) in enumerate(ed) if m>>u&1 and m>>v&1)
    masks.append((m,em))
  if m==0:break
  m=(m-1)&ss
 @__import__('functools').lru_cache(None)
 def pair_opts(m,z):
  if (m&z).bit_count()>2:return ()
  aa=[x|((1<<n) if m>>i&1 else 0)|((1<<(n+1)) if z>>i&1 else 0) for i,x in enumerate(a)]
  return tuple(e for e in (0,1) if fns(aa+[m|(e<<(n+1)),z|(e<<n)],caps))
 def test(ms):
  k=len(ms)
  if any(m.bit_count()+k-1<5 for m in ms):return False
  pairs=list(I.combinations(range(k),2));opts=[pair_opts(ms[i],ms[j]) for i,j in pairs]
  if any(not x for x in opts):return False
  base=[x|sum(1<<(n+i) for i,m in enumerate(ms) if m>>v&1) for v,x in enumerate(a)]+list(ms)
  for es in I.product(*opts):
   aa=base.copy()
   for (i,j),e in zip(pairs,es):
    if e:aa[n+i]|=1<<(n+j);aa[n+j]|=1<<(n+i)
   if any(not 5<=aa[n+i].bit_count()<=11 for i in range(k)):continue
   if any((aa[n+i]&aa[j]).bit_count()!=2 for i in range(k) for j in range(n+k) if aa[n+i]>>j&1):continue
   if not fns(aa,caps):continue
   # ordinary links must be one circle
   ok=True
   for i in range(k):
    m=aa[n+i];seen=0;front=m&-m
    while front:
     seen|=front;z=0
     for j in range(n+k):
      if front>>j&1:z|=aa[j]&m
     front=z&~seen
    if seen!=m:ok=False;break
   if ok:return aa
  return False
 best=None
 for target in targets:
  epos=sum(1<<i for i,x in enumerate(target) if x)
  cand=[(m,em) for m,em in masks if em&~epos==0]
  pos=[(m,em) for m,em in cand if em];zero=[m for m,em in cand if not em]
  by_e=[[i for i,(m,em) in enumerate(pos) if em>>j&1] for j in range(len(ed))]
  if any(x and not by_e[j] for j,x in enumerate(target)):continue
  seen=set()
  def rec(rem,ms):
   nonlocal best
   k=len(ms);bound=min(limit,best-1) if best is not None else limit
   if k>bound or any(x>bound-k for x in rem):return
   key=(rem,tuple(sorted(ms)))
   if key in seen:return
   seen.add(key)
   if not any(rem):
    for z in range(bound-k+1):
     for zs in I.combinations_with_replacement(zero,z):
      mm=ms+list(zs)
      if best is not None and len(mm)>=best:continue
      if any(not pair_opts(m,w) for m,w in I.combinations(mm,2)):continue
      stats['full_masks']+=1
      if test(mm) is not False:best=len(mm)
    return
   rb=sum(1<<j for j,x in enumerate(rem) if x)
   elig={j:[i for i in by_e[j] if pos[i][1]&~rb==0 and all(pair_opts(pos[i][0],m) for m in ms)] for j,x in enumerate(rem) if x}
   j=min(elig,key=lambda j:len(elig[j]))
   for i in elig[j]:
    m,em=pos[i];rec(tuple(x-(em>>j&1) for j,x in enumerate(rem)),ms+[m])
  rec(target,[]);stats['states']+=len(seen)
 return best,stats

def orbits(r,p):
 E=list(map(tuple,r['edges']));G=nx.Graph();G.add_edges_from((u,v,{'t':3 if [u,v] in r['E'] else 4}) for u,v in E)
 auts=list(nx.algorithms.isomorphism.GraphMatcher(G,G,edge_match=lambda a,b:a==b).isomorphisms_iter())
 seen=set()
 for x in r['bad']:
  if x[0]%p:continue
  A=[tuple(s) for s in r['short']]+[tuple(c[2]) for c in x[2]]
  can=[]
  for m in auts:
   B=[]
   for col in A:
    z=[0]*len(E)
    for (u,v),a in zip(E,col):z[E.index(edge(m[u],m[v]))]=a*(1 if m[u]<m[v] else -1)
    if next(a for a in z if a)<0:z=[-a for a in z]
    B.append(tuple(z))
   can.append(tuple(sorted(B)))
  sig=min(can)
  if sig not in seen:seen.add(sig);yield sig

if __name__=='__main__':
 J=json.load(open('/tmp/order24_bad.json'));tot=collections.Counter();survivors=[];t=time.time()
 for i,r in enumerate(J):
  if not any(x[0]==7 for x in r['bad']):continue
  E=list(map(tuple,r['edges']));caps={e:3 if list(e) in r['E'] else 4 for e in E};nZ=max(max(e) for e in E)+1;N=24-nZ;ds=degree_options(24,E,caps,r['S'],r['T'])
  for j,cols in enumerate(orbits(r,7)):
   stats=collections.Counter();maps,cyc,forbid=cochain_data(E,cols,7);assert all(sum(abs(x[k]) for x in cols)==caps[e] for k,e in enumerate(E))
   for H,a,tris in enumerate_H(E,caps,forbid,maps,7):
    stats['H']+=1;U,good=cross_bound(E,cols,H,a,tris,ds)
    k=small_bound(N,len(cols),U)
    if k<0:stats['crossfail']+=1;continue
    stats['bound'+str(k)]+=1
    # For every possible component compute whether it can be smallest.
    candidates=[]
    for which in range(len(cols)):
     ans,s=small_sheet(E,caps,H,a,tris,cols,which,k,cyc);stats.update(s)
     if ans is not None:candidates.append((which,ans))
    if candidates:survivors.append((i,j,sorted(H),cols,U,k,candidates));stats['surviving_H']+=1
   tot.update(stats);print('CASE',i,j,'allowed',math.comb(nZ,2)-len(E)-len(forbid),'degrees',len(ds),'stats',dict(stats),'time',time.time()-t,flush=True)
 print('total',tot,'survivors',len(survivors),'time',time.time()-t)
 with open('/tmp/order24_p7_survivors.json','w') as f:json.dump(survivors,f)
