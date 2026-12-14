"""Exact integer construction with d(K_(4q+3)) <= 2q+5.

The proof is in clique_bouquet_half_upper_agent71.md.  Only the Python standard
library is used; all matrices are literal symmetric loopless Boolean factors.
"""

import json


def construct(q, triangle_c_edge=False):
    assert isinstance(q, int) and q >= 1
    old = 4*q+1
    n = old+2
    b = [[0]*n for _ in range(n)]
    c = [[0]*n for _ in range(n)]
    for i in range(old):
        b[i][(i+1) % old] = b[(i+1) % old][i] = 1
        for j in range(old):
            c[i][j] = int(((j-i) % old) % 4 in (2, 3))
    u = [1-c[i][0] for i in range(old)]
    for v in (old, old+1):
        b[0][v] = b[v][0] = 1
        for i in range(old):
            c[i][v] = c[v][i] = u[i]
    b[old][old+1] = b[old+1][old] = 1
    c[old][old+1] = c[old+1][old] = int(triangle_c_edge)
    return b, c, u


def verify(q, triangle_c_edge=False):
    b, c, u = construct(q, triangle_c_edge)
    n, old = len(b), len(u)
    kernel = [2*x-1 for x in u] + [-1,-1]
    assert sum(kernel) == -1
    assert sum(x == 1 for x in kernel) == 2*q+1
    assert all(sum(b[i][j]*kernel[j] for j in range(n)) == 0 for i in range(n))
    for factor in (b, c):
        assert all(factor[i][i] == 0 for i in range(n))
        assert all(factor[i][j] in (0,1) and factor[i][j] == factor[j][i]
                   for i in range(n) for j in range(n))
    errors = []
    max_product = 0
    for i in range(n):
        for j in range(n):
            product = sum(b[i][k]*c[k][j] for k in range(n))
            max_product = max(max_product, product)
            discrepancy = product-int(i != j)
            expected = 0
            if i == 0:
                expected = 2*u[j] if j < old else 1+int(triangle_c_edge)
            elif i == j and i >= old:
                expected = 1+int(triangle_c_edge)
            assert discrepancy == expected, (q, i, j, discrepancy, expected)
            if discrepancy:
                errors.append([i, j, discrepancy])
    assert sum(u) == 2*q+1 and u[0] == 1
    assert len(errors) == 2*q+5 == (n+7)//2
    return {"q":q,"n":n,"ordered_errors":len(errors),
            "max_product":max_product,"triangle_c_edge":bool(triangle_c_edge)}


if __name__ == "__main__":
    cases = [verify(q, z) for q in range(1,21) for z in (False,True)]
    print(json.dumps({"status":"PASS","cases":cases}, indent=2))
