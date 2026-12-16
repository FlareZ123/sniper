"""Connected even-bundle star construction; exact small and literal diagnostics."""
from collections import Counter, deque
from itertools import combinations_with_replacement, product
import random
import networkx as nx


def choose_y(groups, target, b, d, r0):
    n = 1 + max(u for g in groups for u in g)
    rows = list(range(n)); cols = list(range(n, n+len(groups)))
    B = nx.Graph(); B.add_nodes_from(rows+cols)
    for j,g in zip(cols,groups): B.add_edges_from((u,j) for u in g)
    assert n >= 3 and nx.is_connected(B)
    a = [sum(g.get(u,0)//2 for g in groups) for u in rows]
    flex = {u for u in rows if any(g.get(u,0)>=4 for g in groups)}
    bad = {j for j,t in zip(cols,target) if B.degree(j)%2 != t}
    all_edges = {(u,j) for j in cols for u in B[j]}
    def rooted(root):
        par = {w:u for u,w in nx.bfs_edges(B,root)}
        return all_edges - {(par[j],j) for j in bad}
    def info(Y):
        k = Counter(u for u,j in Y)
        bits = [(b-a[u]-B.degree(u)+k[u])%2 for u in rows]
        W = (d+2*(r0+sum(bits)))%8
        assert W%4 == 1+2*b
        return k, W//4
    good = set(cols)-bad
    if good:
        Y = rooted(min(good))
    elif B.number_of_edges() >= B.number_of_nodes():
        cyc = nx.cycle_basis(B)[0]
        par = {w:cyc[i-1] for i,w in enumerate(cyc)}
        queue = deque(cyc)
        while queue:
            u = queue.popleft()
            for w in B[u]:
                if w not in par: par[w]=u; queue.append(w)
        Y = all_edges - {(par[j],j) for j in bad}
    elif flex:
        Y = rooted(min(flex))
    else:
        Y = rooted(0); _, h = info(Y)
        roots = [u for u in rows if a[u]%2 != h]
        if roots:
            Y = rooted(roots[0])
        elif any(B.degree(j)>=3 for j in cols):
            j = next(j for j in cols if B.degree(j)>=3)
            root = next(iter(B[j])); Y=rooted(root)
            Y.difference_update([(u,j) for u in B[j] if u!=root][:2])
        else:
            root = next(u for u in rows if sum(B.degree(j)==2 for j in B[u])>=2)
            Y = rooted(root)
            for j in [j for j in B[root] if B.degree(j)==2][:2]:
                u = next(u for u in B[j] if u!=root)
                Y.remove((u,j)); Y.add((root,j))
    k,h = info(Y)
    assert all(sum((u,j) in Y for u in B[j])%2==t for j,t in zip(cols,target))
    assert all(u in flex or k[u] or a[u]%2!=h for u in rows)
    return {(u,j-n) for u,j in Y}


def parity_complete(G,p,red):
    """Existing red edges outside G are frozen; p already residual on G."""
    p=dict(p)
    for C in nx.connected_components(G):
        root=min(C); tree=list(nx.bfs_edges(G,root))
        for u,w in reversed(tree):
            if p[w]: red.add(tuple(sorted((u,w)))); p[u]^=1
        assert p[root]==0


def parity_data(G):
    H=nx.Graph(); H.add_nodes_from(G)
    H.add_edges_from((u,w) for u,w in G.edges if G.degree(u)%2==G.degree(w)%2)
    c=nx.bipartite.color(H)
    p={u:(c[u]-G.degree(u)//2)%2 for u in G}
    return H,c,p


def literal_construct(G,v):
    H,c,p=parity_data(G); assert sum(c.values())%2==0 and sum(p.values())%2==1
    p[v]^=1; P=sorted(H[v]); idx={u:i for i,u in enumerate(P)}; b=c[P[0]]
    R=G.subgraph(set(G)-{v}-set(P)); red=set(); groups=[]; bundle=[]; target=[]
    for C in nx.connected_components(R):
        q=sum(p[w] for w in C)%2
        g={idx[u]:[tuple(sorted((u,w))) for w in G[u] if w in C] for u in P}
        g={i:es for i,es in g.items() if es}
        if not g:
            if q: red.add(tuple(sorted((v,next(w for w in G[v] if w in C)))))
        else:
            assert all(len(es)%2==0 for es in g.values())
            groups.append({i:len(es) for i,es in g.items()}); bundle.append(g)
            target.append((len(g)-q)%2)
    r0=len(red); Y=choose_y(groups,target,b,G.degree(v),r0)
    counts={}
    for j,g in enumerate(bundle):
        for i,es in g.items():
            t=int((i,j) not in Y); counts[i,j]=t; red.update(es[:t])
    for i,u in enumerate(P):
        if (p[u]-sum(t for (i2,j),t in counts.items() if i2==i))%2:
            red.add(tuple(sorted((v,u))))
    W=lambda u:(G.degree(u)+2*sum(u in e for e in red))%8
    Wv=W(v)
    for i,u in enumerate(P):
        if W(u)==Wv:
            j=next(j for j,g in enumerate(bundle) if i in g and counts[i,j]+2<=len(g[i]))
            t=counts[i,j]; red.update(bundle[j][i][t:t+2])
    q={u:(p[u]-sum(u in e for e in red))%2 for u in R}
    parity_complete(R,q,red)
    assert all(sum(u in e for e in red)%2==p[u] for u in G)
    assert all(W(u)!=W(w) for u,w in G.edges)
    return len(G.edges)


def graph_from_groups(groups,q):
    """All exterior degrees even, each exterior component an even-order tree."""
    n=1+max(u for g in groups for u in g); v=n
    G=nx.Graph(); G.add_edges_from((u,v) for u in range(n)); nxt=n+1
    for g,t in zip(groups,q):
        hub=nxt; nxt+=1; C=[hub]; first=None
        for u,m in g.items():
            for _ in range(m):
                w=nxt; nxt+=1; C.append(w); G.add_edges_from([(hub,w),(u,w)])
                if first is None: first=w
        def subdivide(u,w,k):
            nonlocal nxt
            G.remove_edge(u,w)
            for _ in range(k):
                a=nxt; nxt+=1; C.append(a); G.add_edge(u,a); u=a
            G.add_edge(u,w)
        subdivide(hub,first,1)
        c=nx.bipartite.color(G.subgraph(C))
        if sum(c[w]-G.degree(w)//2 for w in C)%2!=t:
            subdivide(hub,next(iter(G.subgraph(C)[hub])),2)
        assert len(C)%2==0
    return G,v


def exact_sector(G,v):
    H,c,p=parity_data(G); p[v]^=1
    es=sorted(tuple(sorted(e)) for e in G.edges); ix={e:i for i,e in enumerate(es)}
    red=set(); parity_complete(G,p,red); base=sum(1<<ix[e] for e in red)
    cycle_masks=[]
    for C in nx.cycle_basis(G):
        cycle_masks.append(sum(1<<ix[tuple(sorted((u,w)))] for u,w in zip(C,C[1:]+C[:1])))
    incidence={u:sum(1<<ix[tuple(sorted((u,w)))] for w in G[u]) for u in G}
    for mask in range(1<<len(cycle_masks)):
        z=base
        for j,t in enumerate(cycle_masks):
            if mask>>j&1:z^=t
        W={u:(G.degree(u)+2*(z&incidence[u]).bit_count())%8 for u in G}
        if all(W[u]!=W[w] for u,w in es):return z
    return None


def obstruction():
    # Separate pair and triangle of doubled pin groups; all columns force q=1.
    G=nx.Graph(); v=5; G.add_edges_from((v,u) for u in range(5)); nxt=6
    for j,(u,w) in enumerate([(0,1),(2,3),(2,4),(3,4)]):
        if j==0:
            C=list(range(nxt,nxt+4)); nxt+=4
            G.add_edges_from(zip(C,C[1:])); G.add_edges_from([(u,C[0]),(u,C[1]),(w,C[1]),(w,C[3])])
        else:
            C=list(range(nxt,nxt+6)); nxt+=6
            G.add_edges_from(zip(C,C[1:]+C[:1])); G.add_edges_from((a,x) for a in (u,w) for x in C[:2])
    H,c,p=parity_data(G)
    assert sum(c.values())%2==0 and sum(p.values())%2==1
    assert exact_sector(G,v) is None
    alt=next(w for w in G if w!=v and exact_sector(G,w) is not None)
    return len(G),G.number_of_edges(),alt


def main():
    rng=random.Random(791206); finite=0; random_cases=0; graphs=edges=0
    for n,kmax in [(3,4),(4,3),(5,3)]:
        opts=[{u:2 for u in range(n) if mask>>u&1} for mask in range(1,1<<n)]
        for inds in (t for k in range(1,kmax+1) for t in combinations_with_replacement(range(len(opts)),k)):
            groups=[opts[i] for i in inds]; B=nx.Graph(); B.add_nodes_from(range(n))
            B.add_edges_from((u,n+j) for j,g in enumerate(groups) for u in g)
            if not nx.is_connected(B):continue
            for target in product(range(2),repeat=len(groups)):
                for b in (0,1):
                    # at most two cross edges, choose an offset with matching middle bit
                    d=n+1-(n%2); d+=2
                    r0=next(t for t in range(2) if (d+2*(t+sum((b-sum(g.get(u,0)//2 for g in groups)-sum(u in g for g in groups))%2 for u in range(n))+sum(target)))%4==1+2*b)
                    choose_y(groups,target,b,d,r0); finite+=1
    for _ in range(1200):
        n=rng.choice([3,5,7,9,11]); k=rng.randrange(1,9)
        groups=[{u:rng.choice([2,2,2,4,6]) for u in rng.sample(range(n),rng.randrange(1,n+1))} for _ in range(k)]
        B=nx.Graph(); B.add_nodes_from(range(n)); B.add_edges_from((u,n+j) for j,g in enumerate(groups) for u in g)
        if not nx.is_connected(B):continue
        target=[rng.randrange(2) for g in groups]; b=rng.randrange(2); d=n+2
        a=[sum(g.get(u,0)//2 for g in groups) for u in range(n)]
        r0=next(t for t in range(2) if (d+2*(t+sum((b-a[u]-sum(u in g for g in groups))%2 for u in range(n))+sum(target)))%4==1+2*b)
        choose_y(groups,target,b,d,r0); random_cases+=1
        if k%2!=(1+(n-1)//2)%2:continue
        q=[(len(g)-t)%2 for g,t in zip(groups,target)]
        q[-1]^=(sum(q)-(n-1)//2-sum(a))%2
        G,v=graph_from_groups(groups,q); edges+=literal_construct(G,v); graphs+=1
    print('PASS',f'finite={finite}',f'random={random_cases}',f'graphs={graphs}',f'edges={edges}',f'obstruction={obstruction()}')

if __name__=='__main__':main()
