#!/usr/bin/env python3
"""Finite checker for the layered restriction of Beaton--Britt Psi."""
from dataclasses import dataclass
from itertools import permutations
import argparse

@dataclass
class Tree:
    label: int
    children: list

def walk(t):
    yield t
    for c in t.children:
        yield from walk(c)

def clone(t):
    return Tree(t.label, [clone(c) for c in t.children])

def find(t, label, parent=None):
    if t.label == label:
        return t, parent
    for c in t.children:
        z = find(c, label, t)
        if z:
            return z
    return None

def theta(tree):
    t = clone(tree)
    n = max(x.label for x in walk(t))
    if n == 0:
        return t
    node, parent = find(t, n)
    if parent is t:
        t.children.remove(node)
        for x in walk(t):
            if x is not t:
                x.label += 1
        t.children.insert(0, Tree(1, []))
        return t
    node, parent = find(t, 1)
    if node.children:
        i = parent.children.index(node)
        b = len(node.children)
        parent.children[i:i + 1] = node.children[:]
        for x in walk(t):
            if x is not t:
                x.label -= 1
        s = theta(t)
        for x in walk(s):
            if x is not s:
                x.label += 1
        s.children[i:i + b] = [Tree(1, s.children[i:i + b])]
        return s
    assert parent is t and t.children[0] is node
    t.children.pop(0)
    for x in walk(t):
        if x is not t:
            x.label -= 1
    q = theta(t)
    for x in walk(q):
        if x is not q and x.label != 1:
            x.label += 1
    q.children.insert(0, Tree(2, []))
    one, parent = find(q, 1)
    assert parent is q and one.children
    i = q.children.index(one)
    x = q.children.pop(i - 1)
    one.children.insert(0, x)
    last = one.children.pop()
    q.children.insert(i, last)
    return q

def psi_decreasing(n):
    t = Tree(0, [])
    for j in range(1, n + 1):
        if j == 1:
            t = Tree(0, [Tree(1, [])])
        else:
            node = t
            while node.children:
                node = node.children[0]
            node.children.append(Tree(j, []))
    return t

def psi_layered(a):
    n = sum(a)
    if len(a) == 1:
        return psi_decreasing(n)
    a1 = a[0]
    u = theta(psi_layered(a[1:]))
    v = psi_decreasing(a1 - 1)
    out, vc = clone(u), clone(v)
    out.children.append(vc)
    def pairs(s, d):
        yield s, d
        for x, y in zip(s.children, d.children):
            yield from pairs(x, y)
    for s, d in pairs(u, out):
        if s is not u:
            d.label = s.label + a1 - 1
    for s, d in pairs(v, vc):
        d.label = n if s.label == a1 - 1 else s.label + 1
    return out

def compositions(n, prefix=()):
    if n == 0:
        yield prefix
    for a in range(1, n + 1):
        yield from compositions(n - a, prefix + (a,))

def is_callan(t):
    leaves = []
    def visit(x):
        if not x.children:
            leaves.append(x.label)
        for c in x.children:
            if c.label <= x.label or not visit(c):
                return False
        return True
    labels = [x.label for x in walk(t)]
    return visit(t) and leaves == sorted(leaves) and sorted(labels) == list(range(max(labels) + 1))


def phi(tree):
    """Definition 4: inverse of theta."""
    t = clone(tree)
    n = max(x.label for x in walk(t))
    if n == 0:
        return t
    one, parent = find(t, 1)
    leaves = []
    def collect_leaves(x):
        if not x.children:
            leaves.append(x.label)
        for c in x.children:
            collect_leaves(c)
    collect_leaves(t)
    f = min(leaves)
    if f == 1:
        assert parent is t and not one.children
        t.children.remove(one)
        for x in walk(t):
            if x is not t:
                x.label -= 1
        t.children.append(Tree(n, []))
        return t
    if f == 2 and t.children.index(one) != len(t.children) - 1:
        assert parent is t and one.children
        i = t.children.index(one)
        c1 = one.children.pop(0)
        t.children.insert(i, c1)
        y = t.children.pop(i + 2)
        one.children.append(y)
        two, p2 = find(t, 2)
        assert p2 is t and not two.children
        t.children.remove(two)
        for x in walk(t):
            if x is not t and x.label != 1:
                x.label -= 1
        s = phi(t)
        for x in walk(s):
            if x is not s:
                x.label += 1
        s.children.insert(0, Tree(1, []))
        return s
    assert parent is t and one.children
    i = t.children.index(one)
    b = len(one.children)
    t.children[i:i + 1] = one.children[:]
    for x in walk(t):
        if x is not t:
            x.label -= 1
    s = phi(t)
    for x in walk(s):
        if x is not s:
            x.label += 1
    s.children[i:i + b] = [Tree(1, s.children[i:i + b])]
    return s


def standardize_subtree(t):
    u = clone(t)
    labels = sorted(x.label for x in walk(u))
    mapping = {value: i for i, value in enumerate(labels)}
    for x in walk(u):
        x.label = mapping[x.label]
    return u


