#!/usr/bin/env python3
"""Exact rational diagnostics for the diamond-ear construction and local formula.
No external libraries. Zero edges are contracted, then lifted by divergence.
The diagnostic is not needed for the unbounded proof.
"""
from fractions import Fraction as Q
from itertools import combinations


def graph(q, h, t, lengths):
    edges = list(combinations(range(q), 2))
    ears, long_paths = [], []
    n = q
    for length in lengths:
        start = n
        prev = 1
        for _ in range(t):
            end, x, y = range(n, n+3)
            n += 3
            edges += [(prev, x), (x, end), (prev, y), (y, end)]
            prev = end
        path = [prev] + list(range(n, n+length)) + [0]
        long_paths.append(path[1:-1])
        n += length
        edges += list(zip(path, path[1:]))
        ears.append(set(range(start, n)))
    assert len(ears) == h
    assert n == q+3*h*t+sum(lengths)
    assert len(edges) == q*(q-1)//2+h*(4*t+1)+sum(lengths)
    return n, edges, ears, long_paths


def solve(a, b):
    """Dense exact Gaussian elimination, including the 0 by 0 case."""
    mat = [list(row)+[rhs] for row, rhs in zip(a,b)]
    n = len(mat)
    for i in range(n):
        j = next(j for j in range(i,n) if mat[j][i])
        mat[i],mat[j] = mat[j],mat[i]
        d = mat[i][i]
        mat[i] = [x/d for x in mat[i]]
        for j in range(n):
            if i != j and mat[j][i]:
                k = mat[j][i]
                mat[j] = [x-k*y for x,y in zip(mat[j],mat[i])]
    return [row[-1] for row in mat]


def flow(n, edges, resistance, divergence, omit=None):
    """Return minimum energy, oriented currents and voltages on G or G-omit."""
    verts = [x for x in range(n) if x != omit]
    assert sum(divergence[x] for x in verts) == 0
    parent = list(range(n))
    def root(x):
        while parent[x] != x:
            x = parent[x]
        return x
    zero = [[] for _ in range(n)]
    for j, ((u,v), r) in enumerate(zip(edges,resistance)):
        if omit in (u,v):
            continue
        if not r:
            assert root(u) != root(v), 'zero cycle'
            parent[root(u)] = root(v)
            zero[u].append((v,j)); zero[v].append((u,j))
    reps = sorted({root(x) for x in verts})
    idx = {x:i for i,x in enumerate(reps[:-1])}
    k = len(idx)
    lap = [[Q(0) for _ in range(k)] for _ in range(k)]
    rhs = [Q(0)]*k
    for u in verts:
        a = root(u)
        if a in idx: rhs[idx[a]] += divergence[u]
    for (u,v),r in zip(edges,resistance):
        if omit in (u,v) or not r: continue
        a,b = root(u),root(v)
        if a == b: continue
        c = 1/r
        if a in idx: lap[idx[a]][idx[a]] += c
        if b in idx: lap[idx[b]][idx[b]] += c
        if a in idx and b in idx:
            lap[idx[a]][idx[b]] -= c; lap[idx[b]][idx[a]] -= c
    potential = solve(lap,rhs)+[Q(0)]
    p = {x:potential[i] for i,x in enumerate(reps)}
    voltage = [p[root(x)] if x != omit else Q(0) for x in range(n)]
    currents = [Q(0)]*len(edges)
    residual = list(divergence)
    for j,((u,v),r) in enumerate(zip(edges,resistance)):
        if omit in (u,v) or not r: continue
        c = (voltage[u]-voltage[v])/r
        currents[j] = c
        residual[u] -= c; residual[v] += c
    # Unique lifting along each zero forest, by eliminating leaf branches.
    seen = set()
    def dfs(u, father):
        seen.add(u)
        total = residual[u]
        for v,j in zero[u]:
            if v == father: continue
            assert v not in seen
            sub = dfs(v,u)
            currents[j] = sub if edges[j] == (v,u) else -sub
            total += sub
        return total
    for u in verts:
        if u not in seen: assert dfs(u,None) == 0
    energy = sum(r*c*c for r,c in zip(resistance,currents))
    return energy,currents,voltage


def check(q,h,t,lengths):
    n,edges,ears,paths = graph(q,h,t,lengths)
    m = len(edges)
    deg = [0]*n
    incidence = [[] for _ in range(n)]
    for j,(u,v) in enumerate(edges):
        deg[u]+=1; deg[v]+=1
        incidence[u].append((v,j,-1)); incidence[v].append((u,j,1))
    assert min(deg)>=2
    for removed in range(n):
        seen={next(v for v in range(n) if v!=removed)}
        queue=list(seen)
        for u in queue:
            for v,_,_ in incidence[u]:
                if v!=removed and v not in seen: seen.add(v); queue.append(v)
        assert len(seen)==n-1
    pi = [Q(d,2*m) for d in deg]
    rho = [Q(1,2)-Q(1,d) for d in deg]
    res = [rho[u]+rho[v] for u,v in edges]
    # Check every vertex's gamma from the independent two minimum energies.
    gammas=[]
    for v in range(n):
        div=pi.copy(); div[v]-=1
        e,c,_=flow(n,edges,res,div)
        res2=[r+(Q(1,deg[v]) if v in uv else 0) for r,uv in zip(res,edges)]
        ep,_,_=flow(n,edges,res2,div)
        gamma=deg[v]*(ep-e)-(1-pi[v])**2/deg[v]
        assert gamma>=0
        gammas.append(gamma)
        if deg[v]!=2: continue
        (a,j,sgn),(b,k,sgn2)=incidence[v]
        alpha,beta=sgn*c[j],sgn2*c[k]
        assert min(alpha,beta)>=0 and alpha+beta==1-Q(1,m)
        d=[Q(0)]*n;d[a]=1;d[b]=-1
        alt,_,_=flow(n,edges,res,d,omit=v)
        rv=res[j]+res[k]+alt
        assert gamma==(alpha-beta)**2*rv/(2*(1+rv))
        for ear,path,L in zip(ears,paths,lengths):
            if v not in path: continue
            # Robust orientation: predecessor is the tip or earlier path vertex.
            i=path.index(v)
            if i>0: predecessor=path[i-1]
            elif len(path)>1: predecessor=next(x for x,_,_ in incidence[v] if x!=path[1])
            else: predecessor=next(x for x,_,_ in incidence[v] if x!=0)
            from_tip=next(sign*c[edge] for x,edge,sign in incidence[v] if x==predecessor)
            assert rv>=Q(t,6)
            assert from_tip<=Q(9,t)+sum(pi[x] for x in ear)
            assert Q(1,2)-gamma<=Q(21,t)+Q(8*t+2*L+3,m)
    deficit=Q(n,2)-sum(gammas)
    bound=Q(q+3*h*t,2)+Q(21*n,t)+Q((8*t+3)*n+2*sum(L*L for L in lengths),m)
    assert deficit<=bound
    print(f'PASS q={q} h={h} t={t} lengths={lengths} n={n} m={m} Delta={sum(gammas)}')


if __name__=='__main__':
    for args in [(3,1,1,[1]), (3,1,2,[4]), (4,2,1,[3,5]), (5,2,2,[2,6]), (6,3,2,[1,3,5])]:
        check(*args)
    print('All exact diagnostics passed.')
