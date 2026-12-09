"""Exact small-instance check of the weighted private-leaf multipartite formula."""
from functools import lru_cache
from itertools import product


def predicted(parts, t):
    R = sum(map(len, parts))
    D = sum(map(sum, parts))
    B = min(len(p) + D - sum(p) for p in parts)
    eligible = sorted((w for p in parts for w in sorted(p, reverse=True)[:t]), reverse=True)
    W = sum(eligible[:2*t+1])
    return max(2*t+1, min(t+B, 2*t+1+D-W))


def graph(parts):
    labels = [i for i, p in enumerate(parts) for _ in p]
    weights = [w for p in parts for w in p]
    R = len(weights)
    neighbors = [set([i]) for i in range(R+sum(weights))]
    for i in range(R):
        for j in range(i):
            if labels[i] != labels[j]:
                neighbors[i].add(j); neighbors[j].add(i)
    leaf = R
    for i, d in enumerate(weights):
        for j in range(leaf, leaf+d):
            neighbors[i].add(j); neighbors[j].add(i)
        leaf += d
    return tuple(tuple(sorted(n)) for n in neighbors)


def compositions(n, k):
    if k == 1:
        yield (n,); return
    for i in range(n+1):
        for e in compositions(n-i, k-1):
            yield (i,)+e


def exact(parts, max_t):
    adj = graph(parts); n = len(adj)
    @lru_cache(None)
    def nu(e):
        if not any(e): return 0
        i = next(i for i, c in enumerate(e) if c)
        q = list(e); q[i] -= 1
        best = nu(tuple(q))
        for j in adj[i]:
            if q[j]:
                q[j] -= 1
                best = max(best, 1+nu(tuple(q)))
                q[j] += 1
        return best
    observed = {}
    counts = {}
    max_degree = max(predicted(parts,t) for t in range(max_t+1))
    for degree in range(1, max_degree+1):
        for e in compositions(degree,n):
            t = nu(e)
            if t > max_t or t in observed or degree < 2*t+1: continue
            # The old exposed types are those with deletion leaving nu unchanged.
            exposed = set()
            for i,c in enumerate(e):
                if c:
                    q=list(e); q[i]-=1
                    if nu(tuple(q))==t: exposed.add(i)
            if all(exposed.intersection(N) for N in adj):
                observed[t] = degree; counts[t] = e
        if len(observed)==max_t+1: break
    expected={t:predicted(parts,t) for t in range(max_t+1)}
    assert observed == expected,(parts,observed,expected)
    # Independently verify the defining socle condition by adjoining a copy.
    for t,e in counts.items():
        assert nu(e)==t
        for i in range(n):
            q=list(e); q[i]+=1
            assert nu(tuple(q))==t+1
    print(parts, 'vertices',n,'profile', [observed[t] for t in range(max_t+1)],'states',nu.cache_info().currsize, flush=True)


def profile_checks():
    cases=0
    for m in range(2,5):
        for sizes in product(range(1,4),repeat=m):
            for weights in (tuple(tuple(1 for _ in range(r)) for r in sizes),
                            tuple(tuple(1+(i+j)%3 for j in range(r)) for i,r in enumerate(sizes)),
                            tuple(tuple(3+(2*i+j)%5 for j in range(r)) for i,r in enumerate(sizes))):
                tau=max(max(sizes), sum(sizes)//2)
                vals=[predicted(weights,t) for t in range(tau+5)]
                assert all(vals[t]>2*t+1 for t in range(tau))
                assert all(vals[t]==2*t+1 for t in range(tau,len(vals)))
                assert sum(vals[t-1]<vals[t]>vals[t+1] for t in range(1,len(vals)-1))<=1
                cases+=1
    print('weighted profile/stability checks',cases,flush=True)


if __name__=='__main__':
    for parts,T in [(((1,),(1,)),3), (((2,),(1,)),3), (((1,2),(1,)),3),
                    (((1,),(1,),(1,)),3), (((2,),(1,),(1,)),3),
                    (((1,1),(1,),(1,)),2), (((1,),(1,),(1,),(1,)),2),
                    (((2,1),(1,),(1,)),2), (((1,1,1),(1,)),3)]:
        exact(parts,T)
    profile_checks()
