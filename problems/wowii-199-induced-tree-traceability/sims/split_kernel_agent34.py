#!/usr/bin/env python3
"""Exact WOWII 199 split-graph kernel, plus constructive path recovery.

Input rows: integer bit masks of the clique-to-independent incidence matrix.
The parameter k>=1 is a lower bound on every independent vertex degree,
with row size <=k+1 and pair symmetric difference <=k. The algorithm is
not a solution of the conjecture: it decides the bounded core exactly.
"""
from collections import deque
from functools import lru_cache
import argparse, itertools, json, random


def indices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


class Flow:
    def __init__(self, n):
        self.adj = [[] for _ in range(n)]

    def add(self, v, w, cap):
        e = [w, cap, len(self.adj[w])]
        f = [v, 0, len(self.adj[v])]
        self.adj[v].append(e)
        self.adj[w].append(f)
        return e

    def reach(self, s):
        seen = {s}
        q = deque([s])
        while q:
            v = q.popleft()
            for w, cap, _ in self.adj[v]:
                if cap and w not in seen:
                    seen.add(w)
                    q.append(w)
        return seen

    def maxflow(self, s, t):
        value = 0
        while True:
            parent = {s: None}
            q = deque([s])
            while q and t not in parent:
                v = q.popleft()
                for j, (w, cap, _) in enumerate(self.adj[v]):
                    if cap and w not in parent:
                        parent[w] = (v, j)
                        q.append(w)
            if t not in parent:
                return value
            v = t
            delta = 10**30
            while v != s:
                u, j = parent[v]
                delta = min(delta, self.adj[u][j][1])
                v = u
            v = t
            while v != s:
                u, j = parent[v]
                _, _, rev = self.adj[u][j]
                self.adj[u][j][1] -= delta
                self.adj[v][rev][1] += delta
                v = u
            value += delta


def check_hypotheses(rows, m, k):
    assert k >= 1 and all(0 <= r < (1 << m) for r in rows)
    assert all(r.bit_count() <= k + 1 for r in rows)
    assert all((r ^ s).bit_count() <= k for r, s in itertools.combinations(rows, 2))
    assert all(sum((r >> i) & 1 for r in rows) >= k for i in range(m))


def max_deficiency(rows, m):
    """Return U,C0,deficiency, using a minimum s-t cut."""
    c = len(rows)
    s, t = m+c, m+c+1
    f = Flow(t+1)
    for i in range(m): f.add(s, i, 3)
    for j, row in enumerate(rows):
        f.add(m+j, t, 2)
        for i in indices(row): f.add(i, m+j, 3*m+1)
    value = f.maxflow(s, t)
    seen = f.reach(s)
    U = [i for i in range(m) if i in seen]
    mask = sum(1 << i for i in U)
    C = [j for j, row in enumerate(rows) if row & mask]
    deficit = 3*len(U)-2*len(C)
    assert deficit == 3*m-value >= 0
    return U, C, deficit


def forest_components(n, edges):
    p = list(range(n))
    def root(x):
        while p[x] != x:
            p[x] = p[p[x]]
            x = p[x]
        return x
    for u,v in edges:
        u,v = root(u),root(v)
        if u == v: return None
        p[u] = v
    return [root(i) for i in range(n)]


def matroid_forest(edges, n, m):
    """Maximum common independent set of graphic and left-degree-2 matroids.

    edges are numbered (parallel edges allowed), left vertices 0..m-1.
    Standard shortest exchange-path augmentation, with explicit checks.
    """
    S = set()
    while len(S) < 2*m:
        outside = [i for i in range(len(edges)) if i not in S]
        base = forest_components(n, [edges[i] for i in S])
        assert base is not None
        d = [0]*m
        for i in S: d[edges[i][0]] += 1
        src = [i for i in outside if base[edges[i][0]] != base[edges[i][1]]]
        parent = {i: None for i in src}
        queue = deque(src)
        reduced = {}
        end = None
        while queue:
            e = queue.popleft()
            if e not in S:
                if d[edges[e][0]] < 2:
                    end = e
                    break
                # Outside -> inside: valid exchange in the partition matroid.
                nxt = [j for j in S if edges[j][0] == edges[e][0]]
            else:
                # Inside -> outside: valid exchange in the graphic matroid.
                if e not in reduced:
                    reduced[e] = forest_components(n,[edges[j] for j in S if j != e])
                rr = reduced[e]
                nxt = [j for j in outside if rr[edges[j][0]] != rr[edges[j][1]]]
            for j in nxt:
                if j not in parent:
                    parent[j] = e
                    queue.append(j)
        if end is None: return None
        prev = len(S)
        while end is not None:
            S.symmetric_difference_update([end])
            end = parent[end]
        assert len(S) == prev + 1
        assert forest_components(n,[edges[i] for i in S]) is not None
        assert all(sum(edges[i][0] == v for i in S)<=2 for v in range(m))
    return [edges[i] for i in sorted(S)]


def residual_paths(rows, m):
    """Under 3/2 Hall expansion, construct a C-ended spanning path forest."""
    c = len(rows)
    s,t = m+c,m+c+1
    f = Flow(t+1)
    for i in range(m): f.add(s,i,3)
    records = []
    for j,row in enumerate(rows):
        f.add(m+j,t,2)
        for i in indices(row): records.append((i,m+j,f.add(i,m+j,2)))
    assert f.maxflow(s,t)==3*m
    edges=[(i,j) for i,j,e in records for _ in range(2-e[1])]
    F=matroid_forest(edges,m+c,m)
    assert F is not None
    adj=[[] for _ in range(m+c)]
    for i,j in F:
        adj[i].append(j);adj[j].append(i)
    assert all(len(adj[i])==2 for i in range(m))
    assert all(len(adj[j])<=2 for j in range(m,m+c))
    seen=set();paths=[]
    for j in range(m,m+c):
        if j in seen or len(adj[j])>1: continue
        p=[];v=j
        while v is not None:
            seen.add(v);p.append(v)
            v=next((x for x in adj[v] if x not in seen),None)
        assert p[-1]>=m
        paths.append(p)
    assert len(seen)==m+c
    return paths


