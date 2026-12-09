#!/usr/bin/env python3
"""Exact checks of shared-rail, active-trace and selected-cycle lemmas.
Requires only the companion balanced-mincut-beads-agent40.py in this directory.
Not an implementation of the MSO term algorithm.
"""
from collections import Counter, defaultdict
from itertools import combinations
from pathlib import Path
from random import Random
import json
import runpy

base = runpy.run_path(str(Path(__file__).with_name('balanced-mincut-beads-agent40.py')))
graph, bits, subsets = (base[x] for x in ('graph', 'bits', 'subsets'))
pair_family, nested_family = (base[x] for x in ('pair_family', 'nested_family'))
C = Counter()


def mixed_bead_family(t, length):
    # t even: two vertices per bead, t internal edges, t/2 ports
    # of each external group at each vertex. Internal t-cuts exist
    # but do not separate the left and right port groups.
    assert t % 2 == 0
    edges = [(0, 1, 2*t+1), (0, 2, t+1), (0, 3, t+1)]
    n = 4 + 2*length
    for i in range(length):
        u, v = 4+2*i, 5+2*i
        edges.append((u, v, t))
        if i == 0:
            edges += [(2, u, t//2), (2, v, t//2)]
        else:
            edges += [(u-2, u, t//2), (v-2, v, t//2)]
        if i == length-1:
            edges += [(u, 3, t//2), (v, 3, t//2)]
    return graph(n, edges)


def two_rail_family(t, left, right):
    # Trace {a} has two independent free rail chains, shared with the
    # incomparable traces {b} and {c}. All four core vertices are odd.
    edges = [(0,1,1),(0,2,t+1),(0,3,t+1)]
    n = 4
    for dest,length in ((2,left),(3,right)):
        prev = 1
        for _ in range(length):
            edges.append((prev,n,t))
            prev = n
            n += 1
        edges.append((prev,dest,t))
    return graph(n,edges)


def shuffle_checks():
    def shuffles(a,b):
        if not a:
            yield tuple(b)
        elif not b:
            yield tuple(a)
        else:
            for s in shuffles(a[1:],b):
                yield (a[0],)+s
            for s in shuffles(a,b[1:]):
                yield (b[0],)+s
    for ca in range(1,4):
        central = tuple(('c',i) for i in range(ca))
        for before in range(2):
            for after in range(2):
                a = tuple(('a',i) for i in range(before))+central+tuple(('d',i) for i in range(after))
                for nb in range(1,4):
                    b = tuple(('b',i) for i in range(nb))
                    for no in range(1,4):
                        outer = tuple(('o',i) for i in range(no))
                        for near in shuffles(a,b):
                            for far in shuffles(central,outer):
                                # Two total orders agree on their shared
                                # subsequence. The union must be acyclic.
                                vertices = set(near)|set(far)
                                preds = {x:set() for x in vertices}
                                for order in (near,far):
                                    for x,y in zip(order,order[1:]):
                                        preds[y].add(x)
                                got = []
                                while preds:
                                    x = next((x for x in preds if not preds[x]),None)
                                    assert x is not None
                                    got.append(x)
                                    del preds[x]
                                    for q in preds.values():
                                        q.discard(x)
                                assert tuple(x for x in got if x in near)==near
                                assert tuple(x for x in got if x in far)==far
                                C['synchronized_shuffle_pairs'] += 1
                        # Any partition of central events into consecutive
                        # chunks permits corresponding consecutive outer
                        # blocks, even when the last/first chunk is empty.
                        for far in shuffles(central,outer):
                            for cut in range(ca+1):
                                j = far.index(central[cut]) if cut<ca else len(far)
                                f,g = far[:j],far[j:]
                                assert tuple(x for x in f if x in central)==central[:cut]
                                assert tuple(x for x in g if x in central)==central[cut:]
                                k = sum(x in outer for x in f)
                                assert tuple(x for x in f if x in outer)==outer[:k]
                                assert tuple(x for x in g if x in outer)==outer[k:]
                                C['shuffle_chunk_partitions'] += 1


def check(w):
    n = len(w)
    V = (1 << n)-1
    deg = [sum(row) for row in w]
    d = [0]*(1 << n)
    for S in range(1, V):
        u = (S & -S).bit_length()-1
        R = S ^ (1 << u)
        d[S] = d[R] + deg[u] - 2*sum(w[u][v] for v in bits(R))
    lam = min(d[1:V])
    T = sum(1 << u for u in range(n) if deg[u] % 2)
    if lam < 4 or lam % 2 or not T:
        return False
    t, r = lam//2, lam+1
    mins = [S for S in range(1, V) if d[S] == lam]
    if any(S & T not in (0,T) for S in mins):
        return False
    root = T & -T
    near = [S for S in range(1,V) if not S & root and d[S] == r]
    if not near:
        return False
    def edge(A,B):
        assert not A & B
        return sum(w[u][v] for u in bits(A) for v in bits(B))
    away = [S for S in mins if not S & T]
    regions = [S for S in away if not any(S != M and S & M == S for M in away)]
    traces = defaultdict(list)
    for S in near:
        traces[S & T].append(S)
    L, U, Z, cls, prof = {}, {}, {}, {}, {}
    for A, fam in traces.items():
        lo, hi = V, 0
        for S in fam:
            lo &= S
            hi |= S
        L[A], U[A], Z[A] = lo, hi, hi ^ lo
        classes = defaultdict(int)
        for v in bits(Z[A]):
            classes[tuple(bool(S & (1 << v)) for S in fam)] |= 1 << v
        cls[A] = list(classes.values())
        prof[A] = {mask: sig for sig, mask in classes.items()}
    for A,B,D in combinations(traces,3):
        if not (A&B or A&D or B&D):
            C['disjoint_trace_triples'] += 1
            assert not (U[A]&U[B] and U[A]&U[D] and U[B]&U[D])
    # M has a unique balanced chain. Every minimum cut contained in it
    # either stays in one bead or occupies an interval of entire beads.
    rails = {}
    users = {}
    prefix = {}
    signs = {}
    for M in regions:
        port = next(u for u in bits(M) if edge(1 << u,V ^ M))
        cuts = sorted((X for X in subsets(M) if X != M and X & (1 << port)
                       and edge(X,M ^ X) == t), key=int.bit_count)
        ps = [0] + cuts + [M]
        beads = [a ^ b for a,b in zip(ps,ps[1:])]
        for D in away:
            if D & M != D:
                continue
            occupied = [i for i,B in enumerate(beads) if D & B]
            assert occupied
            if len(occupied) > 1:
                assert occupied == list(range(occupied[0],occupied[-1]+1))
                assert all(D & beads[i] == beads[i] for i in occupied)
                C['multi_bead_min_shores'] += 1
            else:
                C['single_bead_min_shores'] += 1
                if D != beads[occupied[0]]:
                    C['proper_in_bead_min_shores'] += 1
        ats = [A for A in traces if Z[A]&M]
        assert all(Z[A]&M == M for A in ats)
        users[M] = ats
        if len(ats) < 2:
            continue
        split = [any(S&M not in (0,M) for S in traces[A]) for A in ats]
        assert all(split) or not any(split)
        if not any(split):
            beads,ps = [M],[0,M]
        rails[M] = beads
        for A in ats:
            # The ports facing U_A-M give one of the two opposite signs.
            sign = bool(U[A] & (V ^ M) & sum(1<<j for j in range(n) if w[port][j]))
            # The selected occurrence may share an internal endpoint; in
            # that case all its external neighbors belong to one group.
            ext = [j for j in range(n) if not M & (1<<j) and w[port][j]]
            assert len({bool(U[A] & (1<<j)) for j in ext}) == 1 or len(beads)==1
            if len(beads)>1:
                ordered = ps if sign else [M^X for X in reversed(ps)]
                assert set(S&M for S in traces[A]) == set(ordered)
            else:
                ordered = [0,M]
                # Use one fixed external edge occurrence, not a vertex.
                sign = bool(U[A] & (1<<ext[0]))
            prefix[A,M] = {X:i for i,X in enumerate(ordered)}
            signs[A,M] = sign
            assert all(B in cls[A] for B in beads)
            C['shared_rail_users'] += 1
            for B in beads:
                for D in cls[A]:
                    if D & M:
                        continue
                    b, q = prof[A][B], prof[A][D]
                    relation = (all(not x or y for x,y in zip(b,q)),
                                all(not y or x for x,y in zip(b,q)))
                    b0 = prof[A][beads[0]]
                    expected = (all(not x or y for x,y in zip(b0,q)),
                                all(not y or x for x,y in zip(b0,q)))
                    assert relation == expected
                    C['rail_class_comparisons'] += 1
        for A,B in combinations(ats,2):
            nested = A&B != 0
            assert (signs[A,M] == signs[B,M]) == nested
            if nested:
                if A&B == B:
                    A,B = B,A
                assert all(X in ats for X in traces if A&X==A and X&B==X)
            C['rail_user_pairs'] += 1
        C['shared_rails'] += 1

    def comparable(A,B):
        return A&B in (A,B)

    def antichains(fam,start=0,chosen=()):
        yield chosen
        for i in range(start,len(fam)):
            S = fam[i]
            if all(not comparable(S,X) for X in chosen):
                yield from antichains(fam,i+1,chosen+(S,))

    # All upward-closed orientation tables within each trace, retaining
    # only those whose chosen shores pairwise intersect. These are a
    # superset of genuine scramble orientations (no hitting check).
    options = {}
    for A,fam in traces.items():
        opts = []
        for minima in antichains(fam):
            side = tuple(S if any(X&S==X for X in minima) else V^S for S in fam)
            if any(not (X&Y) for X,Y in combinations(side,2)):
                continue
            kind = 0 if not minima else (1 if L[A] in minima else 2)
            intervals = {}
            if kind == 2:
                for M in rails:
                    if A not in users[M]:
                        continue
                    positions = [prefix[A,M][X&M] for X in minima]
                    intervals[M] = (min(positions),max(positions))
                    b = len(rails[M])
                    # If an internal egg occupies [p,q], its wholly
                    # contained shore forces both ends of the table.
                    for p in range(1,b+1):
                        for q in range(p+1,b+1):
                            ok = all((S==Y) if prefix[A,M][S&M]>=q else
                                     (S!=Y) if prefix[A,M][S&M]<p else True
                                     for S,Y in zip(fam,side))
                            if ok:
                                assert p <= min(positions) <= max(positions) <= q
                                C['anchor_confinement_cases'] += 1
            opts.append((kind,side,intervals))
            C['local_orientation_tables'] += 1
        options[A] = opts
    # Exhaustively compare pairs of local variable orientations sharing a rail.
    for M,beads in rails.items():
        b = len(beads)
        for A,B in combinations(users[M],2):
            for ka,sa,ia in options[A]:
                if ka != 2:
                    continue
                for kb,sb,ib in options[B]:
                    if kb != 2 or any(not X&Y for X in sa for Y in sb):
                        continue
                    la,ua = ia[M]
                    lb,ub = ib[M]
                    if A&B == A:
                        assert ub <= la
                    elif A&B == B:
                        assert ua <= lb
                    else:
                        assert la+lb>b
                    C['compatible_variable_pairs'] += 1
    # Enumerate up to 128 globally pairwise-intersecting orientations per graph.
    # No claim these are genuine scrambles; this checks the necessary geometry.
    order = sorted(traces,key=lambda A:len(options[A]))
    count = 0
    def visit(i,seen):
        nonlocal count
        if count >= 128:
            return
        if i == len(order):
            count += 1
            pos = [A for A,opt in seen if opt[0]==1]
            active = [A for A,opt in seen if opt[0]==2]
            a0 = min(pos,key=int.bit_count,default=0)
            assert set(pos) == {A for A in traces if a0 and A&a0==a0}
            low = [A for A in active if not any(B!=A and A&B==B for B in active)]
            assert len(low)<=2
            assert set(active) == {A for A in traces if A not in pos and any(A&B==B for B in low)}
            C['global_orientation_tables'] += 1
            C['two_leaf_active_tables'] += len(low)==2
            C['nonconstant_global_tables'] += bool(active)
            return
        A = order[i]
        for opt in options[A]:
            if all(X&Y for _,old in seen for X in opt[1] for Y in old[1]):
                visit(i+1,seen+[(A,opt)])
                if count>=128:
                    break
    visit(0,[])
    C['graphs'] += 1
    return True


def main():
    rng=Random(40061201)
    for t in (2,3,4,5):
        for length in (1,2,3,4):
            assert check(pair_family(t,[length]))
            assert check(pair_family(t,[length],True))
        for lengths in ([1,1],[1,2],[2,2],[1,1,1]):
            assert check(pair_family(t,lengths))
        for length in (2,3,4,5):
            for route in (1,2,3):
                assert check(nested_family(t,length,route))
                if length<=3:
                    assert check(nested_family(t,length,route,True))
    for t in (2,4):
        for length in (1,2,3,4):
            assert check(mixed_bead_family(t,length))
    for t in (2,3,4,5):
        for left,right in ((1,1),(1,3),(2,2),(2,3),(3,3)):
            assert check(two_rail_family(t,left,right))
    shuffle_checks()
    for _ in range(1400):
        n=rng.randrange(4,10)
        edges=[(i,j,rng.randrange(1,5)) for i,j in combinations(range(n),2) if rng.random()<0.53]
        check(graph(n,edges))
    assert C['compatible_variable_pairs'] and C['two_leaf_active_tables'] and C['rail_class_comparisons']
    assert C['proper_in_bead_min_shores'] and C['anchor_confinement_cases']
    print(json.dumps(dict(sorted(C.items())),indent=2))

if __name__=='__main__':
    main()
