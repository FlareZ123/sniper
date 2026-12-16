#!/usr/bin/env python3
"""Exact signed height-gap counting for normalized grounded-L List-3.
Run directly for deterministic weighted and pointwise diagnostics.
Vertex indices are anchors, end[i] is the last anchor reached, heights distinct.
"""
from bisect import bisect_right
from collections import defaultdict
from itertools import product
import random

C = range(3)


def good_maps(n):
    if n == 0:
        yield ()
        return
    for p in C:
        yield (p,) * n
        for q in C:
            if p != q:
                for j in range(1, n):
                    yield (p,) * j + (q,) * (n-j)


def good(a):
    return not a or 1 + sum(x != y for x, y in zip(a, a[1:])) <= 2


def greedy_cover(intervals):
    """Closed interval union, cover size <= twice its disjoint packing."""
    intervals = sorted(set(intervals))
    H = []
    i = 0
    while i < len(intervals):
        r = intervals[i][0]
        while i < len(intervals) and intervals[i][0] <= r:
            best = None
            while i < len(intervals) and intervals[i][0] <= r:
                e = intervals[i]
                if best is None or e[1] > best[1]:
                    best = e
                i += 1
            if best[1] <= r:
                break
            H.append(best)
            r = best[1]
    return H


class Instance:
    def __init__(self, end, h, weights=None):
        self.n = len(end)
        self.h = h
        self.w = weights or [(1, 1, 1)] * self.n
        self.adj = [set() for _ in end]
        for a in range(self.n):
            for b in range(a+1, end[a]+1):
                if h[a] < h[b]:
                    self.adj[a].add(b)
                    self.adj[b].add(a)
        self.calls = 0
        self.local_terms = 0

    def edges(self, A, B):
        B = set(B)
        return [(a,b) for a in A for b in self.adj[a] & B]

    def linear_terms(self, A, B, DUMMY_C, D):
        """Signed literal pin events: each proper coloring has total coefficient 1."""
        AC = self.edges(A, DUMMY_C)
        BD = self.edges(B, D)
        if not AC or not BD:
            return [(1, {})]
        h = self.h
        H = greedy_cover([(h[a],h[c]) for a,c in AC])
        cuts = sorted({x for e in H for x in e})
        S = sorted({b for b,d in BD}, key=h.__getitem__)
        cells = defaultdict(list)
        for s in S:
            cells[bisect_right(cuts, h[s])].append(s)
        cells = sorted(cells.items())
        reps = [cell[0] for _, cell in cells]
        m = len(reps)
        outside = []
        AE = {a for a,c in AC}
        CE = {c for a,c in AC}
        for j, (gap, cell) in enumerate(cells):
            s = cell[0]
            if any(l < h[s] < r for l,r in H):
                continue
            N = {a for a in AE if h[a] < h[s]} | {c for c in CE if h[s] < h[c]}
            assert N and all(a in N or c in N for a,c in AC)
            for t in cell:
                assert N == ((AE | CE) & self.adj[t])
            outside.append((j, gap, N))
        extreme = [x for x in outside if x[1] in (0,len(cuts))]
        terms = []
        def add(sign, base, *extras):
            p = dict(base)
            for extra in extras:
                for v,c in extra.items():
                    if v in p and p[v] != c:
                        return
                    p[v] = c
            terms.append((sign,p))
        # Unique first bad representative prefix. It fixes a bad 3-witness.
        for k in range(3,m+1):
            for prefix in good_maps(k-1):
                for c in C:
                    seq = prefix + (c,)
                    if not good(seq):
                        add(1,dict(zip(reps[:k],seq)))
        # Good representative maps. Cover by all-cells-constant event A
        # and monochromatic exterior neighborhood events; only extremes intersect.
        for f in good_maps(m):
            R = dict(zip(reps,f))
            allS = {v:f[j] for j,(_,cell) in enumerate(cells) for v in cell}
            add(1,allS)
            for j,gap,N in outside:
                for c in C:
                    if c != f[j]:
                        Q = dict.fromkeys(N,c)
                        add(1,R,Q)
                        add(-1,allS,Q)
            if len(extreme) == 2:
                j,_,N = extreme[0]
                k,_,M = extreme[1]
                for c in C:
                    for d in C:
                        if c != d and c != f[j] and d != f[k]:
                            Q, P = dict.fromkeys(N,c),dict.fromkeys(M,d)
                            add(-1,R,Q,P)
                            add(1,allS,Q,P)
        # Combine algebraically identical events. This is optional.
        combined = defaultdict(int)
        for sign,p in terms:
            combined[tuple(sorted(p.items()))] += sign
        ans = [(z,dict(p)) for p,z in combined.items() if z]
        assert len(terms) <= 100*(m+1)**2
        self.local_terms += len(ans)
        return ans

    def propagate(self, lists, pins):
        L = {v:set(a) for v,a in lists.items()}
        for v,c in pins.items():
            if v not in L or c not in L[v]:
                return None
            L[v] = {c}
        w = 1
        while True:
            if any(not a for a in L.values()):
                return None
            v = next((v for v,a in L.items() if len(a)==1),None)
            if v is None:
                return L,w
            c = next(iter(L.pop(v)))
            w *= self.w[v][c]
            for u in self.adj[v] & L.keys():
                L[u].discard(c)

    @staticmethod
    def filter_groups(groups,L):
        return tuple(tuple(v for v in g if v in L) for g in groups)

    def linear_reduce(self,L,groups):
        groups = self.filter_groups(groups,L)
        A,B,Cc,D = groups
        for z,p in self.linear_terms(A,B,Cc,D):
            result = self.propagate(L,p)
            if result is None:
                continue
            LL,w = result
            AA,BB,CC,DD = self.filter_groups(groups,LL)
            assert not self.edges(AA,CC) or not self.edges(BB,DD)
            yield LL,z*w

    def cyclic_reduce(self,L,groups):
        G = self.filter_groups(groups,L)
        if not self.edges(G[0],G[2]) or not self.edges(G[1],G[3]):
            yield L,1
            return
        label = {v:j for j,g in enumerate(G) for v in g}
        pieces = []
        for v in sorted(label):
            if not pieces or pieces[-1][0]!=label[v]:
                pieces.append((label[v],[]))
            pieces[-1][1].append(v)
        if len(pieces)==4:
            yield from self.linear_reduce(L,[p for j,p in pieces])
            return
        assert len(pieces)==5 and pieces[0][0]==pieces[-1][0]
        p = [v for j,v in pieces]
        for LL,w in self.linear_reduce(L,p[:4]):
            _,Q,_,S,_ = self.filter_groups(p,LL)
            if not self.edges(Q,S):
                yield LL,w
            else:
                for LLL,ww in self.linear_reduce(LL,p[1:]):
                    yield LLL,w*ww

    def count(self, lists):
        self.calls += 1
        res = self.propagate(lists,{})
        if res is None:
            return 0
        L,w = res
        n = len(L)
        if n <= 3:
            return w*self.brute(L)
        v = sorted(L)
        G = tuple(tuple(v[n*j//4:n*(j+1)//4]) for j in range(4))
        total = 0
        for LL,z in self.cyclic_reduce(L,G):
            A,B,Cc,D = self.filter_groups(G,LL)
            if not self.edges(A,Cc):
                groups = A,B,Cc,D
            else:
                assert not self.edges(B,D)
                groups = B,Cc,D,A
            total += z*self.expand(LL,groups)
        assert total >= 0
        return w*total

    def expand(self,L,groups):
        A,T,B,U = self.filter_groups(groups,L)
        assert not self.edges(A,B)
        if not T and not U:
            return self.count({v:L[v] for v in A})*self.count({v:L[v] for v in B})
        if not T:
            return self.expand(L,(B,U,A,T))
        if len(T)==1:
            v = T[0]
            total = 0
            for c in L[v]:
                res = self.propagate(L,{v:c})
                if res is not None:
                    LL,w = res
                    total += w*self.expand(LL,(A,T,B,U))
            return total
        P,Q = T[:len(T)//2],T[len(T)//2:]
        total = 0
        for LL,z in self.cyclic_reduce(L,(A,P,Q,B)):
            AA,PP,QQ,BB,UU = self.filter_groups((A,P,Q,B,U),LL)
            if not self.edges(AA,QQ):
                nxt = AA,PP,QQ+BB,UU
            else:
                assert not self.edges(PP,BB)
                nxt = AA+PP,QQ,BB,UU
            total += z*self.expand(LL,nxt)
        assert total >= 0
        return total

    def brute(self,L):
        vertices = sorted(L)
        ans = 0
        f = {}
        def rec(i,w):
            nonlocal ans
            if i==len(vertices):
                ans += w
                return
            v = vertices[i]
            for c in L[v]:
                if all(f[u]!=c for u in self.adj[v] & f.keys()):
                    f[v]=c
                    rec(i+1,w*self.w[v][c])
                    del f[v]
        rec(0,1)
        return ans


def diagnostics():
    rng = random.Random(20261210)
    tests = proper = terms = 0
    # Pointwise identity, not merely weighted numerical cancellation.
    for n in range(4,10):
        for _ in range(85):
            end=[rng.randrange(i,n) for i in range(n)]
            h=rng.sample(range(n),n)
            I=Instance(end,h)
            i,j,k=sorted(rng.sample(range(1,n),3))
            G=tuple(tuple(range(a,b)) for a,b in zip((0,i,j,k),(i,j,k,n)))
            if not I.edges(G[0],G[2]) or not I.edges(G[1],G[3]):
                continue
            tt=I.linear_terms(*G)
            for z,p in tt:
                res=I.propagate({v:set(C) for v in range(n)},p)
                if res is not None:
                    L,w=res
                    A,B,Cc,D=I.filter_groups(G,L)
                    assert not I.edges(A,Cc) or not I.edges(B,D)
            for f in product(C,repeat=n):
                if any(f[v]==f[u] for v in range(n) for u in I.adj[v] if v<u):
                    continue
                assert sum(z for z,p in tt if all(f[v]==c for v,c in p.items()))==1
                proper += 1
            tests += 1
            terms += len(tt)
    # Three disjoint edge-height intervals, both extremes have mixed S cells.
    # The representative sequence is all 2, so the extreme intersection
    # subtraction is essential (the coloring would otherwise count twice).
    end=[11,10,9,13,13,13,13,12,12,9,10,11,12,13]
    h=[90,60,30,120,110,75,45,20,10,40,70,100,25,130]
    I=Instance(end,h)
    G=(tuple(range(3)),tuple(range(3,9)),tuple(range(9,12)),(12,13))
    tt=I.linear_terms(*G)
    f=(0,0,0,1,2,2,2,0,2,1,1,1,1,0)
    assert all(f[v]!=f[u] for v in range(14) for u in I.adj[v] if v<u)
    matching=[z for z,p in tt if all(f[v]==c for v,c in p.items())]
    assert sum(matching)==1 and any(z<0 for z in matching),matching
    assert I.count({v:set(C) for v in range(14)}) == I.brute({v:set(C) for v in range(14)})
    print('explicit mixed-extremes coefficients',matching,'PASS')
    # Exact random weighted full-recursion comparisons, zero weights included.
    count_tests=0; full_terms=0; full_calls=0
    for n in range(1,14):
        for _ in range(110):
            end=[rng.randrange(i,n) for i in range(n)]
            h=rng.sample(range(n),n)
            weights=[tuple(rng.randrange(0,8) for _ in C) for i in range(n)]
            I=Instance(end,h,weights)
            L={v:{c for c in C if rng.random()<.87} for v in range(n)}
            a,b=I.count(L),I.brute(L)
            assert a==b,(end,h,L,weights,a,b)
            count_tests+=1; full_terms+=I.local_terms; full_calls+=I.calls
    print('pointwise crossing instances',tests,'proper colorings',proper,'signed terms',terms)
    print('weighted full recursion',count_tests,'signed terms',full_terms,'recursive calls',full_calls,'PASS')


if __name__=='__main__':
    diagnostics()
