"""Independent exact minimum-pencil census for small rook rectangles.
Requires sympy. Enumerates effective divisors at Speeter's known gonality.
"""
from collections import Counter, defaultdict
from itertools import product
from sympy import Matrix

def compositions(n, d):
    if n == 1:
        yield (d,)
    else:
        for i in range(d + 1):
            for rest in compositions(n - 1, d - i):
                yield (i,) + rest

def census(m, n):
    V = list(product(range(m), range(n)))
    N = len(V)
    adj = [[int(u != v and (u[0] == v[0] or u[1] == v[1]))
            for v in V] for u in V]
    L = Matrix([[sum(adj[i]) if i == j else -adj[i][j]
                 for j in range(N - 1)] for i in range(N - 1)])
    det = abs(int(L.det()))
    A = L.inv() * det
    A = [[int(A[i,j]) for j in range(N-1)] for i in range(N-1)]
    classes = defaultdict(lambda: [0, 0])
    for C in compositions(N, (m-1)*n):
        key = tuple(sum(a*c for a,c in zip(row,C)) % det for row in A)
        entry = classes[key]
        entry[0] += 1
        entry[1] |= sum(1 << i for i,c in enumerate(C) if c)
    full = (1 << N) - 1
    return dict(sorted(Counter(count for count, mask in classes.values()
                               if mask == full).items()))

if __name__ == "__main__":
    cases = {(2,2): {2:2,3:2}, (2,3): {2:1}, (2,4): {2:1},
             (3,3): {2:6,3:9,4:6}, (3,4): {2:3}}
    for (m,n), expected in cases.items():
        result = census(m,n)
        print(m,n,result,flush=True)
        assert result == expected
