"""One outgoing mixed-comparison edge criterion in arbitrary Eulerian Q."""
from collections import Counter
from itertools import product
import random
import networkx as nx
from pinned_factor21 import construct, check
from odd_rootcut21 import root_cut, random_J
from even_rootcut21 import make_case


def odd_closed(D,weight):
    C=nx.condensation(D)
    W={v:sum(weight[u] for u in C.nodes[v]['members']) for v in C}
    for v in C:
        A=nx.descendants(C,v)|{v}
        if sum(W[u] for u in A)%2:
            return set().union(*(C.nodes[u]['members'] for u in A))
    return None


def choose_flip(J,B,c,brute=False):
    H=nx.Graph();H.add_nodes_from(J);H.add_edges_from((u,v) for u,v in J.edges if B[u]==B[v])
    groups=list(nx.connected_components(H));g={u:i for i,A in enumerate(groups) for u in A}
    D=nx.MultiDiGraph();D.add_nodes_from(range(len(groups)))
    for u,v in J.edges:
        if B[u]!=B[v]:
            if c[u]:u,v=v,u
            D.add_edge(g[u],g[v])
    w={i:len(A) for i,A in enumerate(groups)};A=odd_closed(D,w)
    if A is None:
        for u,v,k in list(D.edges(keys=True)):
            D.remove_edge(u,v,k);A=odd_closed(D,w);D.add_edge(u,v,key=k)
            if A is not None:break
    if brute:
        exists=any(sum(w[u]*bits[u] for u in D)%2 and
                   sum(bits[u] and not bits[v] for u,v in D.edges())<=1
                   for bits in product((0,1),repeat=len(D)))
        assert exists==(A is not None)
    if A is None:return None
    assert sum(w[u] for u in A)%2
    assert sum(u in A and v not in A for u,v in D.edges())<=1
    return set().union(*(groups[u] for u in A))


def solve(E,R,N,stats,brute=False):
    J=nx.Graph();J.add_nodes_from(R);J.add_edges_from((u,v) for u,v,t in E if u in R and v in R)
    d=Counter(v for u,w,t in E for v in (u,w));B={v:d[v]//2%2 for v in R};c=nx.bipartite.color(J)
    F=choose_flip(J,B,c,brute)
    if F is None:return None
    cv={u:c[u]^int(u in F) for u in R};p=dict(N);p.update({u:cv[u]^B[u] for u in R})
    assert sum(p.values())%2==0
    pins={};ones=0
    for u,v in J.edges:
        if cv[u]==cv[v]:
            assert B[u]!=B[v];pins[u]=pins[v]=2*cv[u];ones+=cv[u]
    assert ones<=1
    free={u:p[u] for u in p if u not in pins};out=construct(E,pins,free)
    assert out is not None and check(E,pins,free,out)
    r=Counter()
    for (u,v,t),(a,b) in zip(E,out):r[u]+=a;r[v]+=b
    assert all((d[u]//2+r[u]-d[v]//2-r[v])%4 for u,v in J.edges)
    stats[f'one_edges_{ones}']+=1
    return out


def main():
    rng=random.Random(2104117);stats=Counter()
    for i in range(1200):
        J=random_J(rng,2*rng.randrange(2,7),rng.random())
        E,R,N=make_case(J,rng,i%4==0,False)
        stats['cases']+=1
        out=solve(E,R,N,stats,True)
        if out is not None:
            stats['solved']+=1;stats['root_cut_two']+=root_cut(E,R)==2
    # An unbounded family of two odd same-B paths, connected by one
    # genuine mixed edge in each direction. Passive stubs are private
    # or pair odd-degree vertices within a path. Thus each side cut=2.
    for k in range(1,21):
        l=2*k+1;J=nx.path_graph(l);J.add_edges_from((u+l,u+l+1) for u in range(l-1))
        J.add_edges_from([(0,l),(1,l+1)])
        R=list(J);E=[(u,v,0) for u,v in J.edges];N={}
        def add(stubs):
            z=len(R)+len(N);N[z]=0;E.extend((u,z,0) for u in stubs)
        for side in [list(range(l)),list(range(l,2*l))]:
            odd=[u for u in side if J.degree(u)%2];assert len(odd)%2==0
            for u,v in zip(odd[::2],odd[1::2]):add([u,v])
        d=Counter(v for u,w,t in E for v in (u,w))
        for u in R:
            if d[u]//2%2!=int(u>=l):add([u,u])
        d=Counter(v for u,w,t in E for v in (u,w));c=nx.bipartite.color(J)
        if (sum(c[u]^(d[u]//2%2) for u in R)+sum(N.values()))%2==0:N[min(N)]^=1
        assert root_cut(E,R)==2
        assert solve(E,R,N,stats,True) is not None
        stats['directed_two_class_family']+=1
    print(dict(stats),flush=True)

if __name__=='__main__':main()
