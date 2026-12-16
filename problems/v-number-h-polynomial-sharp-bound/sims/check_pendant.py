"""Exact literal counterexample and standard graph atlas stream.

NetworkX 3.6.1 used for atlas input. No NetworkX dependency for the
nine-vertex witness. Run with --atlas to generate masks for check_atlas.cpp.
"""
import sys
from math import comb

def literal(n,edges):
    adj=[0]*n
    for i,j in edges:
        adj[i]|=1<<j
        adj[j]|=1<<i
    M=(1<<n)-1
    ind=[False]*(M+1)
    nbr=[0]*(M+1)
    ind[0]=True
    f=[0]*(n+1)
    f[0]=1
    for s in range(1,M+1):
        bit=s&-s
        i=bit.bit_length()-1
        u=s^bit
        ind[s]=ind[u] and not (adj[i]&u)
        nbr[s]=nbr[u]|adj[i]
        if ind[s]: f[s.bit_count()]+=1
    v=min(s.bit_count() for s in range(M+1) if ind[s] and ind[M^nbr[s]])
    alpha=max(i for i,c in enumerate(f) if c)
    h=[sum(f[j]*(-1)**(k-j)*comb(alpha-j,k-j) for j in range(k+1))
       for k in range(alpha+1)]
    return v,alpha,f[:alpha+1],h

if __name__=="__main__":
    if "--atlas" in sys.argv:
        import networkx as nx
        atlas=nx.graph_atlas_g()
        assert len(atlas)==1253 and sum(len(g)==7 for g in atlas)==1044
        for g in atlas:
            if len(g)>=2:
                print(len(g),*[sum(1<<int(j) for j in g.neighbors(i)) for i in range(len(g))])
    else:
        ans=literal(9,[(0,1),(1,2),(0,3),(3,4),(1,5),(5,6),(2,7),(7,8)])
        assert ans==(3,5,[1,9,28,36,17,2],[1,4,2,-4,-2,1])
        print("PASS",ans)