def standardize_u(t):
    u = clone(t)
    labels = sorted(x.label for x in walk(u) if x is not u)
    mapping = {value: i + 1 for i, value in enumerate(labels)}
    u.label = 0
    for x in walk(u):
        if x is not u:
            x.label = mapping[x.label]
    return u


def inverse_psi(t):
    """Definition 7: recover the permutation from a Callan tree."""
    n = max(x.label for x in walk(t))
    if n <= 1:
        return list(range(1, n + 1))
    u = clone(t)
    v = u.children.pop()  # V is the rightmost root-child subtree.
    left_values = sorted(x.label + 1 for x in walk(v) if x.label != n)
    right_values = sorted(x.label + 1 for x in walk(u) if x is not u)
    left_standard = inverse_psi(standardize_subtree(v))
    right_standard = inverse_psi(phi(standardize_u(u)))
    assert len(left_standard) == len(left_values)
    assert len(right_standard) == len(right_values)
    left = [left_values[i - 1] for i in left_standard]
    right = [right_values[i - 1] for i in right_standard]
    return left + [1] + right


def grow_callan(t):
    """Omega_T: add a left leaf or parent any nonempty root-child interval."""
    k = len(t.children)
    leaf = clone(t)
    for x in walk(leaf):
        if x is not leaf:
            x.label += 1
    leaf.children.insert(0, Tree(1, []))
    yield leaf
    for i in range(k):
        for j in range(i + 1, k + 1):
            child = clone(t)
            for x in walk(child):
                if x is not child:
                    x.label += 1
            children = child.children[i:j]
            child.children[i:j] = [Tree(1, children)]
            yield child


def layered_permutation(a):
    values = []
    offset = 0
    for part in a:
        values.extend(range(offset + part, offset, -1))
        offset += part
    return values


def avoids_2314(p):
    n = len(p)
    for i in range(n - 3):
        for j in range(i + 2, n - 1):
            for k in range(j + 1, n):
                if p[j] < p[i] < p[i + 1] < p[k]:
                    return False
    return True


def same_tree(a, b):
    return (
        a.label == b.label
        and len(a.children) == len(b.children)
        and all(same_tree(x, y) for x, y in zip(a.children, b.children))
    )


def standardize(p):
    ordered = sorted(p)
    rank = {value: i + 1 for i, value in enumerate(ordered)}
    return [rank[value] for value in p]


def psi_general(p):
    """Definition 5 on an arbitrary 23-1-4 avoider."""
    n = len(p)
    if n == 0:
        return Tree(0, [])
    i = p.index(1)
    left, right = p[:i], p[i + 1:]
    u = theta(psi_general(standardize(right))) if right else Tree(0, [])
    v = psi_general(standardize(left)) if left else Tree(0, [])
    out, vc = clone(u), clone(v)
    out.children.append(vc)

    def pairs(src, dst):
        yield src, dst
        for x, y in zip(src.children, dst.children):
            yield from pairs(x, y)

    sorted_left, sorted_right = sorted(left), sorted(right)
    for src, dst in pairs(u, out):
        if src is not u:
            dst.label = sorted_right[src.label - 1] - 1
    for src, dst in pairs(v, vc):
        dst.label = n if src.label == len(left) else sorted_left[src.label] - 1
    return out


def is_23_1_4_avoider(p):
    n = len(p)
    for i in range(n - 3):
        for j in range(i + 2, n - 1):
            for k in range(j + 1, n):
                if p[j] < p[i] < p[i + 1] < p[k]:
                    return False
    return True


def decreasing_prefix_before_one(p):
    i = p.index(1)
    return all(p[j] > p[j + 1] for j in range(i - 1))


