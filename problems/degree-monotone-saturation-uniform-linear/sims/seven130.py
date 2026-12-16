"""Finite cubic-block census and 7-saturation witnesses; Python 3 + NetworkX."""
from collections import defaultdict, Counter
from itertools import combinations, product
import networkx as nx

EXPECTED_GRAPHS = [1,1,2,6,10,29,14,12,7,8,4,3,1,1]
EXPECTED_STUBS = [3,4,6,7,2,0,0,0,0,0,0,0,0,0]
ROWS = {(1,1,2,0),(1,2,1,0),(1,3,0,0),(2,2,2,1),(2,3,1,1),
 (2,4,0,1),(3,3,0,2),(3,3,0,3),(3,3,2,2),(3,4,1,2),(3,5,0,2),
 (4,3,2,3),(4,4,0,4),(4,4,2,3),(4,5,1,3),(4,6,0,3),(5,5,0,5),(5,7,0,4)}


def longest(g, forbid=-1):
    n = len(g)
    adj = [list(g[i]) for i in range(n)]
    L = [[0]*n for _ in range(n)]
    def dfs(s,v,mask,k):
        L[s][v] = max(L[s][v],k)
        for w in adj[v]:
            if w != forbid and not (mask >> w & 1):
                dfs(s,w,mask | (1 << w),k+1)
    for i in range(n):
        if i != forbid:
            dfs(i,i,1 << i,1)
    return L


def gen():
    gs = [nx.empty_graph(1)]
    for n in range(1,15):
        yield gs
        if n == 14:
            break
        buckets = defaultdict(list)
        for g in gs:
            avail = [i for i in range(n) if g.degree(i) < 3]
            for k in range(1,min(3,len(avail))+1):
                for ns in combinations(avail,k):
                    h = g.copy()
                    h.add_node(n)
                    h.add_edges_from((n,i) for i in ns)
                    if max(map(max,longest(h))) >= 7:
                        continue
                    key = nx.weisfeiler_lehman_graph_hash(h,iterations=4)
                    if not any(nx.is_isomorphic(h,b) for b in buckets[key]):
                        buckets[key].append(h)
        gs = [g for b in buckets.values() for g in b]


def stub_rows(g):
    n = len(g)
    L = longest(g)
    La = [longest(g,i) for i in range(n)]
    c = [3-g.degree(i) for i in range(n)]
    choices = [range(min(2,6-max(l))+1) if z else [0] for l,z in zip(L,c)]
    for w in product(*choices):
        M = [max(w[i]+L[i][j] for i in range(n)) for j in range(n)]
        b = [m < 6 for m in M]
        if any(z == 0 and bb for z,bb in zip(c,b)):
            continue
        # All interior nonedges need a length-six endpoint path avoiding the other endpoint.
        if any(not (b[u] or b[v] or g.has_edge(u,v)
                    or max(w[i]+La[v][i][u] for i in range(n) if i != v)==6
                    or max(w[i]+La[u][i][v] for i in range(n) if i != u)==6)
               for u,v in combinations(range(n),2)):
            continue
        # Even without the paired-stub test, no all-interior (pure cubic) block survives.
        assert any(b), (g.edges(),w)
        # A paired stub needs an old prefix of length >=5 ending at its cubic endpoint,
        # on adding that low to a global anomalous maximum. A prefix starting there is too short.
        if any(w[i] == 2 and max((w[j]+L[j][i] for j in range(n) if j != i), default=0) < 5
               for i in range(n)):
            continue
        opts = [[(t,s) for t in range(z+1) for s in range(z-t+1)
                 if bool(t) == bb and ww == (2 if z-t-s else 1 if s else 0)]
                for z,bb,ww in zip(c,b,w)]
        for op in product(*opts):
            ts,ss = zip(*op)
            yield (n,sum(ts),sum(ss),g.number_of_edges()),ts,ss


