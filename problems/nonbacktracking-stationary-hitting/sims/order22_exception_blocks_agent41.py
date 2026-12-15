"""Certified score bound for the order-22 articulation exception.

The exceptional graph splits at its ordinary articulation y into a left
11-vertex block (root degree 2, y degree 4, nine degree-8 vertices) and a
right 12-vertex block (root y degree 4, eleven degree-8 vertices). For each
target, the other block is electrically invisible at the one-vertex join,
so J0(G)=J0(left)+J0(right).

All color-preserving isomorphism classes are covered by the explicit
prefix-neighborhood orbit generator below. The left maximum is exact. The
right maximum is bounded by exact integer residuals around floating inverse
proposals; floats are never used as acceptance bounds.
"""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from time import monotonic
import numpy as np

Q, LIMIT = 2**24, 2**61

def mag(a):
    a = np.asarray(a)
    return max(abs(int(a.min(initial=0))), abs(int(a.max(initial=0))))

@lru_cache(maxsize=20000)
def graphical(d):
    d = sorted(d, reverse=True)
    n = len(d)
    return (sum(d) % 2 == 0 and min(d) >= 0 and max(d) < n and
            all(sum(d[:k]) <= k*(k-1) + sum(min(k,x) for x in d[k:])
                for k in range(1,n+1)))

def complement_graphs(deg, colors):
    n = len(deg)
    if not graphical(tuple(sorted(deg, reverse=True))):
        return
    def go(d, sig, live):
        if not live:
            yield ()
            return
        v = max(live, key=lambda i: (d[i], -i))
        q = d[v]
        if q == 0:
            yield ()
            return
        rem = tuple(i for i in live if i != v)
        grouped = {}
        for i in rem:
            if d[i] > 0:
                grouped.setdefault((colors[i], d[i], sig[i]), []).append(i)
        groups = tuple(grouped.values())
        caps = tuple(map(len, groups))
        suffix = [0] * (len(caps)+1)
        for j in range(len(caps)-1, -1, -1):
            suffix[j] = suffix[j+1] + caps[j]
        def select(j, need, chosen):
            if j == len(groups):
                if need == 0:
                    yield tuple(chosen)
                return
            for c in range(max(0, need-suffix[j+1]), min(need,caps[j])+1):
                yield from select(j+1, need-c, chosen+groups[j][:c])
        for neighbors in select(0, q, []):
            ds, ss = list(d), list(sig)
            ds[v] = 0
            for j in neighbors:
                ds[j] -= 1
                ss[j] |= 1 << v
            if not graphical(tuple(sorted((ds[i] for i in rem), reverse=True))):
                continue
            for tail in go(ds, ss, rem):
                yield tuple((min(v,i), max(v,i)) for i in neighbors) + tail
    yield from go(list(deg), [0]*n, tuple(range(n)))

def connected(n, edges):
    adj = [[] for _ in range(n)]
    for u,v in edges:
        adj[u].append(v); adj[v].append(u)
    seen, stack = {0}, [0]
    while stack:
        v = stack.pop()
        for w in adj[v]:
            if w not in seen:
                seen.add(w); stack.append(w)
    return len(seen) == n

def graph_from_missing(n, missing):
    missing = set(missing)
    return [(i,j) for i,j in combinations(range(n),2) if (i,j) not in missing]

def grounded_laplacian(n, edges, root):
    vertices = [v for v in range(n) if v != root]
    ix, m = {v:i for i,v in enumerate(vertices)}, n-1
    L = np.zeros((m,m), dtype=np.int64)
    arcs = []
    for u,v in edges:
        if u != root:
            L[ix[u],ix[u]] += 1
            arcs.append((ix[u], ix[v] if v != root else m))
        if v != root:
            L[ix[v],ix[v]] += 1
            arcs.append((ix[v], ix[u] if u != root else m))
        if u != root and v != root:
            L[ix[u],ix[v]] -= 1; L[ix[v],ix[u]] -= 1
    return L, arcs

def exact_j0(n, edges, root):
    L, arcs = grounded_laplacian(n, edges, root)
    m = n-1
    a = [[F(int(x)) for x in row] + [F(i == j) for j in range(m)]
         for i,row in enumerate(L)]
    for j in range(m):
        p = next(i for i in range(j,m) if a[i][j])
        a[j],a[p] = a[p],a[j]
        q = a[j][j]; a[j] = [x/q for x in a[j]]
        for i in range(m):
            if i != j and a[i][j]:
                q = a[i][j]; a[i] = [x-q*y for x,y in zip(a[i],a[j])]
    G = [row[m:] for row in a] + [[F(0)]*m]
    return sum((G[u][u]-G[v][u])**2 for u,v in arcs)