def split_adjacency(rows,m):
    c=len(rows);cm=((1<<c)-1)<<m
    adj=[0]*(m+c)
    for j,r in enumerate(rows):
        v=m+j;adj[v]=(cm^(1<<v))|r
        for i in indices(r):adj[i]|=1<<v
    return adj


def literal_path(rows,m):
    """Exact Hamilton path search (memoized remaining-set/end-vertex DP)."""
    adj=split_adjacency(rows,m);n=len(adj)
    if n==0:return []
    @lru_cache(None)
    def dfs(v,rem):
        if not rem:return ()
        choices=list(indices(adj[v]&rem))
        choices.sort(key=lambda w:(adj[w]&rem).bit_count())
        for w in choices:
            p=dfs(w,rem^(1<<w))
            if p is not None:return (w,)+p
        return None
    full=(1<<n)-1
    for v in sorted(range(n),key=lambda x:adj[x].bit_count()):
        p=dfs(v,full^(1<<v))
        if p is not None:return [v]+list(p)
    return None


def remap_rows(rows, I, C):
    return [sum(((rows[j]>>i)&1)<<a for a,i in enumerate(I)) for j in C]


def kernel_path(rows,m,k):
    check_hypotheses(rows,m,k)
    c=len(rows)
    U,C0,D=max_deficiency(rows,m)
    if not D:
        ans=list(itertools.chain.from_iterable(residual_paths(rows,m)))
    else:
        u,a=len(U),len(C0)
        rr=remap_rows(rows,U,C0)
        R=max(r.bit_count() for r in rr)
        assert 2*u<=a+2*R-1 and u<=4*k+1 and a<=6*k+1
        P=literal_path(rr,u)
        if P is None:return None
        labels=U+[m+j for j in C0]
        P=[labels[v] for v in P]
        W=[i for i in range(m) if i not in set(U)]
        C1=[j for j in range(c) if j not in set(C0)]
        labels=W+[m+j for j in C1]
        Q=[labels[v] for v in itertools.chain.from_iterable(residual_paths(remap_rows(rows,W,C1),len(W)))]
        if not Q:ans=P
        else:
            assert a>=u and C1
            if P[0]>=m: ans=Q+P
            elif P[-1]>=m:ans=P+Q
            else:
                j=next(j for j in range(len(P)-1) if P[j]>=m and P[j+1]>=m)
                ans=P[:j+1]+Q+P[j+1:]
    adj=split_adjacency(rows,m)
    assert sorted(ans)==list(range(m+c))
    assert all(adj[v]>>w&1 for v,w in zip(ans,ans[1:]))
    return ans


def brute_deficit(rows,m):
    return max(3*u.bit_count()-2*sum(bool(r&u) for r in rows) for u in range(1<<m))


def selftest():
    counts=[0,0,0,0]
    def test(rows,m,k):
        check_hypotheses(rows,m,k)
        U,C,D=max_deficiency(rows,m)
        assert D==brute_deficit(rows,m)
        for mask in range(1,1<<m):
            a=sum(bool(r&mask) for r in rows)
            R=max((r&mask).bit_count() for r in rows)
            assert 2*mask.bit_count()<=a+2*R-1
        A=kernel_path(rows,m,k);B=literal_path(rows,m)
        assert (A is None)==(B is None),(rows,m,k,A,B)
        counts[0]+=1;counts[1]+=bool(D);counts[2]+=not D;counts[3]+=A is None
    # Exhaustive up to four independent columns and six clique rows, modulo row permutations.
    for m in range(1,5):
        for c in range(1,7):
            for k in range(1,c+1):
                R=[r for r in range(1<<m) if r.bit_count()<=k+1]
                def dfs(rs,ds,j):
                    if len(rs)==c:
                        if min(ds)>=k:test(rs,m,k)
                        return
                    for l in range(j,len(R)):
                        r=R[l]
                        if any((r^s).bit_count()>k for s in rs):continue
                        d=[v+(r>>i&1)for i,v in enumerate(ds)]
                        if min(d)+c-len(rs)-1<k:continue
                        dfs(rs+[r],d,l)
                dfs([], [0]*m, 0)
    # Random compatible rows generated inside a Hamming ball, plus sparse disjoint blocks.
    rng=random.Random(340199)
    for _ in range(4000):
        m=rng.randrange(2,8);c=rng.randrange(2,10);k=rng.randrange(1,c+1)
        base=rng.randrange(1<<m)
        R=[r for r in range(1<<m) if r.bit_count()<=k+1 and (r^base).bit_count()<=k//2]
        if not R:continue
        rr=rng.choices(R,k=c)
        if all(sum(r>>i&1 for r in rr)>=k for i in range(m)):test(rr,m,k)
    for k in range(2,4):
        for m in range(2,6):test([1<<i for i in range(m) for _ in range(k)],m,k)
    print('PASS cases/core/no-core/nontraceable',*counts)


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--selftest',action='store_true');p.add_argument('--rows');p.add_argument('--m',type=int);p.add_argument('--k',type=int);a=p.parse_args()
    if a.selftest:selftest()
    else:print(json.dumps(kernel_path(json.loads(a.rows),a.m,a.k)))
