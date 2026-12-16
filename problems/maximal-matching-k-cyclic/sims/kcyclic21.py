"""Finite diagnostics for the analytic k-cyclic bounds. Requires networkx."""
from collections import Counter, defaultdict
from fractions import Fraction
import random
import networkx as nx

def maximal_matchings(G):
    n=len(G); adj=[0]*n
    for a,b in G.edges:
        adj[a]|=1<<b; adj[b]|=1<<a
    def rec(todo, uncovered, edges):
        if todo==0:
            yield tuple(edges); return
        x=(todo&-todo).bit_length()-1
        rest=todo^(1<<x)
        if adj[x]&uncovered==0:
            yield from rec(rest, uncovered|(1<<x),edges)
        choices=rest&adj[x]
        while choices:
            z=choices&-choices;choices^=z
            y=z.bit_length()-1
            yield from rec(rest^z,uncovered,edges+[(x,y)])
    return list(rec((1<<n)-1,0,[]))

def check(G):
    G=nx.convert_node_labels_to_integers(G);n=len(G); k=G.number_of_edges()-n+1
    mm=maximal_matchings(G); c=Counter(map(len,mm)); avg=Fraction(sum(s*z for s,z in c.items()),len(mm))
    if n>=2 and k==0: assert avg>=1
    if k==1:
        assert avg>=2-Fraction(2,n-1)
    if 2<=k<=n-2:
        assert avg>=2-Fraction(1,1+k*(n-3))
        if avg==2-Fraction(1,1+k*(n-3)):
            assert max(dict(G.degree()).values())==n-1
    if n%2 or n<2:return
    t=n//2; P=[M for M in mm if len(M)==t]
    if not P: return
    images=defaultdict(list); q={}
    for i,M in enumerate(P):
        partners={a:b for u,v in M for a,b in [(u,v),(v,u)]}
        good=0
        for x,y in G.edges:
            if partners[x]==y:continue
            xp,yp=partners[x],partners[y]
            if G.has_edge(xp,yp):good+=1;continue
            N=tuple(sorted([e for e in M if x not in e and y not in e]+[tuple(sorted((x,y)))]))
            images[N].append(i)
        assert good%2==0
        q[i]=good//2; assert q[i]<=k
    assert set(images)<=set(M for M in mm if len(M)==t-1)
    weights=[Fraction(0) for _ in P]
    for N,pre in images.items():
        for i in pre:weights[i]+=Fraction(1,len(pre))
    for i,w in enumerate(weights):
        assert w>=t-1-k+Fraction(k-q[i],2),(G.edges,P[i],w,q[i])
    assert c[t-1]>=len(P)*(t-1-k)+Fraction(sum(k-x for x in q.values()),2)
    if t>=k+1:
        assert avg<=t-1+Fraction(1,t-k)
        if avg==t-1+Fraction(1,t-k):
            assert set(q.values())=={k}
            bridges=[e for e in nx.bridges(G) if tuple(sorted(e)) not in P[0]]
            H=G.copy();H.remove_edges_from(bridges)
            assert all(len(s) in (2,4) and G.subgraph(s).number_of_edges()==(1 if len(s)==2 else 4) for s in nx.connected_components(H))
            assert len(bridges)==0 or set.intersection(*(set(e) for e in bridges))

if __name__=='__main__':
    atlas=[G for G in nx.graph_atlas_g() if len(G)>=2 and nx.is_connected(G)]
    for G in atlas:check(G)
    rng=random.Random(231221)
    for n in range(8,15):
        for _ in range(30):
            G=nx.random_labeled_tree(n,seed=rng.randrange(1<<32)) if hasattr(nx,'random_labeled_tree') else nx.random_tree(n,seed=rng.randrange(1<<32))
            absent=list(nx.non_edges(G));rng.shuffle(absent);G.add_edges_from(absent[:rng.randrange(0,min(8,len(absent))+1)])
            check(G)
    print(f'PASS: {len(atlas)} connected atlas graphs and 210 seeded sparse graphs, n<=14')
