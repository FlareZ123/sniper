#!/usr/bin/env python3
"""Exact checks of frozen-state substitution and virtual relocation.

These checks exercise the local counting step of the finite-scale stability
proof. They do not prove the stability hypothesis or the asymptotic theorem.
"""
from itertools import product
from random import Random


def costs(old, N):
    out = [sum(old)]
    for o in old:
        out.append(out[-1] + N - 2*o)
    return out


def count_ball(lists, fixed, R, condition=lambda cuts: True):
    return sum(condition(cuts) and fixed + sum(v[i] for v, i in zip(lists, cuts)) <= R
               for cuts in product(*(range(len(v)) for v in lists)))


def test_virtual(rng, N, k):
    old = [[rng.randrange(N+1) for _ in range(rng.randrange(2, 8))] for _ in range(k)]
    extras = [(rng.randrange(k), rng.randrange(1, N), rng.randrange(2))
              for _ in range(rng.randrange(1, 5))]
    fixed = sum(N-o if included else o for _, o, included in extras)
    pre = [costs(sorted(g, reverse=True), N) for g in old]
    post = [g.copy() for g in old]
    for i, o, _ in extras:
        post[i].append(o)
    post = [costs(sorted(g, reverse=True), N) for g in post]
    for r in range(0, 3*N*k+1):
        assert count_ball(pre, fixed, r) <= count_ball(post, 0, r)


def test_relocation(rng, N, k):
    old = [[rng.randrange(N+1) for _ in range(rng.randrange(4, 9))] for _ in range(k)]
    candidates = [(i, j) for i, g in enumerate(old) for j, o in enumerate(g) if 0 < o < N]
    rng.shuffle(candidates)
    moves = []
    for i, j in candidates[:rng.randrange(1, 4)]:
        o = old[i][j]
        dest = rng.choice([h for h in range(k) if h != i])
        included = rng.randrange(2)
        moves.append((i, j, o, dest, included))
    orig = [costs(g, N) for g in old]
    modified = [g.copy() for g in old]
    fixed = 0
    for i, j, o, dest, included in moves:
        modified[i][j] = N if included else 0
        fixed += N-o if included else o
    sorted_costs = [costs(sorted(g, reverse=True), N) for g in modified]
    final = [g.copy() for g in modified]
    for _, _, o, dest, _ in moves:
        final[dest].append(o)
    final_costs = [costs(sorted(g, reverse=True), N) for g in final]
    R = rng.randrange(1, N*sum(map(len, old))+1)
    actual = outside = shell = model = 0
    for cuts in product(*(range(len(g)+1) for g in old)):
        ac = sum(v[t] for v, t in zip(orig, cuts))
        mc = fixed + sum(v[t] for v, t in zip(sorted_costs, cuts))
        rare = any((cuts[i] > j) != included for i, j, _, _, included in moves)
        assert mc <= ac + 2*N*len(moves)
        if not rare:
            assert mc <= ac
        if ac <= R:
            actual += 1
            if mc > R:
                outside += 1
                assert rare and R < mc <= R+2*N*len(moves)
        if rare and R < mc <= R+2*N*len(moves):
            shell += 1
        if mc <= R:
            model += 1
    target = count_ball(final_costs, 0, R)
    assert outside <= shell
    assert actual <= model + outside <= target + shell


def main():
    rng = Random(240312)
    checks = 0
    for N in range(2, 9):
        for k in range(2, 4):
            for _ in range(20):
                test_virtual(rng, N, k)
                test_relocation(rng, N, k)
                checks += 1
    print(f'PASS: {checks} exact virtual-insertion / relocation pairs')


if __name__ == '__main__':
    main()
