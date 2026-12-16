"""Exact paired-transversal diagnostic for all NetworkX atlas graphs, order 2..7."""
import collections
import itertools
import networkx as nx

def pairings(V):
    if not V:
        yield ()
        return
    a, *R = V
    for i, b in enumerate(R):
        for rest in pairings(R[:i] + R[i+1:]):
            yield ((a, b),) + rest

def endpoint_dp(G):
    n = len(G)
    A = [0]*n
    for u,v in G.edges:
        A[u] |= 1<<v
        A[v] |= 1<<u
    dp = [0]*(1<<n)
    for i in range(n):
        dp[1<<i] = 1<<i
    for s in range(1,1<<n):
        endpoints = dp[s]
        while endpoints:
            e = endpoints & -endpoints
            endpoints -= e
            v = e.bit_length()-1
            rest = A[v] & ~s
            while rest:
                b = rest & -rest
                rest -= b
                dp[s|b] |= b
    return dp

def check(G):
    n = len(G)
    dp = endpoint_dp(G)
    cases = 0
    for x in range(n) if n%2 else [None]:
        for p in pairings([i for i in range(n) if i!=x]):
            cases += 1
            masks = (sum(1<<v for v in z) for z in itertools.product(*p))
            assert any(dp[s] or (x is not None and dp[s|(1<<x)]) for s in masks), (G.edges,p,x)
    return cases

if __name__ == "__main__":
    counts = collections.Counter()
    total = 0
    for G in nx.graph_atlas_g():
        n = len(G)
        if n<2 or min(dict(G.degree()).values())<n//2:
            continue
        counts[n] += 1
        total += check(G)
    assert counts == {2:1,3:2,4:3,5:11,6:19,7:150}
    print("PASS", dict(sorted(counts.items())), "graphs", sum(counts.values()), "pairing cases",total)
