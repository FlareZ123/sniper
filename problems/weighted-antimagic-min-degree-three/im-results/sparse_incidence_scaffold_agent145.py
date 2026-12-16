#!/usr/bin/env python3
"""Literal, exact diagnostics for the sparse-incidence/scaffold theorem.

Uses only the standard library. The paper proof supplies unbounded validity;
this program independently checks selected finite fibers and complete edge
labelings, including every individual edge and weighted vertex sum.
"""

from __future__ import annotations

from collections import Counter, defaultdict
from itertools import combinations, product
import json


def edge(u, v):
    assert u != v
    return tuple(sorted((u, v)))


def sums(n, edges, values, mod=None):
    result = [0]*n
    for (u, v), a in zip(edges, values):
        result[u] += a
        result[v] += a
    return tuple(v if mod is None else v % mod for v in result)


def all_fibers(n, edges):
    assert len(edges) <= 3*n//2
    attainable, balanced = set(), set()
    assignments = 0
    for values in product(range(3), repeat=len(edges)):
        target = sums(n, edges, values, 3)
        attainable.add(target)
        if max(Counter(values).values(), default=0) <= n:
            balanced.add(target)
        assignments += 1
    assert attainable == balanced
    return {'vertices': n, 'edges': len(edges), 'assignments': assignments,
            'attainable_targets': len(attainable)}


def handcuff(p, q, length):
    assert p >= 3 and q >= 3 and p % 2 == q % 2 == 1
    e, z = [], []
    first = list(range(p))
    for i in range(p):
        e.append(edge(first[i], first[(i+1) % p]))
        z.append(1 if i % 2 == 0 else -1)
    if length == 0:
        second = [0] + list(range(p, p+q-1))
        sign = -1
        n = p+q-1
    else:
        path = [0] + list(range(p, p+length))
        for i in range(length):
            e.append(edge(path[i], path[i+1]))
            z.append(1 if i % 2 == 0 else -1)
        second = list(range(path[-1], path[-1]+q))
        sign = 1 if length % 2 else -1
        n = p+length+q-1
    for i in range(q):
        e.append(edge(second[i], second[(i+1) % q]))
        z.append(sign if i % 2 == 0 else -sign)
    assert len(set(e)) == len(e) == n+1
    assert sums(n, e, z, 3) == (0,)*n
    difference = abs(z.count(1)-z.count(-1))
    assert difference == (3 if length % 2 else 0)
    return n, tuple(e), tuple(z)


def components(n, edges):
    adj = [[] for _ in range(n)]
    for u, v in edges:
        adj[u].append(v)
        adj[v].append(u)
    unseen = set(range(n))
    result = []
    while unseen:
        todo, found = [min(unseen)], set()
        while todo:
            v = todo.pop()
            if v in found:
                continue
            found.add(v)
            todo.extend(adj[v])
        unseen -= found
        result.append(tuple(sorted(found)))
    return result


def choose_f_residues(n, f_edges, targets):
    # In the displayed families each component is a triangle, K4 or a
    # triangle with one pendant. Exhausting at most3^6 assignments/component
    # is an exact diagnostic, not a purported general polynomial algorithm.
    output = {}
    for verts in components(n, f_edges):
        chosen = [e for e in f_edges if e[0] in verts]
        for values in product(range(3), repeat=len(chosen)):
            counts = Counter(values)
            if max(counts.values(), default=0) > len(verts):
                continue
            actual = sums(n, chosen, values, 3)
            if all(actual[v] == targets[v] for v in verts):
                output.update(zip(chosen, values))
                break
        else:
            raise AssertionError(('unrealized component target', verts, targets))
    assert max(Counter(output.values()).values(), default=0) <= n
    return output


