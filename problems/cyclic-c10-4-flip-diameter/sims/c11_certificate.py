"""Exact C(11,4) certificate; Python 3.10+, standard library only."""
from itertools import combinations
from collections import deque
from math import comb

n = 11
tri = [a for a in combinations(range(n), 3)
       if all((a[(i+1)%3]-a[i]) % n > 1 for i in range(3))]
k = comb(n-4, 2)
def cross(a,b):
    return (a[0]<b[0]<a[1]<b[1]<a[2]<b[2] or
            b[0]<a[0]<b[1]<a[1]<b[2]<a[2])
conf = [sum(1<<j for j,b in enumerate(tri) if cross(a,b)) for a in tri]
full = (1<<len(tri))-1
later = [full & ~c & ~((1<<(i+1))-1) for i,c in enumerate(conf)]
vertices = []
def visit(chosen, remaining, need):
    if not need:
        vertices.append(chosen)
        return
    while remaining.bit_count() >= need:
        b = remaining & -remaining
        remaining ^= b
        visit(chosen|b, remaining & later[b.bit_length()-1], need-1)
visit(0,full,k)
index = {v:i for i,v in enumerate(vertices)}
assert len(vertices)==len(index)==96426 and len(tri)==77 and k==21
fan = [i for i,t in enumerate(tri) if 0 in t]
assert len(fan)==k
for v in vertices:
    missing = [i for i in fan if not v>>i&1]
    assert not missing or any((conf[i]&v).bit_count()==1 for i in missing)
upper = 2*k - (6*k+n-1)//n
assert upper==30
print('vertices, internal triangles per vertex, fan failures, upper:',len(vertices),k,0,upper)

def neighbors(v):
    for i,c in enumerate(conf):
        if v>>i&1:
            continue
        b = c&v
        if b.bit_count()==1:
            yield (v^b)|(1<<i)

source = 449646816182782132225
sink = 139420708022620715520880
s,t = index[source],index[sink]
dist = [-1]*len(vertices)
dist[s]=0
q=deque([s])
edge_twice=0
while q:
    u=q.popleft()
    for w in neighbors(vertices[u]):
        v=index[w]
        edge_twice+=1
        if dist[v]<0:
            dist[v]=dist[u]+1
            q.append(v)
assert min(dist)>=0 and dist[t]==upper
assert edge_twice%2==0
print('edges, witness distance, source eccentricity:',edge_twice//2,dist[t],max(dist))
for v in (source,sink):
    print('witness:',[a for i,a in enumerate(tri) if v>>i&1])
