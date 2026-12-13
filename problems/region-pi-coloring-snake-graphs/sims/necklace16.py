"""Construct the Agent16 heterogeneous necklace bound, with literal graph checks."""
from collections import defaultdict
from random import Random
from math import isqrt


def lower_bound(M):
    h = (1 + isqrt(1 + 8*M)) // 2
    return h + (h*(h-1)//2 < M)


def palette_bound(arcs):
    M = max(sum(a for a, _ in arcs), sum(b for _, b in arcs))
    D = max(max(a, b) for a, b in arcs)
    q = max(7, 2*D+1, isqrt(2*M))
    q += (q % 2 == 0)
    while q*(q-1-2*D) < 2*M:
        q += 2
    return q


def balanced_bins(arcs, q):
    """Sort by a; in every q-job batch assign descending b to increasing load b."""
    jobs = sorted(range(len(arcs)), key=lambda j: (-arcs[j][0], j))
    jobs += [None] * ((-len(jobs)) % q)
    bsum = [0]*q
    asum = [0]*q
    c = [None]*len(arcs)
    for i in range(0, len(jobs), q):
        batch = sorted(jobs[i:i+q], key=lambda j: -arcs[j][1] if j is not None else 0)
        for t, j in zip(sorted(range(q), key=lambda t: (bsum[t], t)), batch):
            if j is not None:
                c[j] = t
                a, b = arcs[j]
                asum[t] += a
                bsum[t] += b
    D = max(max(a, b) for a, b in arcs)
    assert max(asum)-min(asum) <= D
    assert max(bsum)-min(bsum) <= D
    assert sum(asum) == sum(a for a, _ in arcs)
    assert sum(bsum) == sum(b for _, b in arcs)
    assert None not in c
    return c, asum, bsum


def construct(arcs, q=None):
    assert len(arcs)>=3 and all(a>=1 and b>=1 and a+b>=3 for a,b in arcs)
    if q is None:
        q = palette_bound(arcs)
    assert q>=7 and q%2==1
    R = (q-1)//2
    c, asum, bsum = balanced_bins(arcs, q)
    assert max(asum + bsum) <= R
    pools = [set((t+i)%q for i in range(1, R+1)) for t in range(q)]
    bins = defaultdict(list)
    for j,t in enumerate(c):
        bins[t].append(j)
    common = [set() for _ in arcs]
    used = set()
    # Three distinct markers, all genuine common slots of distinct blocks.
    for j in range(3):
        t = c[j]
        x = min(pools[t] - used)
        common[j].add(x)
        pools[t].remove(x)
        used.add(x)
    A = [None]*len(arcs)
    B = [None]*len(arcs)
    for t, jobs in bins.items():
        for j in jobs:
            need = min(arcs[j])-len(common[j])
            take = set(sorted(pools[t])[:need])
            assert len(take)==need
            common[j].update(take)
            pools[t].difference_update(take)
        free_a = sorted(pools[t]); free_b = sorted(pools[t])
        na = nb = 0
        for j in jobs:
            a,b = arcs[j]
            m = len(common[j])
            A[j] = common[j] | set(free_a[na:na+a-m])
            B[j] = common[j] | set(free_b[nb:nb+b-m])
            na += a-m; nb += b-m
            assert len(A[j])==a and len(B[j])==b
            assert A[j]<=B[j] or B[j]<=A[j]
    return q,c,A,B


def literal_check(arcs, witness):
    q,c,A,B = witness
    n = len(arcs)+2
    adj = [set() for _ in range(n)]
    col = [q,q+1]+c
    for j,(a,b) in enumerate(arcs):
        for side, xs, sz in [(0,A[j],a),(1,B[j],b)]:
            assert len(xs)==sz
            for x in sorted(xs):
                v=len(adj); u=j+2
                adj.append({side,u})
                adj[side].add(v); adj[u].add(v)
                col.append(x)
    seen={}
    for v,ns in enumerate(adj):
        assert all(col[v]!=col[w] for w in ns)
        N = ns|{v}
        S = frozenset(col[w] for w in N)
        assert S not in seen,(v,seen.get(S),S)
        seen[S]=v
    assert max(col)<q+2
    return len(adj)


def main():
    rng=Random(16)
    instances=0; verts=0
    for k in (3,4,7,10,31,100,301,1000):
        for D in (2,3,7,15,37):
            for regime in range(5):
                for _ in range(5):
                    if regime==0:
                        arcs=[(D,1)]*k
                    elif regime==1:
                        arcs=[(D,1) if j%2==0 else (1,D) for j in range(k)]
                    elif regime==2:
                        arcs=[(D,D)]*k
                    elif regime==3:
                        arcs=[(max(1,D-j%D),max(1,1+j%D)) for j in range(k)]
                        arcs=[(a,b if a+b>=3 else 2) for a,b in arcs]
                    else:
                        arcs=[(rng.randint(1,D),rng.randint(1,D)) for j in range(k)]
                        arcs=[(a,b if a+b>=3 else 2) for a,b in arcs]
                    q,c,A,B = witness=construct(arcs)
                    M=max(sum(a for a,_ in arcs),sum(b for _,b in arcs))
                    D0=max(max(a,b) for a,b in arcs)
                    assert q+2>=lower_bound(M)
                    assert q+2 <= max(9,isqrt(2*M)+2*D0+6)
                    verts+=literal_check(arcs,witness)
                    instances+=1
    print('heterogeneous necklace constructions:',instances)
    print('literal distinct closed-neighborhood checks:',verts)

if __name__=='__main__':
    main()
