"""Construct leaf-clean cuts. Python 3; networkx is required only for test graph generation."""
from collections import defaultdict
from random import Random

def twinfree(A):
    n=len(A)
    return all((A[u]-{v}) != (A[v]-{u}) for u in range(n) for v in range(u))

def traces(A,c):
    return [frozenset(v for v in A[u] if c[v]!=c[u]) for u in range(len(A))]

def check(A,c):
    S=traces(A,c)
    assert all(S)
    assert len({(c[u],S[u]) for u in range(len(A)) if len(S[u])==1})==sum(len(s)==1 for s in S)
    if all(len(A[u]&A[v])<=1 for u in range(len(A)) for v in range(u)):
        assert len({(c[u],S[u]) for u in range(len(A))})==len(A)

def leaf_clean(A):
    n=len(A); assert all(A) and twinfree(A)
    c=[-1]*n; pending=set(range(n)); improvements=0
    while pending:
        root=min(pending); C={root}; stack=[root]
        while stack:
            u=stack.pop()
            for v in A[u]-C: C.add(v); stack.append(v)
        pending-=C
        B={u for u in C if len(A[u])>=3}
        if not B:
            root=min((u for u in C if len(A[u])==1),default=min(C))
            prev=-1; u=root; col=0
            while c[u]<0:
                c[u]=col; nxt=[v for v in A[u] if v!=prev and c[v]<0]
                if not nxt:break
                prev,u=u,nxt[0];col^=1
            continue
        endpoints={u for u in C if len(A[u])!=2}; used=set();paths=[]
        def edge(u,v):return (min(u,v),max(u,v))
        for a in sorted(endpoints):
            for v in sorted(A[a]):
                if edge(a,v) in used:continue
                P=[a,v];used.add(edge(a,v));u=a
                while len(A[v])==2:
                    w=next(iter(A[v]-{u}));used.add(edge(v,w));P.append(w);u,v=v,w
                if P[0] not in B:P.reverse()
                assert P[0] in B
                paths.append(P)
        assert len(used)==sum(len(A[u]) for u in C)//2
        parent={u:u for u in B}
        def find(u):
            while parent[u]!=u:u=parent[u]
            return u
        for P in paths:
            if len(P)==3 and P[-1] in B:parent[find(P[0])]=find(P[-1])
        groups=defaultdict(list)
        for u in sorted(B):groups[find(u)].append(u);c[u]=0
        def normalize():
            for P in paths:
                a,b=P[0],P[-1]; l=len(P)-1
                if b not in B:
                    for i,v in enumerate(P[1:],1):c[v]=c[a]^(i%2)
                else:
                    bad=(c[a]^c[b])!=(l%2)
                    for i,v in enumerate(P[1:-1],1):c[v]=c[a]^((i-int(bad))%2)
            return sum(c[u]!=c[v] for u,v in used)
        score=normalize()
        while True:
            changed=False
            for Q in groups.values():
                for u in Q:c[u]^=1
                z=normalize()
                if z>score:
                    score=z;improvements+=1;changed=True
                else:
                    for u in Q:c[u]^=1
                    assert normalize()==score
            if not changed:break
    check(A,c)
    return c,improvements

def run():
    import networkx as nx
    def toA(G):
        H=nx.convert_node_labels_to_integers(G);return [set(H[u]) for u in range(len(H))]
    atlas=0;c4=0;flips=0
    for G in nx.graph_atlas_g():
        A=toA(G)
        if not A or not all(A) or not twinfree(A):continue
        atlas+=1;c4+=all(len(A[u]&A[v])<=1 for u in range(len(A)) for v in range(u));_,f=leaf_clean(A);flips+=f
    print('atlas eligible',atlas,'C4-free',c4,'strict improving flips',flips)
    rng=Random(54);randoms=0;c4=0;flips=0
    for t in range(1500):
        n=rng.randrange(4,16);p=rng.uniform(.08,.75);G=nx.gnp_random_graph(n,p,seed=rng.randrange(2**32))
        if t%2==0:
            for u,v in list(G.edges()):
                ell=rng.randrange(1,8)
                if ell>1:
                    G.remove_edge(u,v);last=u
                    for _ in range(ell-1):
                        w=len(G);G.add_edge(last,w);last=w
                    G.add_edge(last,v)
        G.remove_nodes_from(list(nx.isolates(G)));A=toA(G)
        if not A or not twinfree(A):continue
        randoms+=1;c4+=all(len(A[u]&A[v])<=1 for u in range(len(A)) for v in range(u));_,f=leaf_clean(A);flips+=f
    print('random eligible',randoms,'C4-free',c4,'strict improving flips',flips)
if __name__=='__main__':run()
