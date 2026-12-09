#!/usr/bin/env python3
"""Exact maximum D-unsolvable size on connected block graphs.

Input blocks are the vertex sets of maximal clique blocks, including bridges.
The bipartite vertex/block incidence graph must be a tree. Counts are integers.
Returns the target pebbling number and an extremal unsolvable configuration.
"""
from functools import lru_cache
import random


def incidence(n, blocks):
    N = n + len(blocks)
    adj = [[] for _ in range(N)]
    for i, block in enumerate(blocks, n):
        assert len(block) >= 2 and len(set(block)) == len(block)
        for v in block:
            assert 0 <= v < n
            adj[v].append(i)
            adj[i].append(v)
    seen = {0}
    q = [0]
    for u in q:
        for v in adj[u]:
            if v not in seen:
                seen.add(v)
                q.append(v)
    assert len(seen) == N and sum(map(len, adj)) == 2*(N-1)
    return adj


def phi(a,q=2):
    return a if a < 0 else a//q


def H(s,q=2):
    return q*s if s < 0 else s


def h(x,q=2):
    return x if x <= 0 else q*x


def signed_offset(C, D, adj, root=0, q=2):
    """Maximum effective root balance by independent block signatures."""
    n = len(D)
    def rec(u, p):
        if u < n:
            return C[u] - D[u] + sum(rec(v,u) for v in adj[u] if v != p)
        return H(sum(phi(rec(v,u),q) for v in adj[u] if v != p),q)
    return rec(root,-1)


def pebbling_number(D, blocks, q=2):
    n = len(D)
    assert q >= 2
    assert n >= 1 and all(isinstance(d,int) and d >= 0 for d in D)
    adj = incidence(n, blocks)
    N = len(adj)
    if not any(D):
        return 0, None
    # next[u][s] is the first hop on the u-s path, or -1 if u=s.
    # gain[u][s] multiplies q exactly on block-to-vertex steps.
    nxt = [[-1]*N for _ in range(N)]
    gain = [[0]*N for _ in range(N)]
    for u in range(N):
        gain[u][u] = 1
        queue = [u]
        for w in queue:
            for v in adj[w]:
                if gain[u][v] == 0:
                    gain[u][v] = gain[u][w] * (q if w >= n else 1)
                    nxt[u][v] = v if w == u else nxt[u][w]
                    queue.append(v)
    def compatible(u,v,s,t,r):
        if (nxt[u][s] == v or nxt[v][t] == u) and s != t:
            return False
        if r:
            a,b,la = (u,v,s) if u < n else (v,u,t)
            if D[a] != 0 or nxt[a][la] == b:
                return False
        return True
    parent = [-2]*N
    parent[0] = -1
    order = [0]
    for u in order:
        for v in adj[u]:
            if v != parent[u]:
                parent[v] = u
                order.append(v)
    # tbl[u][(s,parent reservation)] = (best score, child choices)
    tbl = [None]*N
    for u in reversed(order):
        kids = [v for v in adj[u] if v != parent[u]]
        table = {}
        for s in range(N):
            # Select best child label for each choice of reserve flag.
            options = []
            for v in kids:
                row = {}
                for (t,r),(score,_) in tbl[v].items():
                    if compatible(u,v,s,t,r) and (r not in row or score > row[r][0]):
                        row[r] = score,t
                options.append((v,row))
            # Convolve on count of reserved child edges; no count magnitudes from D.
            acc = {0:(0,())}
            for v,row in options:
                new = {}
                for k,(score,wit) in acc.items():
                    for r,(add,t) in row.items():
                        k2, val = k+r, score+add
                        if k2 not in new or val > new[k2][0]:
                            new[k2] = val,wit+((v,t,r),)
                acc = new
            for rp in ((0,) if parent[u] == -1 else (0,1)):
                best = None
                for k,(score,wit) in acc.items():
                    R = k+rp
                    if u < n:
                        if R != int(D[u] == 0):
                            continue
                        b = D[u]-1+q*R
                    else:
                        b = len(adj[u])-1-R
                        if b < 0:
                            continue
                    if s >= n and b:
                        continue
                    val = score+b*gain[u][s]
                    if best is None or val > best[0]:
                        best = val,wit
                if best is not None:
                    table[s,rp] = best
        tbl[u] = table
    best_s = max((s for s,r in tbl[0] if r == 0), key=lambda s:tbl[0][s,0][0])
    best = tbl[0][best_s,0][0]
    labels = [-1]*N
    reserve = set()
    def decode(u,s,r):
        labels[u]=s
        for v,t,r2 in tbl[u][s,r][1]:
            if r2:
                reserve.add((min(u,v),max(u,v)))
            decode(v,t,r2)
    decode(0,best_s,0)
    # Reconstruct signed block-to-vertex flows as the sum of residual supplies
    # routed to their chosen sink and the reserved unit on each chosen edge.
    x = {(v,B):int((v,B) in reserve) for v in range(n) for B in adj[v]}
    for u,s in enumerate(labels):
        if u < n:
            a = D[u]-1+q*int(D[u] == 0)
        else:
            a = len(adj[u])-1-sum((v,u) in reserve for v in adj[u])
        if not a:
            continue
        assert s < n
        w = u
        while w != s:
            v = nxt[w][s]
            assert labels[v] == s
            if w < n:
                assert (w,v) not in reserve
                assert x[w,v] <= 0
                x[w,v] -= a
            else:
                assert x[v,w] >= 0
                x[v,w] += a
                a *= q
            w = v
    C = [D[v]-1+sum(h(x[v,B],q) for B in adj[v]) for v in range(n)]
    assert all(c >= 0 for c in C) and sum(C) == best
    for B in range(n,N):
        assert sum(x[v,B] for v in adj[B]) == len(adj[B])-1
    assert all(signed_offset(C,D,adj,r,q) == -1 for r in range(n))
    return best+1, C


