#!/usr/bin/env python3
"""Exact finite diagnostics for the alternating-walk/toll Hall-height theorem.

No numerical LP solver: integer transport enumeration, independent exhaustive
height potentials, integer toll search, and literal simple bipartite paths.
"""
from itertools import product
from random import Random


def transports(r, mu, nu):
    n, m = len(mu), len(nu)
    a = [[0] * m for _ in range(n)]
    rem = list(nu)

    def row(i, j, left):
        if i == n:
            if not any(rem):
                yield tuple(tuple(z) for z in a)
            return
        if j == m:
            if left == 0:
                yield from row(i + 1, 0, mu[i + 1] if i + 1 < n else 0)
            return
        for k in range(min(left, rem[j]) + 1 if r[i][j] is not None else 1):
            a[i][j] = k
            rem[j] -= k
            yield from row(i, j + 1, left - k)
            rem[j] += k
        a[i][j] = 0

    yield from row(0, 0, mu[0])


def reward(r, g):
    return sum(g[i][j] * (r[i][j] or 0) for i in range(len(g)) for j in range(len(g[i])))


def height(r, mu, nu, H):
    n, m = len(mu), len(nu)
    best = None
    for a in product(range(H + 1), repeat=n):
        b = tuple(min((a[i] - r[i][j] for i in range(n) if r[i][j] is not None), default=H)
                  for j in range(m))
        val = sum(x*y for x,y in zip(a,mu)) - sum(x*y for x,y in zip(b,nu))
        if best is None or val < best[0]:
            best = val, a, b
    return best


def walk_cap(r, E, toll, H):
    """Independent longest-walk relaxation on the collapsed source graph."""
    n = len(r)
    arcs = [(x,u,r[x][j]-r[u][j]-toll[(u,j)]) for u,j in E for x in range(n)
            if r[x][j] is not None]
    p = [0]*n
    while True:
        q = p[:]
        for x,u,w in arcs:
            q[x] = max(q[x], w+p[u])
        if max(q, default=0) > H:
            return False
        if q == p:
            return True
        p = q


def min_toll(r, g, H, K):
    E = [(i,j) for i in range(len(g)) for j in range(len(g[i])) if g[i][j]]
    # The upper endpoint is included. This search does not use a,b potentials.
    best = None
    for tv in product(*(range(H+K-r[i][j]+1) for i,j in E)):
        v = sum(t*g[i][j] for t,(i,j) in zip(tv,E))
        if best is not None and v >= best:
            continue
        if walk_cap(r, E, dict(zip(E,tv)), H):
            best = v
    assert best is not None
    return best


def budgets(r, g, K):
    """Literal simple paths in the disjoint union X+Y, not collapsed walks."""
    n,m = len(r),len(r[0])
    adj = [[] for _ in range(n+m)]
    for i in range(n):
        for j in range(m):
            if r[i][j] is not None:
                adj[i].append((n+j,r[i][j]))
            if g[i][j]:
                adj[n+j].append((i,-r[i][j]))

    def dfs(x, used, w):
        v = w if x < n else -10**9
        for y,c in adj[x]:
            if not (used >> y)&1:
                v = max(v, dfs(y, used | 1<<y, w+c))
        return v

    D = [dfs(x,1<<x,0) for x in range(n)]
    Q = [max(-K,dfs(n+j,1<<(n+j),0)) for j in range(m)]
    return D,Q


def tail(r,g,H,K,D,Q):
    n,m=len(r),len(r[0])
    k=[max((r[i][j] for i in range(n) if D[i]>H and r[i][j] is not None),default=-1)
       for j in range(m)]
    return sum(g[i][j]*min(max(0,k[j]-r[i][j]),max(0,Q[j]+k[j]-H))
               for i in range(n) for j in range(m) if g[i][j])


