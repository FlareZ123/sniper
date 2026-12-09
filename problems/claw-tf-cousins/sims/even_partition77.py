#!/usr/bin/env python3
# Exact example replay, pure Python integer arithmetic.
def example():
    L=12; N=24
    blocks=[(0,), (6,), (3,9), (2,1), (4,5), (8,7), (10,11)]
    owner={a:i for i,B in enumerate(blocks) for a in B}
    n=43
    E=set()
    def edge(u,v):
        E.add((u,v)); E.add((v,u))
    for m in range(N): edge(m,(m+1)%N)
    for a in range(L):
        edge(a,N+a); edge(a+L,N+a); edge(N+a,N+L+owner[a])
    def act(x,m): return ((-1 if x>=N else 1)*m+x%N)%N
    def switch(x,s,v):
        inv=x if x>=N else (-x)%N
        def rim(m,t): return act(x if (m+t)%2==0 else inv,m)
        if v<N: return rim(v,s)
        if v<N+L: return N+rim(v-N,1-s)%L
        B=blocks[v-N-L]
        indices={owner[rim(a,s)%L] for a in B}
        assert len(indices)==1
        return N+L+indices.pop()
    expected=[(80,1008,87824),(0,0,4224),(0,112,28336),(0,112,27984)]
    for x,sig in zip([0,6,24,30],expected):
        p=[[switch(x,s,v) for v in range(n)] for s in (0,1)]
        assert all(p[0][p[1][v]]==v and p[1][p[0][v]]==v for v in range(n))
        F={(u,p[1][v]) for u,v in E}
        assert all(u!=v and (v,u) in F for u,v in F)
        assert all(((u,v) in E)==((u,p[1][v]) in F) and
                   ((u,v) in E)==((p[1][u],v) in F)
                   for u in range(n) for v in range(n))
        adj=[[v for v in range(n) if (u,v) in F] for u in range(n)]
        seen={0}; todo=[0]
        for u in todo:
            for v in adj[u]:
                if v not in seen: seen.add(v); todo.append(v)
        assert len(seen)==n
        tr=[0]*12
        for t in range(n):
            w=[int(u==t) for u in range(n)]
            for k in range(1,12):
                w=[sum(w[v] for v in adj[u]) for u in range(n)]
                tr[k]+=w[t]
        actual=tuple(tr[k] for k in (5,7,11))
        assert actual==sig
        print(x,actual)
    assert len(set(expected))==4
if __name__=='__main__': example()
