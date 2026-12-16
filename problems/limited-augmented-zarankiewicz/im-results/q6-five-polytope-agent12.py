"""Solver-free exact replay of the width-five closed formula (Python 3 stdlib)."""
from itertools import combinations, permutations, product
from fractions import Fraction as Q
from pathlib import Path
from collections import Counter
import json
from math import gcd

C = tuple(range(5))
TRIPLES = tuple(map(frozenset, combinations(C, 3)))
SUPPORTS = tuple(frozenset(s) for k in range(1, 6) for s in combinations(C, k))
G = tuple(p for p in permutations(C) if p[4] == 4 and
          {frozenset(p[c] for c in (0, 3)), frozenset(p[c] for c in (1, 2))}
          == {frozenset((0, 3)), frozenset((1, 2))})
BREAKS = (Q(0), Q(2, 3), Q(1), Q(10, 9), Q(9, 8))

def unmask(m):
    assert 0 < m < 32
    return frozenset(c for c in C if (m >> c) & 1)

def model(h):
    H = {t for i, t in enumerate(TRIPLES) if (h >> i) & 1}
    ss = [s for s in SUPPORTS if all(frozenset(t) in H for t in combinations(s, 3))]
    rows = [(s, b) for s in ss for b in sorted(s)]
    ports = [(s, c) for s in ss if len(s) > 1 for c in sorted(s)]
    def admissible(u, v):
        s, c = u; t, d = v
        if s == t or (c != d and d in s and c in t): return False
        return not any(c == d or frozenset((c, d, l)) in H for l in (s & t) - {c, d})
    return rows, ports, admissible

def expected_prices():
    out = {tuple([Q(9, 8)] * 4 + [Q(1)])}
    for i in range(4):
        out.add(tuple(Q(2, 3) if j == i else Q(2) for j in C))
        out.add(tuple(Q(13, 12) if j == i else Q(7, 6) for j in C))
    for B in ((0, 3), (1, 2)):
        out.add(tuple(Q(3, 2) if j in B else Q(1) for j in C))
        out.add(tuple(Q(23, 20) if j in B else Q(11, 10) for j in C))
    return out

def price_check(facets):
    rows, ports, ok = model(235)
    found = set(); row_checks = edge_checks = 0
    for D, zs in facets:
        assert D > 0 and len(zs) == 5 + len(ports) and min(zs) >= 0
        a = tuple(Q(z, D) for z in zs[:5]); assert a not in found; found.add(a)
        y = dict(zip(ports, zs[5:]))
        for s, b in rows:
            assert sum(y[s, c] for c in s - {b}) <= zs[b]; row_checks += 1
        for u, v in combinations(ports, 2):
            if ok(u, v):
                assert y[u] + y[v] >= D; edge_checks += 1
    assert found == expected_prices()
    return row_checks, edge_checks

def module_check(M):
    h, D, counts, n, rows, edges = M
    allowed, ports, ok = model(h); allowed = set(allowed); ports = set(ports)
    assert D > 0 and len(counts) == 5 and min(counts) >= 0 and n >= 0
    used = Counter(); demand = Counter(); bs = Counter()
    grids = [set(t) for t in combinations(C, 2)]
    cells = {}; all_ports = set()
    for mask, b, count in rows:
        s = unmask(mask); assert (s, b) in allowed and count > 0
        bs[b] += count
        for c in s - {b}: demand[s, c] += count
        for _ in range(count):
            i = len(grids); grids.append(set(s))
            for c in s - {b}:
                cells.setdefault((s, c), []).append((i, c)); all_ports.add((i, c))
    assert sum(bs.values()) == D and [bs[c] for c in C] == counts
    pairs = []
    for sm, c, tm, d, count in edges:
        u, v = (unmask(sm), c), (unmask(tm), d)
        assert count > 0 and u in ports and v in ports and ok(u, v)
        used[u] += count; used[v] += count
        for _ in range(count): pairs.append((cells[u].pop(), cells[v].pop()))
    assert len(pairs) == n and used == demand and all(not v for v in cells.values())
    assert {q for pair in pairs for q in pair} == all_ports and 2*n == len(all_ports)
    # Literal grid check against every occupied support, including all 10 special rows.
    for (i,c),(j,d) in pairs:
        assert i != j
        assert c == d or not(d in grids[i] and c in grids[j])
        for k,r in enumerate(grids):
            if k not in (i,j) and c in r and d in r:
                assert not ((grids[i] & grids[j] & r) - {c,d})
    return tuple(Q(v,D) for v in counts)+(Q(n,D),)

def m_opts(t): return (Q(1),(6-3*t)/4,14-12*t)
def l_opts(t): return (Q(0),2*t-2,20*t-22)
def s_opts(t): return (Q(0),8*t-8)
def MLS(t): return min(m_opts(t)), max(l_opts(t)), max(s_opts(t))

def cell_vertices(lo1,hi1,lo2,hi2,S):
    cand = set(product((lo1,hi1),(lo2,hi2)))
    cand |= {(a,s-a) for a,s in product((lo1,hi1),(S,Q(1)))}
    cand |= {(s-b,b) for b,s in product((lo2,hi2),(S,Q(1)))}
    return {(a,b) for a,b in cand if lo1<=a<=hi1 and lo2<=b<=hi2 and S<=a+b<=1}

