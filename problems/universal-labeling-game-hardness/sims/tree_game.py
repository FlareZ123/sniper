"""Exhaustive adversary test of the explicit tree strategy."""
import networkx as nx

def solve_tree(g):
    n=len(g);d=max(dict(g.degree()).values(),default=0)
    if n<=1:return 1,0
    root=next(v for v in g if g.degree(v)==1) if d<=2 else 0;par={root:None};order=[root]
    for u in order:
        for v in g[u]:
            if v not in par:par[v]=u;order.append(v)
    arcs=[(u,v) for u in order for v in g[u] if par[v]==u]
    if d<=2:
        depth={root:0}
        for u,v in arcs:depth[v]=depth[u]+1
        static=[(depth[v]-1)%2+1 if d==2 else 1 for u,v in arcs]
    s=[0]*n; processed=[];leaves=0
    def dfs(i):
        nonlocal leaves
        if i==len(arcs):
            assert all(s[u]!=s[v] for u,v in g.edges);leaves+=1;return
        u,v=arcs[i];p=par[u];P=s[p] if p is not None else -1;S=s[u]
        if d<=2:t=static[i]
        elif S==0:
            used={s[z] for a,z in processed if a==u}
            t=next(t for t in range(1,d+1) if t not in used and t!=P)
        elif S==1:t=2 if P!=3 else 3
        elif S==2:t=1 if P!=3 else 3
        else:t=1 if P!=S+1 else 2
        assert 1<=t<=d
        for x in [u,v]:
            s[x]+=t;processed.append((u,v))
            assert all(s[a]!=s[b] for a,b in processed), (g.edges,u,v,s,t)
            dfs(i+1)
            processed.pop();s[x]-=t
    dfs(0);return d,leaves

if __name__=='__main__':
    trees=leaves=0
    for n in range(2,12):
        for g in nx.nonisomorphic_trees(n):
            d,a=solve_tree(g);trees+=1;leaves+=a
    print('PASS',trees,'trees;',leaves,'complete adversary orientations')
