"""Independent regression for the conditional-maximum bound; not a proof."""
from itertools import combinations
from math import comb
from random import Random


def C(n, j):
    return comb(n, j) if n >= j >= 0 else 0


def f(k, a, t):
    return C(k+a-3, t-3) - C(t-1, 2)*C(a-1, t-1)


def arithmetic():
    num = 0
    for r in range(4, 65):
        cutoff = 1 + 3*C(r-1, 3)
        for k in (cutoff, cutoff+1, 2*cutoff):
            for a in range(4, r+1):
                for t in range(4, a+1):
                    assert f(k, a, t) >= C(r-2, t-3)
                    num += 1
    endpoints = 0
    for k in range(2, 41):
        for r in range(3, 45):
            for t in range(4, r+2):
                lo = min(f(k, t-1, t), f(k, r, t))
                assert all(f(k, a, t) >= lo for a in range(t-1, r+1))
                endpoints += 1
    return num, endpoints


def local_stats(parents, t):
    n = len(parents)
    adj = [set(p) for p in parents]
    for i, p in enumerate(parents):
        for u in p:
            adj[u].add(i)
    # Index w is the 0-based maximum; four arrays are connected counts,
    # source excess, forced merger excess and component excess.
    conn, src, merger, excess = ([0]*n for _ in range(4))
    for S in combinations(range(n), t):
        T = set(S)
        w = S[-1]
        s = sum(not (parents[i] & T) for i in S)
        seen = set()
        c = 0
        for i in S:
            if i in seen:
                continue
            c += 1
            seen.add(i)
            queue = [i]
            for u in queue:
                for z in adj[u] & T - seen:
                    seen.add(z)
                    queue.append(z)
        assert 1 <= c <= s
        conn[w] += c == 1
        src[w] += s-1
        merger[w] += s-c
        excess[w] += max(0, c-2)
    return conn, src, merger, excess


def graph_regression():
    rng = Random(20261215)
    systems = 0
    local_checks = 0
    for k in range(2, 6):
        for n in range(k+3, min(2*k+7, 17)):
            path = [set(range(max(0, i-k), i)) for i in range(n)]
            pdata = {t: local_stats(path, t) for t in range(3, min(6, n)+1)}
            for rep in range(15):
                if rep == 0:
                    P = [set(p) for p in path]
                elif rep % 2:
                    P = [set(rng.sample(range(i), min(i,k))) for i in range(n)]
                else:
                    P = [set(p) for p in path]
                    for i in range(k+1, n):
                        if rng.random() < 0.35:
                            P[i] = set(rng.sample(range(i), k))
                first = next((v for v in range(k+1,n)
                              if any(a not in P[b] for a,b in combinations(sorted(P[v]),2))), None)
                for t, (pc, ps, pm, pe) in pdata.items():
                    gc, gs, gm, ge = local_stats(P, t)
                    assert gs == ps and not any(pm)
                    for w in range(n):
                        assert gc[w]-pc[w] == gm[w]+ge[w]-pe[w]
                        assert gc[w] >= pc[w]
                        assert pe[w] <= C(t-1,2)*C(w-2*k,t-1)
                        exact = sum((-1)**j*C(t-1,j)*C(w-j*k,t-1) for j in range(2,t))
                        assert pe[w] == exact
                        if first is not None and w >= first:
                            forced = C(w-k-2,t-3) if w == first else C(w-k-3,t-4)
                            assert gm[w] >= forced
                            assert gc[w]-pc[w] >= max(0, forced-pe[w])
                        local_checks += 1
                    r = n-2*k
                    if first is not None and t >= 4 and r >= t-1:
                        assert sum(gc)-sum(pc) >= max(0,min(f(k,t-1,t),f(k,r,t)))
                systems += 1
    return systems, local_checks


if __name__ == '__main__':
    num, endpoints = arithmetic()
    systems, local_checks = graph_regression()
    print(f'PASS: {num:,} cubic-band arithmetic inequalities; {endpoints:,} endpoint intervals; '
          f'{systems:,} saturated graph systems; {local_checks:,} local cardinality checks.')
