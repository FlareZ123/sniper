#!/usr/bin/env python3
"""Exact independent diagnostics: no numerical optimization or sampling."""
from itertools import permutations, combinations
from fractions import Fraction
from functools import lru_cache


def graph(n, edges):
    adj = [0]*n
    for u,v in edges:
        adj[u] |= 1<<v
        adj[v] |= 1<<u
    return tuple(adj)


def greedy(adj, order):
    chosen = 0
    for v in order:
        if not (adj[v] & chosen):
            chosen |= 1<<v
    return chosen


def mis(adj):
    n = len(adj)
    for mask in range(1<<n):
        if all((not (adj[i]&mask)) if mask>>i&1 else bool(adj[i]&mask)
               for i in range(n)):
            yield mask


def induced(adj, keep):
    keep = list(keep)
    return graph(len(keep), ((i,j) for i,j in combinations(range(len(keep)),2)
                             if adj[keep[i]]>>keep[j]&1))


def law(adj, rates):
    @lru_cache(None)
    def go(mask):
        if not mask:
            return {0: Fraction(1)}
        vs = [v for v in range(len(adj)) if mask>>v&1]
        total = sum(rates[v] for v in vs)
        out = {}
        for v in vs:
            for s,p in go(mask & ~(adj[v] | (1<<v))).items():
                s |= 1<<v
                out[s] = out.get(s,0)+p*Fraction(rates[v],total)
        return out
    return go((1<<len(adj))-1)


def cov(out,i,j):
    pi = sum(p for s,p in out.items() if s>>i&1)
    pj = sum(p for s,p in out.items() if s>>j&1)
    pij = sum(p for s,p in out.items() if s>>i&1 and s>>j&1)
    return pij-pi*pj


def main():
    ng = ns = nh = nr = 0
    for n in range(2,6):
        for a in range(1,n):
            edges = [(i,j) for i in range(a) for j in range(a,n)]
            left = (1<<a)-1
            right = ((1<<n)-1)^left
            for em in range(1<<len(edges)):
                adj = graph(n,[e for i,e in enumerate(edges) if em>>i&1])
                ng += 1
                for order in permutations(range(n)):
                    old = greedy(adj,order)
                    for i in range(n-1):
                        b,c = order[i:i+2]
                        if b>=a and c<a:
                            new = greedy(adj,order[:i]+(c,b)+order[i+2:])
                            assert not ((old&left)&~new)
                            assert not ((new&right)&~old)
                            ns += 1
    # Arbitrary residual H includes vertex 4 (the stem's fifth vertex).
    # Test all H through 5 vertices, including nonbipartite residuals.
    for m in range(1,6):
        he = list(combinations(range(m),2))
        for em in range(1<<len(he)):
            edges = [e for i,e in enumerate(he) if em>>i&1]
            h = graph(m,edges)
            g = graph(m+4,[(i,i+1) for i in range(4)] + [(u+4,v+4) for u,v in edges])
            F = len(list(mis(h)))
            D = len(list(mis(induced(h,range(1,m)))))
            C = len(list(mis(induced(h,[i for i in range(1,m) if not h[0]>>i&1]))))
            ss = list(mis(g))
            assert sum(bool(s&1) for s in ss)==F+D
            assert sum(bool(s&2) for s in ss)==C+D
            assert sum(bool(s&1 and s&16) for s in ss)==C
            assert sum(bool(s&2 and s&16) for s in ss)==C
            assert (F>C)==bool(h[0])
            nh += 1
            if m<=4:
                for rates in ([1]*(m+4),list(range(1,m+5))):
                    out=law(g,rates)
                    assert cov(out,0,4)>0
                    nr += 1
    F={-1:1,0:1,1:1,2:2}
    for n in range(3,501):
        F[n]=F[n-2]+F[n-3]
    for n in range(6,501):
        assert F[n-2]-F[n-3]==F[n-7]
        assert F[n]**2<=49*F[n-6]*F[n-7]
        if n<=16:
            adj=graph(n,[(i,i+1) for i in range(n-1)])
            ss=list(mis(adj)); assert len(ss)==F[n]
            u={s:Fraction(1,len(ss)) for s in ss}
            assert cov(u,0,4)==-Fraction(F[n-6]*F[n-7],F[n]**2)
    print(f'PASS bipartite graphs={ng}; directed adjacent swaps={ns}; arbitrary residual graphs={nh}; exact stem rate laws={nr}; path recurrence n=6..500; literal MIS paths n=6..16')


if __name__=='__main__':
    main()
