"""Independent exact check of compact AT-free sharpness constructions."""
from itertools import combinations

def graph(r,isolation=False):
    nsp=2*r-3;adj=[]
    def new():
        adj.append(set());return len(adj)-1
    def edge(u,v):
        adj[u].add(v);adj[v].add(u)
    sp=[new()for _ in range(nsp)]
    for i in range(1,nsp):edge(sp[i-1],sp[i])
    for s in sp:
        w=[new()for _ in range(2 if isolation else 1)]
        for x in w:edge(s,x)
        for x,y in combinations(w,2):edge(x,y)
    for s in (sp[0],sp[-1]):
        a,t=new(),new();edge(s,a);edge(s,t)
        X,Y,C=[[new()for _ in range(2 if isolation else 1)]for k in range(3)]
        for L in (X,Y,C):
            for x,y in combinations(L,2):edge(x,y)
        for x in X:
            edge(a,x)
            for y in Y:edge(x,y)
        for y in Y:edge(t,y)
        for c in C:edge(a,c);edge(t,c)
    return adj,sp[nsp//2]

def reachable(adj,x,forbidden):
    reached={x};stack=[x]
    while stack:
        u=stack.pop()
        for v in adj[u]-forbidden-reached:
            reached.add(v);stack.append(v)
    return reached

def check(adj,z,r,isolation):
    n=len(adj);N=[s|{i}for i,s in enumerate(adj)];V=set(range(n))
    assert n==(6*r+7 if isolation else 4*r+4)
    for x,y,w in combinations(range(n),3):
        if y in adj[x]or w in adj[x]or w in adj[y]:continue
        assert not all(v in reachable(adj,u,N[t]) for u,v,t in [(x,y,w),(x,w,y),(y,w,x)])
    D={z}
    for _ in range(r):D=set.union(*[N[x]for x in D])
    assert D==V
    # Exhaust only r=2; analytic lower bound for all r.
    if r==2:
        for S in combinations(range(n),4):
            U=V-set.union(*[N[x]for x in S]);assert U
            if isolation:assert any(adj[x]&U for x in U)
        assert any(set.union(*[N[x]for x in S])==V for S in combinations(range(n),5))
    print(r,isolation,n,sum(map(len,adj))//2,'PASS')

if __name__=='__main__':
    for r in range(2,10):
        for i in (False,True):check(*graph(r,i),r,i)
