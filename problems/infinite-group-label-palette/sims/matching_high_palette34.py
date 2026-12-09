"""Exact finite diagnostic, not an unbounded proof. Python 3 + NetworkX."""
import math
import networkx as nx

def solve(G, k=3):
    E = list(G.edges())
    m = len(E)
    ix = {tuple(sorted(e)): i for i, e in enumerate(E)}
    cons = []
    for u, v in E:
        a = [ix[tuple(sorted((u, w)))] for w in G[u] if w != v]
        b = [ix[tuple(sorted((v, w)))] for w in G[v] if w != u]
        cons.append((a, b))
    left, order, done = set(range(m)), [], set()
    while left:
        i = max(left, key=lambda i: sum((1 / len(set(a+b)-done))**2
                                       for a,b in cons if i in a+b))
        order.append(i)
        left.remove(i)
        done.add(i)
    trigger = [[] for _ in E]
    pos = {v:i for i,v in enumerate(order)}
    for a,b in cons:
        trigger[max((pos[i] for i in a+b), default=0)].append((a,b))
    cols = [-1]*m
    def dfs(j, used):
        if j == m:
            return tuple(cols)
        # Color permutation symmetry: new classes introduced in order.
        for c in range(min(k, used+1)):
            cols[order[j]] = c
            good = True
            for a,b in trigger[j]:
                z = [0]*k
                for i in a: z[cols[i]] += 1
                for i in b: z[cols[i]] -= 1
                if math.gcd(*z) != 1:
                    good = False
                    break
            if good:
                r = dfs(j+1, max(used,c+1))
                if r is not None:
                    return r
        return None
    return dfs(0,0)

def main():
    N = 0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G) or max(dict(G.degree()).values()) != 4:
            continue
        H = G.subgraph([v for v in G if G.degree(v)==4])
        if any(d>1 for _,d in H.degree()):
            continue
        N += 1
        ans = solve(G)
        assert ans is not None, (len(G),list(G.edges()))
        # Direct verification of literal incidence counts.
        E=list(G.edges())
        cnt = {v:[0]*3 for v in G}
        for (u,v),c in zip(E,ans):
            cnt[u][c]+=1; cnt[v][c]+=1
        assert all(math.gcd(*(a-b for a,b in zip(cnt[u],cnt[v])))==1 for u,v in E)
    assert N == 242, N
    print("PASS", N, "matching-high atlas graphs")
if __name__ == "__main__":
    main()
