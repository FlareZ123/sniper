"""Finite-state twin/forest theorem and explicit infinite fixed-hole obstruction.
Python standard library; companion to TwinForest43.lean.
"""
from collections import Counter
from itertools import product


def swap(mask):
    return (mask & 9) | ((mask & 2) << 1) | ((mask & 4) >> 1)


def xor_sum(a, b):
    return sum(1 << k for k in range(4)
               if any((a >> i & 1) and (b >> (i ^ k) & 1) for i in range(4)))


X = [[xor_sum(a, b) for b in range(16)] for a in range(16)]
LEAF = (0, 2, 1, 0, 1)


def attach(a, b):
    a0, a1, c0, c1, n = a
    b0, b1, d0, d1, m = b
    sa, da, sc, dc = b0, swap(b1) | d1, d0, b1 | swap(b1)
    k = n + m
    k = k if k <= 4 else 5 + (k % 2 == 0)
    return (X[a0][sa] | X[a1][da], X[a1][sa] | X[a0][da],
            X[c0][sc] | X[c1][dc], X[c1][sc] | X[c0][dc], k)


def closure():
    states = [LEAF]
    seen = {LEAF}
    i = 0
    while i < len(states):
        a = states[i]
        for b in states[:i+1]:
            for s in (attach(a, b), attach(b, a)):
                if s not in seen:
                    seen.add(s)
                    states.append(s)
        i += 1
    assert len(states) == 23
    assert all(attach(a, b) in seen for a in states for b in states)
    bad = [s for s in states if s[-1] % 2 == 0 and not ((s[0] | s[2]) & 8)]
    assert bad == [(1, 6, 1, 6, 4)]
    edge = attach(LEAF, LEAF)
    path4 = attach(LEAF, attach(LEAF, edge))
    star4 = attach(attach(edge, LEAF), LEAF)
    assert not ((path4[0] | path4[2]) & 8)
    assert (star4[0] | star4[2]) & 8
    return seen


def family(k):
    """Return blue order of odd prism, with red order range(4*k+3), hole 0."""
    assert k >= 1
    p, q = ('p', 0), ('q', 0)
    U = [[('r0', i), ('b0', i), ('b1', i), ('r1', i)] for i in range(k)]
    V = [[('b0', i), ('r1', i), ('r0', i), ('b1', i)] for i in reversed(range(k))]
    word = [p] + sum(U, []) + [p, q] + sum(V, []) + [q]
    N = len(word)
    ends = {}
    for i, t in enumerate(word):
        ends.setdefault(t, []).append(i)
    D = {}
    for t, (u, v) in ends.items():
        assert (u // 2) % 2 == (v // 2) % 2
        D[u], D[v] = v, u
    # Layer-single edges (2j,2j+1), spokes (2j+1,2j+2 mod N).
    # The label of a spoke is its index +1; 0 is the inserted hole.
    label = lambda i: ((i+1)//2) % (N//2) + 1
    orders = []
    for t in (p, q):
        u, v = ends[t]
        order = [0, label(u)]
        while u != v:
            u ^= 1
            order.append(label(u))
            if u == v:
                break
            u = D[u]
            order.append(label(u))
        assert len(order) == N//2+1 and len(set(order)) == len(order)
        orders.append(order)
    rename = {x:i for i,x in enumerate(orders[0])}
    blue = tuple(rename[x] for x in orders[1])
    formula = (0, 4*k+2) + tuple(x for j in reversed(range(1,k+1))
                               for x in (4*j,4*j-2,4*j+1,4*j-1)) + (1,)
    assert blue == formula
    return blue


def check_family(k):
    # Independently reconstruct actual compression, not the generating word.
    from rare_type_circuits_agent43 import compression
    blue = family(k)
    data = compression(blue)
    C, _, D, eps, _ = data
    assert len(C) == 1
    pos = {v:i for i,v in enumerate(C[0])}
    chords = [sorted((pos[u], pos[v])) for u,v in D]
    adj = [set() for _ in D]
    for i, (a,b) in enumerate(chords):
        for j, (c,d) in enumerate(chords[:i]):
            if a<c<b<d or c<a<d<b:
                adj[i].add(j); adj[j].add(i)
    p,q = (i for i,e in enumerate(eps) if e)
    rem = set(range(len(D))) - {p,q}
    assert adj[p] == adj[q] == rem
    blocks = 0
    while rem:
        start = min(rem); comp = {start}; stack = [start]
        while stack:
            u = stack.pop()
            for v in adj[u] - {p,q} - comp:
                comp.add(v); stack.append(v)
        assert len(comp)==4
        assert sorted(len(adj[u] & comp) for u in comp)==[1,1,2,2]
        rem -= comp; blocks += 1
    assert blocks == k
    # Four singleton classes and one odd-gap class certify M-only positivity.
    S = set(range(len(blue))) - {1,2,3,4}
    assert len(S) >= 3 and len(S)%2 == 1
    for order in (tuple(range(len(blue))),blue):
        a = [i for i,v in enumerate(order) if v in S]
        assert all((a[(i+1)%len(a)]-a[i])%len(blue)%2 == 1 for i in range(len(a)))
    return blue


def brute_forest(edges, n):
    adj = [set() for _ in range(n)]
    for u,v in edges:
        adj[u].add(v); adj[v].add(u)
    for t in product(range(3), repeat=n):
        if (sum(x==0 for x in t)%2 != 1 or
            sum(x==1 for x in t)%2 != 1):
            continue
        if all(sum(t[v]!=t[u] for v in adj[u])%2 == (t[u]!=2) for u in range(n)):
            return True
    return False


def main():
    states=closure()
    print('PASS 23-state closure, 529 ordered transitions, unique bad even size class')
    assert not brute_forest([(0,1),(1,2),(2,3)],4)
    assert brute_forest([(0,1),(0,2),(0,3)],4)
    for k in range(1,101):
        blue = check_family(k)
        if k <= 3:
            print('k', k, 'blue', blue)
    from rare_type_circuits_agent43 import compression, exact
    for k in (1,2,3):
        assert exact(compression(family(k))) is None
    print('PASS 100 explicit prism reconstructions and M-only witnesses; exact fixed-hole failure at k=1,2,3')


if __name__ == '__main__':
    main()
