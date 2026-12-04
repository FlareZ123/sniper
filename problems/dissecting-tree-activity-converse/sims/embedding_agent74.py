"""Exact diagnostics for A74 embedding semi-passivity theorems (stdlib only).
Run: python3 embedding_agent74.py. All claims in manuscript analytic;
this independently checks direct tour orders, fundamental cuts and enumerations.
"""
from itertools import combinations, product, permutations
from collections import Counter
from random import Random
from math import factorial, prod


def spanning_trees(n, edges):
    for t in combinations(range(len(edges)), n-1):
        p = list(range(n))
        def root(v):
            while p[v] != v:
                v = p[v]
            return v
        for i in t:
            u,v = edges[i]
            p[root(u)] = root(v)
        if len({root(v) for v in range(n)}) == 1:
            yield frozenset(t)


def ribbons(n, edges):
    inc = [[i for i,e in enumerate(edges) if v in e] for v in range(n)]
    yield from product(*[[(r[0],)+p for p in permutations(r[1:])] for r in inc])


def tour(n, edges, tree, ribbon, basis):
    u,e = basis
    order = []
    while not order or (u,e) != basis:
        order.append((u,e))
        x,y = edges[e]
        if e in tree:
            u = x+y-u
        cyc = ribbon[u]
        e = cyc[(cyc.index(e)+1) % len(cyc)]
        assert len(order) <= 2*len(edges)
    assert len(order) == 2*len(edges)
    assert len(set(order)) == len(order)
    return {p:i for i,p in enumerate(order)}


def statistics(n, edges, tree, ribbon, basis):
    pos = tour(n, edges, tree, ribbon, basis)
    bad = [i for i,(u,v) in enumerate(edges) if i not in tree and pos[(u,i)] > pos[(v,i)]]
    parent = [None]*n
    parent[basis[0]] = -1
    order = [basis[0]]
    for u in order:
        for i in tree:
            x,y = edges[i]
            if u not in (x,y):
                continue
            v=x+y-u
            if parent[v] is None:
                parent[v]=u
                order.append(v)
    desc=[{i} for i in range(n)]
    for u in order[:0:-1]:
        desc[parent[u]] |= desc[u]
    passive=set()
    bp=0
    for i in tree:
        u,v = edges[i]
        child = v if parent[v] == u else u
        S=desc[child]
        away = child==v
        cut=[j for j,(x,y) in enumerate(edges) if (x in S)!=(y in S)]
        largest=max(cut,key=lambda j:pos[(edges[j][0],j)])
        p=(edges[largest][1] in S)!=away
        if p:
            passive.add(i)
        mixed=len({edges[j][1] in S for j in cut})==2
        late=any(edges[j][0] not in S and pos[(edges[j][0],j)] > pos[(child,i)] for j in cut if i!=j)
        assert p == (mixed and (not late if away else late))
        bp += away and mixed
    if bad:
        i=max(bad,key=lambda j:pos[(edges[j][0],j)])
        u,v=edges[i]
        # Unique tree path, oriented from u to v (independent of rooted tour).
        par={u:None};queue=[u]
        for a in queue:
            for j in tree:
                x,y=edges[j]
                if a not in (x,y): continue
                b=x+y-a
                if b not in par:
                    par[b]=(a,j);queue.append(b)
        path=[];x=v
        while x!=u:
            a,j=par[x];path.append((a,x,j));x=a
        backwards={j for a,b,j in path if edges[j]!=(a,b)}
        assert len(backwards)==(len(path)-1)//2>0
        assert backwards <= passive
    else:
        assert len(passive)==bp
    return len(passive),bp,not bad


def all_orientations(n):
    pairs=list(combinations(range(n),2))
    for m in range(n-1,len(pairs)+1):
        for G in combinations(pairs,m):
            tree=next(spanning_trees(n,G),None)
            if tree is None:continue
            tree=sorted(tree)
            for signs in product([-1,1],repeat=n-1):
                h=[None]*n;h[0]=0;queue=[0]
                for u in queue:
                    for i,s in zip(tree,signs):
                        x,y=G[i]
                        if u not in (x,y): continue
                        v=x+y-u
                        if h[v] is None:
                            h[v]=h[u]+(s if u==x else -s);queue.append(v)
                if not all(abs(h[u]-h[v])==1 for u,v in G):continue
                yield tuple((u,v) if h[u]<h[v] else (v,u) for u,v in G)


def compatible(n, edges, a,b):
    # Strong-connectivity obstruction, via independent reachability searches.
    D=[edges[i] for i in a]+[edges[i][::-1] for i in b]
    def reaches(D):
        q=[0];s={0}
        for u in q:
            for x,y in D:
                if x==u and y not in s:
                    q.append(y);s.add(y)
        return len(s)==n
    return not (reaches(D) and reaches([(v,u) for u,v in D]))


def dissections(n,edges,ts,volume):
    adj=[{j for j in range(i+1,len(ts)) if compatible(n,edges,t,ts[j])} for i,t in enumerate(ts)]
    def rec(P,S):
        if len(S)==volume:
            yield tuple(S);return
        while len(P)>=volume-len(S):
            i=min(P);P.remove(i)
            yield from rec(P&adj[i],S+[i])
    yield from rec(set(range(len(ts))),[])


