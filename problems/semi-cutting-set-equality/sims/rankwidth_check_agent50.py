#!/usr/bin/env python3
"""Exact capped-profile recurrence vs direct edge-deletion oracle (stdlib only)."""
from collections import defaultdict, deque
from itertools import combinations
import random


def distances(n, E, s):
    g=[[] for _ in range(n)]
    for u,v in E:g[u].append(v);g[v].append(u)
    d=[n+1]*n;d[s]=0;q=deque([s])
    while q:
        u=q.popleft()
        for v in g[u]:
            if d[v]==n+1:d[v]=d[u]+1;q.append(v)
    return d


def brute(n,E,T):
    ds={s:distances(n,E,s) for s in T}
    for b in range(len(E)+1):
        for F in combinations(E,b):
            kept=set(E)-set(F)
            if all(all(distances(n,kept,s)[t]>ds[s][t] for t in T if t!=s) for s in T):return b
    raise AssertionError('connected input required')


def profile_dp(n,E,T,b,tree,check_relevant=True):
    E=set(E); ds=[distances(n,E,s) for s in T]; d=[tuple(row[v] for row in ds) for v in range(n)]
    if check_relevant:
        E={(u,v) for u,v in E if any(ds[i][u]+1+ds[j][v]==ds[i][T[j]] or ds[i][v]+1+ds[j][u]==ds[i][T[j]] for i in range(len(T)) for j in range(i))}
    adj=[set() for _ in range(n)]
    for u,v in E:adj[u].add(v);adj[v].add(u)
    t=len(T); cap=b+1; term={v:1<<i for i,v in enumerate(T)}
    def bad(a,x,c,y):
        return any((y[i]==x[i]+1 and a>>i&1 and not c>>i&1) or (x[i]==y[i]+1 and c>>i&1 and not a>>i&1) for i in range(t))
    def merge(node):
        if isinstance(node,int):
            u=node; X={u}; neigh=frozenset(adj[u]);tab={}
            for mask in ([term[u]] if u in term else range(1<<t)):
                key=((neigh,d[u],mask,1),) if neigh else ()
                tab[key]=0
            return X,tab
        A,ta=merge(node[0]);B,tb=merge(node[1]);X=A|B;tab={}
        # Profile entry = (actual exterior neighborhood, exact distance vector, reach mask, capped count).
        for pa,ca in ta.items():
            for pb,cb in tb.items():
                cost=ca+cb
                if cost>b:continue
                for N,x,a,h in pa:
                    for M,y,c,j in pb:
                        # Complete or empty adjacency between the two classes. N is
                        # contained in V-A, M in V-B; representatives are unnecessary:
                        # cross-edge iff N contains a vertex whose outside signature is M.
                        connected=any(frozenset(adj[v]-B)==M and d[v]==y for v in N&B)
                        if connected and bad(a,x,c,y):cost+=h*j
                if cost>b:continue
                cnt=defaultdict(int)
                for N,x,a,h in pa+pb:
                    M=frozenset(N-X)
                    if M:cnt[M,x,a]=min(cap,cnt[M,x,a]+h)
                # canonical ordering of frozensets is needed (subset ordering isn't total).
                key=tuple(sorted(((M,x,a,h) for (M,x,a),h in cnt.items()),key=lambda z:(tuple(sorted(z[0])),z[1],z[2])))
                tab[key]=min(tab.get(key,cap),cost)
        return X,tab
    X,tab=merge(tree)
    assert X==set(range(n));assert all(not k for k in tab)
    return tab.get((),cap)


def random_tree(xs,rng):
    if len(xs)==1:return xs[0]
    xs=list(xs);rng.shuffle(xs);i=rng.randrange(1,len(xs))
    return (random_tree(xs[:i],rng),random_tree(xs[i:],rng))


def main():
    rng=random.Random(501203);cases=0;thresholds=0
    for n in range(2,8):
        for rep in range(30):
            # random connected simple graphs, limited size to keep brute oracle small
            E={(rng.randrange(v),v) for v in range(1,n)}
            for e in combinations(range(n),2):
                if len(E)<11 and rng.random()<.30:E.add(e)
            T=tuple(sorted(rng.sample(range(n),rng.randint(2,min(n,4)))))
            opt=brute(n,sorted(E),T);tree=random_tree(list(range(n)),rng)
            for b in set([max(0,opt-1),opt,opt+1]):
                if b<len(T)-1:continue # rank lower bound is an independent early exit
                for relevant in (False,True):
                    got=profile_dp(n,E,T,b,tree,relevant)
                    assert got==min(opt,b+1),(n,E,T,b,got,opt,relevant)
                    thresholds+=1
            cases+=1
    print(f'PASS: {cases} connected graphs, {thresholds} capped-profile comparisons, seed 501203')
if __name__=='__main__':main()
