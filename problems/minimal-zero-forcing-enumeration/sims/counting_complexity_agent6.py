"""Finite diagnostics for the analytic counting reductions (Agent 6)."""
from itertools import combinations, product
from collections import Counter


def one(x):
    return x != 0 and x & (x - 1) == 0


def bits(x):
    while x:
        y = x & -x
        yield y.bit_length() - 1
        x -= y


def stops_and_hits(rows, n, expected):
    expected = set(expected)
    assert all(f and not any(one(f & r) for r in rows) for f in expected)
    assert not any(a != b and a & b == a for a in expected for b in expected)
    nh = ns = 0
    hs = []
    for mask in range(1 << n):
        if mask and not any(one(mask & r) for r in rows):
            ns += 1
            assert any(mask & f == f for f in expected)
        if all(mask & f for f in expected):
            if all(any(mask & f == 1 << v for f in expected) for v in bits(mask)):
                hs.append(mask)
                nh += 1
    return ns, hs


def symmetric_rows(n, edges):
    adj = [0] * (3 * n)
    def add(a, b):
        adj[a] |= 1 << b
        adj[b] |= 1 << a
    for i in range(n):
        a, b, e = 3*i, 3*i+1, 3*i+2
        add(a, a)
        add(a, e)
        add(b, e)
    for i, j in edges:
        for a in (3*i, 3*i+1):
            for b in (3*j, 3*j+1):
                add(a, b)
    return adj


def mincovers(n, edges):
    out = Counter()
    fs = [(1 << a) | (1 << b) for a, b in edges]
    for s in range(1 << n):
        if all(s & f for f in fs) and all(any(s & f == 1 << v for f in fs) for v in bits(s)):
            out[s.bit_count()] += 1
    return out


def symmetric_census():
    graphs = masks = total_hits = 0
    for n in range(1, 5):
        all_edges = list(combinations(range(n), 2))
        for code in range(1 << len(all_edges)):
            edges = [e for k, e in enumerate(all_edges) if code >> k & 1]
            rows = symmetric_rows(n, edges)
            fs = [(3 << (3*a)) | (3 << (3*b)) for a, b in edges]
            _, hits = stops_and_hits(rows, 3*n, fs)
            actual = Counter(s.bit_count() for s in hits)
            assert actual == Counter({k: v * 2**k for k, v in mincovers(n, edges).items()})
            graphs += 1
            masks += 1 << (3*n)
            total_hits += len(hits)
    return graphs, masks, total_hits


def count_graph_minimal(adj, skew=False):
    n = len(adj)
    full = (1 << n)-1
    force = bytearray(1 << n)
    for s in range(1 << n):
        b = s
        while True:
            w = full ^ b
            t = b
            for u in range(n) if skew else bits(b):
                x = adj[u] & w
                if one(x):
                    t |= x
            if t == b:
                break
            b = t
        force[s] = b == full
    out = Counter()
    for s, good in enumerate(force):
        if good and all(not force[s ^ (1 << u)] for u in bits(s)):
            out[s.bit_count()] += 1
    return out


def bipartite_graph(rows, twins=1):
    r = len(rows)
    adj = [0] * ((twins+1)*r)
    for i, mask in enumerate(rows):
        for t in range(twins):
            u = r + twins*i+t
            adj[u] = mask
            for c in bits(mask):
                adj[c] |= 1 << u
    return adj


