from collections import Counter
from math import comb
from functools import lru_cache

# Canonical vector as a sorted tuple of (size,multiplicity).
def canon(c):
    return tuple(sorted((u,k) for u,k in c.items() if k))

def source(n):
    k=(n+1).bit_length()-1
    k//=2
    q,r=divmod(n+1, 1<<k)
    m=q-1
    w=[q<<j for j in range(k)]
    w[-1]+=r
    return m,w

def collision(c):
    seen=1
    for u,k in c:
        new=0
        for j in range(k+1):
            add=seen << (j*u)
            if new&add: return True
            new|=add
        seen=new
    return False

# Every possible inverse of one merge. The output sizes >1 are singletons.
def parents(c):
    c=Counter(dict(c))
    for a in c:
        if a==1: continue
        assert c[a]==1
        base=c.copy(); del base[a]
        for u in range(1,a//2+1):
            if a%u==0 and u not in base:
                x=base.copy(); x[u]+=a//u
                yield canon(x)
            v=a-u
            if u<v and (u not in base or v not in base):
                x=base.copy(); x[u]+=1; x[v]+=1
                yield canon(x)

def children(c):
    c=Counter(dict(c))
    for u,p in c.items():
        if p>1:
            x=c.copy(); del x[u]; x[u*p]+=1
            yield canon(x)
        for v,q in c.items():
            if u<v:
                t=min(p,q)
                x=c.copy(); x[u]-=t; x[v]-=t; x[u+v]+=t
                yield canon(x)

def comps(m,k):
    if k==1:
        yield (m,)
    else:
        for t in range(m+1):
            for rest in comps(m-t,k-1): yield (t,)+rest

ncheck=parentscheck=desccheck=0
for n in range(15,1001):
    m,w=source(n)
    assert m+sum(w)==n
    c=canon(Counter({1:m,**dict.fromkeys(w,1)}))
    assert not collision(c)
    for x in parents(c):
        assert collision(x),(n,c,x)
        parentscheck+=1
    ncheck+=1
    if n<=100:
        reached={c}; todo=[c]
        while todo:
            for x in children(todo.pop()):
                if x not in reached:
                    reached.add(x); todo.append(x)
        targets={tuple((a+t,1) for a,t in zip(w,ts)) for ts in comps(m,len(w))}
        assert len(targets)==comb(m+len(w)-1,len(w)-1)
        assert targets<=reached
        desccheck+=len(targets)
print(f'{ncheck} exact source totals, {parentscheck} inverse-merge collision checks, {desccheck} squarefree target descendants verified')