def slicepts(t):
    M,L,S=MLS(t);P=set()
    for lo1,hi1 in ((L,M),(M,Q(1))):
        for lo2,hi2 in ((L,M),(M,Q(1))):
            for a,b in cell_vertices(lo1,hi1,lo2,hi2,S):
                for x,y in product((max(0,a-M),min(a,M)),(max(0,b-M),min(b,M))):
                    P.add((x,y,b-y,a-x,1-a-b,t))
    return P

def orbit(v):
    return {tuple(v[p[i]] for i in C)+(v[5],) for p in G}

def breakpoint_check():
    assert BREAKS == (Q(0),Q(2,3),Q(1),Q(10,9),Q(9,8))
    assert [MLS(t) for t in BREAKS] == [(1,0,0),(1,0,0),(Q(3,4),0,0),(Q(2,3),Q(2,9),Q(8,9)),(Q(1,2),Q(1,2),1)]
    for t in BREAKS:
        M,L,S = MLS(t)
        assert 0 <= L <= M <= 1 and 2*M >= 1 and 0 <= S <= 1
    for u,v in zip(BREAKS,BREAKS[1:]):
        for opt,choose in ((m_opts,min),(l_opts,max),(s_opts,max)):
            a,b=opt(u),opt(v)
            assert any(x==choose(a) and y==choose(b) for x,y in zip(a,b))
        M,L,S=MLS(u);m,l,s=MLS(v)
        xs=list(product((L,M,Q(1)),repeat=2));ys=list(product((l,m,Q(1)),repeat=2))
        # Every sum-vs-endpoint-pair comparison is affine on this interval
        # and cannot reverse sign in its relative interior.
        for (a,b),(c,d) in zip(xs,ys):
            assert (S-a-b)*(s-c-d)>=0 and (1-a-b)*(1-c-d)>=0

def determinant(M):
    # Independent fraction-free Bareiss enumeration of all rank-five active sets.
    a=[list(r) for r in M];d=1;sgn=1;n=len(a)
    for i in range(n-1):
        k=next((k for k in range(i,n) if a[k][i]),None)
        if k is None:return 0
        if k!=i:a[k],a[i]=a[i],a[k];sgn=-sgn
        p=a[i][i]
        for j in range(i+1,n):
            for k in range(i+1,n):
                z=a[j][k]*p-a[j][i]*a[i][k];assert z%d==0;a[j][k]=z//d
            a[j][i]=0
        d=p
    return sgn*a[-1][-1]

def active_vertices(facets):
    M=[[-int(i==j) for i in range(5)] for j in range(4)]+[[1,1,1,1,0],[0,0,0,0,-1]]
    B=[0]*4+[1,0]
    for d,z in facets:
        a=z[:5];M.append([a[4]-a[j] for j in range(4)]+[d]);B.append(a[4])
    V=set();counts=[0,0,0]
    for I in combinations(range(len(M)),5):
        A=[M[i] for i in I];b=[B[i] for i in I];d=determinant(A)
        if d==0:counts[0]+=1;continue
        w=[determinant([[b[i] if j==k else x for j,x in enumerate(r)] for i,r in enumerate(A)]) for k in range(5)]
        if d<0:d=-d;w=[-x for x in w]
        assert all(sum(x*y for x,y in zip(r,w))==d*z for r,z in zip(A,b))
        if not all(sum(x*y for x,y in zip(r,w))<=d*z for r,z in zip(M,B)):
            counts[1]+=1;continue
        counts[2]+=1
        p=tuple(Q(x,d) for x in w[:4]);V.add(p+(1-sum(p),Q(w[4],d)))
    assert counts==[5506,5782,340] and len(V)==46
    return V,counts

def main():
    data=json.loads(Path(__file__).with_suffix('.json').read_text())
    rows,edges=price_check(data['facets'])
    assert (rows,edges)==(611,5811)
    assert len(G)==8
    H={t for i,t in enumerate(TRIPLES) if (235>>i)&1}
    for p in G:assert {frozenset(p[c] for c in t) for t in H}==H
    breakpoint_check()
    points=set();base=set();counts=0
    for M in data['modules']:
        v=module_check(M);counts+=1
        if M[0]==235:points|=orbit(v)
        else:assert M[0]==236;base.add(v)
    assert base=={tuple(Q(i==j) for i in C)+(Q(1),) for j in C}
    sl=[slicepts(t) for t in BREAKS]
    assert [len(S) for S in sl]==[5,5,17,24,4]
    assert points==set().union(*sl)
    V,stats=active_vertices(data['facets']);assert V<=points
    print(f'13 prices: {rows} row and {edges} edge inequalities')
    print(f'17 integer modules: 12 exceptional orbit representatives covering {len(points)} endpoint lifts; 5 unit baseline modules')
    print(f'4 intervals: all affine branch/no-crossing checks; 11628 active sets: {stats}, {len(V)} exact vertices; PASS')

if __name__=='__main__':main()
