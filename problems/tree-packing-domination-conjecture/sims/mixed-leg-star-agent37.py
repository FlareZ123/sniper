#!/usr/bin/env python3
"""Independent exact rooted packing-domination profile regression."""
from functools import lru_cache
from itertools import product, combinations_with_replacement

@lru_cache(None)
def path(n):
    assert n>=1
    return () if n==1 else (path(n-1),)

@lru_cache(None)
def profile(t,d):
    # a: nearest selected distance, capped at d+1 (>=4);
    # b: greatest undominated distance, -1 if none.
    # A non-root subtree with an undominated vertex at depth >=d
    # cannot be repaired by any external center; discard.
    p={(0,-1):1,(d+1,0):0}
    for child in t:
        new={}
        for (a,b),c in p.items():
            for (A,B),C in profile(child,d).items():
                A=min(A+1,d+1)
                if B>=0:B+=1
                if a+A<=3:continue
                bb=-1 if b>=0 and b+A<=d else b
                BB=-1 if B>=0 and B+a<=d else B
                bn=max(bb,BB)
                if bn>=d:continue
                key=(min(a,A),bn)
                new[key]=min(new.get(key,10**9),c+C)
        p=new
    return p

def tree(ds,d,extra):
    return tuple(tuple([path(d)]*s+[path(d-1)]*t+
                       ([path(d-2)] if extra else [])) for s,t in ds)

def exact(t,d):
    return min(v for (a,b),v in profile(t,d).items() if b==-1)

def main():
    pairs=list(product(range(1,4),range(3)))
    ct=0
    for d in range(3,9):
        for H in range(1,5):
            for ds in combinations_with_replacement(pairs,H):
                L=sum(s for s,t in ds); T=sum(t for s,t in ds)
                expected=L-max(0,max(s+t for s,t in ds)-T-1)
                for extra in (False,True):
                    got=exact(tree(ds,d,extra),d)
                    assert got==expected,(d,ds,extra,got,expected)
                    ct+=1
    assert ct==8568
    print("PASS",ct,"mixed-star instances")
if __name__=="__main__":main()
