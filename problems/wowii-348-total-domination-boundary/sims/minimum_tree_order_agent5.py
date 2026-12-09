"""Exact order and witness diagnostics for WOWII 348 extremal trees.

The companion grammar and rooted DP are in boundary_templates_agent5.py.
The finite checks corroborate, rather than establish, the general theorem.
"""
from collections import Counter, defaultdict
import networkx as nx
from boundary_templates_agent5 import gamma_tree, envelope, inspect_grammar


def minimum(s):
    assert s >= 2
    if s <= 5:
        return {2:3, 3:6, 4:7, 5:9}[s]
    q, r = divmod(s//2-1, 3)
    return 15*q + (5,7,14)[r] + s%2


def small_tree(s):
    if s==2:
        return nx.path_graph(3)
    if s==3:
        G=nx.path_graph(5); G.add_edge(2,5); return G
    G=nx.star_graph(s-1)
    G.add_edges_from((a,a+s-1) for a in range(1,s))
    return G


def witness(s):
    if s<=5:
        return small_tree(s)
    q,r=divmod(s//2-1,3)
    # Connect q four-port paths and, if r=2, one three-port path in a chain.
    port_lists=[]
    next_core=0
    for pcount in [4]*q + [3]*(r==2):
        p=[] if not port_lists else [port_lists[-1][-1]]
        while len(p)<pcount:
            p.append(next_core)
            next_core+=1
        port_lists.append(p)
    incid=Counter(i for p in port_lists for i in p)
    triples=set(i for i,d in incid.items() if d==1)
    triples=set(sorted(triples)[:s%2 + 2*(r==1)])
    assert 2*len(incid)+len(triples)==s
    G=nx.Graph()
    for i,d in incid.items():
        b,a=('b',i),('a',i)
        G.add_edges_from([(a,b),(a,('al',i))])
        if i in triples:
            G.add_edges_from([(b,('aa',i)),(('aa',i),('aal',i))])
        elif d==1:
            G.add_edge(b,('bl',i))
    for i,p in enumerate(port_lists):
        x,z=('x',i),('z',i)
        G.add_edges_from([(x,z),(x,('b',p[0])),(z,('b',p[1]))])
        if len(p)==3:
            G.add_edge(x,('b',p[2]))
        else:
            y,w=('y',i),('w',i)
            G.add_edges_from([(x,y),(y,w),(y,('b',p[2])),(w,('b',p[3]))])
    return nx.convert_node_labels_to_integers(G)


def check(G):
    assert nx.is_tree(G)
    s,D=gamma_tree(G)
    d2={v for v in G if G.degree(v)==2}
    X={v for v in G if v not in d2 and set(G[v])&d2}
    if len(X)==envelope(s,0):
        assert len(G)>=minimum(s),(s,len(G),minimum(s),list(G.edges()))
        inspect_grammar(G,D)
        if len(G)==minimum(s) and s>=6:
            q,r=divmod(s//2-1,3)
            C=G.subgraph(D); U=set(G)-D; A=D&d2
            comps=list(nx.connected_components(C))
            assert len(comps)==s//2-(r==1)
            H={x for x in X&U if not(set(G[x])&A)}
            assert sum(len(set(G[x])&D)-1 for x in H)==(r==2)
            for C0 in comps:
                p=sum(G.degree(w)>1 for v in C0 for w in G[v] if w in U)
                l=sum(G.degree(w)==1 for v in C0 for w in G[v] if w in U)
                assert l+p==3
                assert (len(C0)==2 and len(C0&A)==1 and p in (1,2)) or (len(C0)==3 and len(C0&A)==2 and p==1)
        return s, len(G)==minimum(s)
    return None


def main():
    for s in range(2,202):
        G=witness(s)
        assert len(G)==minimum(s)
        assert check(G)==(s,True)
    print('200 explicit minimum-order witnesses PASS',flush=True)
    counts=Counter(); minima=defaultdict(list); total=0
    for n in range(3,17):
        for G in nx.nonisomorphic_trees(n):
            total+=1
            result=check(G)
            if result:
                s,is_min=result
                counts[s]+=1
                if is_min:
                    minima[s].append(nx.to_graph6_bytes(G,header=False).decode().strip())
    print('nonisomorphic trees',total)
    print('extremal counts',dict(sorted(counts.items())))
    print('minimum-order counts',{s:len(m) for s,m in sorted(minima.items())})
    print('small minimizers',{s:m for s,m in sorted(minima.items()) if s<=5})


if __name__=='__main__':
    main()
