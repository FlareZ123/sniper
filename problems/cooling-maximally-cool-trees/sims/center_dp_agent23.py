#!/usr/bin/env python3
"""Linear-size FPT recognition of maximally cool trees (Agent 23).

Algorithm uses a diameter-center rooted forest, branch-local minimum profiles,
and two half-path mask DPs. It never enumerates diameter endpoint pairs.
Input to maximally_cool(A): adjacency lists of a nonempty finite tree on 0..n-1.
"""
from collections import deque
from functools import lru_cache


def bfs(A, s):
    n = len(A)
    D = [-1]*n
    parent = [-1]*n
    D[s] = 0
    queue = deque([s])
    while queue:
        v = queue.popleft()
        for w in A[v]:
            if D[w] < 0:
                D[w] = D[v] + 1
                parent[w] = v
                queue.append(w)
    return D, parent


def merge(A, B, full):
    """All disjoint unions; at most 3^width pair/submask probes."""
    out = set()
    if not B:
        return out
    for a in A:
        free = full ^ a
        if len(B) < 1 << free.bit_count():
            out.update(a | b for b in B if not a & b)
        else:
            b = free
            while True:
                if b in B:
                    out.add(a | b)
                if not b:
                    break
                b = (b-1) & free
    return out


def maximally_cool(A):
    n = len(A)
    if n <= 2:
        return True
    D, _ = bfs(A, 0)
    s = max(range(n), key=D.__getitem__)
    D, par = bfs(A, s)
    w = max(range(n), key=D.__getitem__)
    d = D[w]
    path = [w]
    while path[-1] != s:
        path.append(par[path[-1]])
    on = set(path)
    # Compute off-path height of one arbitrary diametral path in O(n).
    dist = [-1]*n
    Q = deque(path)
    for v in path:
        dist[v] = 0
    while Q:
        v = Q.popleft()
        for u in A[v]:
            if dist[u] < 0:
                dist[u] = dist[v]+1
                Q.append(u)
    h = max(dist)
    if h == 0:
        return False  # paths of diameter >=2
    width = 2*h
    full = (1 << width)-1
    last = 1 << (width-1)
    r = d//2
    centers = [path[r]] if d%2==0 else [path[r], path[r+1]]
    # Root at the center(s), excluding the central edge in the odd case.
    depth = [-1]*n
    children = [[] for _ in A]
    order = list(centers)
    for v in centers:
        depth[v] = 0
    for v in order:
        for u in A[v]:
            if depth[u] < 0:
                depth[u] = depth[v]+1
                children[v].append(u)
                order.append(u)
    ht = [0]*n
    for v in reversed(order):
        ht[v] = max((1+ht[u] for u in children[v]), default=0)
    assert all(depth[v]+ht[v] <= r for v in order)

    @lru_cache(None)
    def untruncated_profile(root):
        """Relative time mask around its parent; only called for height <=h."""
        assert 1+ht[root] <= h
        @lru_cache(None)
        def dp(v, dep, a, b):
            if abs(a)>dep or abs(a-b)>1:
                return frozenset()
            states = [set(), set()]
            states[int(b<a)].add(0)
            for u in children[v]:
                opts = [set(), set()]
                for c in range(a-1,a+2):
                    opts[int(c<a)].update(dp(u,dep+1,c,a))
                nxt = [set(), set()]
                for i in range(2):
                    for j in range(2):
                        nxt[i|j].update(merge(states[i],opts[j],full))
                states = nxt
            out = set(states[1])
            if -h <= a < h:
                bit=1 << (a+h)
                out.update(m|bit for m in states[0] if not m&bit)
            return frozenset(out)
        return set().union(*(dp(root,1,a,0) for a in (-1,0,1)))

    def required(j):
        return sum(1 << k for k in range(width) if 1 <= j-h+k <= d-1)

    def offprofile(u,j):
        if 1+ht[u]>h:
            return set()
        good=required(j)
        return {m for m in untruncated_profile(u) if m&good==m}

    def half(side, root, root_j, skip_root=False):
        """Left uses increasing j, right decreasing; process descendant paths."""
        # Only vertices whose descendant subtree reaches radius r are eligible.
        todo=[root]
        for v in todo:
            todo.extend(u for u in children[v] if depth[u]+ht[u]==r)
        states={}
        for v in reversed(todo):
            if skip_root and v==root:
                continue
            j=root_j-depth[v] if side==0 else root_j+depth[v]
            assert 0<=j<=d
            dp=[{0}, set()]
            for u in children[v]:
                nxt=[set(),set()]
                off=offprofile(u,j)
                for flag in range(2):
                    nxt[flag].update(merge(dp[flag],off,full))
                if u in states:
                    # Child has already expired bit 0 (left) or bit width-1 (right).
                    incoming={m>>1 for m in states[u]} if side==0 else {m<<1 for m in states[u]}
                    assert all(m&full==m for m in incoming)
                    nxt[1].update(merge(dp[0],incoming,full))
                dp=nxt
            result=dp[0 if depth[v]==r else 1]
            bit=1 if side==0 else last
            if required(j)&bit:
                result={m for m in result if m&bit}
            states[v]={m&~bit for m in result}
        return states

    if not d%2:
        c=centers[0]
        L=half(0,c,r,skip_root=True)
        R=half(1,c,r,skip_root=True)
        dp=[{0},set(),set(),set()]
        for u in children[c]:
            nxt=[set(),set(),set(),set()]
            opts=[offprofile(u,r),{m>>1 for m in L.get(u,())},{m<<1 for m in R.get(u,())}]
            for flag in range(4):
                for mode,S in zip((0,1,2),opts):
                    if not flag&mode:
                        nxt[flag|mode].update(merge(dp[flag],S,full))
            dp=nxt
        return required(r) in dp[3]
    # The central edge can be oriented in either direction.
    target=required(r+1)&(last-1)
    for lroot,rroot in (tuple(centers), tuple(reversed(centers))):
        L=half(0,lroot,r)[lroot]
        R=half(1,rroot,r+1)[rroot]
        assert all(m&1==0 for m in L)
        assert all(m&last==0 for m in R)
        if target in merge({m>>1 for m in L},R,full):
            return True
    return False


if __name__ == '__main__':
    import argparse
    import networkx as nx
    from review_agent23 import direct_cooling
    p=argparse.ArgumentParser()
    p.add_argument('--max-n',type=int,default=14)
    args=p.parse_args()
    total=good=0
    for n in range(1,args.max_n+1):
        trees=[nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)
        for T in trees:
            A=[list(T[v]) for v in range(n)]
            actual=maximally_cool(A)
            C,_=direct_cooling(T)
            expected=C==nx.diameter(T)+1
            assert actual==expected,(n,list(T.edges()),actual,expected)
            total+=1
            good+=actual
        print(n,total,good,flush=True)
    print('PASS',flush=True)
