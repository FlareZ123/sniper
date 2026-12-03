#!/usr/bin/env python3
"""Exact local-flag diagnostics for radius-two block lemma. Python 3 + NetworkX."""
import itertools, random
import networkx as nx


def check(g, root, allflags, rng):
    n = len(g); full = (1 << n) - 1; v = 1 << root; C = full ^ v
    adj = [sum(1 << j for j in g[i]) for i in range(n)]
    ind = [True] + [False] * full; a = [0] * (1 << n)
    for s in range(1, 1 << n):
        x = (s & -s).bit_length() - 1; t = s ^ (1 << x)
        ind[s] = ind[t] and not (adj[x] & t); a[s] = max(a[t], 1 + a[t & ~adj[x]])
    b = [0] * (1 << n); br = [0] * (1 << n)
    for s in range(1, 1 << n):
        t = s
        while True:
            if ind[t]:
                k = t.bit_count() + a[s ^ t]
                b[s] = max(b[s], k)
                if t & v: br[s] = max(br[s], k)
            if not t: break
            t = (t - 1) & s
    def cds(s):
        if not s: return False
        u = s; t = s
        while t:
            x = (t & -t).bit_length() - 1; t ^= 1 << x; u |= adj[x]
        if u != full: return False
        seen = s & -s; q = seen
        while q:
            x = (q & -q).bit_length() - 1; q ^= 1 << x
            ne = adj[x] & s & ~seen; seen |= ne; q |= ne
        return seen == s
    gam = [s.bit_count() if cds(s) else n for s in range(1 << n)]
    for x in range(n):
        for s in range(1 << n):
            if not s & (1 << x): gam[s] = min(gam[s], gam[s | (1 << x)])
    dist = nx.single_source_shortest_path_length(g, root)
    assert max(dist.values()) <= 2
    O = sum(1 << w for w,d in dist.items() if d == 1); P = C ^ O
    def flags():
        if allflags:
            for F in itertools.product(range(5), repeat=n-1):
                R = A = B = 0
                for w,f in zip((w for w in range(n) if w != root), F):
                    if f < 4: R |= 1 << w
                    if f in (2,3,4): A |= 1 << w
                    if f in (1,3,4): B |= 1 << w
                yield R,A,B
        else:
            yield 0,C,C
            yield C,0,0
            yield C,C,C
            for _ in range(140):
                R = rng.randrange(1 << n) & C
                yield R,(rng.randrange(1 << n) & R) | (C ^ R),(rng.randrange(1 << n) & R) | (C ^ R)
    count = 0
    for R,A,B in flags():
        S = a[A]; p = int(S > a[A & ~adj[root]])
        T = b[B]; q = int(T > br[B | v] - 1); tau = B.bit_count() - T
        m = n - gam[R | v]; mp = n - gam[R]
        Xe = R.bit_count() + m - tau + (A & O).bit_count() - S
        Xo = R.bit_count() + m - tau + (A & P).bit_count() - S
        assert Xe >= 1 + q and Xo >= 1 + q - p and (p or Xe + mp - m >= 2 + q), (list(g.edges()), root, R,A,B,p,q,Xe,Xo,mp-m)
        count += 1
    return count


def main():
    rng = random.Random(180402); roots = flags = 0
    for g in nx.graph_atlas_g():
        if len(g) < 2 or not nx.is_connected(g): continue
        for v in g:
            if nx.eccentricity(g,v) <= 2:
                flags += check(g,v,len(g)<=5,rng); roots += 1
    for _ in range(160):
        n = rng.randrange(7,11); g = nx.gnp_random_graph(n,rng.uniform(.25,.85),seed=rng.randrange(1<<32))
        if not nx.is_connected(g): continue
        for v in g:
            if nx.eccentricity(g,v)<=2:
                flags += check(g,v,False,rng); roots += 1
                break
    print('PASS radius-two local flags', roots, flags)
if __name__ == '__main__': main()