def certified_j0_upper_batch(batch):
    mats, arcs = [], []
    for n,edges,root in batch:
        L,a = grounded_laplacian(n,edges,root); mats.append(L); arcs.append(a)
    M = np.stack(mats); m = M.shape[1]
    proposal = np.linalg.inv(M.astype(np.float64)) * Q
    if not np.all(np.isfinite(proposal)) or np.max(np.abs(proposal)) > m*Q+1:
        raise ValueError("invalid inverse proposal")
    P = np.rint(proposal).astype(np.int64)
    if m*mag(M)*mag(P)+Q >= LIMIT:
        raise OverflowError("matrix product guard")
    R = M @ P - Q*np.eye(m,dtype=np.int64)
    if m*m*mag(R) >= LIMIT:
        raise OverflowError("residual error guard")
    err = m*m*np.max(np.abs(R),axis=(1,2))
    if int(err.max()) >= Q//100:
        raise ValueError("inverse proposal residual too large")
    P = np.pad(P,((0,0),(0,1),(0,0)))
    out = []
    for i,arc in enumerate(arcs):
        z = sum((abs(int(P[i,u,u])-int(P[i,v,u]))+2*int(err[i]))**2
                for u,v in arc)
        out.append(F(z,Q*Q))
    return out

def left_blocks():
    # Missing degrees (8,6,2^9); require the root-articulation nonedge.
    for missing in complement_graphs((8,6)+(2,)*9, ("r","y")+("x",)*9):
        if (0,1) in missing:
            yield 11, graph_from_missing(11,missing), 0

def right_blocks():
    for missing in complement_graphs((7,)+(3,)*11, ("y",)+("z",)*11):
        yield 12, graph_from_missing(12,missing), 0

def witness_graph():
    n, root, y = 22, 9, 10
    X, Z = tuple(range(9)), tuple(range(11,22))
    edges, missX = set(), {(0,1),(2,3),(4,5)}
    for u,v in combinations(X,2):
        if (u,v) not in missX: edges.add((u,v))
    edges.update((u,root) for u in (0,1))
    edges.update((u,y) for u in (2,3,4,5))
    missZ = {(0,1),(0,2),(0,3),(1,2),(1,3),(2,10),(3,10),
             (4,5),(4,6),(5,6),(7,8),(7,9),(8,9)}
    for i,j in combinations(range(11),2):
        if (i,j) not in missZ: edges.add((11+i,11+j))
    edges.update((y,11+i) for i in range(4))
    return n,root,y,X,Z,edges

def main():
    t = monotonic()
    left = list(left_blocks())
    assert len(left) == 7 and all(connected(g[0],g[1]) for g in left)
    left_max = max(exact_j0(*g) for g in left)
    assert left_max == F(1061718613,572572800)
    print("LEFT_BLOCK_ORBITS",len(left),"EXACT_MAX",left_max,flush=True)

    right = list(right_blocks())
    assert len(right) == 5997 and all(connected(g[0],g[1]) for g in right)
    target = 21*F(1674427,8769900)-F(4172173,26309700)
    threshold, right_max, fallbacks = target-left_max, F(0), 0
    for start in range(0,len(right),256):
        batch = right[start:start+256]
        bounds = certified_j0_upper_batch(batch)
        for graph,bound in zip(batch,bounds):
            if bound >= threshold:
                fallbacks += 1; value = exact_j0(*graph)
            else:
                value = bound
            right_max = max(right_max,value)
        if start % 1024 == 0:
            print("RIGHT_PROGRESS",start,"fallbacks",fallbacks,"max_upper",right_max,flush=True)
    assert fallbacks == 0
    assert right_max == F(56573957358957,35184372088832)
    margin = target-left_max-right_max
    assert margin == F(1788391356580110380237243,4600912086065936439705600) > 0

    n,root,y,X,Z,edges = witness_graph()
    le = [(u,v) for u,v in edges if u not in Z and v not in Z]
    re = [(u,v) for u,v in edges if u not in X and v not in X and u != root and v != root]
    full, jl = exact_j0(n,edges,root), exact_j0(11,le,9)
    rmap = {y:0, **{v:v-10 for v in Z}}
    jr = exact_j0(12,[(rmap[u],rmap[v]) for u,v in re],0)
    assert full == jl+jr
    print("RIGHT_BLOCK_ORBITS",len(right),"CERTIFIED_MAX_UPPER",right_max,"FALLBACKS",fallbacks,flush=True)
    print("TOTAL_J0_UPPER",left_max+right_max,"TARGET",target,"STRICT_MARGIN",margin,flush=True)
    print("WITNESS_BLOCK_DECOMPOSITION",full,"=",jl,"+",jr,flush=True)
    print("ELAPSED_SECONDS",round(monotonic()-t,3),"PASS",flush=True)

if __name__ == "__main__":
    main()
