"""Literal signed double-triangle test, plus signed-pair flexibility tests.
No external dependencies. A loop's two endpoint bits are counted twice.
"""
from itertools import product
from collections import Counter


def residues(edges, offsets):
    """All three-vertex red-count residues, using actual binary edge bits."""
    states = {(0, 0, 0)}
    for i, j, sign in edges:
        out = set()
        for state in states:
            for x in (0, 1):
                t = list(state)
                t[i] += x
                t[j] += x ^ sign
                out.add(tuple(a % 4 for a in t))
        states = out
    return {tuple((a+b) % 4 for a, b in zip(s, offsets)) for s in states}


def check_good(res, c):
    return any(all(a % 2 == c for a in r) and r[0] != r[1]
               and r[0] != r[2] for r in res)


def edges_for(m, p, q):
    edges = []
    for (i,j), neg in zip(((0,1),(0,2),(1,2)), m):
        edges.extend([(i,j,0)]*(2-neg) + [(i,j,1)]*neg)
    for i in range(3):
        edges.extend([(i,i,0)]*p[i] + [(i,i,1)]*q[i])
    return edges


def main():
    tested = Counter()
    failures = Counter()
    for m in product(range(2), range(2), range(3)):
        for p in product(range(3), repeat=3):
            for q in product(range(2), repeat=3):
                c = (sum(m)+sum(p)) % 2
                # Nonloop degree = 4, every loop adds two.
                offsets = tuple(2+a+b for a,b in zip(p,q))
                res = residues(edges_for(m,p,q), offsets)
                tested[c] += 1
                if not check_good(res,c):
                    failures[c] += 1
                    assert c == 1 and p == (0,0,0)
    assert tested == {0:1296,1:1296}
    assert failures == {1:10}
    print('double triangle', dict(tested), 'failures', dict(failures))
    checks = 0
    for p,q in product(range(15), repeat=2):
        if p+q < 3:
            continue
        for t in (0,1):
            states = {((a+b)%4,(a+q-b)%4)
                      for a in range(p+1) for b in range(q+1)
                      if (a+b)%2 == t}
            assert any(((a+2)%4,(b+2)%4) in states for a,b in states)
            checks += 1
    print('large pair profiles', checks)
    # Independently test compression of every positive/negative loop count
    # up to 10 against its categories, with literal incidence bits.
    checks = 0
    for p,q in product(range(11), repeat=2):
        cat = 0 if not p else 1 if p%2 else 2
        actual = {(2+p+2*q+2*j)%4 for j in range(p+1)}
        compressed = {(2+cat+2*(q%2)+2*j)%4 for j in range(cat+1)}
        assert actual == compressed
        checks += 1
    print('loop compression profiles', checks, 'PASS')


if __name__ == '__main__':
    main()
