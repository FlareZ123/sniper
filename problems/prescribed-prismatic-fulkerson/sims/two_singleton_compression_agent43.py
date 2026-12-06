"""Independent exact two-singleton suppression check; standard Python 3."""
from itertools import combinations, permutations
from functools import lru_cache
from random import Random

def reduced(red,blue,a,b):
    n=len(red); E=[]
    for t,order in enumerate((red,blue)):
        p={v:i for i,v in enumerate(order)}
        for i,u in enumerate(order):
            v=order[(i+1)%n]
            w=2-(i-p[a])%n%2-(i-p[b])%n%2
            if w:E.append((t*n+u,t*n+v,w))
    E.extend((v,n+v,1) for v in red if v not in (a,b))
    A=[[] for _ in range(2*n)]
    for i,(u,v,w) in enumerate(E):
        A[u].append((i,v,w));A[v].append((i,u,w))
    for x in A:
        assert sum(w for _,_,w in x)==3
        assert sorted(w for _,_,w in x) in ([1,2],[1,1,1])
    core={v for v in range(2*n) if len(A[v])==3};out=[];seen=set()
    for u in sorted(core):
        for k,v,w in A[u]:
            if k in seen:continue
            seen.add(k)
            while v not in core:
                k2,z,w2=next(t for t in A[v] if t[0]!=k)
                assert k2 not in seen and w+w2==3
                seen.add(k2);k,v,w=k2,z,w2
            out.append((u,v))
    return out

def colorable(edges):
    if any(u==v for u,v in edges):return False
    used={u:0 for e in edges for u in e}
    edges=list(edges)
    def go(k):
        if k==len(edges):return True
        j=min(range(k,len(edges)),key=lambda i:(7&~(used[edges[i][0]]|used[edges[i][1]])).bit_count())
        edges[k],edges[j]=edges[j],edges[k]
        u,v=edges[k];available=7&~(used[u]|used[v])
        while available:
            c=available&-available;available-=c;used[u]^=c;used[v]^=c
            if go(k+1):return True
            used[u]^=c;used[v]^=c
        edges[k],edges[j]=edges[j],edges[k]
        return False
    return go(0)

def direct(red,blue,a,b):
    n=len(red);full=(1<<n)-1;rest=full^((1<<a)|(1<<b));G=[]
    for s in range(1,1<<n):
        if s&rest!=s or s.bit_count()%2==0:continue
        ok=True
        for order in (red,blue):
            p=[i for i,v in enumerate(order) if s>>v&1]
            if not all((j-i)%2 for i,j in zip(p,p[1:]+[p[0]+n])):ok=False;break
        if ok:G.append(s)
    gs=set(G)
    for s in G:
        for t in G:
            if not(s&t) and rest^s^t in gs:return True
    return False

if __name__=='__main__':
    rng=Random(43);count=0
    for n in (5,7,9,11):
        red=tuple(range(n));orders=((0,)+p for p in permutations(range(1,n))) if n<=7 else (tuple(rng.sample(red,n)) for _ in range(80))
        for blue in orders:
            for a,b in combinations(red,2):
                assert colorable(reduced(red,blue,a,b))==direct(red,blue,a,b),(red,blue,a,b)
                count+=1
    red=tuple(range(11));blue=(0,2,6,3,9,5,10,7,8,1,4)
    assert not colorable(reduced(red,blue,0,2))
    assert not direct(red,blue,0,2)
    print('PASS:',count,'exact pair-extension comparisons; Petersen pentagon obstruction')
