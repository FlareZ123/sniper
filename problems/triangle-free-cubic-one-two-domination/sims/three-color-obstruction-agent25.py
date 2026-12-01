#!/usr/bin/env python3
from itertools import product
E=[(0,9),(0,2),(0,8),(1,5),(1,7),(1,3),(2,4),(2,3),(3,8),(4,6),(4,8),(5,6),(5,9),(6,7),(7,9)]
E.remove((4,6));E.extend([(4,10),(10,6),(10,11)])
N=[set()for _ in range(12)]
for u,v in E:
 assert u!=v and v not in N[u]
 N[u].add(v);N[v].add(u)
assert all(len(N[v])==3 for v in range(11)) and N[11]=={10}
assert all(not N[u]&N[v] for u,v in E)
def ok(c):
 return all(all(sum(c[w]==a for w in N[v])<=1+(a==c[v])for a in range(3))for v in range(11))
assert all(not ok((*c,0,0))for c in product(range(3),repeat=10))
assert ok([1,2,0,2,0,0,0,1,1,1,0,1])
print('PASS: all 59049 equal-boundary states excluded; unequal-boundary witness verified')
