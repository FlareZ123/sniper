#!/usr/bin/env python3
"""Literal independent checks of mixed-block visibility and symmetric deck threshold."""
from collections import Counter
from functools import lru_cache
from itertools import combinations_with_replacement

@lru_cache(None)
def comps(n, k):
    if k == 1:
        return ((n,),)
    return tuple((i,) + s for i in range(n+1) for s in comps(n-i,k-1))

def visibility(weights,k):
    total = v = 0
    for b in sorted(weights,reverse=True):
        total += b
        v = max(v,total+(k-1)*(b-1))
    return v

@lru_cache(None)
def allocations(weights,k):
    st = {(0,)*k}
    for b in weights:
        st = {tuple(v+(b if j==i else 0) for j,v in enumerate(x))
              for x in st for i in range(k)}
    return tuple(st)

def literal_visible(M,weights):
    return any(all(a>=b for a,b in zip(M,p))
               for p in allocations(tuple(weights),len(M)))

def contingencies(weights,m):
    """Every two-presentation weight contingency, modulo simultaneous slot relabeling."""
    w = tuple(weights)+(1,)*m
    classes = sorted(set(w),reverse=True)
    ct = Counter(w)
    def rec(j,rem,rows):
        if j==len(classes):
            if all(x==0 for x in rem):
                yield tuple(rows)
            return
        for x in comps(ct[classes[j]],len(classes)):
            if all(a<=b for a,b in zip(x,rem)):
                yield from rec(j+1,tuple(b-a for a,b in zip(x,rem)),rows+[x])
    for rows in rec(0,tuple(ct[c] for c in classes),[]):
        yield tuple((a,b) for a,row in zip(classes,rows)
                    for b,num in zip(classes,row) for _ in range(num))

def literal_bad(pairs,k,n):
    """Union-find on F/G content copies, with every literal assignment edge."""
    p=Counter(pairs)
    m=p.pop((1,1),0)
    st={((0,)*k,(0,)*k)}
    for (a,b),c in p.items():
        st={(tuple(u+a*v for u,v in zip(x,z)),
             tuple(u+b*v for u,v in zip(y,z)))
            for x,y in st for z in comps(c,k)}
    profiles=comps(n,k)
    ix={x:i for i,x in enumerate(profiles)}
    L=len(profiles)
    par=list(range(2*L))
    def root(a):
        while par[a]!=a:
            par[a]=par[par[a]]
            a=par[a]
        return a
    for x,y in st:
        for z in comps(m,k):
            a=ix[tuple(u+v for u,v in zip(x,z))]
            b=L+ix[tuple(u+v for u,v in zip(y,z))]
            par[root(a)]=root(b)
    return [x for i,x in enumerate(profiles) if root(i)!=root(i+L)]

def threshold(a,b,k):
    d=a-b
    r=b%d
    return max(visibility((a,b),k),a+b+(k-1)*(b-1)+max(r,d-r))

def main():
    instances=profiles=0
    for k in range(2,5):
        for t in range(1,5):
            for ws in combinations_with_replacement(range(2,5),t):
                V=visibility(ws,k)
                for n in (V-1,V):
                    if n<sum(ws):
                        continue
                    ok=True
                    for M in comps(n,k):
                        profiles+=1
                        if not literal_visible(M,ws):
                            ok=False
                            if n==V-1:
                                break
                    assert ok==(n==V),(ws,k,n)
                instances+=1
    print("visibility:",instances,"shape/alphabet cases,",profiles,"profile checks PASS")
    decisions=checks=0
    for k,amax in ((2,40),(3,10),(4,7),(5,5)):
        for a in range(3,amax+1):
            for b in range(2,a):
                N=threshold(a,b,k)
                for n in (N-1,N):
                    outcomes=[]
                    for p in contingencies((a,b),n-a-b):
                        outcomes.append(bool(literal_bad(p,k,n)))
                        decisions+=1
                        checks+=len(comps(n,k))
                    assert (not any(outcomes))==(n==N),(a,b,k,n)
    print("two unequal blocks:",decisions,"presentation decisions,",checks,"profile checks PASS")

if __name__=="__main__":
    main()
