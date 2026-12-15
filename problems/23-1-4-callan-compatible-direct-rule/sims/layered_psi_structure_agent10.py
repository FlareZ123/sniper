#!/usr/bin/env python3
"""Finite checker for the layered restriction of Beaton--Britt Psi."""
from dataclasses import dataclass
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

def check(max_n):
    total = 0
    for n in range(1, max_n + 1):
        count = 0
        for a in compositions(n):
            t = psi_layered(a)
            assert is_callan(t), (a, "not Callan")
            branch, labels = t.children[-1], []
            while True:
                labels.append(branch.label)
                if not branch.children:
                    break
                assert len(branch.children) == 1, a
                branch = branch.children[0]
            expected = list(range(1, a[0])) + [n]
            assert labels == expected, (a, labels, expected)
            count += 1
        assert count == 2 ** (n - 1)
        total += count
        print(f"n={n}: {count} compositions checked")
    print(f"PASS: {total} layered permutations through n={max_n}")

if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--max-n", type=int, default=10)
    check(p.parse_args().max_n)
