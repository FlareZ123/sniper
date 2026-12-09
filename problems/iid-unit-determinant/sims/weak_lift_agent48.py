"""Exhaustive F3 weak basis-preservation test for PG(3,2) minus mask 14."""
from itertools import combinations, product

ROWS = tuple(range(4))
POINTS = (15, 3, 5, 6, 7, 9, 10, 11, 12, 13)

def bit(p, i):
    return (p >> i) & 1

def det(a):
    if not a:
        return 1
    return sum((-1)**j * x * det([row[:j] + row[j+1:] for row in a[1:]])
               for j, x in enumerate(a[0]))

def domain(p):
    if p == 15:
        return [(1, 1, 1, 1)]
    first = next(i for i in ROWS if bit(p, i))
    return list(product(*[(1,) if i == first else (-1, 1) if bit(p, i)
                          else (-1, 0, 1) for i in ROWS]))

def valid(es):
    for rs in combinations(ROWS, len(es)):
        binary = [[bit(p, i) for p, v in es] for i in rs]
        if det(binary) % 2:
            ternary = [[v[i] for p, v in es] for i in rs]
            if det(ternary) % 3 == 0:
                return False
    return True

nodes = 0

def search(ps, assigned):
    global nodes
    nodes += 1
    if not ps:
        return assigned
    p = ps[0]
    for v in domain(p):
        e = (p, v)
        if all(valid((e,) + es) for k in (1, 2, 3)
               for es in combinations(assigned, k)):
            result = search(ps[1:], (e,) + assigned)
            if result is not None:
                return result
    return None

if __name__ == '__main__':
    ans = search(POINTS, ())
    print('domains:', [len(domain(p)) for p in POINTS])
    print('visited nodes:', nodes)
    print('solution:', ans)
    assert ans is None and nodes == 151
