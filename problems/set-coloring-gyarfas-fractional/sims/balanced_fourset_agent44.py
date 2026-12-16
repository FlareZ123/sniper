"""Construct an equitable choice of one perfect matching per 4-set.
Standard library only. Inductive proof in near-maximal-deficiency manuscript.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb
import sys

sys.setrecursionlimit(100000)


def three_edge_color(left, right, edges):
    """Proper 3-edge-coloring of a bipartite multigraph of max degree 3."""
    count = max(left, right)
    edges = list(edges)
    real = len(edges)
    dl, dr = [0]*count, [0]*count
    for u,v in edges:
        dl[u] += 1
        dr[v] += 1
    assert max(dl+dr, default=0) <= 3
    ls = [u for u in range(count) for _ in range(3-dl[u])]
    rs = [v for v in range(count) for _ in range(3-dr[v])]
    assert len(ls) == len(rs)
    edges.extend(zip(ls, rs))
    adj = [dict() for _ in range(count)]
    for i,(u,v) in enumerate(edges):
        adj[u].setdefault(v, []).append(i)
    colors = [-1]*len(edges)
    for c in range(3):
        match = [-1]*count
        def augment(u, seen):
            for v, ids in adj[u].items():
                if ids and v not in seen:
                    seen.add(v)
                    if match[v] < 0 or augment(match[v], seen):
                        match[v] = u
                        return True
            return False
        for u in range(count):
            assert augment(u, set())
        for v,u in enumerate(match):
            colors[adj[u][v].pop()] = c
    assert all(c >= 0 for c in colors)
    return colors[:real]


def canon(e, f):
    return tuple(sorted((tuple(sorted(e)),tuple(sorted(f)))))


def extend(n, assignment):
    triples = list(combinations(range(n), 3))
    pairs = list(combinations(range(n), 2))
    right = {b:i for i,b in enumerate(triples+pairs)}
    edges, records = [], []
    left_count = 0
    for x in range(n):
        tr = [T for T in triples if x in T]
        pa = [P for P in pairs if x in P]
        groups = [tr[i:i+3] for i in range(0,len(tr)-len(tr)%3,3)]
        groups += [pa[i:i+3] for i in range(0,len(pa)-len(pa)%3,3)]
        rest = tr[len(tr)-len(tr)%3:] + pa[len(pa)-len(pa)%3:]
        assert len(rest) <= 3
        if rest: groups.append(rest)
        for group in groups:
            for b in group:
                edges.append((left_count,right[b]))
                records.append((b,x))
            left_count += 1
    cols = three_edge_color(left_count,len(right),edges)
    lab = {}
    for (b,x),c in zip(records,cols):
        lab[b,x] = (c+1)%3 if n%3 == 0 and len(b)==2 else c
    A, M = defaultdict(Counter), defaultdict(Counter)
    for (b,x),c in lab.items():
        (A if len(b)==3 else M)[x][c] += 1
    beta = {}
    k = n//3
    for x in range(n):
        if n%3==0:
            alpha = next(c for c in range(3) if A[x][c] == (comb(n-1,2)-1)//3+1)
            beta[x] = next(c for c in range(3) if c!=alpha and M[x][c]==k)
            assert M[x][alpha]==k
        elif n%3==2:
            beta[x] = next(c for c in range(3) if M[x][c]==k+1)
        else:
            beta[x] = x%3
    out = dict(assignment)
    def add(block, e, f):
        B = tuple(sorted(block))
        assert B not in out
        assert sorted(e+f) == list(B)
        out[B] = canon(e,f)
    for T in triples:
        assert {lab[T,x] for x in T} == {0,1,2}
        for x in T:
            a = n+lab[T,x]
            add(T+(a,), (x,a),tuple(y for y in T if y!=x))
    for P in pairs:
        x,y = P
        i,j = lab[P,x],lab[P,y]
        assert i!=j
        z=3-i-j
        a,b,c=n+i,n+j,n+z
        add(P+(a,b),P,(a,b))
        add(P+(a,c),(x,c),(y,a))
        add(P+(b,c),(x,b),(y,c))
    for x in range(n):
        a=n+beta[x]
        add((x,n,n+1,n+2),(x,a),tuple(y for y in range(n,n+3) if y!=a))
    return out


def check(n, assignment):
    assert len(assignment)==comb(n,4)
    deg=Counter(e for matching in assignment.values() for e in matching)
    D=comb(n-2,2)
    lo, rem=divmod(D,3)
    counts=Counter(deg[e] for e in combinations(range(n),2))
    assert all(x in (lo,lo+(rem>0)) for x in counts), (n,counts)
    assert sum(deg.values())==2*comb(n,4)
    print(n, '4-sets=',len(assignment),'degree histogram=',dict(sorted(counts.items())))


def main():
    # No blocks at n=2 or 3; arbitrary matching on the unique block at n=4.
    for n, a in [(2,{}),(3,{}),(4,{(0,1,2,3):((0,1),(2,3))})]:
        while n<=28:
            check(n,a)
            if n+3>28: break
            a=extend(n,a)
            n+=3
    print('PASS all n=2..28')

if __name__=='__main__':
    main()
