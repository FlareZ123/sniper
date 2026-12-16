"""Independent exact finite certificate for the r=8, 328-vertex witness.
Enumerate associated clique masks in a star of 3 arms of depth 8, using
actual graph-power adjacency. Enumerate disjoint combinations to obtain
all local residue states; check global incompatibility by integer inequalities.
"""
from itertools import combinations
import networkx as nx


def local_states(r=8,D=8):
    n=3*D+1; arms=[list(range(1+j*D,1+(j+1)*D)) for j in range(3)]
    G=nx.Graph(); G.add_node(0)
    for arm in arms: nx.add_path(G,[0]+arm)
    P=nx.power(G,D)
    masks=set()
    for cl in nx.find_cliques(P):
        for c in combinations(cl,r): masks.add(sum(1<<v for v in c))
    am=[sum(1<<v for v in a) for a in arms]
    hubs=[m for m in masks if m&1]
    cross=[m for m in masks if not m&1 and sum(bool(m&a) for a in am)>=2]
    def sig(m): return tuple((m&a).bit_count()%r for a in am)
    states={sig(m) for m in hubs}; pairs=set()
    for h in hubs:
        for c in cross:
            if not h&c:
                z=h|c; states.add(sig(z)); pairs.add(z)
    # k_v=3: enumerate the union masks and possible disjoint covers.
    assert 3*r-1<=3*D and 4*r-1>3*D
    full=(1<<n)-1; deepest=sum(1<<a[-1] for a in arms)
    assert all(not c&deepest for c in cross)
    k3=0
    crossset=set(cross)
    for omit in combinations(range(1,n),n-3*r):
        union=full-sum(1<<v for v in omit)
        hs=[h for h in hubs if h&union==h and h&(union&deepest)==union&deepest]
        for h in hs:
            rem=union^h
            for c in cross:
                if c&rem==c and rem^c in crossset:
                    states.add(sig(union)); k3+=1
    print('local candidates:',len(hubs),'hub cliques,',len(cross),'cross cliques,',len(pairs),'two-group unions,',k3,'three-group covers')
    return states


def main():
    r=8;t=5;D=8
    states=local_states(r,D)
    assert all(sum(a) in (r-1,2*r-1) for a in states)
    assert all(sum(a)!=2*r-1 or max(a)==r-1 for a in states)
    # Exact integer aggregate certificate.
    for a in states: assert 8*a.count(7)>=sum(a)-7
    pairs=[(a,b) for a in range(r) for b in range(r) if (a+b)%r==t]
    for a,b in pairs: assert 8*((a==7)+(b==7))<=a+b-t
    H=nx.circular_ladder_graph(r)
    G=nx.Graph(); G.add_nodes_from(H); nxt=len(H)
    for u,v in H.edges():
        path=list(range(nxt,nxt+2*r-3)); nxt+=len(path); nx.add_path(G,[u]+path+[v])
    assert len(G)==328 and nx.is_biconnected(G) and nx.is_bipartite(G) and nx.check_planarity(G)[0]
    assert max(dict(G.degree()).values())==3 and len(G)%r==0
    N=len(H);M=H.number_of_edges()
    assert t*M-(r-1)*N==8>0
    print('exact local residue states:',len(states),'edge pairs:',len(pairs))
    print('witness order:',len(G),'hub count:',N,'edge count:',M,'contradiction margin:',t*M-(r-1)*N)

if __name__=='__main__':main()
