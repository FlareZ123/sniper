#!/usr/bin/env python3
"""Closed extremal formula and canonical representatives for the small-order range."""
from dataclasses import dataclass


@dataclass(frozen=True)
class Family:
    name: str
    h: int
    value: int
    d: int = 0       # degree of the unique intermediate vertex, if any
    t: int = 0       # degree in the hub skeleton
    b: int = 0       # unbuffered edges to full hubs (medium), or full-full edges
    extra: int = 0   # extra subdivisions beyond the specified first buffers


def candidates(D, n):
    if not (D >= 6 and D+1 <= n < D*(D-1)+1):
        raise ValueError('require D>=6 and D+1 <= n < D(D-1)+1')
    A = D-2
    q, j = divmod(n-1, D)
    L = A*((A+1)**2+2*A)
    M = q*L + 4*D-6
    yield Family('pure', q, M-2*A*(q == 1 and j > 0), extra=j)
    if j:
        for d in range(3, min(D-1, q+j)+1):
            a = d-2
            t = min(q, d)
            b = max(0, d-j)
            value = M+a*((a+1)**2+2*A*(1-b))-2*(A-a)*(d-t)
            yield Family('medium', q, value, d, t, b, j-(d-b))
    if j >= D-q:
        B = D-j
        yield Family('pure-plus', q+1, M+L-2*B*A*A, b=B)


def maximizers(D, n):
    c = list(candidates(D, n))
    v = max(f.value for f in c)
    return v, [f for f in c if f.value == v]


def representative(D, n, f):
    """One member of a family. Other hub skeletons are allowed by the theorem."""
    h = f.h
    degree = [D]*h + ([f.d] if f.name == 'medium' else [])
    edges = []
    def vertex():
        v = len(degree)
        degree.append(2)
        return v
    def path(u, v, k):
        for _ in range(k):
            w = vertex()
            edges.append((u,w))
            u = w
        edges.append((u,v))
    extra = f.extra
    if f.name == 'medium':
        # The medium is joined to t distinct full hubs. Attach the other hubs
        # as a chain from full hub zero, yielding a tree and respecting caps.
        for i in range(f.t):
            k = 0 if i < f.b else 1
            if k and extra:
                k += extra
                extra = 0
            path(h, i, k)
        for i in range(f.t, h):
            k = 1+extra
            extra = 0
            path(0 if i == f.t else i-1, i, k)
    else:
        for i in range(1,h):
            k = 0 if i <= f.b else 1
            if k and extra:
                k += extra
                extra = 0
            path(i-1,i,k)
    # All remaining stubs of hubs are leaves. The sole-hub case puts extra
    # subdivisions on exactly one pendant edge.
    hubs = h+(f.name == 'medium')
    incid = [0]*len(degree)
    for u,v in edges:
        incid[u]+=1;incid[v]+=1
    for u in range(hubs):
        assert incid[u] <= degree[u]
        for _ in range(degree[u]-incid[u]):
            v = len(degree)
            degree.append(1)
            if extra:
                path(u,v,extra)
                extra = 0
            else:
                edges.append((u,v))
    assert extra == 0
    assert len(degree) == n and len(edges) == n-1
    actual = [0]*n
    parent = list(range(n))
    def root(x):
        while x != parent[x]:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x
    for u,v in edges:
        actual[u]+=1;actual[v]+=1
        a,b = root(u),root(v)
        assert a != b
        parent[a] = b
    assert actual == degree and max(actual) == D
    assert sum((actual[u]-actual[v])**2 for u,v in edges) == f.value
    return edges


if __name__ == '__main__':
    import argparse
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('D', type=int)
    p.add_argument('n', type=int, nargs='?')
    p.add_argument('--test', action='store_true')
    args = p.parse_args()
    if args.test:
        count=0
        for D in range(6,args.D+1):
            for n in range(D+1,D*(D-1)+1):
                v, fs = maximizers(D,n)
                for f in fs:
                    representative(D,n,f)
                    count+=1
        print(f'{count} maximizing family representatives validated through D={args.D}')
    else:
        if args.n is None: p.error('supply n or --test')
        val,fs=maximizers(args.D,args.n)
        print(val)
        for f in fs:
            print(f)
            print(representative(args.D,args.n,f))
