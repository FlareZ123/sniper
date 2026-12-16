#!/usr/bin/env python3
"""Independent diagnostic for the parity-sharp tree theorem (WOWII 232)."""
import itertools
import networkx as nx

INF = 10**9

def total_domination(g):
    root = next(iter(g))
    def dfs(v, p):
        children = [dfs(w, v) for w in g[v] if w != p]
        ans = {}
        for selected in (0, 1):
            for parent in (0, 1):
                dp = [0, INF]
                for child in children:
                    nxt = [INF, INF]
                    for prev, s in itertools.product((0, 1), repeat=2):
                        nxt[prev | s] = min(nxt[prev | s], dp[prev] + child[s, selected])
                    dp = nxt
                ans[selected, parent] = selected + (min(dp) if parent else dp[1])
        return ans
    dp = dfs(root, None)
    return min(dp[s, 0] for s in (0, 1))

def parameters(g):
    d = dict(nx.all_pairs_shortest_path_length(g))
    ecc = {v: max(d[v].values()) for v in g}
    dia = max(ecc.values())
    r = min(ecc.values())
    B = [v for v in g if ecc[v] == dia]
    e = max(min(d[v][b] for b in B) for v in g)
    return r,e,dia,B,d

def tripod(g, B, d, dia, e):
    a,b = next((a,b) for a,b in itertools.combinations(B,2) if d[a][b] == dia)
    x = next(v for v in g if min(d[v][b] for b in B) == e)
    A = (d[a][b]+d[a][x]-d[b][x])//2
    C = d[a][x]-A
    D = d[a][b]-A
    A,D = sorted((A,D), reverse=True)
    paths = [nx.shortest_path(g,a,b), nx.shortest_path(g,a,x), nx.shortest_path(g,b,x)]
    Y = set().union(*map(set,paths))
    return (A,D,C), Y, (a,b,x)

def spider(lengths):
    g = nx.Graph(); g.add_node(0); u = 1
    for n in lengths:
        v = 0
        for _ in range(n):
            g.add_edge(v,u); v=u; u+=1
    return g

def allowed(k, lengths):
    a,b,c = lengths
    if not(a>=b>c>=1 and a-b<=1): return False
    if a+b+c != k+2*(k//2): return False
    residues = sorted(x%4 for x in lengths)
    return residues == [1,1,2] if k%2==0 else residues in ([1,1,3],[1,2,2])

def maximum(k):
    return k+2*(k//2) - int(k in (2,4,5,8))

def main():
    census=equal=0; shapes=set(); exceptions=set(); max_by_k={}
    for n in range(2, 16):
        local=0
        for g in nx.nonisomorphic_trees(n):
            k=total_domination(g); r,e,dia,B,d=parameters(g)
            census+=1; max_by_k[k]=max(max_by_k.get(k,0),r+e)
            assert r+e<=maximum(k),(n,k,r,e,list(g.edges()))
            M=k+2*(k//2)
            if r+e==M:
                lengths,Y,terminals=tripod(g,B,d,dia,e)
                assert allowed(k,lengths),(n,k,r,e,lengths,list(g.edges()))
                assert all(g.degree(v)==1 for v in terminals)
                assert all(v in Y or g.degree(v)==1 for v in g)
                assert len(Y)==M+1
                equal+=1; local+=1;shapes.add((k,lengths))
        print(n,census,local,flush=True)
    witnesses=0
    for k in range(2,101):
        M=k+2*(k//2)
        candidates=[]
        for b in range(1,M//2+1):
            for a in (b,b+1):
                lengths=(a,b,M-a-b)
                if allowed(k,lengths): candidates.append(lengths)
        assert bool(candidates)==(k not in (2,4,5,8)),(k,candidates)
        if not candidates:
            g=nx.path_graph(M); assert total_domination(g)==k
            r,e,*_=parameters(g); assert r+e==M-1
            witnesses+=1
        else:
            for lengths in candidates:
                g=spider(lengths); assert total_domination(g)==k,(k,lengths,total_domination(g))
                r,e,*_=parameters(g); assert r+e==M,(k,lengths,r,e)
                witnesses+=1
    print('PASS trees',census,'parity-bound equality',equal,'shapes',sorted(shapes),'all-k witnesses',witnesses)
if __name__=='__main__': main()
