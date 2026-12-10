#!/usr/bin/env python3
"""Exact all-length anchored cycle counts for the one-hub signed templates.

No numerical approximations. Run `python clique_gap64.py --self-test` for
an independent literal path-count comparison on small generated instances.
For eventual (large-order) minimax use `python clique_gap64.py n C`.
The latter enumerates the proved finite list, not all deletion graphs;
there is no effective global cutoff in the accompanying theorem.
"""
from dataclasses import dataclass
from functools import lru_cache
from itertools import combinations, product
from math import comb, isqrt
import argparse


def edge(u, v):
    return (u, v) if u < v else (v, u)


@dataclass(frozen=True)
class Template:
    # Base labels 0,...,b-1; core 0,...,q-1; optional hub x=b.
    b: int
    q: int
    J: tuple
    p: tuple = ()

    @property
    def n(self):
        return self.b + bool(self.p)

    def adj(self, u, v):
        if u == v:
            return False
        if u == self.b or v == self.b:
            return (v if u == self.b else u) in self.p
        return not (u < self.q and v < self.q) and edge(u, v) not in self.J

    def roles(self):
        """Automorphisms obtained by permuting ordinary pairs and gadget leaves."""
        J = self.J
        p = self.p
        nbrs = {v: [] for v in range(self.b)}
        for u, v in J:
            nbrs[u].append(v)
            nbrs[v].append(u)
        roles = []
        for v in range(self.n):
            if v == self.b:
                role = (5, 0, 0)
            elif v in p:
                role = (4, p.index(v), 0)
            elif any(w in p for w in nbrs[v]):
                assert len(nbrs[v]) == 1
                role = (3, p.index(nbrs[v][0]), int(v < self.q))
            elif not nbrs[v]:
                role = (0, int(v < self.q), 0)
            else:
                assert len(nbrs[v]) == 1
                w = nbrs[v][0]
                role = (1, int(v < self.q), int(w < self.q))
            roles.append(role)
        return roles

    def anchor_reps(self):
        roles = self.roles()
        representatives = {}
        for u, v in combinations(range(self.n), 2):
            if self.adj(u, v):
                sig = tuple(sorted((roles[u], roles[v])))
                representatives.setdefault(sig, (u, v))
        return tuple(representatives.values())

    def literal(self, s, t):
        """Independent labelled bitmask enumeration for tiny instances."""
        @lru_cache(None)
        def go(last, rem):
            z = int(last != s and self.adj(last, t))
            for v in range(self.n):
                if (rem >> v) & 1 and self.adj(last, v):
                    z += go(v, rem ^ (1 << v))
            return z
        return go(s, ((1 << self.n) - 1) ^ (1 << s) ^ (1 << t))

    def anchored(self, s, t):
        """Positive category DP with seven counters and at most 11 flags."""
        assert self.adj(s, t)
        # Distinguish x, p, its exterior leaves, and the anchor and its mates.
        D = set(self.p) | {s, t}
        if self.p:
            D.add(self.b)
        for u, v in self.J:
            if u in D or v in D:
                D.update((u, v))
        # One pass suffices for star/isolated-edge templates once centers are
        # included initially; use closure to keep the invariant explicit.
        while True:
            d = len(D)
            for u, v in self.J:
                if u in D or v in D:
                    D.update((u, v))
            if len(D) == d:
                break
        D = sorted(D)
        assert len(D) <= 11
        ds, dt = D.index(s), D.index(t)
        UC, UO, IP, PC, PO, IM, MO = range(7)
        cnt = [0] * 7
        free = set(range(self.b)) - set(D)
        for u, v in self.J:
            assert (u in D) == (v in D)
            if u not in D:
                assert u in free and v in free
                free.remove(u)
                free.remove(v)
                cnt[IP if (u < self.q) != (v < self.q) else IM] += 1
                assert not (u < self.q and v < self.q)
        for v in free:
            cnt[UC if v < self.q else UO] += 1
        # Last codes below len(D) are distinguished. The five other codes
        # encode core/outside and the one residual mate to subtract, if any.
        LC, LO, LCP, LOP, LOM = range(16, 21)
        mate = {LCP: PO, LOP: PC, LOM: MO}
        def kind(last):
            if last < 16:
                v = D[last]
                return 2 if v == self.b else int(v >= self.q)
            return int(last not in (LC, LCP))
        def generic(last, k):
            a = kind(last)
            return a != 2 and k != 2 and (a or k)
        def allowed(last, j):
            if last < 16:
                return self.adj(D[last], D[j])
            return generic(last, kind(j))

        @lru_cache(None)
        def go(rem, cs, last):
            z = int(last != ds and allowed(last, dt))
            for j in range(len(D)):
                if (rem >> j) & 1 and allowed(last, j):
                    z += go(rem ^ (1 << j), cs, j)
            # Class transitions: (chosen count, new last, created residual,
            # multiplicity per chosen member, core/outside type).
            for i, nxt, add, mult, k in (
                (UC, LC, -1, 1, 0), (UO, LO, -1, 1, 1),
                (IP, LCP, PO, 1, 0), (IP, LOP, PC, 1, 1),
                (PC, LC, -1, 1, 0), (PO, LO, -1, 1, 1),
                (IM, LOM, MO, 2, 1), (MO, LO, -1, 1, 1),
            ):
                choices = mult * cs[i] - int(mate.get(last) == i)
                if choices > 0 and generic(last, k):
                    ns = list(cs)
                    ns[i] -= 1
                    if add >= 0:
                        ns[add] += 1
                    z += choices * go(rem, tuple(ns), nxt)
            return z
        return go(((1 << len(D)) - 1) ^ (1 << ds) ^ (1 << dt), tuple(cnt), ds)

    def cap(self):
        return max((self.anchored(s, t) for s, t in self.anchor_reps()), default=0)


