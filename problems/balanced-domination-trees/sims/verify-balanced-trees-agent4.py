#!/usr/bin/env python3
"""Independent brute checks for the balanced-tree support theorem and caterpillar extremum."""
from itertools import product, combinations
import networkx as nx

def caterpillar_dp(L):
    p,x=0,1
    weight=0
    labels=[]
    for l in L:
        if abs(x)>1:
            return 0,None
        labels.append(x)
        weight+=(1-l)*x
        p,x=x,(l-1)*x-p
    return (abs(weight),labels) if x==0 else (0,None)

def brute_caterpillar(L):
    best=0
    for xs in product((-1,0,1), repeat=len(L)):
        if all((1-l)*xs[i]+(xs[i-1] if i else 0)+(xs[i+1] if i+1<len(L) else 0)==0 for i,l in enumerate(L)):
            best=max(best,sum((1-l)*x for l,x in zip(L,xs)))
    return best

def all_pairings(xs):
    if not xs:
        yield ()
    else:
        a=xs[0]
        for i,b in enumerate(xs[1:],1):
            for rest in all_pairings(xs[1:i]+xs[i+1:]):
                yield ((a,b),)+rest

def support_formula(G):
    V=list(G)
    best=0
    for mask in range(1,1<<len(V)):
        S={v for i,v in enumerate(V) if mask>>i&1}
        T=G.subgraph(S)
        if any(d%2==0 for _,d in T.degree()): continue
        Z=[tuple(v for v in G[z] if v in S) for z in G if z not in S]
        if any(len(z)%2 for z in Z): continue
        edges=list(T.edges())
        q={v:(d-1)//2 for v,d in T.degree()}
        if sum(q.values())%2: continue
        for es in combinations(edges,sum(q.values())//2):
            F=nx.Graph(); F.add_nodes_from(S); F.add_edges_from(es)
            if any(F.degree(v)!=q[v] for v in S): continue
            fs={frozenset(e) for e in es}
            for pairs in product(*(list(all_pairings(z)) for z in Z)):
                H=nx.Graph(); H.add_nodes_from(S); H.add_edges_from(edges)
                H.add_edges_from(e for pp in pairs for e in pp)
                assert nx.is_forest(H)
                W=0
                for C in nx.connected_components(H):
                    root=next(iter(C)); signs={root:1}
                    for u,v in nx.bfs_edges(H,root):
                        signs[v]=signs[u]*(1 if frozenset((u,v)) in fs else -1)
                    W+=2*abs(sum(signs[u] for u,v in es if u in C))
                best=max(best,W)
    return best

def tree_dp(G):
    root=next(iter(G)); children={u:[] for u in G}
    for u,v in nx.bfs_edges(G,root): children[u].append(v)
    tables={}
    for u in reversed(list(nx.bfs_tree(G,root))):
        D={}
        for x in (-1,0,1):
            A={0:0}
            for v in children[u]:
                B={}
                for s,w in A.items():
                    for y in (-1,0,1):
                        q=tables[v].get((x,y))
                        if q is not None:
                            B[s+y]=max(B.get(s+y,-10**9),w+q)
                A=B
            for p in (-1,0,1):
                if -p-x in A: D[p,x]=x+A[-p-x]
        tables[u]=D
    return max(tables[root][0,x] for x in (-1,0,1) if (0,x) in tables[root])

def brute_tree(G):
    V=list(G); idx={v:i for i,v in enumerate(V)}
    N=[tuple([i]+[idx[w] for w in G[v]]) for i,v in enumerate(V)]
    best=0
    for x in product((-1,0,1),repeat=len(V)):
        w=sum(x)
        if w>best and all(sum(x[i] for i in ns)==0 for ns in N): best=w
    return best

def predicted(m,k,canonical):
    R=m-1-k
    if k==0: return 2*R if R>=0 else None
    if canonical: a,b=(k+1)//2,k//2+1
    else: a,b=(k-1)//2,k//2
    return 2*(R-a) if R>=b else None

def main():
    c=0
    for m in range(1,7):
        for L in product(range(4),repeat=m):
            assert caterpillar_dp(L)[0]==brute_caterpillar(L),L
            c+=1
    print('caterpillar recurrence brute',c)
    ncases=0
    for m in range(2,10):
        maxima=[{},{}]
        for L in product(range(4),repeat=m):
            w,x=caterpillar_dp(L)
            if x is None or any(v==0 and l!=1 for v,l in zip(x,L)): continue
            k,r=divmod(3*m-2-sum(L),4)
            assert r==0
            maxima[0][k]=max(maxima[0].get(k,-1),w)
            if L[0] and L[-1]: maxima[1][k]=max(maxima[1].get(k,-1),w)
            ncases+=1
        for canonical in (0,1):
            expected={k:p for k in range(m) if (p:=predicted(m,k,canonical)) is not None}
            assert maxima[canonical]==expected,(m,canonical,maxima[canonical],expected)
    print('MBDF feasible leaf words',ncases,'extrema both conventions pass m=2..9')
    c=0
    for n in range(1,10):
        graphs=[nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)
        for G in graphs:
            a,b,d=brute_tree(G),support_formula(G),tree_dp(G)
            assert a==b==d,(G.edges(),a,b,d)
            c+=1
    print('all trees through order 9: brute/support/DP agree',c)

if __name__=='__main__': main()
