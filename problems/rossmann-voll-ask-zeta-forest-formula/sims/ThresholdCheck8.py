"""Independent exact checks for graph-layer and 14-vertex pole certificates.
No external libraries. Every determinant uses rational elimination.
"""
from fractions import Fraction
from itertools import combinations, product


def rank(mat):
    a = [list(map(Fraction, row)) for row in mat]
    if not a:
        return 0
    r = 0
    for j in range(len(a[0])):
        p = next((i for i in range(r, len(a)) if a[i][j]), None)
        if p is None:
            continue
        a[r], a[p] = a[p], a[r]
        d = a[r][j]
        a[r] = [x/d for x in a[r]]
        for i in range(r+1, len(a)):
            f = a[i][j]
            if f:
                a[i] = [x-f*y for x,y in zip(a[i],a[r])]
        r += 1
        if r == len(a):
            break
    return r


def components(n, edges):
    """Vertices 0..n-1 and root n; sign +1 means equal potentials."""
    adj = [[] for _ in range(n+1)]
    for u,v,sgn in edges:
        adj[u].append((v,sgn)); adj[v].append((u,sgn))
    colors = {}; out = []
    for s in range(n+1):
        if s in colors:
            continue
        colors[s] = 1; q = [s]; bal = True
        for u in q:
            for v,sgn in adj[u]:
                c = colors[u]*sgn
                if v not in colors:
                    colors[v] = c; q.append(v)
                elif colors[v] != c:
                    bal = False
        out.append((q,bal))
    return out


def layer_rank(n,edges):
    return n - sum(bal and n not in vs for vs,bal in components(n,edges))


def linear_rank(n,edges):
    mat = [[int(v==j)-sgn*int(u==j) for u,v,sgn in edges] for j in range(n)]
    return rank(mat)


def layer_max(n,edges,b):
    w = lambda e: b[e[0]]+b[e[1]]
    return sum(layer_rank(n,[e for e in edges if w(e)>=t]) for t in range(1,2*max(b)+1))


def brute_max(n,edges,b):
    return max(sum(b[u]+b[v] for u,v,_ in es) for es in combinations(edges,n) if linear_rank(n,es)==n)


def check_layers():
    # Every signed/absent edge pattern on four vertices, with all root edges.
    # Check every prefix rank once on every signed graph of this size (and smaller).
    checks = maxima = 0
    for n in range(1,5):
        pairs = list(combinations(range(n),2))
        for pattern in product((-1,0,1), repeat=len(pairs)):
            old = [(u,v,s) for (u,v),s in zip(pairs,pattern) if s]
            aug = old + [(u,n,1) for u in range(n)]
            b = tuple((i*3+sum(pattern))%3 for i in range(n))+(0,)
            for t in range(0,5):
                es = [e for e in aug if b[e[0]]+b[e[1]]>=t]
                assert layer_rank(n,es)==linear_rank(n,es)
                checks += 1
            # Compare entire weight maximization for all signed graphs n<=3,
            # and four-vertex patterns at deterministic sampled profiles.
            if n<=3 or checks%35==0:
                assert layer_max(n,aug,b)==brute_max(n,aug,b)
                maxima += 1
    print('signed prefix ranks', checks, 'brute maxima', maxima)


def check_third():
    e0 = [(0,3),(1,4),(2,5),(3,4),(4,5),(3,5),(0,6),(1,6)]
    E = set(e0+[(u+7,v+7) for u,v in e0]+[(6,10),(3,13)])
    H = E|{(u,14) for u in range(14)}
    ts = [
        [(0,3),(0,14),(1,4),(1,6),(2,5),(3,4),(3,5),(7,10),(7,14),(8,11),(8,13),(9,12),(10,11),(10,12)],
        [(0,3),(0,6),(1,4),(1,6),(2,5),(2,14),(4,5),(6,10),(7,10),(7,13),(8,11),(8,13),(9,12),(11,12)],
        [(0,3),(0,6),(1,4),(1,6),(2,5),(2,14),(3,13),(4,5),(7,10),(7,13),(8,11),(8,13),(9,12),(11,12)],
    ]
    assert len(E)==18
    for t in ts:
        assert len(t)==len(set(t))==14 and set(t)<=H
        assert layer_rank(14,[(u,v,1) for u,v in t])==14
    c=[sum(2-sum(j in e for e in t) for t in ts) for j in range(14)]
    assert c==[0,0,1,0,0,0,0,0,0,3,0,0,0,0]
    b=(3,3,3,2,2,2,1)*2+(0,)
    m=layer_max(14,[(u,v,1) for u,v in H],b)
    assert m==60 and 2*sum(b)-m==4
    assert sum(b[u]+b[v] for u,v in ts[0])==m
    print('third pole certificate: exact tree-degree sum, maximum weight 60, L=4')


if __name__=='__main__':
    check_layers(); check_third()
