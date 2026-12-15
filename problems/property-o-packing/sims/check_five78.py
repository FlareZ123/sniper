import itertools

W = [(0,1,2,3,4),(3,7,1,4,0),(2,7,0,1,4),(1,3,5,0,6),(2,4,6,0,7),(6,7,2,4,3),(7,2,3,1,4),(6,1,3,5,2),(7,2,4,6,1),(2,0,7,6,5),(5,3,1,7,4),(1,0,5,7,6),(3,0,5,6,7),(2,6,4,3,0),(1,6,3,4,0),(5,4,3,2,0),(2,6,0,4,1),(6,3,2,4,1),(6,3,1,4,7),(7,3,6,2,5),(1,6,0,4,7),(2,0,6,7,3),(7,4,2,5,3),(4,6,3,2,5),(2,7,4,0,3),(7,3,1,5,2),(6,4,5,1,2),(3,4,6,7,0),(4,5,7,6,0),(4,7,2,6,5),(0,2,1,7,3),(1,0,3,6,7),(6,2,1,3,7),(7,4,5,2,1),(3,1,7,5,6),(4,7,5,1,6),(0,1,5,3,2),(0,2,7,6,1),(5,4,7,0,3),(5,0,4,1,2)]
assert len(W) == len({frozenset(e) for e in W}) == 40
assert all(len(e) == len(set(e)) == 5 and set(e) <= set(range(8)) for e in W)
for a,b in itertools.combinations(W,2):
    common = set(a)&set(b)
    assert tuple(v for v in a if v in common) != tuple(v for v in b if v in common)
covered = 0
for p in itertools.permutations(range(8)):
    rank = {x:i for i,x in enumerate(p)}
    c = sum(all(rank[a]<rank[b] for a,b in zip(w,w[1:])) for w in W)
    assert c <= 1
    covered += c
assert covered == 40*336 == 13440
print("PASS: 40 distinct edges, 780 pairs, 40320 orders, 13440 covered")
