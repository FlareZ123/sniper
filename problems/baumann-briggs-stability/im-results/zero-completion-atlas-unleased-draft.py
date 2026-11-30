"""Exact small-graph corroboration for residual Baumann–Briggs regime.
Run with Python 3.10+ and NetworkX. All graphs are unlabeled atlas reps.
No computational assumption enters the threshold theorem.
"""
from functools import lru_cache
import networkx as nx


def parts(n, r, lo=1):
    if r == 1:
        if n >= lo:
            yield (n,)
    else:
        for a in range(lo, n // r + 1):
            for p in parts(n-a, r-1, a):
                yield (a,) + p


def audit(G):
    n = len(G)
    N = 1 << n
    e, alpha, omega = ([0]*N for _ in range(3))
    adj = [sum(1 << u for u in G[v]) for v in range(n)]
    w = [0]*(n+1)
    for s in range(1, N):
        bit = s & -s
        v = bit.bit_length()-1
        a = s ^ bit
        e[s] = e[a] + (adj[v] & a).bit_count()
        alpha[s] = max(alpha[a], 1+alpha[a & ~adj[v]])
        omega[s] = max(omega[a], 1+omega[a & adj[v]])
        k = s.bit_count()
        w[k] = min(w[k], omega[s]) if w[k] else omega[s]

    r = alpha[-1]
    bal = [n//r]*(r-n%r) + [n//r+1]*(n%r)
    cases = []
    for k in range(1, n+1):
        for t in range(2, w[k]+1):
            if k < 2*t-1 or sum(min(a,t-1) for a in bal) < k:
                continue
            m = min(sum(a*(a-1)//2 for a in p)
                    for p in parts(n,r)
                    if sum(min(a,t-1) for a in p) < k)
            cases.append((k,t,e[-1]-m))
    if not cases:
        return []

    @lru_cache(None)
    def dp(s,j):
        if j == 1:
            return s.bit_count()*(s.bit_count()-1)//2-e[s]
        if s.bit_count() < j:
            return 10**6
        b, a, best = s & -s, s, 10**6
        while a:
            if a & b and (s^a).bit_count() >= j-1:
                cost = a.bit_count()*(a.bit_count()-1)//2-e[a]
                best = min(best, cost+dp(s^a,j-1))
            a = (a-1) & s
        return best

    c = dp(N-1,r)
    return [(n,r,k,t,q,c,nx.to_graph6_bytes(G,header=False).decode().strip())
            for k,t,q in cases]


if __name__ == "__main__":
    out = []
    for G in nx.graph_atlas_g():
        if len(G):
            out.extend(audit(G))
    print("qualifying triples:", len(out))
    print("linear violations:", [x for x in out if x[5] > x[4]])
    print("positive completion:", [x for x in out if x[5]])
    assert all(q >= 0 and c <= q for _,_,_,_,q,c,_ in out)
    assert len(out) == 1069 and all(x[5] == 0 for x in out)
