"""Independent finite checks; the all-order constructions are analytic."""
from itertools import product

EDGES = [(0,9),(0,13),(0,14),(1,2),(1,12),(1,14),(2,3),(2,9),
         (3,8),(3,9),(4,7),(4,11),(4,12),(5,6),(5,7),(5,11),
         (6,10),(6,12),(7,11),(8,10),(8,13),(10,13)]
N = 15
assert len(set(EDGES)) == 22 and all(0 <= u < v < N for u,v in EDGES)
adj = [set() for _ in range(N)]
for u,v in EDGES:
    adj[u].add(v)
    adj[v].add(u)
assert [len(a) for a in adj] == [3]*14+[2]
reach = {0}
for _ in range(N):
    reach |= set().union(*(adj[u] for u in reach))
assert len(reach) == N
best = -1
witness = []
for m in range(1<<N):
    if any((m>>u&1) and (m>>v&1) for u,v in EDGES):
        continue
    size = m.bit_count()
    if size > best:
        best, witness = size, []
    if size == best:
        witness.append(m)
assert best == 6 and witness == [1083]
print('cap: 32768 masks, unique maximum mask 1083, size 6; connected')
for x in range(2):
    rows = [(2*a+2*b-a*b-x*z,a,b,z) for a,b,z in product(range(3),range(4),range(2)) if z<=b and b-z<=2]
    assert [row for row in rows if row[0]>=6-x] == [(6-x,0,3,1)]
for k in range(3,14):
    B = 2*k-1
    cycle = [(i,(i+1)%k) for i in range(k)]
    for mask in range(1, (1<<k)-1):
        s = [(mask>>i)&1 for i in range(k)]
        score = 2*sum(s)-s[0]-s[1] + sum((1 if j==0 else 2)*max(0,1-s[u]-s[v]) for j,(u,v) in enumerate(cycle))
        assert score <= B-2
print('pads and mixed cyclic block bound: k=3,...,13 PASS')
for x,y in product(range(2),repeat=2):
    assert [(z,a,b,c) for z,a,b,c in product(range(2),repeat=4) if z+a==x and z+b==y and a+b+c==1] == [(x*y,x-x*y,y-x*y,1-x-y+2*x*y)]
print('exact-one AND encoding: all truth assignments PASS')
