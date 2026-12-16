"""Exact flexible endpoint scanline optimizer (Agent13, #4042). Python stdlib."""
from itertools import product
import random
from collections import deque


def box_from_graph(adj):
    """Fixed anchor order 0..n-1. Return maximal boxes and height ranks, or None."""
    n = len(adj)
    L = [max([i] + [j for j in range(i+1, n) if adj[i][j]]) for i in range(n)]
    out = [[] for _ in range(n)]
    indeg = [0]*n
    for i in range(n):
        for j in range(i+1, L[i]+1):
            a, b = (i,j) if adj[i][j] else (j,i)
            out[a].append(b)
            indeg[b] += 1
    h = [-1]*n
    for t in range(n):
        i = max((i for i in range(n) if indeg[i] == 0 and h[i] < 0), default=-1)
        if i < 0:
            return None
        h[i] = t
        for j in out[i]:
            indeg[j] -= 1
    U = [min([n-1] + [j-1 for j in range(i+1,n)
                       if not adj[i][j] and h[i]<h[j]]) for i in range(n)]
    assert all(l<=u for l,u in zip(L,U))
    return L,U,h


def graph_from(e,h):
    n = len(e)
    return [[(i<j<=e[i] and h[i]<h[j]) or
             (j<i<=e[j] and h[j]<h[i]) for j in range(n)] for i in range(n)]


def fixed_width(e):
    """Direct triangle DP on 2n endpoints, same-gap ends in reverse anchor order."""
    n = len(e)
    if n == 0:
        return 0
    s = []
    for i in range(n):
        s.append(i)
        s.extend(j for j in range(i,-1,-1) if e[j]==i)
    N = len(s)
    b = [[0]*(N+1) for _ in range(N+1)]
    w = [[0]*(N+1) for _ in range(N+1)]
    for i in range(N):
        for j in range(i+1,N+1):
            b[i][j] = b[i][j-1] ^ (1<<s[j-1])
        w[i][i+1] = 1
    for z in range(2,N+1):
        for i in range(N-z+1):
            j = i+z
            w[i][j] = min(max(w[i][k],w[k][j],(b[i][k]|b[k][j]).bit_count())
                          for k in range(i+1,j))
    return w[0][N]


def optimize(L,U):
    """Returns optimum width and a realizing endpoint vector, O(n^3) unit ops."""
    n = len(L)
    assert len(U)==n and all(i<=L[i]<=U[i]<n for i in range(n))
    if n <= 1:
        return n, list(range(n))
    full = (1<<n)-1
    A = [sum(1<<j for j in set(g%n for g in range(l,u+2))) for l,u in zip(L,U)]
    load = {}
    def cost(S):
        if S not in load:
            load[S] = sum(bool(S&(1<<i)) and not (S&A[i]) for i in range(n))
        return load[S]
    def mask(a,b):
        return ((1<<b)-1)^((1<<a)-1)
    W,K = {},{}
    for i in range(n):
        W[i,i+1] = 1
    for z in range(2,n+1):
        for a in range(n-z+1):
            b = a+z
            outside = full^mask(a,b)
            W[a,b],K[a,b] = min((max(W[a,c], W[c,b], cost(mask(a,c))+
                                     cost(mask(c,b))+cost(outside)), c)
                                  for c in range(a+1,b))
    # Recover the base plane tree, with anchor leaves 0..n-1.
    T = [[] for _ in range(n)]
    def recover(a,b):
        if a+1==b:
            return a
        c = K[a,b]
        v = len(T)
        T.append([])
        for u in (recover(a,c),recover(c,b)):
            T[v].append(u); T[u].append(v)
        return v
    recover(0,n)
    def distances(i):
        dist = [-1]*len(T); dist[i] = 0
        prev = [-1]*len(T)
        Q = deque([i])
        while Q:
            v = Q.popleft()
            for u in T[v]:
                if dist[u]<0:
                    dist[u] = dist[v]+1; prev[u] = v; Q.append(u)
        return dist,prev
    paths = []
    for g in range(n):
        _,p = distances(g)
        v = (g+1)%n; path = {v}
        while v!=g:
            v = p[v]; path.add(v)
        paths.append(path)
    e = []
    for i in range(n):
        dist,_ = distances(i)
        # A nearest vertex of the union of allowed gap paths is its gate.
        _,g,_ = min((dist[v],g,v) for g in range(L[i],U[i]+1) for v in paths[g])
        e.append(g)
    return W[0,n],e


def canonical_components(L,U):
    """Agent11's component-refinement placement (for separation diagnostic)."""
    n = len(L); e = [None]*n; comp = []
    for i in reversed(range(n)):
        e[i] = max([L[i]] + [r for a,r in comp if a<=L[i] and r<=U[i]])
        join = [(a,r) for a,r in comp if a<=L[i] and r>U[i]]
        comp = [pair for pair in comp if pair not in join]
        comp.append((i,max([e[i]]+[r for a,r in join])))
    return e


def test():
    rng = random.Random(13709)
    count = 0
    def compare(L,U):
        nonlocal count
        v,e = optimize(L,U)
        w = min(fixed_width(x) for x in product(*(range(l,u+1) for l,u in zip(L,U))))
        assert v==w==fixed_width(e) and all(l<=x<=u for l,x,u in zip(L,e,U)), (L,U,v,w,e)
        count += 1
    for n in range(1,6):
        for boxes in product(*[[(l,u) for l in range(i,n) for u in range(l,n)] for i in range(n)]):
            compare(*zip(*boxes))
        print('exhaustive boxes',n,count,flush=True)
    for n in range(6,10):
        for _ in range(200):
            L = [rng.randrange(i,n) for i in range(n)]
            U = [rng.randrange(L[i],min(n,L[i]+3)) for i in range(n)]
            compare(L,U)
        print('random boxes',n,count,flush=True)
    # All ordered graphs through 5 vertices: maximal boxes from actual graphs.
    total = feasible = 0; sep = None
    for n in range(1,6):
        pairs = [(i,j) for i in range(n) for j in range(i+1,n)]
        for bits in range(1<<len(pairs)):
            adj = [[False]*n for _ in range(n)]
            for b,(i,j) in enumerate(pairs):
                adj[i][j] = adj[j][i] = bool(bits&(1<<b))
            total += 1
            box = box_from_graph(adj)
            if box is None: continue
            feasible += 1
            L,U,h = box
            compare(L,U)
            v,e = optimize(L,U)
            assert graph_from(e,h)==adj
            c = canonical_components(L,U)
            if fixed_width(c)>v and sep is None:
                sep = ([(i,j) for i,j in pairs if adj[i][j]],L,U,h,c,fixed_width(c),e,v)
    print('ordered graphs',total,'feasible',feasible,'total comparisons',count)
    print('component separation:',sep)
    for m in range(1,9):
        n = 2*m+1
        adj = [[(i<m or i==n-1)!=(j<m or j==n-1) for j in range(n)] for i in range(n)]
        L,U,h = box_from_graph(adj)
        v,e = optimize(L,U)
        assert graph_from(e,h)==adj and fixed_width(e)==v and v>=m+1
    print('PASS; recovered optimal endpoint vector in every comparison; forced K_m,m for m=1..8')


if __name__ == '__main__':
    test()
