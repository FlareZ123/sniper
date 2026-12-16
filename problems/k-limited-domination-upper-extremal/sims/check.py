"""Independent exact tests for threshold-closure characterization.
Run with Python 3 and networkx. The algorithm itself uses only adjacency masks.
"""
from collections import deque
from itertools import combinations
import random
import networkx as nx


def masks(g):
    n = len(g)
    return [sum(1 << v for v in g[u]) for u in range(n)]


def feasible(a, w, k):
    full = (1 << len(a)) - 1
    return all((a[v] & (full ^ w)) != 0 if w >> v & 1
               else (a[v] & w).bit_count() <= k for v in range(len(a)))


def closure(a, s, k):
    """Synchronous least fixed point; independent of the queue implementation."""
    while True:
        t = s
        for v in range(len(a)):
            if not (s >> v & 1) and (a[v] & s).bit_count() > k:
                t |= 1 << v
        if t == s:
            return s
        s = t


def closure_queue(a, s, k):
    n = len(a)
    c = [0] * n
    q = deque(v for v in range(n) if s >> v & 1)
    while q:
        v = q.popleft()
        z = a[v] & ~s
        while z:
            bit = z & -z
            z ^= bit
            u = bit.bit_length() - 1
            c[u] += 1
            if c[u] == k + 1:
                s |= bit
                q.append(u)
    return s


def exact_gamma(g):
    a = masks(g)
    full = (1 << len(a)) - 1
    return min(d.bit_count() for d in range(1, full + 1)
               if all((d >> v & 1) or (a[v] & d) for v in range(len(a))))


def test(g, all_t=True):
    a = masks(g)
    n = len(a)
    full = (1 << n) - 1
    tests = 0
    for k in range(1, max(x.bit_count() for x in a)):
        true_max = max(w.bit_count() for w in range(full + 1) if feasible(a,w,k))
        for t in (range(0,n+1) if all_t else [k+1]):
            found = False
            for ss in combinations(range(n),t):
                seed = sum(1 << v for v in ss)
                w = closure(a, seed, k)
                assert w == closure_queue(a, seed, k)
                assert (w & seed) == seed
                if all(a[v] & (full ^ w) for v in range(n) if w >> v & 1):
                    assert feasible(a,w,k)
                    found = True
                    break
            assert found == (true_max >= t), (g.edges(),k,t,true_max)
            tests += 1
    return tests


def hardness_instance(h, s, r=1):
    n0 = len(h)
    p = s+1
    g = nx.disjoint_union(h,nx.complete_graph(p))
    old = len(g)
    g.add_nodes_from(range(old,old+r))
    for u in range(old,old+r):
        g.add_edges_from((u,v) for v in range(u))
    t = s+2
    k = len(g)-t
    return g,k,t


def check_reduction(h,s,r=1):
    g,k,t = hardness_instance(h,s,r)
    a = masks(g)
    assert min(x.bit_count() for x in a) <= k < max(x.bit_count() for x in a)
    n = len(a); full = (1 << n)-1
    found = any(feasible(a,full ^ sum(1<<v for v in D),k)
                for j in range(1,t) for D in combinations(range(n),j))
    assert found == (exact_gamma(h)<=s)


def main():
    atlas = [g for g in nx.graph_atlas_g() if len(g)>=3 and nx.is_connected(g)]
    at = sum(test(g) for g in atlas)
    rng = random.Random(351113)
    rand = []
    for n in range(8,14):
        for _ in range(25):
            g = nx.gnp_random_graph(n,rng.uniform(.12,.95),seed=rng.randrange(2**32))
            if nx.is_connected(g): rand.append(g)
    rt = sum(test(g,False) for g in rand)
    htests=0
    for h in nx.graph_atlas_g():
        if not 2<=len(h)<=6: continue
        for s in range(1,len(h)):
            for r in (1,2):
                check_reduction(h,s,r); htests+=1
    # W=K3, D=K6, two D vertices adjacent to each W vertex, k=1.
    g=nx.disjoint_union(nx.complete_graph(3),nx.complete_graph(6))
    for i in range(3):
        for j in (3+2*i,4+2*i):g.add_edge(i,j)
    a=masks(g)
    assert feasible(a,7,1)
    assert not any(feasible(a,(1<<u)|(1<<v),1) for u,v in combinations(range(9),2))
    assert closure(a,3,1)==7
    print(f'{len(atlas)} connected atlas graphs; {at} exact (k,t) tests')
    print(f'{len(rand)} random connected graphs; {rt} endpoint tests')
    print(f'{htests} exact hardness-reduction checks; K3/K6 witness passed')


if __name__ == '__main__': main()
