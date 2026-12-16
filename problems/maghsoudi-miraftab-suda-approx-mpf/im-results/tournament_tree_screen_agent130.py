"""Exact necessary tree-factor screens and exhaustive exact-cover completion.
Run python tournament_tree_screen_agent130.py 17 (requires networkx).
Tree enumeration: networkx.nonisomorphic_trees, WROM algorithm.
"""
import sys
import networkx as nx

EXPECTED={3:1,5:3,7:11,9:47,11:235,13:1301,15:7741,17:48629,19:317955,21:2144505,23:15093536}
def screen(g):
    n=len(g); adj=[list(g[v]) for v in range(n)]
    par=[-2]*n;par[0]=-1;side=[0]*n;order=[0]
    for v in order:
        for u in adj[v]:
            if u!=par[v]:
                par[u]=v;side[u]=1-side[v];order.append(u)
    if abs(n-2*sum(side))!=1:return 0
    if sum((1 if s==0 else -1)*len(adj[v])**2 for v,s in enumerate(side))!=0:return 1
    f=[0]*n;h=[0]*n
    for v in reversed(order):
        ch=[u for u in adj[v] if par[u]==v]
        h[v]=sum(f[u] for u in ch)
        f[v]=h[v]+max([0]+[1+h[u]-f[u] for u in ch])
    if 2*f[0]!=n-1:return 2
    x=[1]*n
    for k in range(1,n+1):
        x=[sum(x[u] for u in a) for a in adj]
        if sum((1 if s==0 else -1)*x[v]**2 for v,s in enumerate(side))!=0:return 3
    return 4

def complete(g):
    n=len(g); adj=[set(g[v]) for v in range(n)]
    pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
    ids={p:i for i,p in enumerate(pairs)}
    def bit(i,j):return 1<<ids[tuple(sorted((i,j)))]
    cols=[]; edges=[]; rows=[[] for p in pairs]
    for u,v in pairs:
        if v in adj[u]:continue
        s=0
        for w in adj[u]:s|=bit(v,w)
        for w in adj[v]:s|=bit(u,w)
        if not s:continue
        index=len(cols);cols.append(s);edges.append((u,v))
        t=s
        while t:
            b=t&-t;t-=b;rows[b.bit_length()-1].append(index)
    dead=set();nodes=0
    def dfs(rem):
        nonlocal nodes
        nodes+=1
        if not rem:return []
        if rem in dead:return None
        t=rem;best=None
        while t:
            b=t&-t;t-=b
            cand=[c for c in rows[b.bit_length()-1] if cols[c]&rem==cols[c]]
            if not cand:
                dead.add(rem);return None
            if best is None or len(cand)<len(best):best=cand
            if len(best)==1:break
        for c in best:
            ans=dfs(rem^cols[c])
            if ans is not None:return [edges[c]]+ans
        dead.add(rem);return None
    ans=dfs((1<<len(pairs))-1)
    if ans is not None:
        C=[set() for i in range(n)]
        for u,v in ans:C[u].add(v);C[v].add(u)
        assert all(not(adj[i]&C[i]) for i in range(n))
        assert all(len(adj[i]&C[j])+len(C[i]&adj[j])==1 for i,j in pairs)
    return ans,nodes

def run(n):
    counts=[0]*5;valid=[];total_nodes=0
    for g in nx.nonisomorphic_trees(n):
        k=screen(g);counts[k]+=1
        if k==4:
            ans,nodes=complete(g);total_nodes+=nodes
            print('survivor',n,sorted(g.edges()),'nodes',nodes,'completion',ans,flush=True)
            if ans is not None:valid.append((sorted(g.edges()),ans))
    assert sum(counts)==EXPECTED[n],(n,counts)
    print('RESULT',n,counts,'exact-cover nodes',total_nodes,'solutions',len(valid),flush=True)
    if n==7:assert len(valid)==1
    return valid
if __name__=='__main__':
    for n in map(int,sys.argv[1:] or ['7','17','19','21']):
        run(n)