def check(r, mu, nu, exhaustive_toll):
    gs=list(transports(r,mu,nu))
    if not gs:
        return (0,0,0,0)
    K=max((v for row in r for v in row if v is not None),default=0)
    C=max(reward(r,g) for g in gs)
    refs=[gs[0],max(gs,key=lambda g:reward(r,g))]
    refs=list(dict.fromkeys(refs))
    n,m=len(mu),len(nu)
    ht=[height(r,mu,nu,H) for H in range(K*min(n-1,m)+1)]
    assert ht[-1][0]==C
    sat=next(H for H,(v,a,b) in enumerate(ht) if v==C)
    tc=bc=0
    for g in refs:
        R=reward(r,g)
        E=[(i,j) for i in range(n) for j in range(m) if g[i][j]]
        D,Q=budgets(r,g,K)
        if R==C:
            assert sat==max(D,default=0),(r,mu,nu,g,sat,D)
        for H,(v,a,b) in enumerate(ht):
            t={(i,j):a[i]-b[j]-r[i][j] for i,j in E}
            assert all(0<=t[i,j]<=H+K-r[i][j] for i,j in E)
            assert sum(g[i][j]*t[i,j] for i,j in E)==v-R
            assert walk_cap(r,E,t,H)
            if exhaustive_toll:
                assert min_toll(r,g,H,K)==v-R
                tc+=1
            assert 0<=v-C<=tail(r,g,H,K,D,Q),(r,mu,nu,H,g,v,C,D,Q)
            if H>=max(D,default=0):
                assert v==C
            bc+=1
    return 1,len(ht),tc,bc


def main():
    sums=[0,0,0,0]
    for flat in product([None,0,1,2],repeat=4):
        r=(flat[:2],flat[2:])
        for mu in product(range(3),repeat=2):
            for nu in product(range(3),repeat=2):
                if sum(mu)!=sum(nu):
                    continue
                for i,x in enumerate(check(r,mu,nu,True)):
                    sums[i]+=x
    print('complete 2x2:',sums,'(feasible instances, height values, independent toll optima, tail tests)')
    rng=Random(2914255)
    sums2=[0,0,0,0]
    for rep in range(1200):
        n,m=rng.choice([(3,3),(3,2),(4,3),(2,4)])
        # Sample a reference coupling to guarantee feasibility, including zero
        # marginals and both nonoptimal and optimal reference supports.
        g=[[rng.randrange(3) if rng.random()<.30 else 0 for j in range(m)] for i in range(n)]
        mu=tuple(map(sum,g)); nu=tuple(sum(g[i][j] for i in range(n)) for j in range(m))
        K=rng.randrange(1,4)
        r=tuple(tuple(rng.randrange(K+1) if g[i][j] or rng.random()<.60 else None
                      for j in range(m)) for i in range(n))
        for i,x in enumerate(check(r,mu,nu,False)):
            sums2[i]+=x
    print('random larger:',sums2)
    sharp=0
    for n in range(2,7):
        for K in range(1,5):
            # Block X masses (2,4), Y masses (3,3), reference [[1,1],[2,2]];
            # reward K only on forward block transitions.
            N=2*n
            r=tuple(tuple(0 if i//2==j//2 else K if i//2+1==j//2 else None
                          for j in range(N)) for i in range(N))
            g=tuple(tuple((1 if i%2==0 else 2) if i//2==j//2 else 0 for j in range(N))
                    for i in range(N))
            # Literal simple-path budgets are exponential in repeated blocks.
            # Here their exact values follow from the monotone block index.
            D=[K*(n-1-i//2) for i in range(N)]
            Q=D[:]
            for H in range(K*(n-1)+2):
                assert tail(r,g,H,K,D,Q)==6*max(0,K*(n-1)-H)
                if n<=3 and H<=5:
                    assert height(r,(2,4)*n,(3,3)*n,H)[0]==6*max(0,K*(n-1)-H)
                sharp+=1
    print('sharp split/merge chain cases:',sharp)

if __name__=='__main__':
    main()