def hall_permutations(offsets):
    # Exact-cover search for the small diagnostic instances. The all-n
    # existence argument in the note uses Hall's classical theorem.
    n, h = len(offsets), len(offsets)+1
    offsets = tuple(a % h for a in offsets)
    allmask = (1 << n)-1
    for constant in range(h):
        options = [tuple((i, (constant-a-i) % h)
                         for i in range(1, h)
                         if (constant-a-i) % h != 0)
                   for a in offsets]
        failed = set()

        def rec(left, used_i, used_j):
            if not left:
                return []
            state = (left, used_i, used_j)
            if state in failed:
                return None
            best, choices = None, None
            for v in range(n):
                if not left & (1 << v):
                    continue
                possible = [(i, j) for i, j in options[v]
                            if not used_i & (1 << (i-1))
                            and not used_j & (1 << (j-1))]
                if choices is None or len(possible) < len(choices):
                    best, choices = v, possible
                if not possible:
                    break
            for i, j in choices:
                tail = rec(left ^ (1 << best), used_i | (1 << (i-1)),
                           used_j | (1 << (j-1)))
                if tail is not None:
                    return [(best, i, j)] + tail
            failed.add(state)
            return None

        answer = rec(allmask, 0, 0)
        if answer is not None:
            ip, jp = [0]*n, [0]*n
            for y, i, j in answer:
                ip[y], jp[y] = i, j
            assert sorted(ip) == sorted(jp) == list(range(1, n+1))
            assert all((offsets[y]+ip[y]+jp[y]) % h == constant
                       for y in range(n))
            return ip, jp, constant
    raise AssertionError('Hall witness missing')


def cycle_signs(n, endpoints, bases):
    # endpoints[y]=(x,x') for the two controls at leaf y; J is2-regular.
    adj = [[] for _ in range(n)]
    for e, (u, v) in enumerate(endpoints):
        adj[u].append((e, v))
        adj[v].append((e, u))
    assert all(len(a) == 2 for a in adj)
    signs, seen = {}, set()
    for start in range(n):
        if start in seen:
            continue
        verts, edges = [], []
        cur, previous_edge = start, None
        while True:
            verts.append(cur)
            seen.add(cur)
            e, nxt = next((e, v) for e, v in adj[cur] if e != previous_edge)
            edges.append(e)
            previous_edge, cur = e, nxt
            if cur == start:
                break
        assert len(verts) % 2 == 0
        zeros = {i for i, v in enumerate(verts) if bases[v] % 3 == 0}
        flips = set(zeros)
        if len(zeros) % 2:
            flips.add(next(i for i, v in enumerate(verts) if bases[v] % 3 != 0))
        for initial in (1, -1):
            prev, chosen = initial, []
            for i in range(len(verts)):
                now = -prev if i in flips else prev
                chosen.append(now)
                prev = now
            assert prev == initial
            if all((bases[verts[i]]+chosen[i]-chosen[i-1]) % 3 != 0
                   for i in range(len(verts))):
                for i, e in enumerate(edges):
                    signs[(e, verts[i])] = chosen[i]
                    signs[(e, verts[(i+1) % len(verts)])] = -chosen[i]
                break
        else:
            raise AssertionError('even-cycle signing failed')
    return signs


def family(kind, r):
    if kind == 'six_regular':
        n = 4*r
        f = {edge(a+i, a+j) for a in range(0, n, 4)
             for i, j in combinations(range(4), 2)}
        q = set(f)
        matching = [(i, i) for i in range(n)]
        controls = [((i-1) % n, (i+1) % n) for i in range(n)]
    elif kind in ('five_seven', 'minimum_four', 'minimum_three'):
        n = 6*r if kind == 'five_seven' else 4*r
        if kind == 'five_seven':
            f = {edge(a+i, a+j) for a in range(0, n, 3)
                 for i, j in combinations(range(3), 2)}
        else:
            assert r >= 2
            f = set()
            for a in range(0, n, 4):
                f |= {edge(a, a+1), edge(a+1, a+2), edge(a+2, a), edge(a, a+3)}
        if kind == 'minimum_three':
            q = {edge(1+i, 1+(i+d) % (n-1)) for i in range(n-1) for d in (1, 2)}
            assert edge(1, 4) not in q and edge(2, 5) not in q
            q |= {edge(1, 4), edge(2, 5)}
        else:
            q = {edge(i, (i+d) % n) for i in range(n) for d in (1, 2)}
        matching = [((i+2) % n, i) for i in range(n)]
        controls = [(i, (i+1) % n) for i in range(n)]
    else:
        raise ValueError(kind)
    assert len(q) == 3*n-len(f)
    return n, sorted(f), sorted(q), matching, controls


