#!/usr/bin/env python3
"""Exact local one-hole run-length and final quotient band checks."""
from functools import lru_cache
import numpy as np

@lru_cache(None)
def masks(n):
    if n<=0:return (0,)
    return masks(n-1)+tuple(x|(1<<(n-1))for x in masks(n-2))

def submatch(available):
    if not available:
        yield 0;return
    bit=available&-available
    yield from submatch(available^bit)
    for x in submatch(available&~(bit|bit<<1)):
        yield x|bit

def graph(a,K):
    U=(1<<a)-1;V=(1<<(a-1))-1
    alt=sum(1<<j for j in range(0,a,2));exc={alt,U^alt}
    S=[(e,p)for e in masks(a)if e not in exc
       for p in submatch(V&~(e|e>>1))]
    idx={s:i for i,s in enumerate(S)};edges=[[]for _ in range(K+1)]
    for i,(e,p) in enumerate(S):
        for o in submatch(V&~(e|e>>1|p)):
            free=U^(e|o|o<<1)
            def choose(f,h):
                bad=f&(f<<1)
                if bad:
                    if h==K:return
                    bit=bad&-bad
                    yield from choose(f^bit,h+1)
                    yield from choose(f^(bit>>1),h+1)
                else:
                    yield f,h
                    if h<K:
                        bits=f
                        while bits:
                            bit=bits&-bits;bits^=bit
                            yield from choose(f^bit,h+1)
            for f,h in set(choose(free,0)):
                if f not in exc:edges[h].append((i,idx[f,o]))
    return S,[np.array(x,dtype=np.int32).reshape(-1,2).T for x in edges]

def local(a):
    S,E=graph(a,1);N=len(S);X,Y=E[0]
    f=np.zeros(N,np.int32);g=f.copy()
    for _ in range(a):
        u=f.copy();np.maximum.at(u,Y,f[X]+1);f=u
        u=g.copy();np.maximum.at(u,X,g[Y]+1);g=u
    assert max(f)<=a-1 and max(g)<=a-1
    X,Y=E[1];sel=np.array([S[i][1]!=0 for i in Y]);mx=int(max(f[X[sel]]+1+g[Y[sel]],default=0))
    assert mx<=a
    return N,len(X),mx

def global_band(a):
    m=a//2;K=m-2
    if K<1:return 0,0
    S,E=graph(a,K);N=len(S)
    init=np.array([m-e.bit_count()if p==0 else 10000 for e,p in S],np.int32)
    dest=np.array([i for i,(e,p) in enumerate(S)if not e]);d=init.copy();cases=attain=0
    for b in range(1,a*K+m+1):
        z=np.full(N,10000,np.int32)
        for h,(X,Y) in enumerate(E):np.minimum.at(z,Y,d[X]+h)
        d=z
        q,r=divmod(b,a);eps=a*b%2
        if 1<=q<=K and m-eps-q>=2 and (m-eps-q)%2==0:
            actual=int(min(d[dest]))<=q
            expected=r==m or (a%2==0 and r==m-1)
            assert actual==expected,(a,b,q,r,actual,expected,min(d[dest]))
            cases+=1;attain+=actual
    return cases,attain

if __name__=='__main__':
    for a in range(3,17):print('local',a,*local(a),flush=True)
    cases=attain=0
    for a in range(6,14):
        c,h=global_band(a);cases+=c;attain+=h;print('global',a,c,h,flush=True)
    print('PASS',cases,'global cases;',attain,'attaining the gain')
