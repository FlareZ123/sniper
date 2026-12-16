from itertools import combinations, product
from collections import defaultdict, deque

def deficit(n, edges, S):
    return sum(bool(S & ((1<<u)|(1<<v))) for u,v in edges)-S.bit_count()

def components(n, edges, removed=()):
    adj=[[] for _ in range(n)]
    for i,(u,v) in enumerate(edges):
        if i not in removed:
            adj[u].append(v); adj[v].append(u)
    unseen=set(range(n)); out=[]
    while unseen:
        v=unseen.pop(); Q=[v]; cc={v}
        for u in Q:
            for z in adj[u]:
                if z in unseen: unseen.remove(z); Q.append(z); cc.add(z)
        out.append(cc)
    return out

def fast_leading(n,edges,b):
    root=n; delta=0; K=1
    adj=[[] for _ in range(n+1)]
    for u,v in edges: adj[u].append(v); adj[v].append(u)
    for X in components(n+1,edges):
        m=sum(len(adj[u]) for u in X)//2
        rooted=root in X
        if not rooted and m==len(X)-1:
            delta-=1; continue
        deg={u:len(adj[u]) for u in X}; queue=deque(u for u in X if u!=root and deg[u]<=1)
        alive=set(X); F=defaultdict(lambda:1)
        while queue:
            u=queue.popleft()
            if u not in alive: continue
            alive.remove(u)
            par=[v for v in adj[u] if v in alive]
            assert len(par)==1
            v=par[0]; F[v]*=1+F[u]
            deg[v]-=1
            if v!=root and deg[v]==1: queue.append(v)
        P=1
        for v in alive: P*=F[v]
        if not rooted and m==len(X): P+=1
        K*=P
    if delta<0: return b+1-delta,K
    if K>1: return b+1,K-1
    sets=set()
    for k in range(min(2,len(edges))+1):
        for F in combinations(range(len(edges)),k):
            for X in components(n+1,edges,F):
                if root not in X:
                    S=sum(1<<u for u in X)
                    if deficit(n,edges,S)==1: sets.add(S)
    return b,1+len(sets)

def brute(n,edges,b):
    ds=[b+1-deficit(n,edges,S) for S in range(1,1<<n)]+[b]
    D=max(ds); return D,ds.count(D)

def independent_counts(n,nbrs):
    total=0; a=-1; k=0
    for S in range(1<<n):
        u=sum(not (S&N) for N in nbrs); s=S.bit_count()
        total+=1<<u
        if s+u>a: a=s+u; k=1
        elif s+u==a: k+=1
    return total,a,k

def gadget(n,E):
    b=len(E); N=n+b; forced=[1<<(N+j) for j in range(4)]
    nbrs=[e|(1<<(n+i)) for i,e in enumerate(E)]
    nbrs += [(1<<i)|forced[0]|forced[1] for i in range(n)]
    nbrs += [sum(forced)-v for v in forced]
    assert all(x.bit_count()==3 for x in nbrs) and len(nbrs)==len(set(nbrs))
    rows=[sum(1<<i for i,x in enumerate(nbrs) if x>>j&1) for j in range(N+4)]
    assert len(set(rows))==len(rows)
    return N+4,nbrs

if __name__=='__main__':
    checked=0; gc=0
    for n in range(5):
        types=list(combinations(range(n+1),2))
        for mult in product(range(3),repeat=len(types)):
            es=[e for e,k in zip(types,mult) for _ in range(k)]
            b=len(es)+1
            assert fast_leading(n,es,b)==brute(n,es,b),(n,es,fast_leading(n,es,b),brute(n,es,b))
            checked+=1
    for n in range(1,5):
        allE=[(1<<u)|(1<<v) for u,v in combinations(range(n),2)]
        for mask in range(1<<len(allE)):
            E=[e for j,e in enumerate(allE) if mask>>j&1]
            N,nbrs=gadget(n,E)
            total0,a0,k0=independent_counts(n,E)
            total,a,k=independent_counts(N,nbrs)
            assert a==N and k==total0+1,(n,E,a,k,N,total0)
            gc+=1
    print('Rank <=2 leading coefficient cases:',checked,'; rank-3 corona gadget cases:',gc)
