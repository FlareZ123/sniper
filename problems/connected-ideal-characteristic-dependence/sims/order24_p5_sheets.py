"""Exact small-disk extension test for saturated char-5 order-24 data."""
from order24_p5_targets import *
from functools import lru_cache

def sheet_search(E,caps,H,a,tris,cols,fixed,profile,j,k,nonboundary,return_all=False):
 """Necessary (indeed exact local disk) existence with k ordinary vertices.
 If return_all, collect actual induced sheet candidates for simultaneous matching.
 """
 targets,owner,T,tri_owner,ed=profile;target=tuple(targets[j]);f=len(fixed);n=len(a);col=cols[j];b=sum(map(abs,col));c=sum(x==j+f for x in owner)
 supp={v for i,e in enumerate(E) if col[i] for v in e};ss=sum(1<<v for v in supp)
 ix={e:i for i,e in enumerate(E)};ex={e:i for i,e in enumerate(ed)};Htri=[t for t,z in zip(tris,tri_owner) if z==j+f];W=sum(target)
 stats=C.Counter();sol=[];seen_sol=set()
 maxe=min(k*(k-1)//2,3*k-6) if k>=3 else k*(k-1)//2
 al=max(W,3*k+b-3-c-maxe,2*b-6-2*c-5*k)
 au=min(3*k+b-3-c,k+2*b-6-2*c,2*k+b-2-T[j],k*len(supp))
 if al>au:return sol,stats
 epos=sum(1<<i for i,x in enumerate(target) if x)
 masks=[];mc=0
 m=ss
 while True:
  if m.bit_count()+k-1>=5 and all((a[i]&m).bit_count()<=2 for i in bits(m)) and not any(all(m>>v&1 for v in C0) for C0 in nonboundary):
   em=sum(1<<i for i,(u,v) in enumerate(ed) if m>>u&1 and m>>v&1)
   if em&~epos==0:
    aa=[x|((1<<n) if m>>i&1 else 0) for i,x in enumerate(a)]+[m]
    if fns(aa,caps):masks.append((m,em))
  if m==0:break
  m=(m-1)&ss
 stats['masks']=len(masks)
 @lru_cache(None)
 def pair_opts(m,z):
  if (m&z).bit_count()>2:return ()
  aa=[x|((1<<n) if m>>i&1 else 0)|((1<<(n+1)) if z>>i&1 else 0) for i,x in enumerate(a)]
  return tuple(e for e in (0,1) if fns(aa+[m|(e<<(n+1)),z|(e<<n)],caps))
 def check_disk(aa,ms):
  # Full local graph, with all singular H edges retained. Every edge incident
  # to an ordinary vertex must have exactly two common neighbours.
  if any(not 5<=aa[n+i].bit_count()<=11 for i in range(k)):return False
  if any((aa[n+i]&aa[jj]).bit_count()!=2 for i in range(k) for jj in bits(aa[n+i])):return False
  if not fns(aa,caps):return False
  for i in range(k):
   m=aa[n+i];seen=0;front=m&-m
   while front:
    seen|=front;z=0
    for jj in bits(front):z|=aa[jj]&m
    front=z&~seen
   if seen!=m:return False
  # Triangle dual connected through ordinary edges and orientable, with
  # exactly the signed boundary column (up to global orientation).
  ts=Htri+[t for t in tri_list(aa) if t[-1]>=n]
  if len(ts)!=2*k+b-2:return False
  if not ts:return False
  by=C.defaultdict(list)
  for i,t in enumerate(ts):
   for e in I.combinations(t,2):by[e].append((i,tri_sign(t,e)))
  for e,ll in by.items():
   if e in ix:
    if len(ll)!=abs(col[ix[e]]):return False
   elif len(ll)!=2:return False
  if any(len(by[e])!=abs(col[i]) for i,e in enumerate(E)):return False
  g=[[] for _ in ts]
  for e,ll in by.items():
   if e in ix:continue
   (u,x),(v,y)=ll;g[u].append((v,-x*y));g[v].append((u,-x*y))
  orient={0:1};todo=[0]
  while todo:
   u=todo.pop()
   for v,x in g[u]:
    z=orient[u]*x
    if v in orient:
     if orient[v]!=z:return False
    else:orient[v]=z;todo.append(v)
  if len(orient)!=len(ts):return False
  bb=[sum(orient[i]*x for i,x in by[e]) for e in E]
  if bb!=list(col) and bb!=[-x for x in col]:return False
  # At each singular vertex its sheet link must split into paths, no all-ordinary circles.
  for v in supp:
   L=nx.Graph();marked={u for e in E if v in e for u in e if u!=v}
   for t in ts:
    if v in t:
     x,y=(u for u in t if u!=v);L.add_edge(x,y)
   for cc in nx.connected_components(L):
    if not cc&marked:return False
  return True
 def test(ms):
  ms=tuple(sorted(ms));A=sum(m.bit_count() for m in ms)
  if not al<=A<=au:return False
  if any(m.bit_count()+k-1<5 for m in ms):return False
  pairs=list(I.combinations(range(k),2));opts=[pair_opts(ms[i],ms[jj]) for i,jj in pairs]
  if any(not x for x in opts):return False
  target_e=3*k+b-3-c-A
  base=[x|sum(1<<(n+i) for i,m in enumerate(ms) if m>>v&1) for v,x in enumerate(a)]+list(ms)
  # Every mixed edge has two triangles; remaining ordinary neighbours required per singular vertex.
  needs={(i,v):2-(a[v]&ms[i]).bit_count() for i,m in enumerate(ms) for v in bits(m)}
  assert all(x>=0 for x in needs.values())
  ckeys=[[(i,v) for v in bits(ms[i]&ms[jj])]+[(jj,v) for v in bits(ms[i]&ms[jj])] for i,jj in pairs]
  avail={i for i,o in enumerate(opts) if 1 in o};chosen={i for i,o in enumerate(opts) if o==(1,)};todo=avail-chosen
  aa=base.copy();deg=[m.bit_count() for m in ms]
  def put(p):
   i,jj=pairs[p];aa[n+i]|=1<<(n+jj);aa[n+jj]|=1<<(n+i);deg[i]+=1;deg[jj]+=1
   for e in ckeys[p]:needs[e]-=1
  def rem(p):
   i,jj=pairs[p];aa[n+i]^=1<<(n+jj);aa[n+jj]^=1<<(n+i);deg[i]-=1;deg[jj]-=1
   for e in ckeys[p]:needs[e]+=1
  for p in chosen:put(p)
  def rec(todo,ee):
   stats['edge_nodes']+=1
   if not ee<=target_e<=ee+len(todo):return False
   if any(x<0 for x in needs.values()):return False
   # Existing edges and common neighbours cannot exceed capacities (monotone).
   if not fns(aa,caps,False):return False
   potential=C.Counter(e for p in todo for e in ckeys[p]);pd=C.Counter(i for p in todo for i in pairs[p])
   if any(x>potential[e] for e,x in needs.items()):return False
   if any(d>11 or d+pd[i]<5 for i,d in enumerate(deg)):return False
   if not todo:
    if any(needs.values()) or not check_disk(aa,ms):return False
    stats['valid_disks']+=1
    sig=(ms,tuple((i,jj) for i,jj in pairs if aa[n+i]>>(n+jj)&1))
    if sig not in seen_sol:seen_sol.add(sig);sol.append(sig)
    return not return_all
   # Pick an edge with a tight mixed-incidence equation, then degree/edge count constraints.
   def score(p):return (sum(needs[e]==0 or needs[e]==potential[e] for e in ckeys[p]),len(ckeys[p]))
   p=max(todo,key=score);tt=todo-{p};i,jj=pairs[p]
   force0=ee==target_e or deg[i]==11 or deg[jj]==11 or any(needs[e]==0 for e in ckeys[p])
   force1=ee+len(todo)==target_e or deg[i]+pd[i]==5 or deg[jj]+pd[jj]==5 or any(needs[e]==potential[e] for e in ckeys[p])
   if not force1:
    if rec(tt,ee):return True
   if not force0:
    put(p);ans=rec(tt,ee+1);rem(p)
    if ans:return True
   return False
  return rec(todo,len(chosen))
 pos=[(m,em) for m,em in masks if em];zero=[m for m,em in masks if not em];by_e=[[i for i,(m,em) in enumerate(pos) if em>>j0&1] for j0 in range(len(ed))]
 if any(x and not by_e[j0] for j0,x in enumerate(target)):return sol,stats
 seen=set()
 def rec(rem,ms,Asum):
  kk=len(ms);slots=k-kk;stats['mask_nodes']+=1
  if kk>k or any(x>slots for x in rem) or Asum>au or Asum+slots*len(supp)<al:return False
  key=(rem,tuple(sorted(ms)))
  if key in seen:return False
  seen.add(key)
  if not any(rem):
   # Remaining vertices have no triangle with two singular vertices.
   for zz in I.combinations_with_replacement(zero,slots):
    mm=ms+list(zz)
    if not al<=sum(m.bit_count() for m in mm)<=au:continue
    if any(not pair_opts(m,w) for m,w in I.combinations(mm,2)):continue
    stats['full_masks']+=1
    if test(mm):return True
   return False
  rb=sum(1<<i for i,x in enumerate(rem) if x)
  elig={j0:[i for i in by_e[j0] if pos[i][1]&~rb==0 and all(pair_opts(pos[i][0],m) for m in ms)] for j0,x in enumerate(rem) if x}
  j0=min(elig,key=lambda j0:len(elig[j0]))
  for i in elig[j0]:
   m,em=pos[i]
   if rec(tuple(x-(em>>j0&1) for j0,x in enumerate(rem)),ms+[m],Asum+m.bit_count()):return True
  return False
 rec(target,[],0)
 return sol,stats

