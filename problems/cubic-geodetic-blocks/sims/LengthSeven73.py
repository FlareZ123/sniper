"""Exhaustive distance-profile certificate for the length-seven theta.
Python 3, standard library only. See length-seven-budget-agent73.md.
"""
from collections import deque
from itertools import combinations, combinations_with_replacement, product
N = range(10)
P = range(3)
B = tuple(range(3, 9))
I = (0, 1, 2, 9)
E = list(combinations(P, 2)) + [(i, i+3) for i in P] + [(i+3, i+6) for i in P] + [(i+6, 9) for i in P]
adj = [set() for v in N]
for x, y in E:
    adj[x].add(y)
    adj[y].add(x)
D = []
for v in N:
    d = [99]*10
    d[v] = 0
    queue = deque([v])
    while queue:
        x = queue.popleft()
        for y in adj[x]:
            if d[y] > d[x]+1:
                d[y] = d[x]+1
                queue.append(y)
    D.append(tuple(d))
assert max(map(max,D)) == 3
S = set()
for off in product(range(4), repeat=6):
    if min(off) != 0:
        continue
    f = tuple(min(off[i]+D[b][v] for i,b in enumerate(B)) for v in N)
    desc = [sum(f[w]+1 == f[v] for w in adj[v]) for v in N]
    if all(desc[v] == 1 for v in I) and all(desc[v] <= 1 for v in B):
        S.add(f)
S = sorted(S)
G = {D[b]: b for b in B}
assert len(S) == 33 and set(G) <= set(S)

def shift(f,h):
    return tuple(x+h for x in f)
def adjacent(f,g):
    return all(abs(x-y) <= 1 for x,y in zip(f,g))
A = [(f,h,shift(f,h)) for h in (0,1) for f in S]
nt = 0
for (f,h,F),(g,k,H),(t,l,T) in combinations_with_replacement(A,3):
    if h != 0 or not (adjacent(F,H) and adjacent(F,T) and adjacent(H,T)):
        continue
    cs = []
    for v in N:
        ds = (F[v],H[v],T[v])
        m = min(ds)
        mins = [i for i in range(3) if ds[i] == m]
        if len(mins) == 1:
            cs.append(mins[0])
        elif len(mins) == 3 and v not in P:
            cs.append(3)
        else:
            break
    if len(cs) != 10 or not (cs[0] == cs[1] == cs[2]):
        continue
    if any((3 in [cs[w] for w in adj[v]] or len({cs[w] for w in adj[v]}) != len(adj[v]))
           if cs[v] == 3 else any(cs[w] not in (3,cs[v]) for w in adj[v]) for v in N):
        continue
    nt += 1
    assert len(set(cs)) == 1
    assert f == g == t and (h,k,l) == (0,1,1)
assert nt == 33
ALL = (1 << 10)-1
TC = []
for f,g,h in product(S,S,(2,3)):
    dif = [g[v]+h-f[v] for v in N]
    if all(d in (2,3) for d in dif):
        mask = sum(1<<v for v in N if dif[v] == 3)
        TC.append((f,g,h,mask))
assert len(TC) == 210
for g in S:
    masks = sorted({0} | {m for f,q,h,m in TC if q == g})
    for a,b,c in combinations_with_replacement(masks,3):
        if a&b or a&c or b&c or a|b|c != ALL:
            continue
        assert (a,b,c) == (0,0,ALL)
assert all(f == g for f,g,h,m in TC if f in G and g in G)
armtypes = {}
for i in P:
    v = tuple(1 if j == i or j == 9 else 0 if j in (3+i,6+i) else 2 for j in N)
    armtypes[v] = (3+i,6+i, (1<<(3+(i+1)%3)) | (1<<(3+(i+2)%3)))
dual = {}
for g in S:
    parents = [(G[f],h,m) for f,q,h,m in TC if q == g and f in G and f != g]
    for (b,h,m),(c,k,n) in combinations(parents,2):
        if b == c:
            continue
        assert g in armtypes
        x,y,rem = armtypes[g]
        assert {b,c} == {x,y} and h == k == 3 and not m&n and (ALL ^ (m|n)) == rem
        dual[g] = (b,c,rem)
assert set(dual) == set(armtypes)
for f,g,h in product(dual,dual,(-1,0,1)):
    H = shift(g,h)
    if adjacent(f,H):
        assert f == g
        m = sum(1<<v for v in N if H[v] == f[v]-1)
        assert m != dual[f][2]
print('PASS: 33 profiles, 33 one-sector triangle triples, 210 parent/child transitions;')
print('pure ordinary mask rigidity; 3 double-gate arm types, no compatible defect edge.')
