"""Finite diagnostics for the general-graph optional-group cover construction.
Run: python3 optional_group_cover55.py [trials] [seed].
"""
import itertools as it
import random
import sys


def union(edges):
    return set().union(*edges) if edges else set()


def max_matching(W, ordinary):
    pairs = [e for e in ordinary if len(e) == 2 and e <= W]
    best = []
    def visit(i, used, chosen):
        nonlocal best
        if len(chosen) > len(best):
            best = chosen[:]
        if i == len(pairs) or len(chosen) + (len(W) - len(used)) // 2 <= len(best):
            return
        e = pairs[i]
        if not (e & used):
            visit(i+1, used | e, chosen + [e])
        visit(i+1, used, chosen)
    visit(0, set(), [])
    return set(best)


def construct(W, groups, ordinary, rng):
    L = max_matching(W, ordinary)
    A0 = set(L)
    for v in sorted(W - union(L)):
        A0.add(rng.choice([e for e in ordinary if v in e]))
    assert W <= union(A0)
    assert all(not W <= union(A0 - {e}) for e in A0)
    # Stress the reserve logic at every multiply covered vertex, not only
    # infinite multiplicities (which cannot arise in a finite experiment).
    vertices = union(A0)
    reserves = {rng.choice([e for e in A0 if v in e])
                for v in vertices if sum(v in e for e in A0) > 1}
    for v in vertices:
        assert sum(v in e for e in reserves) <= 1 or sum(v in e for e in A0) == 1
    A = set(A0)
    moves = []
    def full(A):
        U = union(A)
        return {T for T in groups if T <= U}
    def legal(e, h, A):
        if e not in A or h in A or len(h-W) != 1 or not h & W:
            return False
        q = next(iter(h-W))
        U = union(A)
        if q in U:
            return False
        T = next(T for T in groups if q in T)
        if T-U != {q}:
            return False
        B = (A-{e}) | {h}
        return W <= union(B) and full(A) | {T} <= full(B)
    candidates = [(e,h) for e in A0 for h in ordinary if legal(e,h,A0)]
    rng.shuffle(candidates)
    for reserve_pass in (False, True):
        for e,h in candidates:
            if (e in reserves) == reserve_pass and legal(e,h,A):
                B = (A-{e}) | {h}
                assert all(sum(v in f for f in B) <= sum(v in f for f in A) for v in W)
                assert full(A) < full(B)
                A = B
                moves.append((e,h))
    assert not any(legal(e,h,A) for e in A for h in ordinary)
    assert all(not W <= union(A-{e}) for e in A)
    assert len(A) == len(A0)
    # Finite instances: verify strong W optimum by direct matching identity.
    assert len(A) == len(W) - len(L)
    C = A | (set(groups)-full(A))
    universe = W | union(groups)
    all_edges = set(ordinary) | set(groups)
    assert universe <= union(C)
    assert all(not universe <= union(C-{e}) for e in C)
    checks = 0
    for e,f in it.combinations(C,2):
        left = union(C-{e,f})
        for g in all_edges-C:
            checks += 1
            assert not universe <= left | g, (W, groups, ordinary, C, e, f, g)
    return len(moves),checks


def main():
    trials = int(sys.argv[1]) if len(sys.argv)>1 else 12000
    seed = int(sys.argv[2]) if len(sys.argv)>2 else 551212
    rng = random.Random(seed)
    moves=checks=nonbip=0
    for _ in range(trials):
        W = frozenset(range(rng.randint(1,8)))
        n = len(W); groups=[]
        for _ in range(rng.randint(0,4)):
            k=rng.randint(1,4); groups.append(frozenset(range(n,n+k)));n+=k
        options = [frozenset({u}) for u in W]
        options += [frozenset(e) for e in it.combinations(W,2)]
        options += [frozenset({u,v}) for u in W for v in range(len(W),n)]
        ordinary = sorted({e for e in options if rng.random()<0.3}, key=lambda e:tuple(sorted(e)))
        for u in sorted(W-union(ordinary)):
            ordinary.append(rng.choice([e for e in options if u in e]))
        ordinary=sorted(set(ordinary),key=lambda e:tuple(sorted(e)))
        if any(all(frozenset(e) in ordinary for e in it.combinations(t,2)) for t in it.combinations(W,3)):
            nonbip += 1
        m,c=construct(W,groups,ordinary,rng);moves+=m;checks+=c
    print(dict(trials=trials,seed=seed,triangle_cases=nonbip,relocations=moves,swap_checks=checks,status='PASS'))


if __name__ == '__main__':
    main()
