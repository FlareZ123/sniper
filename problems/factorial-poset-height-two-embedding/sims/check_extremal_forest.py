"""Direct factorial-poset to Stanley-forest injection and exact inverse."""
from itertools import product
from math import factorial


def labels(t):
    return [t[0]] + [x for c in t[1] for x in labels(c)]


def relabel(t, d):
    return (d[t[0]], tuple(relabel(c, d) for c in t[1]))


def rotate(t, forward):
    s = sorted(labels(t))
    target = s[-1:] + s[:-1] if forward else s[1:] + s[:1]
    return relabel(t, dict(zip(s, target)))


def alternate(t, depth=0):
    # Descendant rotations first, then rotate the whole odd subtree.
    t = (t[0], tuple(alternate(c, depth+1) for c in t[1]))
    return rotate(t, True) if depth % 2 else t


def increase(t, depth=0):
    # Inverse order: rotate odd subtree before its descendants.
    assert t[0] == (max(labels(t)) if depth % 2 else min(labels(t)))
    if depth % 2:
        t = rotate(t, False)
    return (t[0], tuple(increase(c, depth+1) for c in t[1]))


def encode(a):
    n = len(a)
    children = [[] for _ in range(n+1)]
    for i, p in enumerate(a, 1):
        assert 0 <= p < i
        children[p].append(i)
    def build(v):
        return (v, tuple(build(w) for w in children[v]))
    def edges(t):
        return [tuple(sorted((t[0], c[0]))) for c in t[1]] + [e for c in t[1] for e in edges(c)]
    return tuple(sorted(e for v in children[0] for e in edges(alternate(build(v)))))


def decode(n, edges):
    nbr = [[] for _ in range(n+1)]
    for u, v in edges:
        assert 1 <= u < v <= n
        nbr[u].append(v)
        nbr[v].append(u)
    seen = set()
    def build(v, p):
        assert v not in seen
        seen.add(v)
        return (v, tuple(build(w, v) for w in nbr[v] if w != p))
    a = [0]*n
    def recover(t, p):
        assert p < t[0]
        a[t[0]-1] = p
        for c in t[1]:
            recover(c, t[0])
    # The first unused label is the minimum of its component.
    for v in range(1, n+1):
        if v not in seen:
            recover(increase(build(v, 0)), 0)
    return tuple(a)


def main(max_n=8):
    for n in range(max_n+1):
        out = set()
        for a in product(*(range(i) for i in range(1,n+1))):
            e = encode(a)
            assert len(e) == n-a.count(0)
            assert not ({u for u,v in e} & {v for u,v in e})
            assert decode(n,e)==a
            assert e not in out
            out.add(e)
        assert len(out)==factorial(n)
        print(n,len(out),flush=True)

if __name__ == '__main__':
    main()
