"""Independent finite diagnostic for the structural Z3 obstruction."""
import networkx as nx
from itertools import product

def solve_tree(G,moduli):
    A=list(product(*(range(m) for m in moduli)));zero=A[0];S=A[1:]
    add=lambda a,b:tuple((x+y)%m for x,y,m in zip(a,b,moduli))
    root=next(v for v in G if G.degree(v)>=2);par={root:None};children={v:[] for v in G};order=[root]
    for v in order:
        for u in G[v]:
            if u!=par[v]:par[u]=v;children[v].append(u);order.append(u)
    tab={}
    for v in reversed(order):
        tab[v]={a:set() for a in A}
        for w in A:
            possible={zero}
            for u in children[v]:
                allowed=[b for b in S if tab[u][b]-{w}]
                possible={add(a,b) for a in possible for b in allowed}
            for a in A:
                if any(add(a,b)==w for b in possible):tab[v][a].add(w)
    return bool(tab[root][zero])

def failing_certificate(T):
    core=T.subgraph(v for v in T if T.degree(v)>1).copy()
    M=nx.max_weight_matching(core,maxcardinality=True)
    if 2*len(M)!=len(core):return False
    F=T.copy();F.remove_edges_from(M)
    target={v:1 if T.degree(v)==1 else 2 for v in T}
    for comp in nx.connected_components(F):
        root=next(iter(comp));par={root:None};order=[root]
        for u in order:
            for v in F[u]:
                if v not in par:par[v]=u;order.append(v)
        for v in reversed(order[1:]):
            x=target[v]%3
            if x==0:return False
            target[par[v]]-=x
        if target[root]%3:return False
    return True

if __name__=='__main__':
    ct=bad=order4=0
    for n in range(3,16):
        b=0;t=0
        for T in nx.nonisomorphic_trees(n):
            t+=1;ct+=1
            x=failing_certificate(T);y=not solve_tree(T,(3,))
            assert x==y,(n,list(T.edges()),x,y)
            if x:
                b+=1;bad+=1
                assert not all((T.degree(u)-T.degree(v))%2 for u,v in T.edges())
            if n<=13:
                assert solve_tree(T,(4,)) and solve_tree(T,(2,2))
                order4+=1
        print(n,t,b,flush=True)
    assert (ct,bad,order4)==(13186,43,2286)
    print('PASS:',ct,'trees,',bad,'Z3 failures,',order4,'trees both order-4 types')