def shapes(n, C, *, all_ordinary=False):
    """Return exact candidate base shapes and signed hub templates.

    (kind, T) with kind='ordinary': T is a base graph, realized by
    attaching a pendant or subdividing a surviving edge in the full order.
    The other kind is 'parallel': T is the full graph with the hub.
    """
    b = n - 1
    t = (1 + isqrt(1 + 8*C)) // 2
    m = C - comb(t, 2)
    h = t - 1
    assert 0 <= m <= h
    assert t <= b
    # The theorem has this ordinary candidate; for diagnostics, both can be
    # included and compared without assuming the eventual ordinary cutoff.
    if m == 0:
        yield 'ordinary', Template(b, t, ())
        return
    pwin = m == 1 or b <= (2*h - 1)*m + 3
    for a in sorted(set(([m] if pwin else [0]) + ([0,m] if all_ordinary else []))):
        d = m - a
        if a <= t and a + 2*d <= b - t:
            J = tuple((i, t+i) for i in range(a)) + tuple((t+a+2*j, t+a+2*j+1) for j in range(d))
            yield 'ordinary', Template(b, t, J)
    # Triangular rollover: in the eventual theorem only detached outside
    # positive pair in the larger clique is needed. Also enumerate the
    # alternative cross placement for the independent small tests.
    if m == h:
        q = t+1
        if q+1 < b:
            yield 'parallel', Template(b, q, (), (q, q+1))
        if all_ordinary and q < b:
            yield 'parallel', Template(b, q, (), (0, q))
        return
    # The two special vertices' exterior degrees are at most two.
    # Each leaf is ordinary and has degree one in J, and no special-special
    # edge is permitted. Core leaves of a special core are impossible.
    opts = [(i,j) for i in range(3) for j in range(3-i)]
    for cross in (False, True):
        p = (0,t) if cross else (t,t+1)
        if max(p) >= b:
            continue
        for x,y in product(opts, repeat=2):
            if cross and x[0]:
                continue
            total = sum(x)+sum(y)
            if total > m+1:
                continue
            # p labels special; allocate ordinary leaves and pairs canonically.
            avail_c = [v for v in range(t) if v not in p]
            avail_o = [v for v in range(t,b) if v not in p]
            J = []
            for s,(i,j) in zip(p,(x,y)):
                if i > len(avail_c) or j > len(avail_o):
                    break
                J += [edge(s,v) for v in avail_c[:i]+avail_o[:j]]
                avail_c = avail_c[i:]
                avail_o = avail_o[j:]
            else:
                k = m+1-total
                for a in range(k+1):
                    d = k-a
                    if a > len(avail_c) or a+2*d > len(avail_o):
                        continue
                    E = J + [edge(avail_c[i],avail_o[i]) for i in range(a)]
                    E += [edge(avail_o[a+2*j],avail_o[a+2*j+1]) for j in range(d)]
                    yield 'parallel', Template(b,t,tuple(sorted(E)),p)


def test():
    count = reps = anchors = 0
    for n in range(6,11):
        for C in range(1, min(n-3,10)+1):
            for kind,T in shapes(n,C,all_ordinary=True):
                count += 1
                maximum = 0
                for u,v in T.anchor_reps():
                    a,b = T.anchored(u,v),T.literal(u,v)
                    assert a == b,(T,u,v,a,b)
                    maximum = max(maximum,a)
                    reps += 1
                true_max = 0
                for u,v in combinations(range(T.n),2):
                    if T.adj(u,v):
                        true_max = max(true_max,T.literal(u,v))
                        anchors += 1
                assert true_max == maximum,(T,maximum,true_max)
    print(f'PASS {count} templates, {reps} category/literal counts, {anchors} full anchor checks')


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('n',type=int,nargs='?')
    ap.add_argument('C',type=int,nargs='?')
    ap.add_argument('--self-test',action='store_true')
    args = ap.parse_args()
    if args.self_test:
        test(); return
    if args.n is None or args.C is None:
        ap.error('supply n C or --self-test')
    best = None; winners = []; checked = 0
    for kind,T in shapes(args.n,args.C):
        c=T.cap(); checked += 1
        if best is None or c < best:
            best=c; winners=[]
        if c==best:
            winners.append((kind,T))
    print('candidate count:',checked,'cap:',best,'winners:',winners)

if __name__ == '__main__':
    main()
