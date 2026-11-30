"""Exact comparison for bounded noncycle quotient blocks; NetworkX 3.6.1.
Run alongside heavy-port-check-agent43.py. Cycles use monotone shuffles;
bounded noncycle blocks enumerate local orientations."""
from itertools import combinations,product
from random import Random
import networkx as nx
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
spec=spec_from_file_location("heavy",Path(__file__).with_name("heavy-port-check-agent43.py"))
heavy=module_from_spec(spec);spec.loader.exec_module(heavy)
threshold=heavy.threshold
def shuffles(A,B):
    for idx in combinations(range(len(A)+len(B)),len(A)):
        aset=set(idx);a=iter(A);b=iter(B)
        yield {next(a) if j in aset else next(b):j for j in range(len(A)+len(B))}
def allowed_test(n,G,k,allowed):
    adj=[0]*n;full=(1<<n)-1
    for u,v,w in G:adj[u]|=1<<v;adj[v]|=1<<u
    if n<k:return False
    for H in combinations(range(n),k-1):
        left=full^sum(1<<v for v in H);found=False
        while left:
            todo=left&-left;c=0
            while todo:
                v=todo&-todo;todo^=v
                if c&v:continue
                c|=v;todo|=adj[v.bit_length()-1]&left&~c
            left^=c
            if all(c&s for s in allowed):found=True;break
        if not found:return False
    return True
def block_solver(bags,Q,n,G,k):
    q=len(bags);full=(1<<n)-1;W={tuple(sorted((u,v))):w for u,v,w in Q}
    g=nx.Graph();g.add_nodes_from(range(q));g.add_weighted_edges_from(Q,weight='capacity')
    if any(len(b)>=k for b in bags):return True
    T=nx.Graph();T.add_nodes_from(g);blocks=[]
    for V in nx.biconnected_components(g):
        b=g.subgraph(V).copy();es=list(b.edges);iscycle=len(V)>=3 and all(b.degree(v)==2 for v in V)
        if iscycle:
            z=min((tuple(sorted(e)) for e in es),key=lambda e:(W[e],e));L=b.copy();L.remove_edge(*z)
        else:
            z=None;L=nx.gomory_hu_tree(b,capacity='capacity')
        T.add_edges_from(L.edges)
        rest=g.copy();rest.remove_edges_from(es)
        bead={v:sum(1<<a for x in nx.node_connected_component(rest,v) for a in bags[x]) for v in V}
        assert sum(bead.values())==full
        first=min(V);others=sorted(V-{first});cuts=[]
        for mask in range(1<<len(others)):
            S={first}|{v for i,v in enumerate(others) if mask>>i&1}
            if S==V:continue
            F=frozenset(tuple(sorted((u,v))) for u,v in es if (u in S)!=(v in S))
            if sum(W[e] for e in F)<k:cuts.append((S,sum(bead[v] for v in S),F))
        blocks.append((V,b,L,z,cuts,bead))
    assert nx.is_tree(T)
    for u,v in list(T.edges):
        T.remove_edge(u,v);S=nx.node_connected_component(T,u);T.add_edge(u,v)
        assert sum(w for a,b,w in Q if (a in S)!=(b in S))<k
    for t in g:
        fixed=[];choices=[]
        for u,v in list(T.edges):
            T.remove_edge(u,v);S=nx.node_connected_component(T,t);T.add_edge(u,v)
            fixed.append(sum(1<<a for x in S for a in bags[x]))
        for V,b,L,z,cuts,bead in blocks:
            if t not in V:
                x=next(v for v in V if bead[v]&(1<<bags[t][0]))
                fixed.extend(s if x in S else full^s for S,s,F in cuts)
            elif z is None:
                options=[]
                for S,s,F in cuts:
                    if s in fixed:options.append((s,))
                    elif full^s in fixed:options.append((full^s,))
                    else:options.append((s,full^s))
                choices.append([list(x) for x in product(*options)])
            elif t in z:
                fixed.extend(s if t in S else full^s for S,s,F in cuts)
            else:
                A=[tuple(sorted(e)) for e in zip(nx.shortest_path(L,t,z[0]),nx.shortest_path(L,t,z[0])[1:])]
                B=[tuple(sorted(e)) for e in zip(nx.shortest_path(L,t,z[1]),nx.shortest_path(L,t,z[1])[1:])]
                sets=[]
                for order in shuffles(A,B[::-1]):
                    allowed=[]
                    for S,s,F in cuts:
                        if t not in S:s=full^s
                        if len(F)!=2:continue
                        e=F&set(A);f=F&set(B)
                        if e and f and order[next(iter(e))]<order[next(iter(f))]:s=full^s
                        allowed.append(s)
                    sets.append(allowed)
                choices.append(sets)
        for opts in product(*choices):
            if allowed_test(n,G,k,fixed+[s for opt in opts for s in opt]):return True
    return False
def generate(rng,k,template):
    Q=[];q=1
    for root,kind in template:
        assert root<q
        if kind=='bridge':E=[(0,1)];l=2
        elif kind=='K4':l=4;E=list(combinations(range(l),2))
        elif kind=='diamond':l=4;E=list(combinations(range(l),2));E.remove((2,3))
        elif kind=='K23':l=5;E=list(product(range(2),range(2,5)))
        elif kind=='oct':l=6;E=[(a,b) for a,b in combinations(range(6),2) if a//2!=b//2]
        else:l=int(kind);E=[(i,(i+1)%l) for i in range(l)]
        vs=[root]+list(range(q,q+l-1));q+=l-1
        while True:
            ws=[rng.randrange(1,min(3,k)) for _ in E]
            b=nx.Graph();b.add_weighted_edges_from([(a,c,w) for (a,c),w in zip(E,ws)],weight='capacity')
            T=nx.gomory_hu_tree(b,capacity='capacity')
            if max(d['weight'] for _,_,d in T.edges(data=True))<k:break
        Q += [(vs[a],vs[b],w) for (a,b),w in zip(E,ws)]
    sizes=[rng.randrange(1,3) for _ in range(q)]
    while sum(sizes)>12:sizes[rng.randrange(q)]=1
    bags=[];n=0;G=[]
    for size in sizes:
        bag=list(range(n,n+size));bags.append(bag);n+=size
        G += [(a,b,k) for a,b in combinations(bag,2)]
    for a,b,w in Q:
        for _ in range(w):G.append((rng.choice(bags[a]),rng.choice(bags[b]),1))
    return bags,Q,n,G
def main():
    rng=Random(43154);total=yes=0
    templates=[[(0,'K4')],[(0,'diamond')],[(0,'K23')],[(0,'K4'),(0,'4')],[(0,'diamond'),(1,'K4')],[(0,'K23'),(0,'3'),(1,'bridge')],[(0,'4'),(1,'diamond'),(3,'3')],[(0,'oct')],[(0,'diamond'),(0,'diamond')]]
    for k in range(4,8):
        Y=N=0
        for j,template in enumerate(templates):
            if k==4 and j==7:continue
            for i in range(12):
                bags,Q,n,G=generate(rng,k,template)
                a=threshold(n,G,k);b=block_solver(bags,Q,n,G,k)
                assert a==b,(k,template,bags,Q,G,a,b)
                Y+=a;N+=not a
        total+=Y+N;yes+=Y;print(k,Y,N,flush=True)
    print('total',total,'yes',yes,'no',total-yes)
if __name__=='__main__':main()
