#!/usr/bin/env python3
"""Exact branch certificate for KG(9,3), and explicit KG(8,3) obstruction."""
from itertools import combinations


def mask(xs):
    return sum(1 << x for x in xs)


def bits(x):
    while x:
        b = x & -x
        yield b
        x ^= b


def graph(n):
    vertices = [mask(c) for c in combinations(range(n), 3)]
    adj = [mask(j for j, w in enumerate(vertices) if not v & w)
           for v in vertices]
    return vertices, adj


def egg(m, adj, size):
    while m:
        s = front = m & -m
        while front:
            b = front & -front
            front ^= b
            for a in bits(adj[b.bit_length()-1] & m & ~s):
                s |= a
                front |= a
                if s.bit_count() == size:
                    return s
        m &= ~s
    return 0


def search(pool, adj, target, size):
    dead = set()
    nodes = 0

    def visit(m):
        nonlocal nodes
        nodes += 1
        if m.bit_count() < target or m in dead:
            return False
        e = egg(m, adj, size)
        if not e:
            return True
        budget = m.bit_count() - target
        if budget == 0:
            return False
        r = m & ~e
        count = 1
        while (f := egg(r, adj, size)):
            count += 1
            if count > budget:
                dead.add(m)
                return False
            r &= ~f
        if any(visit(m & ~b) for b in bits(e)):
            return True
        dead.add(m)
        return False

    result = visit(pool)
    return result, nodes, len(dead)


def verify_n9():
    v, adj = graph(9)
    A, B = mask((0, 1, 2)), mask((3, 4, 5))
    for C in (None, (3, 4, 6), (3, 6, 7), (6, 7, 8)):
        fixed = [A, B] + ([] if C is None else [mask(C)])
        pool = mask(i for i, x in enumerate(v)
                    if x not in fixed and all(x & y for y in fixed))
        # If there is no 3-component, choose a 2-component; otherwise
        # choose one of the three orbit representatives of 3-components.
        target = 29 - len(fixed)
        size = 3 if C is None else 4
        result, nodes, memo = search(pool, adj, target, size)
        print(f"C={C}, pool={pool.bit_count()}, target={target}, "
              f"egg={size}, found={result}, nodes={nodes}, memo={memo}")
        if result:
            raise AssertionError('counterexample found')


def verify_n8():
    v, adj = graph(8)
    x, U, W = 1, {0, 3, 4, 5}, {2, 6, 7}
    F = {mask((x, *p)) for p in combinations(U | W, 2)
         if not set(p) <= W}
    F.update(mask(p) for p in combinations(U, 3))
    m = mask(i for i, a in enumerate(v) if a in F)
    sizes, cuts = [], []
    while m:
        s = front = m & -m
        while front:
            b = front & -front
            front ^= b
            a = adj[b.bit_length()-1] & m & ~s
            s |= a
            front |= a
        sizes.append(s.bit_count())
        cuts.append(sum((adj[b.bit_length()-1] & ~s).bit_count()
                        for b in bits(s)))
        m &= ~s
    print('n=8:', len(F), 'vertices, component sizes', sorted(sizes),
          'boundary sizes', sorted(cuts))
    if len(F) != 22 or max(cuts) != 34:
        raise AssertionError('bad witness')


if __name__ == '__main__':
    verify_n9()
    verify_n8()
    print('PASS')