def sat_count_test(n, clauses, split):
    # Compressed rail model: a selected rail contributes two private columns
    # to its clause, but a single root to its variable row.
    X = 2*n
    nextv = X+1
    # Each row is a multiset in the compressed Boolean block variables.
    rows = [(X, 2*i, 2*i+1) for i in range(n)]
    selector = []
    def rail(l):
        return 2*(abs(l)-1)+(l<0)
    for clause in clauses:
        rr = [rail(l) for l in clause]
        if split and len(rr)==2:
            p, q = nextv, nextv+1
            nextv += 2
            rows += [(rr[0], rr[0], p), (rr[1], rr[1], q), (X,p,q)]
            selector.append((rr[0],p,rr[1],q))
        else:
            rows.append((X,*[r for r in rr for _ in range(2)]))
    def isstop(mask):
        return all(sum(mask>>i&1 for i in row)!=1 for row in rows)
    solutions = []
    expected = [3 << (2*i) for i in range(n)]
    for a in range(1 << n):
        # a_i=0 means positive rail selected, a_i=1 negative.
        sel = sum(1 << (2*i+(a>>i&1)) for i in range(n))
        if all(any(sel >> rail(l) & 1 for l in c) for c in clauses):
            solutions.append(a)
            choices = [[u for r,u in ((r0,p),(r1,q)) if sel>>r&1] for r0,p,r1,q in selector]
            for pick in product(*choices):
                expected.append(sel | 1<<X | sum(1<<u for u in pick))
    assert all((a^b).bit_count() >= 2 for a,b in combinations(solutions,2))
    assert all(isstop(s) for s in expected)
    assert not any(a!=b and a&b==a for a in expected for b in expected)
    q, x = 3, 5
    total = min_total = nm = 0
    for mask in range(1<<nextv):
        if mask and isstop(mask):
            assert any(mask & f == f for f in expected)
        if all(mask & f for f in expected) and all(any(mask & f == 1<<v for f in expected) for v in bits(mask)):
            nm += 1
            wt = q**((mask & ((1<<X)-1)).bit_count()) * (x if mask>>X&1 else 1)
            total += wt
            if mask.bit_count()==n:
                min_total += wt
            assert n <= mask.bit_count() <= n+1+int(split)
    s = len(solutions)
    assert total == q**n*(2**n+(x+len(selector)-1)*s)
    assert min_total == q**n*(2**n-s)
    return (1<<nextv),nm


def tree_cut_test(m, tail):
    # X path plus m marked terminal leaves.
    n = m+tail
    edges = [(i,i+1) for i in range(n-1)]+[(i,n+i) for i in range(m)]
    marked = set(range(n,n+m))
    weights = [2+(k*7)%5 for k in range(len(edges))]
    adj = [[] for _ in range(n+m)]
    for k,(a,b) in enumerate(edges):
        adj[a].append((b,k)); adj[b].append((a,k))
    def dp(v,p):
        a = [int(v not in marked),int(v in marked)]
        for u,k in adj[v]:
            if u==p: continue
            b=dp(u,v); c=[0,0]
            for i in (0,1):
                for j in (0,1):
                    if i+j<=1: c[i+j]+=a[i]*b[j]
                c[i]+=weights[k]*a[i]*b[1]
            a=c
        return a
    brute=0
    for cut in combinations(range(len(edges)),m-1):
        cut=set(cut); unseen=set(range(n+m)); good=True
        while unseen:
            comp={unseen.pop()}; stack=list(comp)
            while stack:
                v=stack.pop()
                for u,k in adj[v]:
                    if k not in cut and u in unseen:
                        unseen.remove(u);comp.add(u);stack.append(u)
            if len(comp&marked)!=1:good=False;break
        if good:
            w=1
            for k in cut:w*=weights[k]
            brute+=w
    assert dp(0,-1)[1]==brute
    return brute


def main():
    print('symmetric census graphs/masks/minimal transversals:',symmetric_census())
    rows=symmetric_rows(2,[(0,1)])
    assert count_graph_minimal(bipartite_graph(rows),True)==Counter({2:16})
    assert count_graph_minimal(bipartite_graph(rows,2),False)==Counter({8:512})
    print('exact graph counts: skew 16 of size 2; ordinary 512 of size 8')
    cases=masks=hits=0
    # Equality guarantees distance >=2. Unit clauses force the third variable.
    for n in (2,3):
        base=[(-1,2),(1,-2)]+([(3,)] if n==3 else [])
        options=[(1,),(-1,),(1,2),(-1,-2)]
        for ext in range(16):
            clauses=base+[c for j,c in enumerate(options) if ext>>j&1]
            for split in (False,True):
                a,b=sat_count_test(n,clauses,split)
                cases+=1;masks+=a;hits+=b
    print('SAT compressed cases/masks/minimal hits:',cases,masks,hits)
    for m in range(1,7):
        for tail in (0,1,2):
            tree_cut_test(m,tail)
    print('weighted tree cut cases: 18 PASS')


if __name__=='__main__':main()