def check_small():
    graph_count=basis_count=tree_count=0
    for n in range(2,6):
        for E in all_orientations(n):
            graph_count+=1
            ts=list(spanning_trees(n,E))
            for R in ribbons(n,E):
                for v in range(n):
                    for e in R[v]:
                        ss=[statistics(n,E,T,R,(v,e)) for T in ts]
                        assert sum(p==0 for p,bp,j in ss)==1
                        assert all(p or j for p,bp,j in ss)
                        tree_count+=len(ts);basis_count+=1
        print('exhaustive through',n,'oriented graphs',graph_count,'ribbon/bases',basis_count,'tree tours',tree_count,flush=True)
    return graph_count,basis_count,tree_count


def k2n_check(rng):
    total=0
    for n in range(2,7):
        N=n+2;E=[(a,2+i) for a in range(2) for i in range(n)]
        ts=list(spanning_trees(N,E));lookup={T:i for i,T in enumerate(ts)}
        # Staircase dissections; compare exhaustive compatibility for n<=4.
        Ds=[]
        for pi in permutations(range(n)):
            D=[]
            for k in range(n):
                T=frozenset(pi[:k+1]+tuple(n+j for j in pi[k:]))
                D.append(lookup[T])
            Ds.append((pi,D))
        if n<=4:
            assert {frozenset(D) for pi,D in Ds}=={frozenset(D) for D in dissections(N,E,ts,n)}
        R=[[i for i,e in enumerate(E) if v in e] for v in range(N)]
        for _ in range(20):
            for r in R:rng.shuffle(r)
            v=rng.randrange(N);e=rng.choice(R[v]);basis=(v,e)
            ss=[statistics(N,E,T,R,basis) for T in ts]
            assert all(p<=1 for p,bp,j in ss)
            if v<2:
                last=R[v][R[v].index(e)-1]%n
                row=v
            else:
                last=v-2;row=e//n
            count=0
            for pi,D in Ds:
                h=Counter(ss[i][0] for i in D)
                good=h==Counter({0:1,1:n-1})
                assert good==(pi[0 if row==0 else -1]==last)
                count+=good;total+=1
            assert count==factorial(n-1)
    print('K2,n exact staircase cases',total,flush=True)


def cactus_check(rng):
    total=0;graph_cases=0
    # 2 and 3 cycles of lengths 4 or 6. Vary articulation and mixed orientation.
    for lens in [(4,4),(4,6),(6,6),(4,4,4)]:
        for g in range(4):
            cycles=[];E=[];N=1
            for L in lens:
                r=rng.randrange(N);cy=[r]+list(range(N,N+L-1));N+=L-1
                signs=[1]*(L//2)+[-1]*(L//2);rng.shuffle(signs)
                inds=[]
                for u,v,s in zip(cy,cy[1:]+cy[:1],signs):
                    inds.append(len(E));E.append((u,v) if s==1 else (v,u))
                cycles.append((cy,inds,signs))
            ts=list(spanning_trees(N,E));vol=prod(L//2 for L in lens)
            Ds=list(dissections(N,E,ts,vol));graph_cases+=1
            R=[[i for i,e in enumerate(E) if v in e] for v in range(N)]
            for _ in range(10):
                for r in R:rng.shuffle(r)
                v=rng.randrange(N);basis=(v,rng.choice(R[v]))
                ss=[statistics(N,E,T,R,basis) for T in ts]
                # Determine cycle attachment by deleting its edges and BFS from base.
                ranks=[]
                for cy,inds,signs in cycles:
                    seen={v};queue=[v]
                    for u in queue:
                        for j,(x,y) in enumerate(E):
                            if j in inds or u not in (x,y):continue
                            w=x+y-u
                            if w not in seen:seen.add(w);queue.append(w)
                    rs=seen & set(cy);assert len(rs)==1
                    r=cy.index(next(iter(rs)));L=len(cy)
                    clockwise=[(r+i)%L for i in range(L)]
                    ccw=[(r-1-i)%L for i in range(L)]
                    rank={inds[j]:i for i,j in enumerate(j for j in clockwise if signs[j]==1)}
                    rank.update({inds[j]:i for i,j in enumerate(j for j in ccw if signs[j]==-1)})
                    ranks.append(rank)
                score=[]
                for T in ts:
                    rr=sum(rank[next(i for i in rank if i not in T)] for rank in ranks)
                    score.append(rr)
                assert all(ss[i][0]>=score[i] for i in range(len(ts)))
                J=frozenset(i for i,s in enumerate(ss) if s[2]);h=Counter(ss[i][0] for i in J)
                for D in Ds:
                    assert Counter(score[i] for i in D)==h
                    he=Counter(ss[i][0] for i in D)
                    assert (he==h)==(frozenset(D)==J)
                    total+=1
    print('cactus graphs',graph_cases,'dissection/ribbon cases',total,flush=True)


if __name__=='__main__':
    rng=Random(74123)
    check_small()
    k2n_check(rng)
    cactus_check(rng)
    print('PASS',flush=True)
