"""Independent direct-flip traversal for C(10,4), Python 3.10+."""
from collections import Counter, deque
from itertools import combinations

N = 10
triangles = [t for t in combinations(range(N), 3)
             if min((t[1]-t[0], t[2]-t[1], N+t[0]-t[2])) >= 2]
index = {t:i for i,t in enumerate(triangles)}

def mask(items):
    return sum(1 << index[t] for t in items)

def unpack(s):
    return tuple(t for i,t in enumerate(triangles) if s >> i & 1)

def crosses(a,b):
    # Strict cyclic alternation: disjoint and membership alternates on six vertices.
    if set(a) & set(b):
        return False
    labels = [v in a for v in sorted(a+b)]
    return all(labels[i] != labels[(i+1)%6] for i in range(6))

conflicts = [mask(t for t in triangles if crosses(a,t)) for a in triangles]
fan = mask(t for t in triangles if 0 in t)
assert len(triangles) == 50 and fan.bit_count() == 15
assert all(not (fan & conflicts[i]) for i in range(50) if fan >> i & 1)

def neighbors(s):
    for i, c in enumerate(conflicts):
        bit = 1 << i
        if s & bit:
            continue
        hit = s & c
        # Every replacement must remove all conflicts with the inserted triangle.
        if hit.bit_count() == 1:
            yield (s ^ hit) | bit
        elif hit == 0:
            # Retains completeness even without invoking maximality.
            for j in range(50):
                if s >> j & 1:
                    yield (s ^ (1 << j)) | bit

states = [fan]
ids = {fan:0}
adj = []
for s in states:  # Python list iterator includes appended states
    row = []
    for t in neighbors(s):
        if t not in ids:
            ids[t] = len(states)
            states.append(t)
        row.append(ids[t])
    assert len(row) == len(set(row))
    adj.append(row)
assert all(u in adj[v] for u,row in enumerate(adj) for v in row)

def distances(u):
    d = [-1]*len(states)
    d[u] = 0
    q = deque([u])
    while q:
        v = q.popleft()
        for w in adj[v]:
            if d[w] == -1:
                d[w] = d[v]+1
                q.append(w)
    assert -1 not in d
    return d

ecc = Counter()
diameter = -1
pair = None
for u in range(len(states)):
    d = distances(u)
    e = max(d)
    ecc[e] += 1
    if e > diameter:
        diameter, pair = e, (u, d.index(e))
print('triangles:',len(triangles))
print('vertices:',len(states),'edges:',sum(map(len,adj))//2)
print('degrees:', sorted(Counter(map(len,adj)).items()))
print('eccentricities:',sorted(ecc.items()))
print('diameter:',diameter)
print('independent witness:',*[unpack(states[u]) for u in pair],sep='\n')
A = [(0,2,4),(0,2,5),(0,2,6),(0,2,8),(0,3,8),(0,4,6),(0,4,8),(0,6,8),(1,6,8),(2,4,6),(2,4,7),(2,4,8),(2,6,8),(4,6,8),(4,6,9)]
B = [(0,5,7),(1,3,5),(1,3,6),(1,3,7),(1,3,9),(1,4,9),(1,5,7),(1,5,9),(1,7,9),(2,7,9),(3,5,7),(3,5,8),(3,5,9),(3,7,9),(5,7,9)]
print('candidate witness distance:',distances(ids[mask(A)])[ids[mask(B)]])
assert diameter == 21 and distances(ids[mask(A)])[ids[mask(B)]] == 21
