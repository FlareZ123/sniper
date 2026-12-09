"""Finite corroboration of simultaneous nested links in dimension four."""
from itertools import combinations, product
from functools import lru_cache
from math import comb

@lru_cache(None)
def polys(l,r):
    if r-l<2:
        return [frozenset()]
    return [a|b|{(l,m,r)} for m in range(l+1,r)
            for a in polys(l,m) for b in polys(m,r)]

def inter(a,b):
    return a[0]<b[0]<a[1]<b[1]<a[2]<b[2] or b[0]<a[0]<b[1]<a[1]<b[2]<a[2]

def clamp(t,l,r):
    return tuple(sorted({max(l,min(r,x)) for x in t}))

def required(P,N,sides):
    n=N+2; apex=N+1; l=0; r=N; out=set()
    for side in 'R'+sides:
        w=l if side=='L' else r
        rep=r+1 if side=='L' else (l-1 if l>0 else apex)
        active=sorted(list(range(l,r+1))+[rep])
        mp={x:i for i,x in enumerate(active)}; m=len(active)
        if side=='L': l+=1
        else: r-=1
        if r-l<2: break
        Q={clamp(t,l,r) for t in P if len(clamp(t,l,r))==3}
        assert len(Q)==r-l-1
        for s in Q:
            for t in combinations(sorted(s+(w,rep)),3):
                x,y,z=map(mp.get,t)
                if min(y-x,z-y,m+x-z)>=2:
                    out.add(t)
    return out

if __name__=='__main__':
    for N in range(4,10):
        count=0
        for P in polys(0,N-1):
            for bits in product('LR',repeat=N-3):
                req=required(P,N,''.join(bits))
                assert len(req)==comb(N-2,2)
                assert all(min(y-x,z-y,N+2+x-z)>=2 for x,y,z in req)
                assert not any(inter(a,b) for a,b in combinations(req,2))
                count+=1
        print('PASS',N,count,flush=True)
