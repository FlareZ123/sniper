from itertools import combinations
from random import Random


def components(mask, adj):
    out = []
    while mask:
        todo = mask & -mask
        seen = todo
        while todo:
            b = todo & -todo
            todo ^= b
            new = adj[b.bit_length()-1] & mask & ~seen
            seen |= new
            todo |= new
        out.append(seen)
        mask ^= seen
    return out


def crossing(a, b, full):
    return bool(a & b and a & ~b and b & ~a and full & ~(a | b))


def clusters(splits, full):
    groups = []
    unseen = set(range(len(splits)))
    while unseen:
        group = [unseen.pop()]
        for i in group:
            fresh = {j for j in unseen if crossing(splits[i], splits[j], full)}
            unseen -= fresh
            group.extend(sorted(fresh))
        groups.append(group)
    return groups


def brute(splits, full):
    out = {()}
    for s in splits:
        out = {a+(t,) for a in out for t in (s,full^s) if all(t&u for u in a)}
    return out


def clustered(splits, full):
    out = {tuple(full^s for s in splits)}
    groups = clusters(splits, full)
    for group in groups:
        for i in group:
            s = splits[i]
            for bits in range(1 << len(group)):
                a = [t if s & ~t == 0 else full^t for t in splits]
                for j, p in enumerate(group):
                    a[p] = splits[p] if bits >> j & 1 else full^splits[p]
                if a[i] != s or any(a[p] == splits[p] and splits[p] != s and splits[p] & ~s == 0 for p in group):
                    continue
                if all(t&u for t,u in combinations(a,2)):
                    out.add(tuple(a))
    return out


def clique_orientations(splits, full):
    m = len(splits)
    adj = [{j for j in range(m) if j != i and crossing(splits[i],splits[j],full)} for i in range(m)]
    alive = set(range(m))
    order = []
    d = 0
    while alive:
        i = min(alive,key=lambda j:(len(adj[j]&alive),j))
        d = max(d,len(adj[i]&alive))
        order.append(i)
        alive.remove(i)
    out = set()
    count = 0
    def emit(clique):
        nonlocal count
        count += 1
        a = tuple(s if any(splits[i]&~s==0 for i in clique) else full^s for s in splits)
        assert a not in out
        out.add(a)
        assert all(t&u for t,u in combinations(a,2))
    def expand(clique, candidates):
        emit(clique)
        while candidates:
            i = candidates.pop(0)
            expand(clique+[i],[j for j in candidates if j in adj[i]])
    emit([])
    for pos,i in enumerate(order):
        forward = [j for j in order[pos+1:] if j in adj[i]]
        assert len(forward)<=d
        expand([i],forward)
    assert count <= 1+m*(1<<d)
    assert m <= (d+1)*max(0,2*full.bit_count()-3)
    return out,d


def minimal(a):
    return tuple(t for t in a if not any(u != t and u & ~t == 0 for u in a))


def feasible(a, full, adj, k):
    for h in range(full+1):
        if h.bit_count() < k and not any(all(c&t for t in a) for c in components(full^h,adj)):
            return False
    return True


def check(n, edges, rng):
    full = (1<<n)-1
    adj = [0]*n
    for u,v,w in edges:
        adj[u] |= 1<<v
        adj[v] |= 1<<u
    if len(components(full,adj)) != 1:
        return (0,0,0)
    cuts = [(s,sum(w for u,v,w in edges if bool(s>>u&1) != bool(s>>v&1))) for s in range(2,full,2) if len(components(s,adj)) == len(components(full^s,adj)) == 1]
    decisions = profiles = positive = 0
    for k in range(1,n+1):
        cheap = [s for s,w in cuts if w<k]
        baseline = any(feasible(a,full,adj,k) for a in brute(cheap,full))
        decisions += 1
        positive += baseline
        for size in (0,1,2):
            small = [s for s in cheap if min(s.bit_count(),(full^s).bit_count())<=size]
            large = [s for s in cheap if s not in small]
            for exceptional in ([],rng.sample(large,min(len(large),2))):
                rest = [s for s in large if s not in exceptional]
                c = max((len(g) for g in clusters(rest,full)),default=1)
                orientations = clustered(rest,full)
                clique_set,d = clique_orientations(rest,full)
                assert orientations == brute(rest,full) == clique_set
                assert len(orientations) <= 1+len(rest)*(1<<(c-1))
                result = False
                for a in orientations:
                    ma = minimal(a)
                    assert all(sum(not(t>>v&1) for t in ma)<=min(c,d+1) for v in range(n))
                    for extra in brute(small+exceptional,full):
                        assert feasible(a+extra,full,adj,k) == feasible(ma+extra,full,adj,k)
                        if feasible(ma+extra,full,adj,k):
                            result = True
                assert result == baseline
                profiles += 1
    return decisions,profiles,positive


def main():
    rng = Random(431130)
    totals = [0,0,0]
    graphs = 0
    for n in range(1,6):
        pairs = list(combinations(range(n),2))
        for bits in range(1<<len(pairs)):
            x = check(n,[(u,v,1) for i,(u,v) in enumerate(pairs) if bits>>i&1],rng)
            if x[0]:
                graphs += 1
                totals = [a+b for a,b in zip(totals,x)]
    for _ in range(100):
        n = rng.randrange(3,8)
        edges = [(u,v,rng.randrange(1,4)) for u,v in combinations(range(n),2) if rng.random()<0.45]
        x = check(n,edges,rng)
        if x[0]:
            graphs += 1
            totals = [a+b for a,b in zip(totals,x)]
    for _ in range(1000):
        n = rng.randrange(3,9)
        full = (1<<n)-1
        splits = rng.sample(list(range(2,full,2)),rng.randrange(1,min(11,(1<<(n-1))-1)+1))
        a,d = clique_orientations(splits,full)
        assert a == brute(splits,full)
        for o in a:
            assert all(sum(not(t>>v&1) for t in minimal(o))<=d+1 for v in range(n))
    print('PASS 1000 arbitrary split systems')
    print(f'PASS graphs={graphs} threshold_decisions={totals[0]} cluster_profiles={totals[1]} YES={totals[2]} NO={totals[0]-totals[2]}')


if __name__ == '__main__':
    main()
