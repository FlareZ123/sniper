#!/usr/bin/env python3
"""Exact certificates for two degree-four splitting quantifier failures."""
from collections import deque
from subcubic_tight_bramble_agent22 import adjacency, bits, components


def split_vertex(adj, v, right):
    n = len(adj)
    assert set(right) <= set(bits(adj[v]))
    out = list(adj) + [0]
    for w in right:
        out[v] ^= 1 << w
        out[w] ^= 1 << v
        out[n] |= 1 << w
        out[w] |= 1 << n
    out[v] |= 1 << n
    out[n] |= 1 << v
    return tuple(out)


def check_order_certificate(adj, eggs, k):
    assert len(eggs) == k
    assert all(len(components(adj, e)) == 1 for e in eggs)
    assert sum(e.bit_count() for e in eggs) == (sum(eggs)).bit_count()
    full = (1 << len(adj)) - 1
    tested = 0
    for side in range(2, full, 2):
        other = full ^ side
        if any(e & side == e for e in eggs) and any(e & other == e for e in eggs):
            capacity = sum((adj[v] & ~side).bit_count() for v in bits(side))
            assert capacity >= k
            tested += 1
    return tested


def check_td(adj, bags, tree_edges, width):
    assert max(map(len, bags)) <= width + 1
    tree = [set() for _ in bags]
    for u, v in tree_edges:
        tree[u].add(v)
        tree[v].add(u)
    assert len(tree_edges) == len(bags) - 1
    def reached(allowed):
        first = next(iter(allowed))
        seen = {first}
        queue = deque([first])
        while queue:
            for v in tree[queue.popleft()] & allowed - seen:
                seen.add(v)
                queue.append(v)
        return seen
    assert reached(set(range(len(bags)))) == set(range(len(bags)))
    for v in range(len(adj)):
        occurrence = {i for i, bag in enumerate(bags) if v in bag}
        assert occurrence and reached(occurrence) == occurrence
        for u in bits(adj[v]):
            assert any(u in bag and v in bag for bag in bags)


def main():
    # Existential failure: K_2,4 -> a subdivision of K_4.
    source = adjacency(6, [(h, leaf) for h in (0, 1) for leaf in (2, 3, 4, 5)])
    assert components(source, sum(1 << v for v in (2, 3, 4, 5))) == (4, 8, 16, 32)
    assert all(source[v].bit_count() == 2 for v in (2, 3, 4, 5))
    target = split_vertex(source, 0, (4, 5))
    target = split_vertex(target, 1, (3, 5))
    branch_vertices = (0, 1, 6, 7)
    assert all(target[v].bit_count() == 3 for v in branch_vertices)
    core_edges = {(0, 6), (1, 7)}
    for leaf in (2, 3, 4, 5):
        neighbors = tuple(bits(target[leaf]))
        assert len(neighbors) == 2 and set(neighbors) <= set(branch_vertices)
        core_edges.add(tuple(sorted(neighbors)))
    assert len(core_edges) == 6
    assert core_edges == {tuple(sorted((u, v))) for i, u in enumerate(branch_vertices)
                          for v in branch_vertices[i + 1:]}
    first_cuts = check_order_certificate(target, (1 << 0, 1 << 1, 1 << 6), 3)
    print('PASS existential: K2,4 sn=2; split target is subdivided K4 sn=3;',
          'egg-separating cuts checked=', first_cuts)

    # Universal failure: subdivided doubled C4 -> a simple subcubic tw=2 graph.
    edges = []
    for i in range(4):
        for j in range(2):
            middle = 4 + 2 * i + j
            edges.extend(((i, middle), (middle, (i + 1) % 4)))
    source = adjacency(12, edges)
    assert all(source[i].bit_count() == 4 for i in range(4))
    assert all(source[i].bit_count() == 2 for i in range(4, 12))
    assert all(c.bit_count() == 1 for c in components(source, ((1 << 12) - 1) ^ 15))
    source_cuts = check_order_certificate(source, tuple(1 << i for i in range(4)), 4)
    target = source
    for i in range(4):
        target = split_vertex(target, i, (4 + 2 * i, 5 + 2 * i))
    assert len(target) == 16 and max(x.bit_count() for x in target) == 3
    # Core cycle: L0,R0,L1,R1,L2,R2,L3,R3.  Li=i and Ri=12+i.
    cycle = (0, 12, 1, 13, 2, 14, 3, 15)
    bags = [{0, cycle[i], cycle[i + 1]} for i in range(1, 7)]
    tree_edges = [(i, i + 1) for i in range(len(bags) - 1)]
    for i in range(4):
        ends = {12 + i, (i + 1) % 4}
        parent = next(t for t, bag in enumerate(bags) if ends <= bag)
        for j in range(2):
            tree_edges.append((parent, len(bags)))
            bags.append(ends | {4 + 2 * i + j})
    check_td(target, bags, tree_edges, 2)
    eggs = ((1 << 1) | (1 << 13), (1 << 2) | (1 << 14),
            sum(1 << v for v in (0, 3, 10, 12, 15)))
    target_cuts = check_order_certificate(target, eggs, 3)
    print('PASS universal: source sn=4; split target sn=3; width2 bags=', len(bags),
          'source/target egg-separating cuts checked=', (source_cuts, target_cuts))
    print('PASS all certificates; total separating cuts=', first_cuts + source_cuts + target_cuts)


if __name__ == '__main__':
    main()
