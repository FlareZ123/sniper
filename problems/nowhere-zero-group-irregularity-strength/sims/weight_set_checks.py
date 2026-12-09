import networkx as nx
from itertools import combinations
from functools import lru_cache
from star_checks import group_types,group

def attainable(G,mods,S):
    A,z,add,neg,sumA=group(mods);n=len(G);total=sumA(S)
    if n==3 and len(G.edges())==3:
        return any(add(a,a)==total and a not in S for a in A)
    if len(G.edges())==n-1 and max(dict(G.degree()).values())==n-1:
        return any(add(a,a)==total and (z not in S or a==z) for a in S)
    if nx.is_bipartite(G):
        a=sum(nx.bipartite.color(G).values());return any(sumA(T)==sumA(set(S)-set(T)) for T in combinations(S,a))
    return total in {add(a,a) for a in A}

def brute(G,mods,S):
    A,z,add,neg,sumA=group(mods);ids={a:i for i,a in enumerate(A)};h=len(A);n=len(G);S={ids[a] for a in S};table=[[ids[add(a,b)] for b in A] for a in A]
    G=nx.convert_node_labels_to_integers(G);remaining=list(G.edges());d=dict(G.degree());E=[]
    while remaining:
        e=min(remaining,key=lambda e:(min(d[v] for v in e),max(d[v] for v in e)));remaining.remove(e);E.append(e)
        for v in e:d[v]-=1
    last={v:max(i for i,e in enumerate(E) if v in e) for v in G};fixed=[[] for _ in E]
    for v,i in last.items():fixed[i].append(v)
    @lru_cache(None)
    def dfs(i,w,used):
        if i==len(E):return True
        u,v=E[i]
        for x in range(1,h):
            W=list(w);W[u]=table[W[u]][x];W[v]=table[W[v]][x];used2=used;good=True
            for a in fixed[i]:
                b=W[a]
                if b not in S or used2>>b&1:good=False;break
                used2|=1<<b;W[a]=0
            if good and dfs(i+1,tuple(W),used2):return True
        return False
    return dfs(0,(0,)*n,0)

if __name__=='__main__':
    ct=0;ok=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if not 3<=n<=5 or not nx.is_connected(G):continue
        for h in range(n,n+2):
            for mods in group_types(h):
                A,*_=group(mods)
                for S in combinations(A,n):
                    p=attainable(G,mods,S);q=brute(G,mods,S)
                    assert p==q,(list(G.edges()),mods,S,p,q)
                    ct+=1;ok+=p
    assert (ct,ok)==(207,124)
    print('PASS: weight-set cases',ct,'feasible',ok)
