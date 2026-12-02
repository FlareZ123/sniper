"""Independent exact regression for WOWII 310 equality companion.
Requires networkx for its graph atlas; no solver dependencies.
"""
from itertools import combinations
import networkx as nx


def gamma_t(G):
    n = len(G)
    adj = [sum(1 << j for j in G[i]) for i in range(n)]
    full = (1 << n) - 1
    for k in range(1, n + 1):
        for ds in combinations(range(n), k):
            c = 0
            for i in ds:
                c |= adj[i]
            if c == full:
                return k
    raise AssertionError('no TDS')


def sparse_root_test(G, root, s):
    """Necessary and sufficient for T(root)=3(s-1), gamma_t(G)=s,
    on connected n with ceil(3s/2)<=n<=2s-1, s>=3.
    Here s is a proposed parameter, not computed by the test.
    """
    n = len(G)
    a, b = 2*n-3*s+1, 2*s-1-n
    if a < 1 or b < 0:
        return False
    dist = nx.single_source_shortest_path_length(G, root)
    L = {i for i in G if dist[i] == 1}
    Z2 = {i for i in G if dist[i] == 2}
    Z3 = {i for i in G if dist[i] == 3}
    Z = Z2 | Z3
    if len(L) != a+b or len(Z2) != a+b or len(Z3) != b or len(L|Z|{root}) != n:
        return False
    if a == b == 1:
        # P6 or C6 with the stipulated root distance profile.
        return (G.number_of_edges() == 5 and max(dict(G.degree()).values()) <= 2) or (G.number_of_edges() == 6 and all(G.degree(i)==2 for i in G))
    if any(len(set(G[i]) & Z)>1 for i in G):
        return False
    # Every depth-two vertex has a depth-one neighbor. As the two levels
    # have equal cardinalities and every depth-one vertex covers at most
    # one target, this is a bijection.
    partner = {i:next(iter(set(G[i])&Z2)) for i in L}
    if len(set(partner.values()))!=len(Z2):
        return False
    inverse = {z:i for i,z in partner.items()}
    long = {inverse[next(iter(set(G[e]) & Z2))] for e in Z3}
    short = L-long
    if len(long)!=b:
        return False
    # Short tips may be paired by a matching. Map to their depth-one partners.
    pair = {}
    for i in short:
        nbr = set(G[partner[i]]) & Z
        if nbr:
            j = inverse[next(iter(nbr))]
            if j not in short:
                return False
            pair[i] = j
    X = set()  # short tips selected, indexed by depth-one partners
    while True:
        selected = L - {pair[i] for i in X}
        forced = {i for i in short-X if not (set(G[i]) & selected)}
        if not forced:
            # No root-free m-set when root itself would have no neighbor.
            return not selected
        if not forced <= pair.keys():
            return True
        X |= forced


def dense_root_test(G, root, s):
    """Exact larger-order rooted equality recognition (enumerates only fibers)."""
    from itertools import product
    d = nx.single_source_shortest_path_length(G, root)
    B = [i for i in G if d[i]==2]
    if max(d.values())!=2 or len(B)!=s-1:
        return False
    if any(len(set(G[i]) & set(B))>1 for i in G):
        return False
    for ds in product(*(list(G[b]) for b in B)):
        D = set(ds)
        if all(set(G[i])&D for i in G):
            return False
    return True


def atlas():
    counts = dict(graphs=0, roots=0, sparse_eq=0, dense_eq=0)
    for G in nx.graph_atlas_g():
        n = len(G)
        if n<3 or not nx.is_connected(G):
            continue
        s=gamma_t(G)
        counts['graphs']+=1
        for v in G:
            d=nx.single_source_shortest_path_length(G,v); T=sum(d.values())
            for k in range(3, 2*n//3+1):
                counts['roots']+=1
                eq = s==k and T==max(3*(k-1), n+k-2)
                pred = sparse_root_test(G,v,k) if n<=2*k-1 else dense_root_test(G,v,k)
                assert eq==pred,(G.edges(),v,s,k,T,pred,eq)
                if eq:
                    counts['sparse_eq' if n<=2*k-1 else 'dense_eq']+=1
    return counts


def rooted_spider(a,b):
    G=nx.Graph();G.add_node(0);next_id=1;depth={0:0}
    for length in [2]*a+[3]*b:
        last=0
        for k in range(1,length+1):
            G.add_edge(last,next_id);depth[next_id]=k;last=next_id;next_id+=1
    return G,depth


def extra_edges(a,b):
    G,depth=rooted_spider(a,b);n=len(G);s=1+a+2*b
    extras=[(i,j) for i in range(1,n) for j in range(i+1,n) if abs(depth[i]-depth[j])<=1 and not G.has_edge(i,j)]
    count=eqs=0
    for mask in range(1<<len(extras)):
        H=G.copy();H.add_edges_from(e for i,e in enumerate(extras) if (mask>>i)&1)
        eq=gamma_t(H)==s
        pred=sparse_root_test(H,0,s)
        assert eq==pred,(a,b,mask,H.edges(),eq,pred)
        count+=1;eqs+=eq
    return count,eqs


def sat_graph(k, clauses):
    G=nx.Graph();G.add_node(0);next_id=1
    a0=next_id;b0=next_id+1;next_id+=2
    G.add_edges_from([(0,a0),(a0,b0)])
    literals={}
    for j in range(1,k+1):
        p,q,b=next_id,next_id+1,next_id+2;next_id+=3
        literals[j]=p;literals[-j]=q
        G.add_edges_from([(0,p),(0,q),(p,b),(q,b),(a0,p),(a0,q)])
    for clause in clauses:
        c=next_id;next_id+=1;G.add_edge(0,c)
        G.add_edges_from((c,literals[x]) for x in clause)
    return G


def sat_regression():
    import random
    from itertools import product
    rng=random.Random(31051);count=0
    for k in (2,3):
        for _ in range(100):
            clauses=[tuple((1 if rng.randrange(2) else -1)*rng.randrange(1,k+1) for _ in range(rng.randrange(1,4))) for _ in range(rng.randrange(1,5))]
            sat=any(all(any(bits[abs(x)-1]==(x>0) for x in c) for c in clauses) for bits in product((False,True),repeat=k))
            G=sat_graph(k,clauses);m=k+1
            assert gamma_t(G)==m+(not sat)
            assert dense_root_test(G,0,m+1)==(not sat)
            tau=min(sum(d.values()) for _,d in nx.all_pairs_shortest_path_length(G))
            assert tau==len(G)+m-1
            assert (tau==max(3*(gamma_t(G)-1),len(G)+gamma_t(G)-2))==(not sat)
            count+=1
    return count


if __name__=='__main__':
    print('atlas',atlas(),flush=True)
    for a,b in [(2,0),(1,1),(3,0),(2,1)]:
        print('spider supergraphs',a,b,extra_edges(a,b),flush=True)
    print('SAT reduction',sat_regression(),flush=True)
