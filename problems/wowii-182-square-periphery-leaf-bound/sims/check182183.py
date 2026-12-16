"""Finite diagnostics for the analytic equality theorem and WOWII 182/183."""
import itertools
import random
import networkx as nx

def exact(g):
    g=nx.convert_node_labels_to_integers(g); n=len(g); F=(1<<n)-1
    a=[sum(1<<j for j in g[i]) for i in range(n)]
    ind=bytearray(F+1); ind[0]=1; al=bytearray(F+1); cover=[0]*(F+1)
    for m in range(1,F+1):
        v=m&-m; i=v.bit_length()-1; q=m^v
        ind[m]=ind[q] and not(q&a[i]); al[m]=max(al[q],1+al[q&~a[i]])
        cover[m]=cover[q]|v|a[i]
    b=max(m.bit_count()+al[F^m] for m in range(F+1) if ind[m]); d=n
    for m in range(1,F+1):
        if m.bit_count()>=d or cover[m]!=F:continue
        s=m&-m; reached=s
        while s:
            v=s&-s;s^=v; t=a[v.bit_length()-1]&m&~reached;reached|=t;s|=t
        if reached==m:d=m.bit_count()
    return b, d

def quotient(g):
    groups={}
    for v in g:groups.setdefault(frozenset({v}|set(g[v])),[]).append(v)
    reps=[v[0] for v in groups.values()]; return g.subgraph(reps)

def check(g):
    n=len(g); b,gc=exact(g); L=n-gc if n>2 else 2
    ecc=nx.eccentricity(g); D=max(ecc.values()); R=min(ecc.values()); H=nx.power(g,2)
    P=[v for v in g if (ecc[v]+1)//2==(D+1)//2]; deltaP=max(dict(H.subgraph(P).degree()).values())
    assert L+b>=deltaP+D
    assert L+b>=max(dict(H.degree()).values())+2*((R+1)//2)
    if n>2:
        assert b>=gc+1
        if b==gc+1 and D>=3:
            q=quotient(g);k=len(q)
            assert k>=7 and k%2==1 and nx.is_connected(q) and set(dict(q.degree()).values())=={2}
            assert b==k-1 and gc==k-2
            assert R==D==k//2
            for v,ds in nx.all_pairs_shortest_path_length(g):assert sum(d==D for d in ds.values())>=2
            return 1
    return 0

def blowup(s):
    g=nx.Graph(); k=len(s); groups=[]
    for t in s:
        group=list(range(len(g),len(g)+t));groups.append(group);g.add_nodes_from(group);g.add_edges_from(itertools.combinations(group,2))
    for i in range(k):g.add_edges_from(itertools.product(groups[i],groups[(i+1)%k]))
    return g

def main():
    atlas=eq=0
    for g in nx.graph_atlas_g():
        if len(g)>=2 and nx.is_connected(g):atlas+=1;eq+=check(g)
    rng=random.Random(38182183); pos=mut=lin=0
    for k in (7,9,11):
        for _ in range(100):
            s=[1]*k
            for __ in range(rng.randint(0,14-k)):s[rng.randrange(k)]+=1
            g=blowup(s);assert check(g)==1;pos+=1
            for __ in range(2):
                h=g.copy();i,j=rng.sample(list(h),2)
                if h.has_edge(i,j):h.remove_edge(i,j)
                else:h.add_edge(i,j)
                if nx.is_connected(h):check(h);mut+=1
    for k in (5,7,9):
        for _ in range(100):
            h=nx.cycle_graph(k);es=list(nx.non_edges(h));rng.shuffle(es);h.add_edges_from(es[:rng.randint(0,14-k)]);g=nx.line_graph(h);check(g);lin+=1
    print('atlas',atlas,'diameter>=3 equality',eq,'positive blowups',pos,'one-edge mutations',mut,'line graphs',lin,'PASS')
if __name__=='__main__':main()
