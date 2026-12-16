"""Exact finite coefficient check for the twin-edge affine theorem (stdlib only)."""
from itertools import permutations

CORES = (
    (6, [(0,1),(0,5),(1,2),(1,5),(2,3),(2,4),(3,4),(4,5)], ((1,4),(2,4))),
    (6, [(0,2),(0,3),(0,4),(0,5),(1,2),(1,3),(2,3),(3,4),(4,5)], ((0,3),(2,3))),
)

def profile(n, edges, pairs):
    a = [0]*n
    for u,v in edges:
        a[u] |= 1<<v
        a[v] |= 1<<u
    p = {}
    for u,v in pairs:
        p[u] = v
        p[v] = u
    full = (1<<n)-1
    # bit 0: a chronology with no internal force; bit 1: one with an internal force
    f = [0]*(full+1)
    f[0] = 1
    b = [0,-1]
    for w in range(1,full+1):
        x = full^w
        flags = 0
        while x:
            l = x&-x
            x -= l
            u = l.bit_length()-1
            q = a[u]&w
            if q and q&(q-1)==0:
                h = f[w^q]
                if h:
                    flags |= 2 if p.get(u,-1)==q.bit_length()-1 else h
                if flags==3:
                    break
        f[w] = flags
        for k in range(2):
            if flags>>k&1:
                b[k] = max(b[k],w.bit_count())
    return tuple(b)

def graph(n, edges, D, m=2, single=False):
    edges = list(edges)
    pairs = []
    if single:
        edges.extend((j,n) for j in D)
        n += 1
    for i in range(m):
        u,v = n+2*i,n+2*i+1
        pairs.append((u,v))
        edges.append((u,v))
        edges.extend((j,k) for j in D for k in (u,v))
    return n+2*m,edges,pairs

def deleted_core(n,E,D,v):
    ren = {u:i for i,u in enumerate(j for j in range(n) if j!=v)}
    return n-1,[(ren[a],ren[b]) for a,b in E if v not in (a,b)],[ren[u] for u in D if u!=v]

def canonical(n,edges):
    adj = [set() for _ in range(n)]
    for u,v in edges:
        adj[u].add(v)
        adj[v].add(u)
    best = None
    degrees = sorted(map(len,adj))
    for p in permutations(range(n)):
        if [len(adj[u]) for u in p]!=degrees:
            continue
        x = 0
        k = 0
        for i in range(n):
            for j in range(i+1,n):
                if p[j] in adj[p[i]]:
                    x |= 1<<k
                k += 1
        best = x if best is None else min(best,x)
    return best

def main():
    canon = set()
    for n,E,choices in CORES:
        assert max(profile(*graph(n,E,(),0)))==4
        assert all(max(profile(*graph(*deleted_core(n,E,(),v),0)))<=3 for v in range(n))
        for D in choices:
            b = profile(*graph(n,E,D))
            bv = [profile(*graph(*deleted_core(n,E,D,v))) for v in range(n)]
            bi = profile(*graph(n,E,D,single=True))
            assert b==(4,6)
            assert all(x[1]==5 for x in bv)
            assert bi==(4,6)
            for m in (1,2,3):
                assert max(profile(*graph(n,E,D,m)))==m+4
                assert all(max(profile(*graph(*deleted_core(n,E,D,v),m)))==m+3 for v in range(n))
                assert max(profile(*graph(n,E,D,m-1,single=True)))==m+3
            N,A,_ = graph(n,E,D,1)
            key = canonical(N,A)
            assert key not in canon
            canon.add(key)
            print("PASS",D,"base",b,"core deletions",bv,"singleton",bi)
    assert len(canon)==4
    print("PASS four pair-module families; all finite coefficients, m=0,1,2,3, m=1 distinctness")

if __name__=="__main__":
    main()
