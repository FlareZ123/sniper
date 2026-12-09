"""Dependency-free exact check of Agent 32's WOWII 253 witness."""
from collections import Counter
from itertools import combinations

rows = [[1,6,9,11,12,13],[0,10,14,15,16,17],[3,7,9,18,19,20],[2,6,8,10,21,22],[5,8,23,24,25,26],[4,7,11,27,28,29],[0,3],[2,5,12,15],[3,4],[0,2],[1,3],[0,5],[0,7,22,26],[0,19,21,23,29],[1],[1,7,21,24],[1,26,29],[1,18,22,23,27],[2,17,26],[2,13,24],[2],[3,13,15,26,27],[3,12,17,24,29],[4,13,17],[4,15,19,22],[4],[4,12,16,18,21],[5,17,21],[5],[5,13,16,22]]
n = len(rows)
V = set(range(n))
N = list(map(set, rows))
assert n == 30
for v in V:
    assert v not in N[v] and N[v] <= V and len(N[v]) == len(rows[v])
    assert all(v in N[w] for w in N[v])
seen = {0}
while True:
    nxt = seen.union(*(N[v] for v in seen))
    if nxt == seen:
        break
    seen = nxt
assert seen == V
for u,v in combinations(range(n), 2):
    assert len(N[u] & N[v]) <= 1, (u,v, "C4")
    if v in N[u]:
        assert not N[u] & N[v], (u,v,"C3")
cycle = [0,6,3,2,9]
assert all(cycle[(i+1)%5] in N[cycle[i]] for i in range(5))
counts = Counter(map(len,N))
assert counts == {1:4,2:5,3:5,4:5,5:5,6:6}
assert sum(map(len,N)) == 110
D = set(range(6))
assert all(N[v] & D for v in V)
forced = {1,2,4,5}
assert [N[v] for v in [14,20,25,28]] == [{1},{2},{4},{5}]
assert not N[1] & N[2]
assert not (N[1] | N[2]) & forced
# Optional independent exhaustive lower check of all 5-sets (monotonicity).
masks = [sum(1 << v for v in x) for x in N]
full = (1 << n)-1
for S in combinations(range(n),5):
    u = 0
    for v in S:
        u |= masks[v]
    assert u != full, S
print("PASS: n=30 m=55 girth=5 gamma_t=6 unique degree mode=6; 142506 five-sets excluded")