def check_general(max_n):
    total_avoiders = 0
    total_k1 = 0
    total_k2 = 0
    total_universal = 0
    total_targets = 0
    total_successors = 0
    for n in range(1, max_n + 1):
        avoider_count = 0
        target_count = 0
        for p in permutations(range(1, n + 1)):
            if not is_23_1_4_avoider(p):
                continue
            avoider_count += 1
            t = psi_general(list(p))
            assert is_callan(t), (p, "Psi did not produce a Callan tree")
            assert inverse_psi(t) == list(p), (p, inverse_psi(t))
            if p[-1] == 1:
                k1_children = [inverse_psi(child) for child in grow_callan(t)]
                expected_k1 = [[x + 1 for x in p[:-1]] + [1, 2],
                               [x + 1 for x in p[:-1]] + [2, 1]]
                assert k1_children == expected_k1, (p, k1_children, expected_k1)
                total_k1 += 1
            if len(t.children) >= 2:
                left = list(p[:p.index(1)])
                right = list(p[p.index(1) + 1:])
                plus = lambda word: [x + 1 for x in word]
                operations = [(i, j) for i in range(len(t.children))
                              for j in range(i + 1, len(t.children) + 1)]
                children = list(grow_callan(t))
                actual = [inverse_psi(child) for child in children]
                expected_by_interval = {
                    (0, len(t.children) - 1): plus(left) + [1] + plus(right) + [2],
                    (len(t.children) - 1, len(t.children)): plus(left) + [2, 1] + plus(right),
                    (0, len(t.children)): plus(left) + [2] + plus(right) + [1],
                }
                for interval, expected in expected_by_interval.items():
                    index = operations.index(interval) + 1
                    assert actual[index] == expected, (p, interval, actual[index], expected)
                assert actual[0] == plus(left) + [1, 2] + plus(right), (p, actual[0])
                total_universal += 1
                if len(t.children) == 2:
                    expected_k2 = [
                        plus(left) + [1, 2] + plus(right),
                        plus(left) + [1] + plus(right) + [2],
                        plus(left) + [2] + plus(right) + [1],
                        plus(left) + [2, 1] + plus(right),
                    ]
                    assert actual == expected_k2, (p, actual, expected_k2)
                    total_k2 += 1
            if not decreasing_prefix_before_one(p):
                continue

            target_count += 1
            left = list(p[:p.index(1)])
            m = len(left)
            k = len(t.children)
            branch, labels = t.children[-1], []
            while True:
                labels.append(branch.label)
                if not branch.children:
                    break
                assert len(branch.children) == 1, (p, labels)
                branch = branch.children[0]
            expected_branch = [x - 1 for x in sorted(left)] + [n]
            assert labels == expected_branch, (p, labels, expected_branch)

            children = list(grow_callan(t))
            intervals = [(i, j) for i in range(k) for j in range(i + 1, k + 1)]
            expected_count = 1 + k * (k + 1) // 2
            assert len(children) == expected_count
            child_permutations = [inverse_psi(child) for child in children]
            assert len({tuple(q) for q in child_permutations}) == expected_count
            for index, (child, q) in enumerate(zip(children, child_permutations)):
                assert is_callan(child), (p, "invalid child tree")
                assert sorted(q) == list(range(1, n + 2))
                assert is_23_1_4_avoider(q), (p, q)
                assert same_tree(theta(phi(child)), child), (p, "theta/phi inverse")
                reaches = index > 0 and intervals[index - 1][1] == k
                expected_prefix = [x + 1 for x in left] + [2 if reaches else 1]
                assert q[:m + 1] == expected_prefix, (p, index, q, expected_prefix)
            total_successors += expected_count

        total_avoiders += avoider_count
        total_targets += target_count
        print(f"n={n}: {avoider_count} avoiders; {target_count} with decreasing prefix before 1")
    print(
        f"PASS: {total_avoiders} avoiders; {total_k1} exact k=1 cases; {total_k2} conjectural k=2 cases; {total_targets} target parents; "
        f"{total_successors} exact successors checked through n={max_n}"
    )



def check(max_n):
    total_parents = 0
    total_successors = 0
    for n in range(1, max_n + 1):
        count = 0
        for composition in compositions(n):
            t = psi_layered(composition)
            assert is_callan(t), (composition, "not a Callan tree")
            branch, labels = t.children[-1], []
            while True:
                labels.append(branch.label)
                if not branch.children:
                    break
                assert len(branch.children) == 1, composition
                branch = branch.children[0]
            expected_branch = list(range(1, composition[0])) + [n]
            assert labels == expected_branch, (composition, labels, expected_branch)

            parent = layered_permutation(composition)
            assert inverse_psi(t) == parent, (composition, inverse_psi(t), parent)
            children = list(grow_callan(t))
            k = len(composition)
            expected_count = 1 + k * (k + 1) // 2
            assert len(children) == expected_count
            child_permutations = [inverse_psi(child) for child in children]
            assert len({tuple(p) for p in child_permutations}) == expected_count

            intervals = [(i, j) for i in range(k) for j in range(i + 1, k + 1)]
            for index, (child, permutation) in enumerate(zip(children, child_permutations)):
                assert is_callan(child), (composition, "invalid successor tree")
                assert sorted(permutation) == list(range(1, n + 2))
                assert avoids_2314(permutation), (composition, permutation)
                assert same_tree(theta(phi(child)), child), (composition, "theta/phi inverse")
                reaches_right_branch = index > 0 and intervals[index - 1][1] == k
                if composition[0] == 1:
                    expected_first = 2 if reaches_right_branch else 1
                    assert permutation[0] == expected_first, (composition, index, permutation)
                else:
                    expected_prefix = list(range(composition[0] + 1, 2, -1))
                    expected_prefix.append(2 if reaches_right_branch else 1)
                    assert permutation[:composition[0]] == expected_prefix, (
                        composition, index, permutation, expected_prefix
                    )
            count += 1
            total_successors += expected_count
        assert count == 2 ** (n - 1)
        total_parents += count
        print(f"n={n}: {count} layered parents checked")
    print(f"PASS: {total_parents} parents, {total_successors} exact Callan successors through n={max_n}")



if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--max-n", type=int, default=8)
    p.add_argument("--general-max-n", type=int, default=7)
    args = p.parse_args()
    check(args.max_n)
    check_general(args.general_max_n)
