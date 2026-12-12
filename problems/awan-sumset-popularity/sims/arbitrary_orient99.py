"""Explore generic linear-order orientations of rank-two fans, exact arithmetic."""
from projected_moment99 import *
from functools import cmp_to_key

def half(p): return 0 if p[1]>0 or p[1]==0 and p[0]>0 else 1

def cmp(p,q):
    if half(p)!=half(q):return half(p)-half(q)
    return -1 if det(p,q)>0 else 1 if det(p,q)<0 else 0

def orient(P,ell):
    D={p:d for p,d in P.items() if dot(p,ell)<0}
    assert 2*len(D)==len(P)
    return {p:d for p,d in D.items() if not any(r!=p and all(max(0,x)<=max(0,y) for x,y in zip(e,d)) for r,e in D.items())}

def check():
    rng=Random(99);stats=Counter();examples=[]
    for _ in range(90000):
        h=rng.randrange(20,181);v=sample(5,h,rng)
        if v is None:continue
        z,P=v;stats['profiles']+=1
        rowfans=[minimum_fan(P,i) for i in range(5)]
        if min(map(len,rowfans))<=5:continue
        stats['row_long']+=1
        rays=sorted(P,key=cmp_to_key(cmp));best=min(map(len,rowfans));best_common=best
        for a,b in zip(rays,rays[1:]+rays[:1]):
            c=add(a,b);ell=(-c[1],c[0]);F=orient(P,ell)
            if len(F)<best:best=len(F)
            if any(all(d[j]<0 for d in F.values()) for j in range(5)):best_common=min(best_common,len(F))
            R=sorted(F,key=cmp_to_key(cmp));assert all(det(x,y)==1 or det(x,y)==-1 for x,y in zip(R,R[1:]+R[:1]))
            stats['orientations']+=1
        stats['min_arbitrary',best]+=1
        stats['min_common_negative',best_common]+=1
        if best<=5:stats['improved_to_short']+=1
        if best_common<=5:stats['common_short']+=1
        if stats['profiles']>=600 and stats['row_long']>=100:break
    print(dict(stats))
if __name__=='__main__':check()
