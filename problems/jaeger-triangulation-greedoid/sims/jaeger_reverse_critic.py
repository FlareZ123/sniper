from itertools import combinations

E = [(2,0),(1,2),(3,0),(1,3),(4,0),(5,4),(6,5),(7,6),(7,8),(8,1)]
R = [(0,2,4),(1,3,9),(0,1),(2,3),(4,5),(5,6),(6,7),(7,8),(8,9)]
b = (8,9)
P = [{0,1},{2,3},{4,5,6,7,8,9}]
G = set(range(10))
H = [0,-2,-1,-1,-1,-2,-3,-4,-3]
assert all(H[v] == H[u]+1 for u,v in E)

def tour(T):
    v,e = b
    times = {}
    for t in range(20):
        assert (v,e) not in times
        times[v,e] = t
        if e in T:
            v = E[e][0]+E[e][1]-v
        s = R[v]
        e = s[(s.index(e)+1)%len(s)]
    assert (v,e) == b
    return times

B = set()
count = 0
for i,j in combinations(range(10),2):
    C = frozenset((i,j))
    if any(C <= p for p in P):
        continue
    count += 1
    times = tour(G-C)
    if all(times[E[e][0],e] < times[E[e][1],e] for e in C):
        B.add(C)
assert count == 28
assert B == {frozenset((i,j)) for i,j in [(0,2),(0,3),(0,8),(1,2),(1,3),(1,8),(2,9),(3,9)]}
F = B | {frozenset(),*(frozenset((i,)) for i in range(4))}
assert all(not x or any(x-{e} in F for e in x) for x in F)
assert all(len(x)<=len(y) or any(y|{e} in F for e in x-y) for x in F for y in F)
assert {x for x in F if not any(x < y for y in F)} == B
T = G-{3,9}
U = G-{1,8}
assert frozenset(G-T) in B and frozenset(G-U) in B
A = [tuple(int(k==v)-int(k==u) for k in range(9)) for u,v in E]
assert tuple(a+b for a,b in zip(A[0],A[1])) == tuple(a+b for a,b in zip(A[2],A[3]))
assert 1 in T-U and 3 in U-T
print('PASS: 28 spanning trees, eight Jaeger trees, greedoid axioms, exact nonface midpoint')
