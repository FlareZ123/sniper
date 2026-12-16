#!/usr/bin/env python3
"""Independent exact Kirchhoff replay of the two order-20 cut-two exceptions."""
from fractions import Fraction as F

GRAPHS = [
    {
        "edges": [(0,9),(0,10),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(3,5),(3,6),(3,7),(3,8),(3,9),(3,10),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(5,7),(5,8),(5,9),(5,10),(6,7),(6,8),(6,9),(6,10),(7,8),(7,10),(8,9),(11,13),(11,14),(11,15),(11,16),(11,17),(11,18),(11,19),(12,13),(12,14),(12,15),(12,16),(12,17),(12,18),(12,19),(13,14),(13,15),(13,16),(13,17),(13,18),(13,19),(14,15),(14,16),(14,17),(14,18),(14,19),(15,16),(15,17),(15,18),(15,19),(16,17),(16,18),(16,19),(17,18),(17,19),(18,19),(0,11),(0,12)],
        "expected": F(486142935542417,149832637177080),
    },
    {
        "edges": [(0,9),(0,10),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(3,5),(3,6),(3,7),(3,8),(3,9),(3,10),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(5,6),(5,7),(5,8),(5,10),(6,7),(6,8),(6,10),(7,8),(7,9),(8,9),(9,10),(11,13),(11,14),(11,15),(11,16),(11,17),(11,18),(11,19),(12,13),(12,14),(12,15),(12,16),(12,17),(12,18),(12,19),(13,14),(13,15),(13,16),(13,17),(13,18),(13,19),(14,15),(14,16),(14,17),(14,18),(14,19),(15,16),(15,17),(15,18),(15,19),(16,17),(16,18),(16,19),(17,18),(17,19),(18,19),(0,11),(0,12)],
        "expected": F(8840851002465158,2723234911692295),
    },
]
A = F(1674427,8769900)
M = -F(4172173,26309700)
TARGET = 19*A + 2*M

def solve(matrix, rhs):
    n = len(rhs)
    a = [list(row) + [rhs[i]] for i, row in enumerate(matrix)]
    for col in range(n):
        pivot = next((r for r in range(col,n) if a[r][col]), None)
        if pivot is None:
            raise ArithmeticError("singular grounded Laplacian")
        a[col], a[pivot] = a[pivot], a[col]
        p = a[col][col]
        a[col] = [x/p for x in a[col]]
        for r in range(n):
            if r == col or not a[r][col]:
                continue
            q = a[r][col]
            a[r] = [x-q*y for x,y in zip(a[r],a[col])]
    return [a[i][-1] for i in range(n)]

def potential(edges, root, target, modified):
    vertices = [v for v in range(20) if v != root]
    index = {v:i for i,v in enumerate(vertices)}
    L = [[F(0) for _ in vertices] for _ in vertices]
    for u,v in edges:
        c = F(6,7) if modified and target in (u,v) else F(1)
        if u != root: L[index[u]][index[u]] += c
        if v != root: L[index[v]][index[v]] += c
        if u != root and v != root:
            L[index[u]][index[v]] -= c
            L[index[v]][index[u]] -= c
    rhs = [F(int(v == target)) for v in vertices]
    vals = solve(L,rhs)
    return {root:F(0), **dict(zip(vertices,vals))}

def score(edges, root):
    total = F(0)
    baseline = F(0)
    for target in range(20):
        if target == root: continue
        old = potential(edges,root,target,False)
        new = potential(edges,root,target,True)
        old_sum = F(0)
        new_sum = F(0)
        for u,v in edges:
            if target not in (u,v): continue
            other = v if u == target else u
            i_old = old[target]-old[other]
            i_new = F(6,7)*(new[target]-new[other])
            total += i_old*i_new
            baseline += i_old*i_old
            old_sum += i_old
            new_sum += i_new
        assert old_sum == 1 and new_sum == 1
    return total, baseline

def main():
    for i, item in enumerate(GRAPHS,1):
        edges = item["edges"]
        assert all(u < v for u,v in edges) and len(set(edges)) == 78
        deg = [0]*20
        for u,v in edges:
            deg[u] += 1
            deg[v] += 1
        roots = [v for v,d in enumerate(deg) if d == 4]
        assert len(roots) == 1 and all(d == 8 for v,d in enumerate(deg) if v != roots[0])
        value, baseline = score(edges,roots[0])
        assert value == item["expected"], (i,value,item["expected"])
        margin = TARGET-value
        assert margin > 0 and value <= baseline
        print(f"graph {i}: root={roots[0]}, edges={len(edges)}, Jcross={value}, J0={baseline}, margin={margin}")
    print("PASS: both exceptional Kirchhoff scores independently reproduced exactly")

if __name__ == "__main__":
    main()
