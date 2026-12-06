"""Literal tests of the persistent cyclic-block and weighted run partitions."""
from collections import defaultdict, Counter
from itertools import product, combinations
from random import Random
from math import comb


def wiring(M):
    q, p = len(M), len(M[0])
    perm = sorted(range(q), key=lambda i: (M[i], i))
    initial = perm[:]
    events, swaps = [], Counter()
    for j in range(p):
        target = sorted(perm, key=lambda i: M[i][j])
        for k, u in enumerate(target):
            at = perm.index(u)
            while at > k:
                v = perm[at - 1]
                swaps[tuple(sorted((u, v)))] += 1
                events.append(("swap", at - 1))
                perm[at - 1], perm[at] = u, v
                at -= 1
        assert perm == target
        z = sum(not M[i][j] for i in perm)
        assert all(M[i][j] == (k >= z) for k, i in enumerate(perm))
        events.append(("query", j, z))
    for u, v in combinations(range(q), 2):
        signs = [a-b for a, b in zip(M[u], M[v]) if a != b]
        assert swaps[u, v] == sum(a != b for a, b in zip(signs, signs[1:]))
    return initial, events, swaps


def check_rectangles(M, versions, uses):
    edges = Counter()
    for key, cols in uses.items():
        rows = versions[key]
        assert len(rows) == len(set(rows))
        assert len(cols) == len(set(cols))
        for i in rows:
            for j in cols:
                assert M[i][j] == 1
                edges[i, j] += 1
    assert edges == Counter((i,j) for i in range(len(M))
                            for j in range(len(M[0])) if M[i][j])


