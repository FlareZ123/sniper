#!/usr/bin/env python3
"""All compressed cell patterns of a prescribed number of reflex corners."""
from itertools import product
from reptile import canon,has_hole,picture
from functools import lru_cache
import itertools as it

def compressed_types(r):
    out=set()
    for w in range(1,r+2):
        for h in range(1,r+2):
            cells=list(product(range(w),range(h)))
            for mask in range(1,1<<len(cells)):
                S={p for i,p in enumerate(cells) if mask>>i&1}
                if min(x for x,y in S)!=0 or min(y for x,y in S)!=0 or max(x for x,y in S)!=w-1 or max(y for x,y in S)!=h-1:continue
                if any(all(((x,y) in S)==((x+1,y) in S) for y in range(h)) for x in range(w-1)):continue
                if any(all(((x,y) in S)==((x,y+1) in S) for x in range(w)) for y in range(h-1)):continue
                todo=[next(iter(S))];seen=set(todo)
                for x,y in todo:
                    for p in [(x+1,y),(x-1,y),(x,y+1),(x,y-1)]:
                        if p in S and p not in seen:seen.add(p);todo.append(p)
                if seen!=S or has_hole(tuple(S)):continue
                con=ref=0;ok=True
                for x,y in product(range(w+1),range(h+1)):
                    b=[(x,y) in S,(x-1,y) in S,(x-1,y-1) in S,(x,y-1) in S]
                    if sum(b)==1:con+=1
                    elif sum(b)==3:ref+=1
                    elif sum(b)==2 and b[0]==b[2]:ok=False;break
                if ok and ref==r and con==r+4:out.add(canon(tuple(S)))
    return sorted(out)

def rect_decompose(S,w,h):
 S=frozenset(S)
 @lru_cache(None)
 def f(T):
  if not T:return ()
  p=min(T);best=None
  for a in range(p[0]+1):
   for b in range(p[0]+1,w+1):
    for c in range(p[1]+1):
     for d in range(p[1]+1,h+1):
      R=frozenset(it.product(range(a,b),range(c,d)))
      if R<=T:
       ans=((a,b,c,d),)+f(T-R)
       if best is None or len(ans)<len(best):best=ans
  return best
 return f(S)

def corners(S,w,h):
 S=set(S);out=[]
 for x,y in it.product(range(w+1),range(h+1)):
  q=[(x,y),(x-1,y),(x-1,y-1),(x,y-1)]
  flags=[p in S for p in q]
  if sum(flags)==1:out.append((x,y,[(1,1),(-1,1),(-1,-1),(1,-1)][flags.index(True)]))
 return out

if __name__=='__main__':
 import sys
 for r in map(int,sys.argv[1:]):
  shapes=compressed_types(r);print(r,len(shapes))
  for i,s in enumerate(shapes):print(i,s,'\n'+picture(s))
