#!/usr/bin/env python3
"""Independent exact directed-arc checks for a cactus with triangle-ended arms.

Uses only Python's standard library. Run with no arguments for the finite
replay; the exact formula is not inferred from these tests.
"""
from fractions import Fraction as F


def solve(a, b):
    """Solve AX=B by exact Gauss-Jordan elimination; B is a row list."""
    n = len(a)
    width = n + len(b[0])
    rows = [list(map(F, x)) + list(map(F, y)) for x, y in zip(a, b)]
    for i in range(n):
        p = next(j for j in range(i, n) if rows[j][i])
        rows[i], rows[p] = rows[p], rows[i]
        v = rows[i][i]
        rows[i][i:] = [z/v for z in rows[i][i:]]
        for j in range(n):
            if j != i and rows[j][i]:
                c = rows[j][i]
                rows[j][i:] = [rows[j][t] - c*rows[i][t] for t in range(i, width)]
    return [r[n:] for r in rows]


def cactus(lengths):
    adj = [[]]
    path_targets, triangles = [], []
    def vertex():
        adj.append([])
        return len(adj)-1
    def edge(u, v):
        adj[u].append(v)
        adj[v].append(u)
    for l in lengths:
        a, b, c = vertex(), vertex(), vertex()
        triangles.append((a, b, c))
        edge(a, b); edge(b, c); edge(c, a)
        prev = a
        for j in range(1, l+1):
            u = vertex()
            edge(prev, u)
            path_targets.append((u, j))
            prev = u
        edge(prev, 0)
    return adj, path_targets, triangles


def direct_gaps(adj):
    arcs = [(u, v) for u, ns in enumerate(adj) for v in ns]
    q = len(arcs)
    ids = {e:i for i,e in enumerate(arcs)}
    P = [[F(0) for _ in arcs] for _ in arcs]
    for i, (u, v) in enumerate(arcs):
        for w in adj[v]:
            if w != u:
                P[i][ids[(v, w)]] = F(1, len(adj[v])-1)
    z = solve([[F(i==j)-P[i][j]+F(1,q) for j in range(q)] for i in range(q)],
              [[F(i==j) for j in range(q)] for i in range(q)])
    gaps=[]
    for v in range(len(adj)):
        hit=[i for i,(u,_) in enumerate(arcs) if u==v]
        miss=[i for i,(u,_) in enumerate(arcs) if u!=v]
        ht=solve([[F(i==j)-P[i][j] for j in miss] for i in miss], [[F(1)] for _ in miss])
        H=sum(x[0] for x in ht)/q
        pi=F(len(hit),q)
        diag=sum(z[i][j] for i in hit for j in hit)/len(hit)
        gaps.append(pi*H-diag+pi)
    return gaps


def predicted_gaps(lengths):
    adj, path_targets, triangles=cactus(lengths)
    k=len(lengths)
    m=sum(lengths)+4*k
    g=[F(0) for _ in adj]
    g[0]=sum((F(l+4)-F(m,k))**2 for l in lengths)/m**2
    for a,b,c in triangles:
        g[a]=F(2,3)*(1-F(9,2*m))**2
        g[b]=g[c]=F(1,8*m*m)
    for v,j in path_targets:
        g[v]=F(1,2)*(1-F(2*(j+3),m))**2
    return adj,g


def formula(lengths):
    k=len(lengths)
    m=sum(lengths)+4*k
    return (sum(F(1,2)*(1-F(2*(j+3),m))**2
                for l in lengths for j in range(1,l+1))
            + F(2*k,3)*(1-F(9,2*m))**2 + F(k,4*m*m)
            + sum((F(l)-F(sum(lengths),k))**2 for l in lengths)/m**2)


def binary_cactus(lengths):
    adj, kinds = [], []
    def vertex(kind):
        adj.append([]); kinds.append(kind); return len(adj)-1
    def edge(u,v):
        adj[u].append(v); adj[v].append(u)
    def build(ls):
        if len(ls)==1:
            a,b,c=vertex('attachment'),vertex('triangle'),vertex('triangle')
            edge(a,b); edge(b,c); edge(c,a)
            prev=a
            for _ in range(ls[0]):
                v=vertex('bridge'); edge(prev,v); prev=v
            return prev
        root=vertex('bridge'); mid=len(ls)//2
        edge(root,build(ls[:mid])); edge(root,build(ls[mid:])); return root
    build(lengths)
    m=sum(map(len,adj))//2
    pred=[]
    for v,kind in enumerate(kinds):
        if kind=='attachment':
            pred.append(F(2,3)*(1-F(9,2*m))**2)
        elif kind=='triangle':
            pred.append(F(1,8*m*m))
        else:
            masses=[]
            for u in adj[v]:
                visited={v,u}; stack=[u]; degree_sum=0
                while stack:
                    x=stack.pop(); degree_sum+=len(adj[x])
                    for y in adj[x]:
                        if y not in visited: visited.add(y); stack.append(y)
                masses.append(F(degree_sum+1,2*m))
            assert sum(masses)==1
            pred.append(sum((a-F(1,len(masses)))**2 for a in masses))
    return adj,pred


def main():
    cases=[(0,0),(0,1),(1,3),(0,2,1),(2,2,2),(0,0,1,1)]
    checks=0
    for lengths in cases:
        adj,pred=predicted_gaps(lengths)
        actual=direct_gaps(adj)
        assert actual==pred, (lengths, actual, pred)
        assert sum(actual)==formula(lengths)
        checks += len(adj)
        print(f"arms={lengths} n={len(adj)} gap={sum(actual)} PASS")
    print(f"{len(cases)} graphs, {checks} exact local directed-arc identities PASS")
    checks=0
    for lengths in [(0,0),(0,1,1),(1,0,1,2),(0,0,0,0,0)]:
        adj,pred=binary_cactus(lengths)
        actual=direct_gaps(adj)
        assert actual==pred, (lengths, actual, pred)
        checks+=len(adj)
        print(f"binary arms={lengths} n={len(adj)} gap={sum(actual)} PASS")
    print(f"4 binary graphs, {checks} exact local directed-arc identities PASS")
    # All n in this range, no floating-point rounding in the construction.
    # k=floor(sqrt(6n/5)) via integer square root.
    from math import isqrt
    for n in (16,25,100,1000,10000):
        k=isqrt(6*n//5)
        L=n-1-3*k
        assert L>=0 and k>=2
        t,b=divmod(L,k)
        lengths=[t]*(k-b)+[t+1]*b
        m=n-1+k
        val=formula(lengths)
        loss=F(n,2)-val
        assert loss<=F(1,2)+F(5*k,6)+F(n,k)+7+F(25*k,4*m)
        print(f"balanced n={n} k={k} deficit={float(loss):.8f}")


if __name__=='__main__':
    main()
