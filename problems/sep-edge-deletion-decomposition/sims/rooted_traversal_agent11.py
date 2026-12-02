"""Independent exact exchange tests and mixed-sign partial-fan obstruction."""
from collections import defaultdict, deque
from itertools import product, combinations
import networkx as nx


def key(T, n, root):
    seen={root}; queue=deque([root]); out=[]
    while queue:
        u=queue.popleft()
        for w in range(n):
            if u==w: continue
            incoming=(w,u) in T
            outgoing=(u,w) in T
            out.extend((int(incoming),int(not outgoing)))
            if (incoming or outgoing) and w not in seen:
                seen.add(w); queue.append(w)
    assert len(seen)==n
    return tuple(out)


def exchange_test(n):
    trees=[]; ridges=defaultdict(list)
    for code in product(range(n),repeat=n-2):
        edges=list(nx.from_prufer_sequence(code).edges())
        for signs in product([0,1],repeat=n-1):
            T=frozenset((a,b) if not s else (b,a) for (a,b),s in zip(edges,signs))
            i=len(trees); trees.append(T)
            for r in T: ridges[T-{r}].append((i,r))
    K=[key(T,n,0) for T in trees]
    assert len(set(K))==len(trees)
    count=0
    for F,L in ridges.items():
        g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from(F)
        near=set(nx.node_connected_component(g,0))
        X=[i for i,(a,b) in L if a in near]
        Y=[i for i,(a,b) in L if b in near]
        for i,j in product(X,Y):
            assert K[i]<K[j],(trees[i],trees[j])
            count+=1
    print('one-negative',n,len(trees),count,flush=True)


Q=(21,13,9,-18,-15,-10)
TREES=[
[(1,3),(1,4),(2,3),(2,5),(3,0)],
[(1,3),(1,4),(2,5),(3,0),(4,2)],
[(1,4),(2,5),(3,0),(3,1),(4,2)],
[(0,2),(1,4),(2,5),(3,1),(4,2)],
[(0,2),(2,5),(3,1),(4,2),(5,1)],
[(0,2),(2,3),(2,5),(4,2),(5,1)],
[(0,2),(2,3),(4,2),(5,0),(5,1)],
[(0,2),(2,3),(5,0),(5,1),(5,4)],
[(0,2),(1,3),(2,3),(5,0),(5,4)],
[(1,3),(2,3),(3,0),(5,0),(5,4)],
[(1,3),(1,4),(2,3),(3,0),(5,4)],
]

def compatible(t,u):
    D=nx.DiGraph(list(t)+[(b,a) for a,b in u]);D.add_nodes_from(range(6))
    cc={v:i for i,S in enumerate(nx.strongly_connected_components(D)) for v in S}
    return not any(cc[a]==cc[b] for a,b in (t-u)|{(b,a) for a,b in u-t})


def mixed_test():
    T=[frozenset(t) for t in TREES]
    for t in T:
        g=nx.Graph(list(t));assert nx.is_tree(g) and set(g)==set(range(6))
    assert sum(Q)==0
    for m in range(1,63):assert sum(Q[i] for i in range(6) if m>>i&1)!=0
    for t,u in combinations(T,2):assert compatible(t,u)
    for t,u in zip(T,T[1:]+T[:1]):
        F=t&u;assert len(F)==4
        r=next(iter(t-F));s=next(iter(u-F));g=nx.Graph();g.add_nodes_from(range(6));g.add_edges_from(F)
        A=set(nx.node_connected_component(g,r[0]));assert r[1] not in A and s[0] not in A and s[1] in A
        a=sum(Q[i] for i in A);assert a<0;print('mixed arrow',r,s,sorted(A),a)
    F=T[1]-{(2,5)}
    assert sum(F<=t for t in T)==1
    for j in range(5):
        U=F|{(5,j)};assert not compatible(U,T[9 if j==0 else 6])
    print('mixed: 55 compatible pairs, 11-cycle, unfillable ridge')


if __name__=='__main__':
    for n in range(2,7):exchange_test(n)
    mixed_test()
