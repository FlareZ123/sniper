from itertools import permutations

n = 4
d = (n-1)**2+1
G = set()
for p in permutations(range(n)):
    for c in (1, 2):
        G.add(tuple(c * int(p[i] == j)
                    for i in range(n-1) for j in range(n-1))+(c,))
assert len(G)==48
zero=(0,)*d
seen={zero}
front={zero}
counts=[1]
while len(seen)<3**d:
    nxt={tuple((a+b)%3 for a,b in zip(x,g))
         for x in front for g in G} - seen
    assert nxt, 'incomplete generator span'
    seen.update(nxt)
    front=nxt
    counts.append(len(nxt))
    print(len(counts)-1, len(nxt), len(seen), flush=True)
assert len(seen)==59049
assert len(counts)-1<=6
assert counts==[1,48,996,10400,37540,10016,48]
print('PASS', counts)
