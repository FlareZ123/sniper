"""Independent exact check, Agent 3; Python standard library only."""
from itertools import combinations
from functools import lru_cache

TRI = [[0,1,4],[0,3,20],[0,7,18],[1,5,11],[1,14,19],[2,6,11],[2,14,18],[3,11,15],[3,17,19],[4,6,12],[5,7,13],[5,10,16],[6,13,17],[7,12,15],[8,9,15],[8,16,17],[9,13,20],[10,12,14]]
Z = [-16,-44,-28,-48,60,21,5,40,-22,-3,13,23,-65,-61,52,25,-34,56,-24,-8,64]
CORE = [[[0,5,8,11],14],[[3,12,14,17],16],[[4,5,9,11],17],[[4,11,12,14],12],[[5,10,15,17],15],[[6,7,9,16],0],[[0,3,6,12,13],19],[[0,6,7,11,12],7],[[0,7,15,16,17],6],[[1,3,6,9,10],10],[[1,5,10,13,15],18],[[2,3,8,9,11],14],[[2,5,15,16,17],15],[[3,6,8,9,13],10],[[3,8,15,16,17],6],[[6,9,10,11,14],1],[[0,4,5,13,15,16],5],[[1,6,7,10,15,17],19],[[3,4,6,9,15,16],0]]
TRI = list(map(tuple, TRI))

def main():
    n = len(Z)
    full = (1 << n) - 1
    E = {e for t in TRI for e in combinations(t, 2)}
    assert len(E) == 3 * len(TRI)
    assert set(TRI) == {t for t in combinations(range(n), 3)
                        if all(e in E for e in combinations(t, 2))}
    assert set().union(*map(set, TRI)) == set(range(n))
    assert all(sum(Z[i] for i in t) == 0 for t in TRI)
    assert max(map(abs, Z)) < 75
    assert all(sum(Z[i] for i in t) != 0
               for k in (1, 2, 3) for t in combinations(range(n), k)
               if t not in TRI)
    adj = [sum(1 << j for j in range(n) if tuple(sorted((i, j))) in E)
           for i in range(n)]
    independent = []
    def subsets(s, p, d):
        if not p:
            if d == full:
                independent.append(s)
            return
        b = p & -p
        i = b.bit_length() - 1
        subsets(s, p ^ b, d)
        subsets(s | b, (p ^ b) & ~adj[i], d | b | adj[i])
    subsets(0, full, 0)
    assert len(independent) == len(set(independent)) == 196
    masks = [sum(1 << v for v in t) for t in TRI]
    hit = [sum(1 << j for j, s in enumerate(independent) if s & t)
           for t in masks]
    has = [sum(1 << j for j, s in enumerate(independent) if s >> i & 1)
           for i in range(n)]
    incidence = [[j for j, t in enumerate(masks) if t >> i & 1]
                 for i in range(n)]
    dead = []
    nodes = 0
    @lru_cache(None)
    def recurse(covered, alive):
        nonlocal nodes
        nodes += 1
        missing = [i for i in range(n) if not alive & has[i]]
        if missing:
            dead.append(missing[0])
            return False
        if covered == full:
            return True
        v = min((i for i in range(n) if not covered >> i & 1),
                key=lambda i: len(incidence[i]))
        return any(recurse(covered | masks[j], alive & hit[j])
                   for j in incidence[v])
    all_mis = (1 << len(independent)) - 1
    assert not recurse(0, all_mis)
    assert (nodes, len(dead)) == (735, 433)
    # Independent local nogood check: choose one vertex per triangle,
    # together with the distinguished vertex. A stable transversal
    # exists iff some such choice is independent.
    from itertools import product
    for ts, v in CORE:
        assert all(any(e in E for e in combinations(sorted(set((v,) + pick)), 2))
                   for pick in product(*(TRI[t] for t in ts)))
    # Exhaustively confirm all clique covers contain a forbidden family.
    bad = [sum(1 << j for j in ts) for ts, v in CORE]
    im = [sum(1 << j for j in js) for js in incidence]
    count = 0
    for c in range(1 << len(TRI)):
        if all(c & x for x in im):
            count += 1
            assert any(c & b == b for b in bad)
    assert count == 15003
    print("PASS: 196 MIS, 735 cover-search states, 433 dead,",
          "19 local nogoods cover all 15003 clique covers")

if __name__ == "__main__":
    main()