def census():
    rows = set()
    for n,gs in enumerate(gen(),1):
        count = 0
        assert len(gs) == EXPECTED_GRAPHS[n-1]
        for g in gs:
            for row,ts,ss in stub_rows(g):
                h,t,s,e = row
                gg = 4*(e-h)+3*t+s-h
                ff = 36*(e-h)+25*t+9*s-13*h
                assert 12*gg >= 12*(t-1)+h-t
                if s == 0:
                    assert ff >= 0
                rows.add(row)
                count += 1
                if max(ts) <= 1:
                    # exact small list used in the one-anomaly argument
                    assert row in {(1,1,2,0),(2,2,2,1),(3,3,0,2),(3,3,2,2),(3,3,0,3),
                                   (4,3,2,3),(4,4,2,3),(4,4,0,4),(5,5,0,5)}
                if row == (4,3,2,3):
                    a, = [v for v in g if ts[v] == 0]
                    assert sorted(dict(g.degree()).values()) == [1,1,2,2]
                    assert g.degree(a) == 1 and ss[a] == 2 and all(ts[v] == 1 and ss[v] == 0 for v in g if v != a)
                if max(ts) <= 1 and row != (4,3,2,3):
                    assert all(ts)
                    assert max(dict(g.degree()).values()) <= 2
                    if h == e+1 and h >= 2:
                        ends = [v for v in g if g.degree(v) == 1]
                        assert len(ends) == 2 and all(ss[v] == 0 for v in g if v not in ends)
                        assert all(ss[v] == s//2 for v in ends)
        assert count == EXPECTED_STUBS[n-1], (n,count)
        print(n,len(gs),count)
    assert rows == ROWS
    print('cubic census PASS:',sum(EXPECTED_GRAPHS),'graphs;',sum(EXPECTED_STUBS),'stub assignments')


SEED_EDGES = [(0,5),(0,10),(0,12),(0,13),(1,3),(1,4),(1,8),(1,11),(2,6),(2,7),(2,9),(2,14),
 (3,4),(3,18),(4,5),(5,19),(6,7),(6,15),(7,8),(8,17),(9,10),(9,22),(10,11),(11,16),
 (12,13),(12,21),(13,14),(14,20),(15,16),(17,18),(19,20),(21,22)]


def adj(n,edges):
    a = [[] for _ in range(n)]
    assert len(set(edges)) == len(edges)
    for u,v in edges:
        assert 0 <= u < v < n
        a[u].append(v)
        a[v].append(u)
    return a


def path7(a,d):
    # Complete literal simple-path DFS, using actual recomputed degrees.
    def dfs(v,mask,k):
        if k == 7:
            return True
        return any(d[w] >= d[v] and not (mask >> w & 1) and dfs(w,mask | (1 << w),k+1)
                   for w in a[v])
    return any(dfs(i,1 << i,1) for i in range(len(a)))


def saturation(n,edges):
    a = adj(n,edges)
    d = list(map(len,a))
    assert not path7(a,d)
    count = 0
    for u,v in combinations(range(n),2):
        if v in a[u]:
            continue
        a[u].append(v); a[v].append(u); d[u]+=1; d[v]+=1
        assert path7(a,d), (n,u,v)
        a[u].pop(); a[v].pop(); d[u]-=1; d[v]-=1
        count += 1
    print('saturation PASS',n,len(edges),count)


def union(E,n,F):
    return E + [(u+n,v+n) for u,v in F]


def main():
    census()
    E = SEED_EDGES
    K = list(combinations(range(6),2))
    assert len(E) == 32
    a = adj(23,E)
    assert Counter(map(len,a)) == {4:3,3:12,2:8}
    assert all(sum(len(a[j]) == 2 for j in a[i]) == 1 for i in range(23) if len(a[i]) == 2)
    saturation(23,E)
    saturation(46,union(E,23,E))
    saturation(29,union(E,23,K))
    saturation(12,union(K,6,K))

if __name__ == '__main__':
    main()
