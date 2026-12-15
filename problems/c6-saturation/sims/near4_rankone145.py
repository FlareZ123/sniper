"""Exact odd-unicyclic nonadjacent-four far component spine exclusion.
Usage: f target profile_lo profile_hi sole [mask_lo mask_hi].
Mask limits are half-open, and may be used for a single profile.
"""
from itertools import product,combinations
from collections import defaultdict,Counter
import sys,time
B=-1; F=-2; A=(0,1)

def compatible(L,u,v):
 i,d=u;j,e=v
 if i==j:return any(abs(d-e)<=z<=d+e and (d+e-z)%2==0 for z in (1,5))
 return d+e+abs(i-j) in (1,5) or d+e+L-abs(i-j) in (1,5)
def cliques(L,k):
 V=[(i,d) for i in range(L) for d in range(5)]
 def go(V,k):
  if k==0:yield ();return
  for i,u in enumerate(V):
   for tail in go([v for v in V[i+1:] if compatible(L,u,v)],k-1):yield (u,)+tail
 return go(V,k)
def profiles(L,k):
 return sorted({min(tuple(sorted(((i*s+a)%L,d) for i,d in C)) for s in (-1,1) for a in range(L)) for C in cliques(L,k)})
def skeleta(L,c):
 roots=defaultdict(list)
 for i,d in c:roots[i].append(d)
 opts=[]
 for i,hs in sorted(roots.items()):
  if len(hs)==1:opts.append([(i,hs,0)])
  else:
   a,b=sorted(hs);opts.append([(i,[a,b],(a+b-z)//2) for z in (1,5) if abs(a-b)<=z<=a+b and (a+b-z)%2==0])
 for o in product(*opts):
  g=[set() for _ in range(L)]
  for i in range(L):g[i].add((i+1)%L);g[(i+1)%L].add(i)
  FF=[]
  def append(i,k):
   for _ in range(k):
    n=len(g);g.append({i});g[i].add(n);i=n
   return i
  for i,hs,lca in o:
   if len(hs)==1:FF.append(append(i,hs[0]))
   else:
    r=append(i,lca);FF.extend(append(r,h-lca) for h in hs)
  yield g,set(FF)

def add(g,r,v,role):
 h=[set(x) for x in g];n=len(h);h.append({v});h[v].add(n)
 return h,r+[role],n

def ends(g,a,k):
 def go(v,left,seen):
  if not left:yield v;return
  for w in g[v]-seen:yield from go(w,left-1,seen|{w})
 return set(go(a,k,{a}))
def path(g,a,b,k):return b in ends(g,a,k)

def c6(g):
 for a in range(len(g)):
  def go(v,k,seen):
   if k==1:return a in g[v]
   return any(go(w,k-1,seen|{w}) for w in g[v]-seen if w>a)
  if go(a,6,{a}):return True
 return False

def aug(g,r,dummy=False):
 n=len(g);h=[set(x) for x in g]+[set(),set()]
 for i,c in enumerate(r):
  if c>=0:h[i].add(n+c);h[n+c].add(i)
 if dummy:
  for L in (3,4,5):
   a=n
   for _ in range(L-1):
    v=len(h);h.append({a});h[a].add(v);a=v
   h[a].add(n+1);h[n+1].add(a)
 return h

def eligible(g,r):return {a for a,c in enumerate(r) if c>=0 and any(r[w]>=0 for w in g[a])}

def lower(g,r,uncolored=False,allowed=None):
 aa=[i for i,c in enumerate(r) if c>=0];bb=[i for i,c in enumerate(r) if c==B];ff=[i for i,c in enumerate(r) if c==F]
 # Old marked leaves are variables; every new rooted branch has cost >=1.
 candidates=set(aa) if allowed is None else set(aa)&allowed
 possible=[v for v in ff if len(g[v])==1 and r[next(iter(g[v]))]==B]
 best=10**9
 for bits in range(1<<len(possible)):
  leaves={v for i,v in enumerate(possible) if bits>>i&1}
  supports={next(iter(g[v])) for v in leaves}
  if len(supports)!=len(leaves):continue
  core=set(range(len(g)))-leaves
  deg={v:len(g[v]&core)+(r[v]>=0) for v in core}
  req={v:3 if g[v]&supports else 2 for v in core}
  base={v:max(0,req[v]-deg[v]) for v in core}
  # A leaf credit requires one extra unit at each low-degree old neighbor.
  # Missing marked-neighbor eligibility is another unit at its own root,
  # unless already financed by a mandatory branch there. The same unit
  # can meet both requirements, a safe relaxation.
  edges={a:{v for v in g[a]&core if req[v]==2 and deg[v]<=2} for a in candidates}
  for a in candidates:
   if not any(r[w]>=0 for w in g[a]) and base[a]==0:edges[a].add(a)
  # Max_{S} (|S|-|N(S)|) = #candidates - maximum matching (Hall deficiency).
  match={}
  def dfs(a,seen):
   for b in sorted(edges[a]):
    if b in seen:continue
    seen.add(b)
    if b not in match or dfs(match[b],seen):match[b]=a;return True
   return False
  for a in sorted(candidates):dfs(a,set())
  val=2*len(aa)-len(bb)-len(ff)+sum(base.values())-len(candidates)+len(match)
  best=min(best,val)
 return best

def ports(g,r):
 missing=[v for v,c in enumerate(r) if c==B and not any(r[a]>=0 for a in g[v])]
 for cs in product(A,repeat=len(missing)):
  J=g;S=r
  for v,c in zip(missing,cs):J,S,_=add(J,S,v,c)
  yield J,S

def initial_roles(g,Fset,cnt,target):
 apos=sorted(set(range(len(g)))-Fset-set().union(*(g[w] for w in Fset)))
 for mask in range(1<<len(apos)):
  if len(sys.argv)>7 and not int(sys.argv[6])<=mask<int(sys.argv[7]):continue
  marks={v for j,v in enumerate(apos) if mask>>j&1}
  r=[F if v in Fset else 2 if v in marks else B for v in range(len(g))];h=g
  # Every far vertex has a B neighbor; if absent its actual neighbor is fresh.
  for w in sorted(Fset):
   if not any(r[b]==B for b in h[w]):h,r,_=add(h,r,w,B)
  # Every B has a port; if absent actual port is fresh and unique.
  for b,c in list(enumerate(r)):
   if c==B and not any(r[a]>=0 for a in h[b]):h,r,_=add(h,r,b,2)
  cnt['shapes']+=1
  if lower(h,r,True)>target:cnt['shape_bound']+=1;continue
  aa=[v for v,c in enumerate(r) if c>=0]
  # Same hue forbidden between marks with a simple 4path in P.
  forbidden={a:{b for b in ends(h,a,4) if r[b]>=0} for a in aa}
  def color(j,asgn):
   if j==len(aa):
    R=[asgn[v] if v in asgn else c for v,c in enumerate(r)]
    if not c6(aug(h,R)):cnt['roots']+=1;yield h,R
    return
   v=aa[j]
   for c in ((0,) if j==0 else A):
    if any(w in forbidden[v] and c==d for w,d in asgn.items()):continue
    asgn[v]=c;yield from color(j+1,asgn);del asgn[v]
  yield from color(0,{})

def extend(g,r,w,hues,length,target):
 # Missing P-path from old w to mark of allowed hue and exact length.
 # Any missing path must consist of old path plus a fresh pendant ray.
 for d in range(1,length+1):
  for v in sorted(ends(g,w,length-d)):
   for roles in product((B,0,1),repeat=d-1):
    for hue in hues:
     K=g;R=r;a=v;ok=True
     for role in roles+(hue,):
      if R[a]==F and role>=0:ok=False;break
      K,R,a=add(K,R,a,role)
     if not ok:continue
     for J,S in ports(K,R):
      if lower(J,S)<=target and not c6(aug(J,S)):yield J,S

def signature(g,r):return tuple(tuple(sorted(x)) for x in g),tuple(r)

def obligations(g,r):
 for w,c in enumerate(r):
  p1=ends(g,w,1);p2=ends(g,w,2);p3=ends(g,w,3)
  if c==F:
   for h in A:
    if not any(r[a]==h for a in p3):yield w,(( (h,),3),)
  else:
   if not any(r[a]>=0 for a in p2):yield w,((A,2),)
   if c>=0:
    if not any(r[a]==1-c for a in p1) and not any(r[a]==c for a in p3):yield w,(((1-c,),1),((c,),3))
   elif c==B:
    for h in A:
     if not any(r[a]==1-h for a in p1) and not any(r[a]==h for a in p3):yield w,(((1-h,),1),((h,),3))

def bad_possible(g,r):
 common=None
 for a,c in enumerate(r):
  if c!=0:continue
  for m in g[a]:
   for b in g[m]:
    if r[b]!=1:continue
    S={a,b}|({m} if r[m]>=0 else set())
    common=S if common is None else common&S
    if not common:return False
 if common is None:return True
 h=aug(g,r);n=len(g)
 return any(not path(h,a,n+1-r[a],5) for a in common)

def valid_bound(g,r,target,sole=False,allowed=None):
 f=r.count(F);a=sum(c>=0 for c in r)
 if a+1>2*(target+1+f) or len(g)>5*target+3+6*f:return False
 if lower(g,r,allowed=allowed)>target:return False
 if sole and not bad_possible(g,r):return False
 return True

def minarm(role,hue):
 if role==hue:return 0
 if role==F:return 2
 return 1

def pair_options(g,r,u,v):
 # A witness among old P vertices not present even with dummy hub excursions
 # must use exactly one hub, with P arm lengths summing to three.
 opts=set()
 for h in A:
  for i in range(4):
   j=3-i
   if i<minarm(r[u],h) or j<minarm(r[v],h):continue
   if i>0:opts.add((u,(h,),i))
   if j>0:opts.add((v,(h,),j))
 return sorted(opts)

def pair_obligations(g,r):
 h=aug(g,r,True);n=len(g)
 for u in range(n):
  p5=ends(h,u,5)
  for v in range(u+1,n):
   if v not in g[u] and v not in p5:yield u,v,pair_options(g,r,u,v)
  for hue in A:
   v=n+hue
   if r[u]!=hue and v not in p5:
    yield u,v,[(u,(hue,),4),(u,(1-hue,),1)]

def search(g,r,cnt,seen,target,depth=0,sole=False):
 key=signature(g,r)
 if key in seen:return
 seen.add(key);cnt['states']+=1;cnt['max_depth']=max(cnt['max_depth'],depth)
 if not valid_bound(g,r,target,sole):cnt['bound']+=1;return
 req=list(obligations(g,r))
 best=None
 if req:
  for w,choices in req:
   children={}
   for hues,L in choices:
    for J,S in extend(g,r,w,hues,L,target):
     if valid_bound(J,S,target,sole):children[signature(J,S)]=(J,S)
   if not children:cnt['missing']+=1;return
   if best is None or len(children)<len(best):best=children
 else:
  for u,v,opts in pair_obligations(g,r):
   children={}
   for w,hues,L in opts:
    for J,S in extend(g,r,w,hues,L,target):
     if valid_bound(J,S,target,sole):children[signature(J,S)]=(J,S)
   if not children:cnt['pair_missing']+=1;return
   if best is None or len(children)<len(best):best=children
 if best is not None:
  cnt['branch']+=1
  for J,S in best.values():search(J,S,cnt,seen,target,depth+1,sole)
  return
 # Any mark counted as leafed must have both own-hue 2- and 3-paths.
 bad={}
 for a,c in enumerate(r):
  if c>=0:
   for L in (2,3):
    if not any(r[b]==c for b in ends(g,a,L)):
     bad[a]=(a,(c,),L);break
 if bad and not valid_bound(g,r,target,sole,set(i for i,c in enumerate(r) if c>=0)-set(bad)):
  cnt['leaf_branch']+=1
  for w,hues,L in bad.values():
   for J,S in extend(g,r,w,hues,L,target):
    if valid_bound(J,S,target,sole):search(J,S,cnt,seen,target,depth+1,sole)
  return
 cnt['unresolved']+=1
 if cnt['unresolved']<=10:print('UNRESOLVED',lower(g,r),g,r,flush=True)

if __name__=='__main__':
 f=int(sys.argv[1]);target=int(sys.argv[2]) if len(sys.argv)>2 else 0
 lo=int(sys.argv[3]) if len(sys.argv)>3 else 1;hi=int(sys.argv[4]) if len(sys.argv)>4 else 100;sole=bool(int(sys.argv[5])) if len(sys.argv)>5 else False
 cnt=Counter();seen=set();start=time.time();idx=0
 for L in range(3,16,2):
  for c in profiles(L,f):
   idx+=1
   if not lo<=idx<=hi:continue
   for g,FF in skeleta(L,c):
    cnt['spines']+=1
    for H,R in initial_roles(g,FF,cnt,target):search(H,R,cnt,seen,target,sole=sole)
   print('profile',idx,L,c,dict(cnt),'elapsed',round(time.time()-start,1),flush=True)
 print('FINAL',dict(cnt),flush=True)
 assert idx=={3:42,4:7}[f] and cnt['spines']>0 and cnt['unresolved']==0
