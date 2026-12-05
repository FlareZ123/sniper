"""Exact independent disjoint-pair replay of two schedules and cyclic obstruction."""
from itertools import combinations

V = {sum(1 << i for i in c) for c in combinations(range(9), 3)}
P = [(a, b, 511 ^ a ^ b) for a, b in combinations(sorted(V), 2) if not a & b]
assert len(V) == 84 and len(P) == 840

def step(old):
    return old | {c for a,b,c in P if a in old and b in old}

def replay(seq, tail, expected):
    assert set(seq) <= V and len(set(seq)) == len(seq)
    b = set()
    sizes = []
    for x in seq:
        b = step(b) | {x}
        sizes.append(len(b))
    for _ in range(tail):
        b = step(b)
        sizes.append(len(b))
    assert sizes == expected and b == V, sizes
    print(len(seq), "sources:", sizes)

replay([28,56,388,7,224,11,400,97], 3, [1,2,3,5,8,13,20,31,44,71,84])
replay([134,37,324,328,292,88,35,194,224], 1, [1,2,3,4,7,11,18,30,52,84])

b = {7,14,28,56,112,224,193}
sizes = [len(b)]
for _ in range(5):
    q = step(b)
    sizes.append(len(q))
    if q == b:
        break
    b = q
assert sizes == [7,16,26,43,45,45] and step(b) == b
b |= {131}
tail = [len(b)]
for _ in range(3):
    b = step(b)
    tail.append(len(b))
assert tail == [46,56,73,83] and V-b == {146}
assert step(b) == V
print("cyclic closure:", sizes, "tail:", tail, "missing:", V-b)
print("PASS")
