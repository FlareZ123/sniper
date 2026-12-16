#!/usr/bin/env python3
"""Literal synchronous exact-cover replay for K(3r,3,r)."""
from itertools import combinations
from functools import lru_cache

def verify(r,verbose=True):
    n=3*r
    allmask=(1<<n)-1
    V={sum(1<<j for j in c) for c in combinations(range(n),3)}
    def mask(*x):return sum(1<<j for j in x)
    if r==3:
        sources=[146,50,22,261,148,321,352,100,131,266]
    else:
        g=list(range(r));x=list(range(r,2*r));y=list(range(2*r,3*r))
        sources=[mask(g[i],x[i],y[i]) for i in range(r-1)]
        sources += [mask(g[0],x[j],y[j]) for j in range(1,r)]
        sources += [mask(g[0],x[0],x[1])]
        sources += [mask(g[0],x[0],y[j]) for j in range(1,r)]
        A=mask(x[-1],y[-1],x[0]);B=mask(x[1],x[2],y[2])
        sources += [A,B,None]
    F=set(); hist=[]; actual=[]
    for t,s in enumerate(sources,1):
        if F==V:break
        if s is None or s in F:s=min(V-F)
        actual.append(s)
        inc=[[] for _ in range(n)]
        for a in F:
            for i in range(n):
                if a>>i&1:inc[i].append(a)
        @lru_cache(None)
        def cover(m):
            if not m:return True
            i=(m&-m).bit_length()-1
            return any(a&m==a and cover(m^a) for a in inc[i])
        F=F|{s}|{a for a in V-F if cover(allmask^a)}
        hist.append(len(F))
        if r>=4 and t==n-1:
            assert all(mask(c,x[i],y[j]) in F for c in g for i in range(r-2) for j in range(r-1))
            assert all(mask(c,x[r-2],y[j]) in F for c in g[1:] for j in range(r-1))
            assert all(mask(c,x[0],x[1]) in F and mask(c,y[0],y[1]) in F for c in g)
        if r>=4 and t==n:
            assert all(mask(c,x[i],y[j]) in F for c in g for i in range(r-1) for j in range(r))
            assert all(mask(c,x[-1],y[j]) in F for c in g[1:] for j in range(r))
            assert all(mask(c,d,z) in F for c,d in combinations(g,2) for z in x+y if not (A>>z&1))
    assert len(actual)==n+1 and F==V,(r,len(actual),hist)
    if verbose:print('r',r,'rounds',len(actual),'vertices',len(V),'last',hist[-4:],flush=True)
    return hist
if __name__=='__main__':
    for r in range(3,9):verify(r)
