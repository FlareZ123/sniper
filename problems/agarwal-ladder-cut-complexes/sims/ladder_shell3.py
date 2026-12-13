"""Explicit 3-cut shelling; full finite shelling criterion replay."""
from ladder_q92_check import graph,disconnect
from itertools import combinations

def shelling3(n,t):
    G=graph(n,t);N=2*n;V=set(range(N));u=0;v=2
    order=[u,v];remaining=V-{u,v}
    while remaining:
        w=min(w for w in remaining if G[w]&set(order))
        order.append(w);remaining.remove(w)
    exc=frozenset(G[u]);out=[]
    for i,w in enumerate(order):
        later=set(order[i+1:]);C=G[w]&later;I=later-C
        def forbidden(a,b):
            X={w,a,b}
            return frozenset(X)==exc or not disconnect(G,V-X)
        peo=sorted(I)+sorted(C)
        if i==1:
            c=next(x for x in G[u] if x//2==(n-1))
            peo.remove(c);peo.insert(0,c)
        for j,a in enumerate(peo):
            for b,d in combinations(peo[j+1:],2):
                assert not(forbidden(a,b) and forbidden(a,d)) or forbidden(b,d)
            for b in peo[j+1:]:
                if not forbidden(a,b):out.append(sum(1<<x for x in (w,a,b)))
    out.append(sum(1<<x for x in exc))
    return out

def check(n,t):
    G=graph(n,t);N=2*n;V=set(range(N))
    order=shelling3(n,t)
    true={sum(1<<x for x in S) for S in combinations(V,3) if disconnect(G,V-set(S))}
    assert len(order)==len(set(order)) and set(order)==true
    seen=set()
    for S in order:
        good=0
        for y in range(N):
            if not (S>>y)&1:continue
            for x in range(N):
                if (S>>x)&1:continue
                if (S^(1<<y))|(1<<x) in seen:good|=1<<x
        assert all(T&good for T in seen)
        seen.add(S)
    return len(order)
if __name__=='__main__':
    for n in range(5,16):
        for t in (0,1):print(n,t,check(n,t))
