"""Exact deterministic diagnostic for uniform q-cover stacking on diameter <=2."""
from collections import Counter
from itertools import product
import random
import sys
import networkx as nx

def greedy(G,q,D,C):
    n=len(G);adj=[sorted(G[v]) for v in range(n)];neigh=[set(a) for a in adj]
    dist=[dict(nx.single_source_shortest_path_length(G,v)) for v in range(n)]
    assert all(max(d.values(),default=0)<=2 for d in dist)
    R=[min(C[v],D[v]) for v in range(n)];E=[D[v]-R[v] for v in range(n)]
    S=[v for v in range(n) if C[v]>D[v]]
    groups=[max(C[v]-D[v],0)//q for v in range(n)]
    residues=[max(C[v]-D[v],0)%q for v in range(n)]
    state=C.copy();spent=[];last=None
    def move(s,t):
        assert t in neigh[s] and state[s]>=q
        state[s]-=q;state[t]+=1
    while any(E):
        direct=next(((s,z) for z in range(n) if E[z] for s in adj[z] if groups[s]),None)
        if direct is not None:
            s,z=direct;move(s,z);groups[s]-=1;E[z]-=1;last=s;spent.append((z,q))
        else:
            relay=next(((w,z) for z in range(n) if E[z] for w in adj[z]
                        if sum(groups[s] for s in adj[w])>=q),None)
            if relay is None:break
            w,z=relay;count=0
            for s in adj[w]:
                k=min(groups[s],q-count)
                if k:
                    groups[s]-=k;last=s
                    for _ in range(k):move(s,w)
                    count+=k
                if count==q:break
            assert count==q;move(w,z);E[z]-=1;spent.append((z,q*q))
        assert all(state[v]==D[v]-E[v]+q*groups[v]+residues[v] for v in range(n))
    if not any(E):
        assert all(state[v]>=D[v] for v in range(n));return True,None
    if not S:
        assert sum(C)<sum(D);return False,None
    W=[sum(D[z]*q**dist[t][z] for z in range(n)) for t in range(n)]
    g=sum(groups);witness_case='zero'
    if g:
        z=next(v for v in range(n) if E[v]);T=[s for s in S if groups[s]]
        U=set().union(*(neigh[s]&neigh[z] for s in T))
        assert all(dist[s][z]==2 for s in T)
        assert all(sum(groups[s] for s in neigh[w])<q for w in U)
        assert g<=(q-1)*len(U)
        t=max(T,key=lambda s:len(U-neigh[s]));k=len(U-neigh[t])
        assert (q-1)*(k+1)>=g
        assert all(cost==q for u,cost in spent if u in U)
        witness_case='positive'
    else:t=last if last is not None else S[0]
    assert all(cost<=q**dist[t][z] for z,cost in spent)
    assert sum(C)<=W[t]-1,(q,D,C,list(G.edges),state,t,W[t],groups,spent)
    return False,witness_case

def main():
    rng=random.Random(180216);counts=Counter();full='--full' in sys.argv
    graphs=[G for G in nx.graph_atlas_g() if len(G) and nx.is_connected(G) and nx.diameter(G)<=2]
    for G in graphs:
        n=len(G)
        for q in (2,3,4,5,7):
            for k in range(120 if full else 30):
                D=[rng.randint(1,max(q,4)) for _ in range(n)]
                W=[sum(D[z]*q**nx.shortest_path_length(G,s,z) for z in range(n)) for s in range(n)]
                A=[v for v in G if rng.random()<0.65]
                if not A:A=[rng.randrange(n)]
                N=max(W[v] for v in A)
                if k%3:N=rng.randrange(N+1)
                C=[0]*n
                for _ in range(N):C[rng.choice(A)]+=1
                ok,kind=greedy(G,q,D,C);counts['cases']+=1
                counts['covered' if ok else 'failed']+=1
                if kind:counts[kind]+=1
                if N>=max(W[v] for v in A):assert ok;counts['threshold']+=1
    for G in graphs:
        n=len(G)
        if n>4:continue
        for q in (2,3,4):
            for D in product((1,2),repeat=n):
                for C in product(range(2*q+1),repeat=n):
                    ok,kind=greedy(G,q,list(D),list(C));counts['grid']+=1
                    if kind:counts['grid_'+kind]+=1
    print('atlas diameter <=2 graphs:',len(graphs),'counts:',dict(sorted(counts.items())))
if __name__=='__main__':main()
