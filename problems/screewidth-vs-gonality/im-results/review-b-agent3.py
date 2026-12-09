"""Independent exact chip-firing equivalence census for the nine-vertex graph."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from collections import Counter, defaultdict
from math import lcm

n = 9
edges = [(i, 4+i) for i in range(4) for _ in range(6)]
edges += [(i,j) for i in range(4) for j in range(i+1,4)]
edges += [(4+i,8) for i in range(4)]
A = [[0]*n for _ in range(n)]
for u,v in edges:
    A[u][u] += 1
    A[v][v] += 1
    A[u][v] -= 1
    A[v][u] -= 1
m = n-1
B = [[F(A[i][j]) for j in range(m)] +
     [F(i==j) for j in range(m)] for i in range(m)]
det = F(1)
for i in range(m):
    p = next(j for j in range(i,m) if B[j][i])
    if p != i:
        B[i], B[p] = B[p], B[i]
        det = -det
    v = B[i][i]
    det *= v
    B[i] = [x/v for x in B[i]]
    for j in range(m):
        if j != i:
            v = B[j][i]
            B[j] = [x-v*y for x,y in zip(B[j],B[i])]
inv = [row[m:] for row in B]
mod = lcm(*(x.denominator for row in inv for x in row))
keys = [tuple(int(inv[i][j]*mod)%mod for i in range(m))
        for j in range(m)] + [(0,)*m]
print("det",det,"exponent",mod)
for d in (4,5):
    groups = defaultdict(list)
    for D in combinations_with_replacement(range(n),d):
        key = tuple(sum(keys[j][i] for j in D)%mod for i in range(m))
        groups[key].append(D)
    winners = [g for g in groups.values()
               if len(set().union(*map(set,g))) == n]
    binary = sum(len(set(D))==d for g in winners for D in g)
    print("degree",d,"divisors",sum(map(len,groups.values())),
          "classes",len(groups),"sizes",sorted(Counter(map(len,groups.values())).items()),
          "winning classes",len(winners),"binary winners",binary)
    for g in winners:
        print(g)
    assert (len(groups),len(winners),binary) == (
        (490,0,0) if d==4 else (1242,1,1))
