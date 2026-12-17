"""Exact midpoint certificate / endpoint SAT diagnostic for original vertices."""
import collections
import itertools
import random
import networkx as nx

def sat(cnf):
    """Clauses (positive-bitmask, negative-bitmask). Return bit assignment or None."""
    def go(cs, val):
        while True:
            if not cs:
                return val
            if any(not (p | n) for p, n in cs):
                return None
            unit = next(((p, n) for p, n in cs if (p | n) & ((p | n)-1) == 0), None)
            if unit is None:
                break
            p, n = unit
            b = p | n
            val |= p
            cs = [(x & ~b, y & ~b) for x, y in cs if not ((x & p) | (y & n))]
        p, n = min(cs, key=lambda x: (x[0] | x[1]).bit_count())
        b = (p | n) & -(p | n)
        for value in (bool(p & b), not bool(p & b)):
            nxt = [(x & ~b, y & ~b) for x, y in cs if not ((x if value else y) & b)]
            v = go(nxt, val | (b if value else 0))
            if v is not None:
                return v
        return None
    return go(cnf, 0)

def cotree(g, parents):
    return sorted(set(tuple(sorted(e)) for e in g.edges) -
                  set(tuple(sorted((v, p))) for v, p in parents.items()))

def code(d, h, marks, x):
    return tuple(d[s][x] - h[x] for s in sorted(marks))

def check(g, r, b, parents, d):
    h = d[r]
    cot = cotree(g, parents)
    # Twice the midpoint code is 2*min(endpoint distances)+1-2*h;
    # remove common +1 and divide by 2.
    mcode = { (d[b][x]-h[x], *(min(d[u][x], d[v][x])-h[x] for u,v in cot))
              for x in g }
    assert len(mcode) == len(g), (list(g.edges), r, b, parents)
    buckets = collections.defaultdict(list)
    for v in g:
        buckets[d[b][v]-h[v]].append(v)
    cnf = []
    for vertices in buckets.values():
        for x, y in itertools.combinations(vertices, 2):
            diff = {s for s in g if d[s][x]-h[x] != d[s][y]-h[y]}
            p = n = 0
            for i, (u,v) in enumerate(cot):
                if u in diff and v in diff:
                    break
                if u in diff:
                    p |= 1 << i
                if v in diff:
                    n |= 1 << i
            else:
                cnf.append((p,n))
    val = sat(cnf)
    if val is None:
        # A true explicit endpoint obstruction would be a research result,
        # not a failure of the midpoint theorem. Preserve exact instance.
        print("ENDPOINT UNSAT", list(g.edges), r, b, parents, cot, cnf, flush=True)
        return False
    marks = {r,b} | {u if val >> i & 1 else v for i,(u,v) in enumerate(cot)}
    assert len({code(d,h,marks,x) for x in g}) == len(g)
    return True

def obstruction():
    g = nx.Graph([(0,1),(0,3),(0,5),(1,2),(2,3),(3,4),(4,5)])
    assert nx.is_biconnected(g) and nx.is_bipartite(g)
    r,b = 1,4
    parents = {0:1,2:1,3:2,4:3,5:0}
    d = dict(nx.all_pairs_shortest_path_length(g))
    h = d[r]
    assert cotree(g, parents) == [(0,3),(4,5)]
    assert h[4] > h[3] and h[0] == h[2] == h[3]-1
    assert len({(d[b][x]-h[x],min(d[0][x],d[3][x])-h[x]) for x in g}) == len(g)
    assert code(d,h,{r,b,0},3) == code(d,h,{r,b,0},5)
    assert code(d,h,{r,b,3},0) == code(d,h,{r,b,3},2)
    assert len({code(d,h,{r,b,0,5},x) for x in g}) == len(g)
    assert len({code(d,h,{r,b,3,5},x) for x in g}) == len(g)
    # Confirm the geometric midpoint formula by actual distances on a uniform 2-subdivision.
    gg = nx.Graph()
    for u,v in g.edges:
        m = ('m',*sorted((u,v)))
        gg.add_edges_from([(u,m),(m,v)])
    for x in g:
        assert nx.shortest_path_length(gg,x,('m',0,3)) == 1+2*min(d[0][x],d[3][x])
    print("SIX-VERTEX OBSTRUCTION PASS", flush=True)

def atlas():
    counts = collections.Counter()
    failures = 0
    for g in nx.graph_atlas_g():
        if len(g)<3 or not nx.is_biconnected(g):
            continue
        d = dict(nx.all_pairs_shortest_path_length(g))
        for r in g:
            h = d[r]
            vs = [v for v in g if v != r]
            opts = [[p for p in g[v] if h[p] == h[v]-1] for v in vs]
            for ch in itertools.product(*opts):
                parents = dict(zip(vs,ch))
                for b in vs:
                    failures += not check(g,r,b,parents,d)
                    counts[len(g)] += 1
    assert sum(counts.values()) == 118009, counts
    print("ATLAS MIDPOINT PASS", dict(sorted(counts.items())), "endpoint unsat", failures, flush=True)
    return failures

def seeded(n_attempts=20000):
    rng = random.Random(571206)
    counts = collections.Counter()
    failures = 0
    for t in range(n_attempts):
        n = rng.randrange(8,24)
        g = nx.Graph()
        g.add_nodes_from(range(n))
        if t % 2:
            a = rng.randrange(2,n-1)
            p = rng.uniform(.15,.55)
            for u in range(a):
                for v in range(a,n):
                    if rng.random() < p:
                        g.add_edge(u,v)
        else:
            cyc = rng.randrange(3,n+1)
            g.add_edges_from((i,(i+1)%cyc) for i in range(cyc))
            i = cyc
            while i < n:
                x,y = rng.sample(range(i),2)
                m = rng.randrange(1,min(4,n-i)+1)
                path = [x,*range(i,i+m),y]
                g.add_edges_from(zip(path,path[1:]))
                i += m
            for _ in range(rng.randrange(8)):
                g.add_edge(*rng.sample(range(n),2))
        if not nx.is_biconnected(g):
            continue
        d = dict(nx.all_pairs_shortest_path_length(g))
        for _ in range(3):
            r,b = rng.sample(range(n),2)
            h = d[r]
            parents = {v:rng.choice([p for p in g[v] if h[p]==h[v]-1]) for v in g if v!=r}
            failures += not check(g,r,b,parents,d)
            counts[nx.is_bipartite(g)] += 1
    print("SEEDED MIDPOINT PASS", dict(counts), "endpoint unsat", failures, flush=True)
    return failures

if __name__ == '__main__':
    obstruction()
    nf = atlas() + seeded()
    print("Exact midpoint checks passed; endpoint UNSAT instances:", nf, flush=True)
