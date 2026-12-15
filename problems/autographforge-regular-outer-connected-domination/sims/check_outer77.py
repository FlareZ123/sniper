from itertools import combinations, product

N = 77
V = range(N)
S = {6, 1, 11, 2, 10, 3, 9, 13, 23, 17, 19}

def add(a, b):
    return ((a // 12 + b // 12) % 2) * 12 + (a % 12 + b % 12) % 12

Q = [{add(a, s) for s in S} for a in range(24)]
assert all(len(Q[a]) == 11 and a not in Q[a] for a in range(24))
assert all((b in Q[a]) == (a in Q[b]) for a, b in product(range(24), repeat=2))
assert all(Q[a] & Q[b] & Q[c] for a, b, c in product(range(24), repeat=3))
assert not (Q[0] & Q[1] & Q[2] & Q[3])

adj = [set() for _ in V]
def edge(a, b):
    assert a != b
    adj[a].add(b)
    adj[b].add(a)

for a, b in combinations(range(48), 2):
    if b % 24 not in Q[a % 24]:
        edge(a, b)
for a, b in combinations(range(48, 74), 2):
    edge(a, b)
for a in range(24):
    edge(a, 74)
for a in range(24, 48):
    edge(a, 76)
edge(48, 74)
edge(49, 76)
for a in range(50, 74):
    edge(a, 75)
edge(74, 75)
edge(75, 76)
assert all(len(A) == 26 for A in adj)

def connected(D):
    remaining = set(V) - D
    if not remaining:
        return False
    stack = [remaining.pop()]
    while stack:
        for w in adj[stack.pop()] & remaining:
            remaining.remove(w)
            stack.append(w)
    return not remaining

assert connected(set())
assert all(adj[v] & {74, 75, 76} for v in V)
closed = [sum(1 << u for u in A | {v}) for v, A in enumerate(adj)]
full = (1 << N) - 1
assert all(closed[a] | closed[b] != full for a, b in combinations(V, 2))
D = {0, 25, 26, 27, 50}
assert all(v in D or adj[v] & D for v in V) and connected(D)
# Independent direct enumeration; analytic and Lean proofs also exclude smaller sets.
count = 0
for a, b, c, d in combinations(V, 4):
    if closed[a] | closed[b] | closed[c] | closed[d] == full:
        count += 1
        assert not connected({a, b, c, d})
assert count == 1647
print('n=77, d=26, gamma_t=3, gamma_oc=5; 1647 dominating four-sets, none outer-connected')