def persistent(M, b, d, shift, w):
    initial, events, swaps = w
    q, p, N = len(M), len(M[0]), b**d
    assert N >= q
    perm = initial + [-1]*(N-q)
    pos = {(k,h): tuple((i-shift)%N for i in range(h*b**k,(h+1)*b**k))
           for k in range(d+1) for h in range(N//b**k)}
    current, versions, uses = {}, {}, defaultdict(list)
    def renew(key):
        v = (key,len(versions))
        current[key] = v
        versions[v] = tuple(perm[i] for i in pos[key] if perm[i] >= 0)
    for key in pos:
        renew(key)
    for event in events:
        if event[0] == "swap":
            _, i = event
            perm[i],perm[i+1] = perm[i+1],perm[i]
            for k in range(d):
                h = ((i+shift)%N)//b**k
                h2 = ((i+1+shift)%N)//b**k
                if h != h2:
                    renew((k,h)); renew((k,h2))
        else:
            _,j,z = event
            chosen = []
            for key, indices in pos.items():
                k,h = key
                if all(z <= i < q for i in indices) and (k == d or
                    not all(z <= i < q for i in pos[k+1,h//b])):
                    chosen.append(key)
            assert len(chosen) <= 2*d*(b-1)+1
            assert sorted(i for key in chosen for i in pos[key]) == list(range(z,q))
            for key in chosen:
                uses[current[key]].append(j)
    check_rectangles(M, versions, uses)
    return sum(map(len,versions.values())), sum(map(len,uses.values()))


def run_order(M):
    """Connected suffix-set graph; vertices are bit masks of row types."""
    types = sorted(set(M))
    groups = [[i for i,row in enumerate(M) if row == t] for t in types]
    initial, events, swaps = wiring(types)
    perm = initial[:]
    adj = defaultdict(set)
    labelled = defaultdict(set)
    marks = defaultdict(list)
    def path():
        mask = 0
        for i in reversed(perm):
            other = mask | (1 << i)
            adj[mask].add(other); adj[other].add(mask)
            labelled[i].add((mask,other))
            mask = other
    path()
    for event in events:
        if event[0] == "swap":
            _,i = event
            perm[i],perm[i+1] = perm[i+1],perm[i]
            path()
        else:
            _,j,z = event
            marks[sum(1<<i for i in perm[z:])].append(j)
    for i in range(len(types)):
        assert len(labelled[i]) <= 1+sum(v for pair,v in swaps.items() if i in pair)
    seen, order = set(), []
    def dfs(v):
        seen.add(v); order.extend(marks[v])
        for u in sorted(adj[v]):
            if u not in seen:
                dfs(u)
    dfs(0)
    assert len(seen)==len(adj) and sorted(order)==list(range(len(M[0])))
    intervals = []
    for i,row in enumerate(types):
        start = None
        for t in range(len(order)+1):
            if t < len(order) and row[order[t]]:
                if start is None: start=t
            elif start is not None:
                intervals.append((i,start,t-1)); start=None
    A = sum(swaps.values())
    K = sum((len(groups[u])+len(groups[v]))*a for (u,v),a in swaps.items())
    assert len(intervals) <= len(types)+2*A
    assert sum(len(groups[i]) for i,s,e in intervals) <= len(M)+K
    return groups, order, intervals, K, A


def range_tree(M, b, d):
    groups, order, intervals, K, A = run_order(M)
    R = len(intervals)
    if not R:
        assert not any(any(row) for row in M)
        return
    while b**d < R: d+=1
    def tree(ids, k):
        if not ids: return None
        children = [] if k==0 else [tree(ids[i:i+b**(k-1)],k-1)
                    for i in range(0,len(ids),b**(k-1))]
        return ids,children
    starts = tree(sorted(range(R),key=lambda j:(intervals[j][1],j)),d)
    versions, uses, secondary = {}, defaultdict(list), {}
    def canon(node, predicate):
        ids, children = node
        if all(predicate(j) for j in ids):
            yield tuple(ids)
        elif any(predicate(j) for j in ids):
            for ch in children:
                yield from canon(ch,predicate)
    # Build all canonical secondary subsets, not merely those used by queries.
    def nodes(node):
        ids,children = node
        yield tuple(ids)
        for ch in children: yield from nodes(ch)
    for ids in nodes(starts):
        if ids in secondary: continue
        secondary[ids] = tree(sorted(ids,key=lambda j:(intervals[j][2],j)),d)
        for ends in nodes(secondary[ids]):
            key = ids,ends
            versions[key] = tuple(u for j in ends for u in groups[intervals[j][0]])
    assert sum(map(len,versions.values())) <= (d+1)**2*(len(M)+K)
    for t,col in enumerate(order):
        chosen = []
        for ids in canon(starts,lambda j:intervals[j][1]<=t):
            for ends in canon(secondary[ids],lambda j:intervals[j][2]>=t):
                chosen.append((ids,ends))
        assert len(chosen) <= (d*(b-1)+1)**2
        for key in chosen: uses[key].append(col)
    check_rectangles(M,versions,uses)


def main():
    rng=Random(29)
    cases=[]
    for q,p in product(range(1,4),repeat=2):
        for bits in product((0,1),repeat=q*p):
            cases.append(tuple(tuple(bits[i*p:(i+1)*p]) for i in range(q)))
    for _ in range(600):
        q,p=rng.randint(1,12),rng.randint(1,12)
        rows=[tuple(rng.randrange(2) for _ in range(p)) for _ in range(q)]
        if q>1 and rng.randrange(2): rows[-1]=rows[0]
        cases.append(tuple(rows))
    shifts=0
    for M in cases:
        q,p=len(M),len(M[0]); w=wiring(M); A=sum(w[2].values())
        b=rng.randint(2,4); d=1
        while b**d<q:d+=1
        if q<=3 and rng.randrange(2):d+=1
        N=b**d
        rowcost=0
        for shift in range(N):
            rc,cc=persistent(M,b,d,shift,w)
            rowcost+=rc;shifts+=1
            assert cc<=p*(2*d*(b-1)+1)
        assert rowcost<=N*((d+1)*q+2*d*A)
        range_tree(M,b,d)
    # Correlated mutual conflicts on the horizontal Ferrers example.
    for n,r in [(64,4),(125,5),(216,6),(512,8),(1000,10)]:
        h=n//(4*r)
        # For distances <=h, each sample avoids d positions with probability >=3/4.
        mass=sum((n-d+1)*comb(n-d,r)**2 for d in range(1,h+1))
        assert 16*mass>=9*sum(n-d+1 for d in range(1,h+1))*comb(n,r)**2
    print(f"PASS {len(cases)} matrices, {shifts} exact shifted partitions, "
          f"{len(cases)} weighted range-tree partitions, 5 Ferrers mass checks")

if __name__=='__main__':main()
