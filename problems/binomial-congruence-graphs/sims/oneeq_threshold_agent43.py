"""Exact bounded certificate for the valuation-graph lower bound D >= 35.
No external libraries. A relation uses the nonnegative integers as valuation
labels; a directed edge (r,s) exists iff D-a*r-b*s lies in an additive monoid M.
The manuscript proves reduction from all single-binomial systems over Z/p^eZ.
"""
from itertools import combinations


def additive_closure(D, generators):
    bits = 1
    for g in sorted(generators):
        if g == 0:
            continue
        assert 1 <= g <= D
        for i in range(D - g + 1):
            if bits >> i & 1:
                bits |= 1 << (i + g)
    return bits


def domain(D, a, b):
    return [(r,s,a*r+b*s,a*s+b*r)
            for r in range(D//a+1) for s in range((D-a*r)//b+1)]


def forced_closure(D, a, b, mandatory, pairs):
    """Least truncated additive/symmetry closure, or impossibility."""
    gens = set(mandatory)
    loops = sum(1 << (D-(a+b)*r) for r in range(D//(a+b)+1))
    while True:
        M = additive_closure(D, gens)
        if M & loops:
            return None
        new = set()
        for r,s,w,rev in pairs:
            if M >> (D-w) & 1:
                if rev > D:
                    return None
                if not (M >> (D-rev) & 1):
                    new.add(D-rev)
        if not new:
            return M
        gens.update(new)


def is_bipartite(edges):
    nbr = {}
    for r,s in edges:
        nbr.setdefault(r, []).append(s)
        nbr.setdefault(s, []).append(r)
    color = {}
    for r in nbr:
        if r in color:
            continue
        color[r] = 0
        queue = [r]
        for v in queue:
            for w in nbr[v]:
                if w not in color:
                    color[w] = 1 - color[v]
                    queue.append(w)
                elif color[w] == color[v]:
                    return False
    return True


def main():
    exceptional = {}
    tests = possible_edges = feasible_bases = pair_tests = 0
    tri = {(0,1),(0,2),(1,2)}
    for D in range(1,35):
        for a,b in combinations(range(1,D+1),2):
            tests += 1
            pairs = domain(D,a,b)
            if forced_closure(D,a,b,[],pairs) is None:
                continue
            feasible_bases += 1
            U = set()
            for r,s,w,rev in pairs:
                if r >= s or rev > D:
                    continue
                pair_tests += 1
                if forced_closure(D,a,b,[D-w,D-rev],pairs) is not None:
                    U.add((r,s))
            possible_edges += len(U)
            if is_bipartite(U):
                continue
            exceptional[D,a,b] = U
            # This exact form implies the only cycle is the triangle.
            assert tri <= U <= tri | {(0,3),(1,4)}, (D,a,b,U)
            # All three edges simultaneously force inconsistency.
            seed = {D-a*r-b*s for r,s in tri} | {D-a*s-b*r for r,s in tri}
            assert min(seed) >= 0
            assert forced_closure(D,a,b,seed,pairs) is None
    assert set(exceptional) == {(23,5,7),(29,6,8),(29,7,9),
                               (31,5,9),(31,7,9),(33,5,7),(33,7,9)}
    for key, edges in exceptional.items():
        print('exception',key,sorted(edges))
    print('parameter triples:',tests,'feasible bases:',feasible_bases,
          'single-edge closure tests:',pair_tests,'possible edges:',possible_edges)
    D,a,b=35,6,8
    gens=[13,15,19,23,27,29]
    M=additive_closure(D,gens)
    V={(r,s) for r,s,w,rev in domain(D,a,b) if M >> (D-w) & 1}
    assert V == {(r,s) for r in range(3) for s in range(3) if r!=s}
    assert forced_closure(D,a,b,gens,domain(D,a,b)) == M
    print('D=35 explicit counterexample:',sorted(V))
    print('PASS')


if __name__ == '__main__':
    main()
