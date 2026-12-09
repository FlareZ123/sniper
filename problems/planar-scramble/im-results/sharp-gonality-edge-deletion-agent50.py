#!/usr/bin/env python3
"""Explicit integral-potential checks for sharp gonality edge-deletion examples."""


def example(d):
    assert d >= 2
    vertices = []
    edges = []
    def v():
        u = len(vertices); vertices.append(u); return u
    def edge(u, w):
        assert u != w
        edges.append(tuple(sorted((u, w))))
    def cluster(p):
        terminals = [v() for _ in range(p)]
        middle = []
        for a,b in zip(terminals, terminals[1:]):
            row = [v() for _ in range(p)]
            for w in row:
                edge(a,w); edge(w,b)
            middle.append(row)
        return terminals,middle
    left = cluster(d); right = cluster(d-1)
    A=left[0][0]; B=right[0][0]
    path=[A]+[v() for _ in range(d-1)]
    C=path[-1]
    for u,w in zip(path,path[1:]): edge(u,w)
    barrier=[v() for _ in range(2*d-1)]
    for w in barrier: edge(C,w); edge(w,B)
    assert len(set(edges))==len(edges)
    assert len(vertices)==2*d*d+d-1
    assert tuple(sorted((A,B))) not in edges
    return vertices, edges, left, right, path, barrier


def check(d):
    V,H,left,right,path,W=example(d)
    n=len(V); A=left[0][0]; B=right[0][0]; C=path[-1]
    G=H+[tuple(sorted((A,B)))]
    count=0
    def cluster_f(cluster,target):
        ts,ms=cluster
        if target in ts:
            j=ts.index(target); middle=False
        else:
            j=next(i for i,row in enumerate(ms) if target in row); middle=True
        f={u:2*max(0,j-i) for i,u in enumerate(ts)}
        for i,row in enumerate(ms):
            for u in row: f[u]=max(0,2*(j-i)-1)
        if middle:
            for u in ts[:j+1]: f[u]+=1
            for row in ms[:j]:
                for u in row: f[u]+=1
        return [f.get(u,f[ts[0]]) for u in V]
    def path_f(t,scale):
        f=[0]*n
        for u in left[0]+[w for row in left[1] for w in row]: f[u]=scale*t
        for i,u in enumerate(path): f[u]=scale*max(t-i,0)
        return f
    def test(D,edges,f,target):
        nonlocal count
        ans=D.copy()
        for u,w in edges:
            a=f[u]-f[w]; ans[u]-=a; ans[w]+=a
        assert sum(ans)==sum(D)
        assert min(ans)>=0 and ans[target]>=1,(d,target,ans)
        count+=1
    for closed,edges in ((False,H),(True,G)):
        D=[0]*n; D[A]=d
        if not closed:D[B]=d-1
        scale=1 if closed else d
        base=path_f(d-1,scale)
        for u in V:
            if u in left[0] or any(u in row for row in left[1]):
                f=cluster_f(left,u)
            elif u in path:
                f=path_f(path.index(u),scale)
            elif u in right[0] or any(u in row for row in right[1]):
                rf=cluster_f(right,u)
                f=[x+y for x,y in zip(base if closed else [0]*n,rf)]
            else:
                assert u in W
                f=[x+(w!=u) for w,x in enumerate(base)]
            test(D,edges,f,u)
    return count


if __name__=='__main__':
    count=sum(check(d) for d in range(2,21))
    print(f'PASS: {count} exact target checks, both graphs for d=2..20')
