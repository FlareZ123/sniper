#!/usr/bin/env python3
"""Prefix-frontier DP: O(n^(s+2)) total unranking, O(n^3) state space.
Reuse class-constant grammar/profile primitives from rank.py, not its evaluator.
Run this file directly for independent exhaustive small-case tests.
"""
from collections import defaultdict
from itertools import combinations, permutations, product
from math import prod
from random import Random
from rank import profilespec, combine, skeletons


def compositions(n, k):
    """Stream compositions; do not cache O(n^s) tuples."""
    if k == 1:
        if n >= 1:
            yield (n,)
        return
    for a in range(1, n-k+2):
        for tail in compositions(n-a, k-1):
            yield (a,) + tail


class PrefixFrontier:
    """Weights are immutable. append fixes a distinct column (zero based).
    row_marginals returns (weighted counts by column, formal derivatives).
    Signed and zero integer weights are supported, including fixed-prefix factors.
    """
    def __init__(self, weights, forbidden=(), s=2):
        self.W = tuple(map(tuple, weights))
        self.n = n = len(self.W)
        if any(len(row) != n for row in self.W) or s < 2:
            raise ValueError('bad matrix or arity')
        self.B = frozenset(map(tuple, forbidden))
        self.relevant, self.L = profilespec(self.B)
        self.leaf = (0, frozenset(p for p in self.relevant if len(p) <= 1))
        self.sk = skeletons(s)
        self.base = {}
        self.fixed = {}
        self.prefix = []
        self.pos = [-1]*n
        for l in range(1, n+1):
            for i in range(n-l+1):
                for j in range(n-l+1):
                    q = (i,j,l)
                    self.base[q] = self.evaluate(q, self.base.__getitem__)

    def terms(self, q, get):
        i,j,l = q
        for sk in self.sk:
            k = len(sk)
            sign = 1 if sk == (1,2) else -1 if sk == (2,1) else 0
            for sizes in compositions(l,k):
                coords = []
                x = i
                for a,m in enumerate(sizes):
                    y = j + sum(sizes[b] for b in range(k) if sk[b] < sk[a])
                    coords.append((x,y,m))
                    x += m
                for kids in product(*(get(c).items() for c in coords)):
                    if sign and kids[0][0][0] == sign:
                        continue
                    P = combine(sk, tuple(state[1] for state,_ in kids), self.relevant,self.L)
                    if self.B & P:
                        continue
                    yield (sign,P), tuple((c,state,w) for c,(state,w) in zip(coords,kids))

    def evaluate(self, q, get):
        i,j,l = q
        if l == 1:
            return {} if self.B & self.leaf[1] else {self.leaf:self.W[i][j]}
        ans = defaultdict(int)
        for state,kids in self.terms(q,get):
            ans[state] += prod(w for _,_,w in kids)
        # Do not discard zero-valued feasible states.
        return dict(ans)

    def total(self):
        if not self.n:
            return int(() not in self.B)
        return sum(self.base[0,0,self.n].values())

    def append(self, j):
        r = len(self.prefix)
        if not 0 <= j < self.n or r >= self.n or self.pos[j] >= 0:
            raise ValueError('bad fixed value')
        self.prefix.append(j)
        self.pos[j] = r
        low = high = j
        # All new wholly fixed rectangles end at r. A consecutive set of
        # distinct values determines its unique value interval; increasing
        # length ensures every child table was already computed.
        for i in range(r,-1,-1):
            v = self.prefix[i]
            low,high = min(low,v),max(high,v)
            l = r-i+1
            if high-low+1 == l:
                q = (i,low,l)
                self.fixed[q] = self.evaluate(q, lambda c:self.fixed.get(c,{}))

    def row_marginals(self):
        n = self.n
        r = len(self.prefix)
        if r == n:
            raise ValueError('all positions fixed')
        used = [0]
        for p in self.pos:
            used.append(used[-1]+int(p >= 0))
        active = [[] for _ in range(n+1)]
        # For a value interval J, the already fixed positions with values
        # in J must form a suffix of the prefix. This determines I uniquely.
        for j in range(n):
            c = 0
            a = r
            for l in range(1,n-j+1):
                p = self.pos[j+l-1]
                if p >= 0:
                    c += 1
                    a = min(a,p)
                if c == r-a and a <= r < a+l <= n:
                    active[l].append((a,j,l))
        marked = {}
        def get(q):
            i,j,l = q
            if i+l <= r:
                return self.fixed.get(q,{})
            if i > r:
                return self.base[q] if used[j+l] == used[j] else {}
            return marked.get(q,{})
        for l in range(1,n+1):
            for q in active[l]:
                marked[q] = self.evaluate(q,get)
        root = (0,0,n)
        adj = defaultdict(int)
        for state in marked[root]:
            adj[root,state] = 1
        for l in range(n,1,-1):
            for q in active[l]:
                if not any(adj.get((q,state),0) for state in marked[q]):
                    continue
                for state,kids in self.terms(q,get):
                    out = adj.get((q,state),0)
                    if not out:
                        continue
                    # Exactly one child contains row r. All other children
                    # are constants with respect to the current-row cells.
                    for h,(child,key,_) in enumerate(kids):
                        i,j,m = child
                        if i <= r < i+m:
                            adj[child,key] += out*prod(w for u,(_,_,w) in enumerate(kids) if u != h)
                            break
                    else:
                        raise AssertionError('missing marked child')
        grad = [adj.get(((r,j,1),self.leaf),0) for j in range(n)]
        return [w*d for w,d in zip(self.W[r],grad)],grad


