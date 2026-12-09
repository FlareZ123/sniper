"""Exact finite certificate and active-set factor counts; standard library only."""
from collections import Counter
MASKS = (27652, 12400, 1984, 468, 1178, 6440,
         18961, 25098, 8269, 18563, 5409, 4646)
N = 15
assert all(m.bit_count() == 5 for m in MASKS)
assert all(sum(m >> x & 1 for m in MASKS) == 4 for x in range(N))
balanced = 0
feasible = Counter()
for s in range(1 << N):
    t = [(s & m).bit_count() for m in MASKS]
    balanced += all(2 <= n <= 3 for n in t)
    if min(t) < 2:
        continue
    slots = [y for y, n in enumerate(t) for _ in range(n - 2)]
    if len(slots) > s.bit_count():
        continue
    mate = {}
    def augment(i, seen):
        options = s & MASKS[slots[i]]
        while options:
            bit = options & -options
            options ^= bit
            if bit in seen:
                continue
            seen.add(bit)
            if bit not in mate or augment(mate[bit], seen):
                mate[bit] = i
                return True
        return False
    if all(augment(i, set()) for i in range(len(slots))):
        feasible[s.bit_count()] += 1
assert balanced == 0
assert feasible == {7: 69, 8: 1040}, feasible
s = 3194
deleted = {(1,4), (3,5), (4,4), (5,1)}
edges = {(x,y) for y,m in enumerate(MASKS) for x in range(N)
         if s >> x & 1 and m >> x & 1}
assert deleted <= edges
edges -= deleted
assert all(sum(x == i for x,y in edges) in (0,3,4) for i in range(N))
assert all(sum(y == j for x,y in edges) == 2 for j in range(len(MASKS)))
print("balanced colorings:", balanced, "factor active sets:", dict(sorted(feasible.items())))
print("explicit factor valid")
