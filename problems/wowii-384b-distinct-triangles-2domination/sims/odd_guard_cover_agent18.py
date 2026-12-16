"""Exact necessary pair-guard covers for odd C matching cuts, d=a+b-z=2.
The two strict/degree-three tight labels occupy 2,3.  A selected unblocked
set P consists of all or some unblocked A-heavy vertices and z selected T4s.
For a full P' use every T4 (zP=z); for a heavy-only subset use zP=0.
All computations are small finite graph / set-cover enumeration.
"""
from itertools import combinations
from functools import lru_cache
from math import comb
import sys,time

@lru_cache(None)
def cover_possible(m,a,b,t,z,zP):
 assert a+b-z==2 and 0<=zP<=z and zP<=m
 E=list(combinations(range(m),2));ei={e:i for i,e in enumerate(E)};full=(1<<len(E))-1
 def pmask(xs):return sum(1<<ei[e] for e in combinations(sorted(xs),2))
 T=[(xs,pmask(xs)) for xs in combinations(range(m),3)]
 P=[(xs,1<<k) for k,xs in enumerate(E)]
 t4mask=pmask(range(zP));sat=a>0 and t==2*a
 highlim=min(t,2*(a-z));tm=6 if z<=1 else 5 if z==2 else 4
 labelsets=[tuple(L for L in range(4,9) if L not in Z) for Z in combinations(range(4,tm+1),z)]
 stats=[0,0,0]
 for r in range(m-zP+1):
  f=m-r
  for G in range(1<<len(E)):
   if G&t4mask!=t4mask:continue
   d=[0]*m;exception=0
   for k,(u,v) in enumerate(E):
    if G>>k&1:
     d[u]+=1;d[v]+=1
     if u<f or v<f:exception|=1<<k
   if any(x>2 for x in d[:f]):continue
   M=full^exception
   if not M:return True,(r,G,(),stats)
   if M.bit_count()>3*(3-z)+min(highlim,2):continue
   stats[0]+=1
   # Test all possible occupied T4 triangle-label sets.
   for labs in labelsets:
    opts={}
    for L in labs:
     o=[]
     # ordinary: c=3,i=1,l=0. A full P-neighbor triple contains no
     # tight A unless a selected T4 lies in it. For 2-P triples we
     # permit an arbitrary outside A neighbor, and if nonsaturated
     # with A-tight available we relax its possible blocking effect.
     if L<=6:
      for xs,cm in T:
       if not cm&M or (cm&G).bit_count()<L-3:continue
       if sat and any(x<zP for x in xs):continue
       free=not any(x<zP for x in xs)
       o.append((cm&M,xs,free,0))
      for xs,cm in P:
       if not cm&M or (L==6 and not cm&G):continue
       if sat and any(x<zP for x in xs):continue
       free=(a==0 or sat) and not any(x<zP for x in xs)
       for k in range(3 if free else 1):o.append((cm&M,xs+(m+k,),free,0))
     # heavy: c=3,i=2,l=0, margin one, requires strict T3 A neighbor,
     # so two P neighbors and no T4. Mixed edges <=5, A-subset edges
     # <=1+[xy], own-neighbor edges <=1 (zero if t<=2).
     if highlim:
      for xs,cm in P:
       if not cm&M or any(x<zP for x in xs):continue
       cap=6+int(t>=3)+int(bool(cm&G))
       if L<=cap:o.append((cm&M,xs,False,1))
     opts[L]=tuple(o)
    # Search a minimal cover, at most one candidate per actual distinct
    # guard label. Every selected guard covers a currently uncovered pair.
    def rec(rem,unused,chosen,baddeg,nh):
     if not rem:return tuple(chosen)
     if sum(3 if L<=6 else 1 for L in unused)<rem.bit_count():return None
     # choose missing pair with fewest available candidates
     bits=[1<<k for k in range(len(E)) if rem>>k&1]
     bit=min(bits,key=lambda bit:sum(bool(o[0]&bit) and nh+o[3]<=highlim for L in unused for o in opts[L]))
     for L in unused:
      for cm,xs,free,heavy in opts[L]:
       if not cm&bit or nh+heavy>highlim:continue
       # No duplicate coverage needed in a minimal cover. A nonadjacent
       # pair of free ordinary guards cannot have a common-neighbor set
       # with a universal vertex (swap removing that vertex).
       deg=0;bd=list(baddeg);ok=True
       if free:
        for k,(_,_,ys,yfree,_) in enumerate(chosen):
         if not yfree:continue
         I=set(xs)&set(ys)
         if not I:continue
         forced=any(all(v==w or v<m and w<m and G>>ei[tuple(sorted((v,w)))]&1 for w in I) for v in I)
         if forced:
          deg+=1;bd[k]+=1
          if deg>1 or bd[k]>1:ok=False;break
       if not ok:continue
       ans=rec(rem&~cm,tuple(v for v in unused if v!=L),chosen+[(L,cm,xs,free,heavy)],bd+[deg],nh+heavy)
       if ans is not None:return ans
     return None
    ans=rec(M,labs,[],[],0)
    if ans is not None:return True,(r,G,ans,stats)
  stats[1]+=1
 return False,stats

if __name__=='__main__':
 if len(sys.argv)>1:
  args=tuple(map(int,sys.argv[1:]));start=time.monotonic();print(args,cover_possible(*args),'seconds',time.monotonic()-start,flush=True)
 else:
  for a,b,t,z,zP,m in [(0,2,0,0,0,5),(1,1,1,0,0,6),(1,1,2,0,0,6),(2,0,2,0,0,6),(2,0,3,0,0,6),(2,0,3,0,0,5),(1,2,0,1,1,5),(1,2,1,1,1,5),(1,2,2,1,1,5)]:
   args=(m,a,b,t,z,zP);start=time.monotonic();print(args,cover_possible(*args),'seconds',time.monotonic()-start,flush=True)