def frontier_unrank(weights, k, forbidden=(), s=2):
    f = PrefixFrontier(weights,forbidden,s)
    if any(w not in (0,1) for row in f.W for w in row):
        raise ValueError('unranking requires a binary mask')
    if not 0 <= k < f.total():
        raise ValueError('rank out of range')
    for _ in range(f.n):
        blocks,_ = f.row_marginals()
        for j,w in enumerate(blocks):
            if k < w:
                f.append(j)
                break
            k -= w
        else:
            raise AssertionError('inconsistent rank')
    return tuple(j+1 for j in f.prefix)


def has_pattern(p,b):
    return any(all((v[a]<v[c]) == (b[a]<b[c])
                   for a in range(len(b)) for c in range(a+1,len(b)))
               for v in combinations(p,len(b)))


def brute_members(n, B, s):
    # Independent characterization: exclude every simple pattern > s.
    def is_simple(p):
        return not any(set(p[a:b]) == set(range(min(p[a:b]),max(p[a:b])+1))
                       for a in range(len(p)) for b in range(a+2,len(p)+1)
                       if b-a < len(p))
    bad = tuple(B)+tuple(p for l in range(max(4,s+1),n+1)
                         for p in permutations(range(l)) if is_simple(p))
    return [p for p in permutations(range(n)) if not any(has_pattern(p,b) for b in bad)]


def check():
    rng = Random(20261201)
    cases = prefixes = ranks = derivatives = 0
    pats = tuple(permutations((1,2,3)))
    for n in range(1,6):
        for mask in range(64):
            B = tuple(p for h,p in enumerate(pats) if mask>>h&1)
            if not any(p not in ((1,2,3),(3,2,1)) for p in B):
                continue
            members = brute_members(n,B,2)
            W = [[rng.randrange(2) for _ in range(n)] for _ in range(n)]
            allowed = [p for p in members if all(W[i][j] for i,j in enumerate(p))]
            assert PrefixFrontier(W,B,2).total() == len(allowed)
            cases += 1
            for k,p in enumerate(allowed):
                assert frontier_unrank(W,k,B,2) == tuple(j+1 for j in p)
                ranks += 1
            # Test arbitrary signed matrices and prefix choices, not just
            # successful unranking paths. Derivatives include zero cells.
            A = [[rng.randrange(-2,3) for _ in range(n)] for _ in range(n)]
            f = PrefixFrontier(A,B,2)
            order = list(range(n)); rng.shuffle(order)
            for r in range(n):
                expected = [0]*n
                for p in members:
                    if list(p[:r]) == order[:r]:
                        expected[p[r]] += prod(A[i][j] for i,j in enumerate(p) if i != r)
                blocks,grad = f.row_marginals()
                assert grad == expected and blocks == [A[r][j]*d for j,d in enumerate(expected)]
                prefixes += 1; derivatives += n
                f.append(order[r])
    for s,B in [(2,()),(4,()),(4,((1,3,2,4),))]:
        for n in range(1,7):
            members = brute_members(n,B,s)
            for trial in range(4):
                W = [[rng.randrange(2) for _ in range(n)] for _ in range(n)]
                allowed = [p for p in members if all(W[i][j] for i,j in enumerate(p))]
                assert PrefixFrontier(W,B,s).total() == len(allowed)
                cases += 1
                for k in sorted({0,len(allowed)//2,len(allowed)-1}) if allowed else ():
                    assert frontier_unrank(W,k,B,s) == tuple(j+1 for j in allowed[k])
                    ranks += 1
                A = [[rng.randrange(-2,3) for _ in range(n)] for _ in range(n)]
                f = PrefixFrontier(A,B,s)
                order = list(rng.choice(members)) if members and trial%2 else list(range(n))
                if not trial%2:rng.shuffle(order)
                for r in range(n):
                    expected = [0]*n
                    for p in members:
                        if list(p[:r]) == order[:r]:
                            expected[p[r]] += prod(A[i][j] for i,j in enumerate(p) if i != r)
                    blocks,grad = f.row_marginals()
                    assert grad == expected and blocks == [A[r][j]*d for j,d in enumerate(expected)]
                    prefixes += 1; derivatives += n
                    f.append(order[r])
    print(f'PASS: {cases} binary-mask totals, {ranks} unrank checks, {prefixes} signed prefix states, {derivatives} signed derivatives')

if __name__ == '__main__':
    check()