def construct_labeling(kind, r, weights):
    n, f, q, matching, controls = family(kind, r)
    assert len(weights) == 2*n
    # Global vertex indices: X=0,...,n-1; Y=n,...,2n-1.
    labels = {}
    target_y = tuple(-weights[n+y] % 3 for y in range(n))
    residues = choose_f_residues(n, f, target_y)
    available = {c: [a for a in range(3*n+1, 6*n+1) if a % 3 == c]
                 for c in range(3)}
    for u, v in f:
        labels[edge(n+u, n+v)] = available[residues[(u, v)]].pop()
    left = sorted(a for part in available.values() for a in part)
    assert len(left) == len(q)
    for e, a in zip(q, left):
        labels[e] = a
    initial = [weights[v] for v in range(2*n)]
    for (u, v), a in labels.items():
        initial[u] += a
        initial[v] += a
    assert all(initial[n+y] % 3 == 0 for y in range(n))
    signs = cycle_signs(n, controls, initial[:n])
    offsets = [initial[n+y]//3 for y in range(n)]
    ip, jp, hall_constant = hall_permutations(offsets)
    for y, ends in enumerate(controls):
        for x in ends:
            sign = signs[(y, x)]
            labels[edge(x, n+y)] = 3*ip[y]-2 if sign == 1 else 3*jp[y]-1
    partial = [weights[v] for v in range(2*n)]
    for (u, v), a in labels.items():
        partial[u] += a
        partial[v] += a
    assert all(partial[x] % 3 != 0 for x in range(n))
    assert all(partial[n+y] % 3 == 0 for y in range(n))
    leaf_at_center = dict(matching)
    assert len(leaf_at_center) == n and len(set(leaf_at_center.values())) == n
    for rank, x in enumerate(sorted(range(n), key=lambda x: (partial[x], x)), 1):
        labels[edge(x, n+leaf_at_center[x])] = 3*rank
    # Reconstruct the actual intended graph independently from the scaffold.
    expected = {edge(n+u, n+v) for u, v in f} | set(q)
    expected |= {edge(x, n+y) for x, y in matching}
    expected |= {edge(x, n+y) for y, ends in enumerate(controls) for x in ends}
    assert set(labels) == expected and len(expected) == 6*n
    assert sorted(labels.values()) == list(range(1, 6*n+1))
    final = [weights[v] for v in range(2*n)]
    degrees = [0]*(2*n)
    for (u, v), a in labels.items():
        final[u] += a
        final[v] += a
        degrees[u] += 1
        degrees[v] += 1
    assert len(set(final)) == 2*n
    assert all(final[x] % 3 != 0 for x in range(n))
    assert all(final[n+y] % 3 == 0 for y in range(n))
    return {'kind': kind, 'r': r, 'shore_size': n,
            'weights': weights, 'weighted_sums': final,
            'degree_counts': dict(sorted(Counter(degrees).items())),
            'hall_constant_mod_n_plus_one': hall_constant,
            'edge_labels': [[u, v, labels[(u, v)]] for u, v in sorted(labels)]}


def main():
    for p in (3, 5, 7):
        for q in (3, 5, 7):
            for length in range(6):
                handcuff(p, q, length)
    graphs = {
        'triangle': (3, tuple(combinations(range(3), 2))),
        'K4': (4, tuple(combinations(range(4), 2))),
        'square': (4, ((0, 1), (1, 2), (2, 3), (0, 3))),
        'K3_3': (6, tuple((u, v) for u in range(3) for v in range(3, 6))),
    }
    for length in (0, 1, 2):
        n, edges, _ = handcuff(3, 3, length)
        graphs['handcuff_path_'+str(length)] = (n, edges)
    fibers = {name: all_fibers(n, edges) for name, (n, edges) in graphs.items()}
    examples = []
    for kind, r in [('six_regular', 1), ('six_regular', 2), ('five_seven', 1),
                    ('minimum_four', 2), ('minimum_three', 2)]:
        n = family(kind, r)[0]
        for mode in ('zero', 'quadratic'):
            weights = [0]*(2*n) if mode == 'zero' else [
                ((13*v*v+7*v) % 31)-15 for v in range(2*n)]
            record = construct_labeling(kind, r, weights)
            record['weight_mode'] = mode
            examples.append(record)
    result = {'handcuff_sign_certificates': 54,
              'finite_incidence_fibers': fibers,
              'complete_weighted_labelings': examples,
              'scope': 'Finite diagnostics; see analytic manuscript for all-n proofs.'}
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
