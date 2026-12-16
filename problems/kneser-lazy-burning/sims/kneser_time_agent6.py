#!/usr/bin/env python3
"""Independent exact synchronous replay: Kneser perfect partitions.

No finite case is a premise of the general theorem.  Seeds use either the
Agent29 paths or the Agent6 stars.  The partition generator picks the unique
block containing the smallest remaining ground element, hence no duplicates.
"""
from itertools import combinations, product


def seed_sets(k, r, star):
    n = k*r
    groups = [tuple(range(i*r, (i+1)*r)) for i in range(k)]
    def word(a, j=None, b=None):
        return sum(1 << groups[i][b if i == j else a] for i in range(k))
    T = {word(a) for a in range(r-1)}
    T |= {word(a, j, r-1 if star else a+1)
          for a in range(r-1) for j in range(1,k)}
    B = set()
    for i in range(k-1):
        j = i if not star else i+1
        omit = i+1 if not star else 0
        B.add(sum(1 << groups[h][0] for h in range(k) if h != omit)
              | (1 << groups[j][1]))
    assert len(T) == (r-1)*k and len(B) == k-1 and not T & B
    return T, B


def hypergraph(k, r):
    n = k*r
    V = [sum(1 << i for i in C) for C in combinations(range(n),k)]
    index = {x:i for i,x in enumerate(V)}
    def edges(U):
        if not U:
            yield 0
            return
        x = U & -U
        rest = [i for i in range(n) if (U^x) >> i & 1]
        for C in combinations(rest, k-1):
            v = x | sum(1<<i for i in C)
            for e in edges(U^v):
                yield (1<<index[v]) | e
    E = list(edges((1<<n)-1))
    return V, index, E


def closure(E, S):
    # All additions use only the burned set at the previous round.
    t = 0
    while True:
        Y = S
        for e in E:
            x = e & ~S
            if x and x & (x-1) == 0:
                Y |= x
        if S == Y:
            return S, t
        S = Y
        t += 1


def clog(x, b):
    q, t = 1, 0
    while q < x:
        q *= b
        t += 1
    return t


def bound(k, r):
    if k == 1:
        return 1, 1
    # transversal initialization: 3 rounds; subsequent factor-r-1
    # amplification: two rounds.  Transfer stars: four rounds.
    # arbitrary deviations: ceil(log_{r-1}(k-ceil(k/r))).
    tr = 3 + 2*clog(k-1,r-1)
    all_ = tr + 4 + clog(k-(k+r-1)//r,r-1)
    return tr, all_


def check_witness(r, m, target):
    """Check the general two-round amplification construction literally.

    Baseline is 0, target has length <=(r-1)m, and every entry is nonzero.
    We assign distinct pivots within each chunk of at most r-1 positions.
    The witness rows b != 0 have at most m deviations to each other symbol.
    """
    L = len(target)
    assert L <= (r-1)*m
    rows = [[] for _ in range(r)]
    for j,c in enumerate(target):
        p = j%(r-1)+1
        perm = list(range(r))
        if p == c:
            perm[0],perm[c] = c,0
        else:
            perm[0],perm[c],perm[p] = c,p,0
        assert sorted(perm)==list(range(r)) and perm[0]==c
        for b in range(r):
            rows[b].append(perm[b])
    for b in range(1,r):
        assert all(rows[b].count(d)<=m for d in range(r) if d!=b)
    # One-step witness for each helper: in each coordinate swap its
    # baseline and its exception; every other row changes at most m times.
    for b in range(1,r):
        aux = [[] for _ in range(r)]
        for c in rows[b]:
            perm=list(range(r));perm[b],perm[c]=c,b
            for d in range(r):aux[d].append(perm[d])
        for d in range(r):
            if d!=b:
                assert sum(x!=d for x in aux[d])<=m


def main():
    n_cases = n_vertices = n_edges = 0
    cases = [(1,r) for r in range(3,10)] + [(k,3) for k in range(2,6)] + [(2,r) for r in range(4,8)] + [(3,4)]
    for k,r in cases:
        V,ix,E = hypergraph(k,r)
        n_cases+=1;n_vertices+=len(V);n_edges+=len(E)
        full = (1<<len(V))-1
        Tfull = sum(1<<ix[v] for v in V if all((v>>(r*j)&((1<<r)-1)).bit_count()==1 for j in range(k)))
        code = lambda S: sum(1<<ix[x] for x in S)
        rounds=[]
        for star in (False,True):
            T,B = seed_sets(k,r,star)
            X,tx = closure(E,code(T)); Y,ty=closure(E,code(T|B))
            assert X==Tfull and Y==full
            if star:
                tr,all_=bound(k,r)
                assert tx<=tr and ty<=all_
            rounds.extend((tx,ty))
        print(f'k={k} r={r} V={len(V)} E={len(E)} path={rounds[:2]} star={rounds[2:]} bound={bound(k,r)}',flush=True)
    N=0
    for r,m in [(3,1),(3,2),(3,3),(4,1),(4,2),(5,1),(6,1),(7,1)]:
        for L in range((r-1)*m+1):
            for target in product(range(1,r),repeat=L):
                check_witness(r,m,target);N+=1
    print('PASS',n_cases,'complete hypergraphs;',n_vertices,'vertices;',n_edges,'partition edges;',N,'amplification witnesses')

if __name__ == '__main__':
    main()
