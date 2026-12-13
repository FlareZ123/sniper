"""Independent exact checks for A3's cubic maximum-attainment encoding.
No external packages; enumerate every subset of H, and independently compare
weighted cycle counts against a matrix product for small even lengths.
"""
from itertools import product
from collections import deque

edges = [(0,8),(0,3),(0,9),(1,3),(1,9),(1,7),
         (2,4),(2,13),(2,12),(4,9),(4,5),(5,14),(5,8),
         (6,10),(6,16),(6,15),(7,12),(7,8),
         (10,11),(10,17),(11,14),(11,15),(12,13),(13,15),(14,16),(16,17)]
n = 18
x, y = 3, 17
adj = [set() for _ in range(n)]
for a,b in edges:
    assert a != b and b not in adj[a]
    adj[a].add(b)
    adj[b].add(a)
assert [len(v) for v in adj] == [2 if i in (x,y) else 3 for i in range(n)]
assert y not in adj[x]
seen = {0}
queue = deque([0])
while queue:
    for b in adj[queue.popleft()]:
        if b not in seen:
            seen.add(b)
            queue.append(b)
assert len(seen) == n

def short_cycle(v):
    def dfs(path):
        if len(path) >= 3 and v in adj[path[-1]]:
            return path
        if len(path) == 5:
            return None
        for w in sorted(adj[path[-1]] - set(path)):
            z = dfs(path+[w])
            if z is not None:
                return z
        return None
    return dfs([v])
cycles = [short_cycle(v) for v in range(n)]
assert all(cycles)

edge_masks = [(1<<a)|(1<<b) for a,b in edges]
S = [[0,0],[0,0]]
for mask in range(1<<n):
    if all(mask & e != e for e in edge_masks):
        S[(mask>>x)&1][(mask>>y)&1] += 1
assert S == [[1273,603],[608,288]]
assert all(S[i][j] == [67,32][i]*[19,9][j] for i,j in product(range(2),repeat=2))
T = [[sum(S[a][b]*S[c][d] for a,b,c,d in product(range(2),repeat=4)
          if not (b and d) and not (i and a) and not (j and c))
      for j in range(2)] for i in range(2)]
assert T == [[703*[99,67][i]*[99,67][j] for j in range(2)] for i in range(2)]
B = [[99,99],[67,0]]
def mm(A,B):
    return [[sum(A[i][k]*B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
M = [[1,0],[0,1]]
for q in range(1,17):
    M = mm(M,B)
    if q >= 3:
        val = sum(99**s.count(0)*67**s.count(1) for s in product(range(2),repeat=q)
                  if all(not (s[i] and s[(i+1)%q]) for i in range(q)))
        assert val == M[0][0]+M[1][1]
        assert 99**q <= val <= 166**q
assert 5*2**4 < 3**4
assert 99**2*703*100**38 > 151**38
assert 166**2*703*100**38 < 156**38
assert 15*100**6 > 157**6
for s in range(1,100):
    for t in range(s):
        g = [1,3,2*t+5,4*s+3-2*t]
        assert g == sorted(set(g)) and all(a%2 for a in g) and sum(g)==4*s+12
        orientations = [g[i:]+g[:i] for i in range(4)]
        r=g[::-1]; orientations += [r[i:]+r[:i] for i in range(4)]
        assert sum(a == sorted(a) for a in orientations)==1
    assert sum([1,3,5,4*s+5])==4*s+14
print('PASS: 262144 subsets, terminal table', S, 'connector', T)
print('PASS: connectivity, degrees, independent short cycles at all 18 vertices')
print('PASS: 14 weighted cycle checks, 4950 type gaps, 4 integer separation inequalities')
