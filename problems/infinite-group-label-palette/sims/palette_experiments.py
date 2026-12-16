import networkx as nx
from collections import Counter

def valid(G, labels, p):
    W={v:[0]*(max(labels.values(),default=0)+1) for v in G}
    for (u,v),c in labels.items():
        W[u][c]+=1;W[v][c]+=1
    return all(any((a-b)%p for a,b in zip(W[u],W[v])) for u,v in G.edges())

def solve(G,k,p):
    E=list(G.edges()); m=len(E); idx={frozenset(e):i for i,e in enumerate(E)}
    rows=[]
    for u,v in E:
        if (G.degree(u)-G.degree(v))%p: continue
        a=[(idx[frozenset((u,w))],1) for w in G[u] if w!=v]
        a += [(idx[frozenset((v,w))],-1) for w in G[v] if w!=u]
        rows.append(a)
    rem=[set(i for i,s in a) for a in rows]
    byvar=[[] for _ in E]
    for j,row in enumerate(rows):
        for i,s in row:byvar[i].append((j,s))
    sums=[[0]*k for _ in rows]; order=[]; todo=set(range(m)); x=[-1]*m
    while todo:
        i=max(todo,key=lambda v:sum(1000**(-len(rem[j])) for j,s in byvar[v]));todo.remove(i);order.append(i)
        for j,s in byvar[i]:rem[j].remove(i)
    last={j:max(order.index(i) for i,s in a) for j,a in enumerate(rows)}
    def dfs(d,used):
        if d==m:return True
        i=order[d]
        for c in range(min(k,used+1)):
            x[i]=c; good=True
            for j,s in byvar[i]:
                sums[j][c]=(sums[j][c]+s)%p
                if last[j]==d and not any(sums[j]):good=False
            if good and dfs(d+1,max(used,c+1)):return True
            for j,s in byvar[i]:sums[j][c]=(sums[j][c]-s)%p
        return False
    return dict(zip(E,x)) if dfs(0,0) else None

def tree_two_dp(G,p):
    root=next(iter(G)); children={u:[] for u in G}; order=[root]; par={root:None}
    for u in order:
        for v in G[u]:
            if v!=par[u]:children[u].append(v);par[v]=u;order.append(v)
    tab={}
    for v in reversed(order):
        tab[v]=[set(),set()]
        for x in range(p):
            L=U=0;ok=True
            for u in children[v]:
                same=(G.degree(v)-G.degree(u))%p==0
                b=[bool(S-{x} if same else S) for S in tab[u]]
                if not any(b):ok=False;break
                L+=not b[0];U+=b[1]
            if not ok:continue
            for a in (0,1):
                if L+(x-a-L)%p<=U:tab[v][a].add(x)
    return bool(tab[root][0])

def tree_three(G,p):
    root=next(v for v in G if G.degree(v)>=2);par={root:None}; order=[root]; W={}; labels={}
    for v in order:
        children=[u for u in G[v] if u!=par[v]]
        for u in children: par[u]=v;order.append(u)
        if not children: continue
        a=labels.get(frozenset((par[v],v))) if par[v] is not None else None
        w0=W.get(par[v]); leaves=[u for u in children if G.degree(u)==1]
        m=len(children)
        if len(leaves)<m:
            j=next(i for i,u in enumerate(children) if u not in leaves)
            candidates=[]
            for c in range(3):
                z=[0]*m;z[j]=c;candidates.append(z)
        else:
            candidates=[[c]*m for c in range(3)]
            for c in range(3):
                for d in range(3):
                    if m>=2:
                        candidates.append([c]+[d]*(m-1));candidates.append([c]*2+[d]*(m-2))
                    if m>=3:
                        for e in range(3):candidates.append([c,d]+[e]*(m-2))
        for z in candidates:
            w=[0]*3
            if a is not None:w[a]+=1
            for c in z:w[c]+=1
            w=tuple(q%p for q in w)
            if w==w0:continue
            if any(w==tuple(int(c==j) for j in range(3)) for u,c in zip(children,z) if u in leaves):continue
            break
        else:raise AssertionError((v,m,p,a,w0))
        W[v]=w
        for u,c in zip(children,z):labels[frozenset((v,u))]=c
    return {tuple(e):c for e,c in labels.items()}

if __name__=='__main__':
    primes=(2,3,5,7,11,13)
    ct=0
    for n in range(3,11):
        for G in nx.nonisomorphic_trees(n):
            for p in primes:
                x=tree_two_dp(G,p);y=solve(G,2,p) is not None
                assert x==y,(G.edges(),p,x,y)
                z=tree_three(G,p);assert valid(G,z,p),(G.edges(),p,z)
                ct+=1
    print('trees/prime checks',ct,flush=True)
    counts=Counter();fail=[]
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G) or max(dict(G.degree()).values())>3:continue
        k=next(k for k in range(1,6) if solve(G,k,2) is not None)
        counts[k]+=1
        if k>=4:fail.append(list(G.edges()))
    print('subcubic atlas',counts,'failures',fail,flush=True)
