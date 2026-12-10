"""Exact phase-specific normalized-core occupancy cuts."""
from collections import Counter,defaultdict
from itertools import combinations
from functools import lru_cache
import numpy as np
from phase_residual_agent26 import parts
@lru_cache(None)
def maximal_cliques(m,edges):
    out=[]
    for mask in range(1,1<<m):
        q=[i for i in range(m) if mask>>i&1]
        if all((i-j)%m in edges for i,j in combinations(q,2)):
            if not any(all((v-i)%m in edges for i in q) for v in range(m) if not mask>>v&1):out.append(mask)
    return tuple(out)
def phase_counts(C,m,D,Amax=6,Bmax=5):
    """Count all normalized lists by trimmed core and end phases."""
    W=[parts(w) for w in C if 'a' in w];out=Counter()
    def rec(l,g,r):
        a=len(g)+1;b=sum(g)
        out[(g,l%m,r%m)]+=1
        assert out[(g,l%m,r%m)]==1
        for L,h,R in W:
            if a+len(h)+1>Amax:continue
            t=r+L
            for gap in range(t,Bmax-b-sum(h)+1,m):
                rec(l,g+(gap,)+h,R)
    for l,g,r in W:
        if len(g)<Amax and sum(g)<=Bmax:rec(l,g,r)
    return out
def phase_rows(R,base,ws,m,D,Amax=6,Bmax=5):
    I=maximal_cliques(m,frozenset(D));J=maximal_cliques(m,frozenset(set(range(1,m))-set(D)))
    ci=max(x.bit_count() for x in I);cj=max(x.bit_count() for x in J)
    keys=defaultdict(list)
    def project(counts):
        v=Counter()
        for (g,l,r),n in counts.items():
            v[g,'pair',l,r]+=n
            v[g,'all']+=n
            for mask in I:
                if mask>>l&1:v[g,'input',mask]+=n
            for mask in J:
                if mask>>r&1:v[g,'output',mask]+=n
        return v
    def cap(key):
        return {'pair':1,'all':m,'input':ci,'output':cj}[key[1]]
    old=project(phase_counts(base,m,D,Amax,Bmax))
    assert all(v<=cap(k) for k,v in old.items())
    for i,w in enumerate(ws):
        new=project(phase_counts(base+[w],m,D,Amax,Bmax))
        assert all(v<=cap(k) for k,v in new.items())
        new.subtract(old)
        for k,v in new.items():
            if v:assert v>0;keys[k].append((i,v))
    n=0
    for k,inds in keys.items():
        b=cap(k)-old[k]
        if sum(v for i,v in inds)<=b:continue
        row=np.zeros(len(ws),dtype=np.int64)
        for i,v in inds:row[i]=v
        n+=bool(R.add(row,b,('phase-core',k)))
    return n
