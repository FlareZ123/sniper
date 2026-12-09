"""Deterministic diagnostics for pooled greedy uniform-q cover stacking.

Python 3 + networkx. The proof is analytic; this checks implementation,
compensation certificate, and actual legal move replay on small graphs.
"""
from random import Random
import networkx as nx


def check(G, q, D, C, classes):
    ds = dict(nx.all_pairs_shortest_path_length(G))
    R = {v: min(C[v], D[v]) for v in G}
    Z = {v: D[v] - R[v] for v in G if D[v] > R[v]}
    S = {v for v in G if C[v] > D[v]}
    assert set().union(*map(set, classes)) == S if classes else not S
    assert sum(map(len, classes)) == len(S)
    if not Z or not S:
        return False, False
    P = [tuple(B) for B in classes]
    dist, first = {}, {}
    for i, B in enumerate(P):
        for z in Z:
            h = ds[B[0]][z]
            if any(ds[s][z] != h for s in B):
                return False, False
            opts = [w for w in G if ds[w][z] == h - 1 and all(G.has_edge(s, w) for s in B)]
            if not opts:
                return False, False
            dist[i, z], first[i, z] = h, opts[0]
    M = [q ** max(dist[i, z] for z in Z) for i in range(len(P))]
    W = {s: sum(D[v] * q ** ds[s][v] for v in G) for s in S}
    L = {s: sum(R[v] * (q ** ds[s][v] - 1) for v in G) for s in S}
    good = {i: [t for t in B if L[t] >= (len(S)-1)*(q-1)+sum(M[j]-q for j in range(len(P)) if j != i)] for i, B in enumerate(P)}
    certificate = all(good.values())
    budget = {s: (C[s]-D[s])//q for s in S}
    live = set(range(len(P)))
    actual = C.copy()
    spent = 0
    deliveries = []
    last = None
    while Z and live:
        i,z = min(((i,z) for i in live for z in Z),key=lambda p:(dist[p],p))
        h = dist[i,z]
        if sum(budget[s] for s in P[i]) < q**(h-1):
            live.remove(i)
            last = i
            continue
        w = first[i,z]
        left = q**(h-1)
        for s in P[i]:
            n = min(left,budget[s]);left -= n;budget[s] -= n
            assert actual[s] >= q*n + R[s]
            actual[s] -= q*n;actual[w] += n
        assert left == 0
        path = nx.shortest_path(G,w,z)
        for j,(u,v) in enumerate(zip(path,path[1:])):
            n = q**(h-2-j)
            assert actual[u] >= q*n
            actual[u] -= q*n;actual[v] += n
        spent += q**h
        deliveries.append((i,z,q**h))
        Z[z] -= 1
        if not Z[z]: del Z[z]
    if not Z:
        assert all(actual[v] >= D[v] for v in G)
        return certificate, True
    assert not live and last is not None
    for t in P[last]:
        assert spent <= sum(q**ds[t][z] for _,z,_ in deliveries)
        loss = sum(q*sum(budget[s] for s in P[i]) for i in range(len(P)) if i != last)
        assert sum(C.values()) <= W[t] - 1 + (len(S)-1)*(q-1)+loss-L[t]
    if certificate:
        assert any(sum(C.values()) < W[t] for t in good[last])
    return certificate, False


def main():
    rng = Random(181206)
    counts = [0,0,0,0]
    for G in nx.graph_atlas_g():
        if not 2 <= len(G) <= 7 or not nx.is_connected(G): continue
        ds = dict(nx.all_pairs_shortest_path_length(G))
        for q in (2,3,4,5):
            for _ in range(5):
                D = {v:rng.randint(1,4) for v in G}
                C = {v:rng.randint(0,D[v]) for v in G}
                S = [v for v in G if rng.randrange(3)==0]
                if not S or len(S)==len(G): continue
                for s in S:C[s]=D[s]+rng.randint(1,3*q*q)
                if not any(C[v]<D[v] for v in G):continue
                cert,sol = check(G,q,D,C,[(s,) for s in S]);counts[0]+=1;counts[1]+=cert
                Z=[v for v in G if C[v]<D[v]]
                P=[]
                for s in S:
                    for B in P:
                        B1=B+[s]
                        if all(len({ds[t][z] for t in B1})==1 and any(ds[w][z]==ds[s][z]-1 and all(G.has_edge(t,w) for t in B1) for w in G) for z in Z):
                            B.append(s);break
                    else:P.append([s])
                if any(len(B)>1 for B in P):
                    cert,sol = check(G,q,D,C,P);counts[2]+=1;counts[3]+=cert
    print('singleton tests, certified, pooled tests, certified:',*counts,'PASS')

if __name__=='__main__': main()