def graph_adj(n,blocks):
    adj=[set() for _ in range(n)]
    for B in blocks:
        for u in B:
            adj[u].update(v for v in B if v!=u)
    return adj


def comps(n,t):
    if n==1:
        yield (t,)
    else:
        for a in range(t+1):
            for z in comps(n-1,t-a):
                yield (a,)+z


def literal_oracle(D,adj,q=2):
    @lru_cache(None)
    def solve(C):
        if all(c>=d for c,d in zip(C,D)):
            return True
        if sum(C)<sum(D):
            return False
        for u,c in enumerate(C):
            if c>=q:
                for v in adj[u]:
                    L=list(C); L[u]-=q; L[v]+=1
                    if solve(tuple(L)):
                        return True
        return False
    return solve


def tests():
    graphs=[(1,[]),(2,[(0,1)]),(3,[(0,1),(1,2)]),(3,[(0,1,2)]),
            (4,[(0,1),(1,2),(2,3)]),(4,[(0,1),(0,2),(0,3)]),
            (4,[(0,1,2),(2,3)]),(4,[(0,1,2,3)]),
            (5,[(0,1,2),(2,3,4)]),(5,[(0,1,2),(2,3),(3,4)]),
            (5,[(0,1,2,3),(3,4)]),(5,[(0,1),(0,2),(1,3),(1,4)])]
    nd=nc=nl=0
    for n,B in graphs:
        a=incidence(n,B); ga=graph_adj(n,B)
        for t in range(1, 4 if n<=4 else 3):
            for D in comps(n,t):
                pi,C=pebbling_number(D,B)
                assert signed_offset(C,D,a)==-1
                solve=literal_oracle(D,ga)
                assert not solve(tuple(C))
                for v in range(n):
                    C[v]+=1
                    assert solve(tuple(C))
                    C[v]-=1
                    nl+=1
                # Independent exact boundary test: all configurations with pi
                # pebbles must solve, as must every componentwise larger config.
                for Z in comps(n,pi):
                    assert signed_offset(Z,D,a)>=0,(n,B,D,pi,C,Z)
                    nc+=1
                    if pi<=12:
                        assert solve(Z),(n,B,D,pi,C,Z)
                        nl+=1
                nd+=1
        print('checked graph',n,B,flush=True)
    print('DEMANDS',nd,'BOUNDARY_CONFIGS',nc,'LITERAL',nl,flush=True)
    # General q move costs; smaller graph instances to keep literal replay bounded.
    nq=nbq=nlq=0
    for q in (3,4):
        for n,B in graphs[:8]:
            a=incidence(n,B); ga=graph_adj(n,B)
            for D in comps(n,1):
                pi,C=pebbling_number(D,B,q)
                solve=literal_oracle(D,ga,q)
                assert not solve(tuple(C))
                for v in range(n):
                    C[v]+=1
                    assert solve(tuple(C))
                    C[v]-=1
                    nlq+=1
                for Z in comps(n,pi):
                    assert signed_offset(Z,D,a,0,q)>=0
                    nbq+=1
                    if pi<=12:
                        assert solve(Z)
                        nlq+=1
                nq+=1
    print('Q3Q4 DEMANDS',nq,'BOUNDARY_CONFIGS',nbq,'LITERAL',nlq,flush=True)
    rng=random.Random(720192)
    for i in range(1000):
        n=1+rng.randrange(16)
        B=[]; used=1
        while used<n:
            k=min(n-used,1+rng.randrange(4))
            B.append((rng.randrange(used),)+tuple(range(used,used+k)))
            used+=k
        D=[rng.randrange(10**100) if rng.random()<0.5 else 0 for _ in range(n)]
        if not any(D): D[0]=1
        p,C=pebbling_number(D,B,rng.choice([2,3,4,10**40+7]))
        assert p==sum(C)+1
    print('1000 HUGE BINARY INSTANCES PASS',flush=True)


if __name__=='__main__':
    tests()
