"""Greedy matched-independent boundary construction, arbitrary anchors."""
import random
import networkx as nx
from clique_anchor_agent38 import cost, exact_k

def construction(G,U,Y,Z):
    U,Y,Z=map(set,(U,Y,Z)); M={}; W=set(); R=set(); dominated=set()
    for y in sorted(Y):
        if y in dominated:continue
        neigh=set(G[y])&U-W
        if neigh:
            u=min(neigh);M[y]=u;W.add(u);R.add(y);dominated|={y}|(set(G[y])&Y)
    Q=set(); S=set(R)
    for y in sorted(Y-dominated):
        nbr=set(G[y])&U;assert nbr and nbr<=W
        if not nbr&Q:Q.add(min(nbr))
    for y in R:
        nbr=set(G[y])&Z
        if nbr:S.add(min(nbr))
        elif not set(G[y])&Q:Q.add(M[y])
    S|=Q
    return S,len(R),len(Q)

def main():
    rng=random.Random(38181); ntest=3000;exact=0
    for _ in range(ntest):
        m,n,z=rng.randint(1,7),rng.randint(1,8),rng.randint(0,5)
        U=list(range(m));Y=list(range(m,m+n));Z=list(range(m+n,m+n+z));G=nx.Graph();G.add_nodes_from(U+Y+Z)
        for y in Y:
            nbr={u for u in U if rng.random()<.35} or {rng.choice(U)};G.add_edges_from((y,u) for u in nbr)
            G.add_edges_from((y,w) for w in Z if rng.random()<.45)
        G.add_edges_from((a,b) for a in Y for b in Y if a<b and rng.random()<.5)
        S,r,s=construction(G,U,Y,Z);c=cost(G,U,Y,Z,S);assert c<=m+r+s
        k=exact_k(G,U,Y,Z)
        if r+s<=k:assert c<=m+k;exact+=1
    print('PASS',ntest,'constructive instances;',exact,'certified exact by budget')
if __name__=='__main__':main()
