"""Diagnostics for the analytic peripheral-distance envelope (WOWII 235)."""
from itertools import product, combinations
import networkx as nx


def envelope(s, bipartite):
    m,r=divmod(s,6)
    return 8*m+(-1,0,1 if bipartite else 2,3,3,4)[r]


def exact_small(G):
    v=list(G); N=[set(G[x]) for x in v]
    for k in range(2,len(v)+1):
        for D in combinations(v,k):
            X=set(D)
            if all(X & Y for Y in N):
                return k
    raise AssertionError('no TDS')


def tree_td(T):
    """Independent rooted-tree recurrence for parent/vertex selection bits."""
    INF=10**9
    root=next(iter(T)); par={root:None}; order=[root]
    for u in order:
        for v in T[u]:
            if v!=par[u]:
                assert v not in par; par[v]=u; order.append(v)
    F={}
    for u in reversed(order):
        children=[v for v in T[u] if par.get(v)==u]
        for p,x in product(range(2),repeat=2):
            base=sum(min(F[v,x,0],F[v,x,1]) for v in children)
            if p: F[u,p,x]=x+base
            elif not children: F[u,p,x]=INF
            else:
                delta=min(F[v,x,1]-min(F[v,x,0],F[v,x,1]) for v in children)
                F[u,p,x]=x+base+delta
    return min(F[root,0,0],F[root,0,1])


def peripheral_distance(G):
    dist=dict(nx.all_pairs_shortest_path_length(G))
    e={u:max(d.values()) for u,d in dist.items()}
    diam=max(e.values()); B=[u for u in G if e[u]==diam]
    return max(min(dist[u][v] for v in B) for u in G)


def tripod(lengths):
    G=nx.Graph(); G.add_node((0,0))
    for a,L in enumerate(lengths,1):
        p=(0,0)
        for j in range(1,L+1):
            q=(a,j); G.add_edge(p,q); p=q
    return G


def extremal(s,bipartite):
    m,r=divmod(s,6)
    L=[(4*m,4*m,4*m-1), (4*m+1,4*m+1,4*m-1),
       (4*m+1,4*m+1,4*m), (4*m+2,4*m+2,4*m+1),
       (4*m+3,4*m+2,4*m+1), (4*m+3,4*m+3,4*m+1)][r]
    if r==2 and not bipartite:
        L=(4*m+2,4*m+1,4*m+1)
    G=tripod(L)
    if not bipartite:
        if r==2:
            G.add_edge((1,1),(3,1))
        else:
            u=(1,L[0]); p=next(iter(G[u])); G.add_edges_from([(u,'twin'),(p,'twin')])
    return G,L


def certificate_set(s,bipartite):
    """Explicit selected set, independent of the rooted optimum recurrence."""
    m,r=divmod(s,6); D=set()
    def add(a, js): D.update((a,j) for j in js)
    if r==0:
        for a in (1,2): add(a,[4*j+k for j in range(m) for k in (2,3)])
        add(3,[4*j+k for j in range(m) for k in (1,2)])
    elif r==1:
        D.add((0,0))
        for a in (1,2): add(a,[4*j+k for j in range(m) for k in (3,4)])
        add(3,[4*j+k for j in range(m) for k in (1,2)])
    elif r==2:
        D.add((0,0))
        if not bipartite:
            add(1,[1]+[4*j+k for j in range(1,m+1) for k in (0,1)])
            for a in (2,3):add(a,[4*j+k for j in range(m) for k in (3,4)])
        elif m==0:add(1,[1])
        else:
            for a in (1,2):add(a,[4*j+k for j in range(m) for k in (3,4)])
            add(3,[1,2,3]+[4*j+k for j in range(1,m) for k in (2,3)])
    elif r==3:
        D.add((0,0))
        for a in (1,2):add(a,[1]+[4*j+k for j in range(1,m+1) for k in (0,1)])
        add(3,[4*j+k for j in range(m) for k in (3,4)])
    elif r==4:
        D.add((0,0));add(1,[4*j+k for j in range(m+1) for k in (1,2)])
        add(2,[1]+[4*j+k for j in range(1,m+1) for k in (0,1)])
        add(3,[4*j+k for j in range(m) for k in (3,4)])
    elif r==5:
        D.add((0,0))
        for a in (1,2):add(a,[4*j+k for j in range(m+1) for k in (1,2)])
        add(3,[4*j+k for j in range(m) for k in (3,4)])
    return D


def arm_cap(k,p,x):
    e=k%2
    return 2*k-e-x if not p else 2*k+1-e-2*x*(1-e)


def triple_relaxation(s):
    """Max h permitted by all length capacities, with at least one first vertex chosen."""
    best=0
    for p in (0,1):
        for k in range(s-p+1):
            for l in range(s-p-k+1):
                q=s-p-k-l
                # by permuting arms assume first selected vertex on arm one
                lengths=sorted([arm_cap(k,p,1),arm_cap(l,p,0),arm_cap(q,p,0)],reverse=True)
                if lengths[-1]<1 or k==0:continue
                a,b,c=lengths
                best=max(best,min(b+c,a+b-1))
    return best


def main():
    atlas=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G):continue
        s=exact_small(G); h=peripheral_distance(G); b=nx.is_bipartite(G)
        assert h<=envelope(s,b),(s,h,b,G.edges)
        atlas+=1
    count=0
    for s in range(2,121):
        assert triple_relaxation(s)==envelope(s,False),(s,triple_relaxation(s))
        for b in (True,False):
            G,L=extremal(s,b); D=certificate_set(s,b)
            assert len(D)==s and D<=set(G) and all(D.intersection(G[v]) for v in G),(s,b,L,D)
            assert nx.is_bipartite(G)==b and peripheral_distance(G)==envelope(s,b),(s,b,L)
            if b:assert tree_td(G)==s,(s,L,tree_td(G))
            elif s%6!=2:
                H=G.copy();H.remove_node('twin');assert tree_td(H)==s
            # For cross-triangle extremizers, the proved upper envelope at s-1
            # excludes smaller TDSs, except s=2 where every graph has gamma_t>=2.
            else:assert s==2 or envelope(s-1,False)<envelope(s,False)
            count+=1
    print(f'{atlas} connected atlas graphs, {count} explicit extremal graphs, 119 exact integer triple relaxations PASS')

if __name__=='__main__':main()
