#!/usr/bin/env python3
"""Exact certificates for selected gamma_3^4(C_m strong C_n) values."""
from itertools import combinations

CASES = {
    (16,22): (10, [(1,2),(2,17),(4,10),(6,3),(7,20),(8,15),(10,8),(12,1),(13,16),(15,9)]),
    (17,22): (10, [(0,15),(2,8),(4,1),(5,16),(7,9),(9,4),(10,19),(12,12),(14,7),(15,0)]),
    (18,22): (11, [(1,11),(3,17),(4,1),(6,7),(7,12),(10,19),(11,3),(12,8),(14,13),(16,20),(17,4)]),
    (19,22): (11, [(1,2),(2,17),(4,12),(6,5),(8,0),(9,15),(11,10),(13,3),(14,20),(16,13),(18,8)]),
    (16,23): (11, [(1,13),(4,0),(4,6),(6,16),(7,11),(9,5),(9,21),(12,15),(14,3),(14,8),(15,20)]),
    (17,23): (10, [(1,7),(3,14),(4,21),(6,5),(8,12),(9,19),(11,2),(13,9),(15,16),(16,0)]),
    (18,23): (11, [(1,16),(2,0),(4,6),(5,11),(7,17),(8,1),(11,7),(12,13),(14,18),(15,2),(17,9)]),
    (19,23): (11, [(0,7),(1,14),(3,21),(5,3),(7,9),(8,16),(10,22),(12,5),(13,11),(15,16),(17,0)]),
    (16,24): (11, [(1,5),(3,11),(4,16),(4,23),(6,6),(9,13),(10,20),(11,3),(12,8),(14,15),(15,22)]),
    (17,24): (11, [(1,2),(3,20),(4,7),(4,13),(6,2),(8,19),(9,13),(11,6),(13,23),(14,16),(16,9)]),
    (18,24): (11, [(0,20),(1,13),(3,6),(5,23),(6,16),(8,9),(10,3),(12,20),(13,13),(15,6),(16,1)]),
    (19,24): (11, [(1,22),(2,5),(4,12),(6,19),(8,2),(9,8),(11,14),(13,19),(14,1),(16,8),(18,15)]),
    (16,25): (11, [(1,2),(2,20),(4,13),(5,7),(6,0),(7,18),(10,11),(11,4),(11,23),(13,16),(15,9)]),
    (17,25): (11, [(0,20),(2,2),(3,9),(5,16),(7,23),(8,10),(9,5),(10,17),(12,24),(14,6),(15,13)]),
    (18,25): (11, [(0,7),(1,14),(2,21),(5,3),(7,10),(8,17),(9,23),(11,5),(13,12),(14,19),(16,1)]),
    (19,25): (11, [(1,6),(2,13),(4,20),(6,2),(8,9),(9,16),(11,23),(13,5),(14,12),(16,17),(18,24)]),
    (16,29): (13, [(0,0),(0,6),(2,13),(4,20),(5,5),(5,27),(7,12),(9,19),(10,26),(11,4),(12,11),(14,18),(15,23)]),
    (17,29): (13, [(0,17),(2,2),(2,24),(4,8),(5,15),(7,20),(7,27),(9,5),(10,12),(12,19),(14,3),(14,26),(16,10)]),
    (18,29): (13, [(1,3),(2,10),(4,17),(5,24),(6,2),(8,9),(9,16),(11,23),(12,28),(13,4),(15,11),(16,18),(17,25)]),
    (19,29): (14, [(1,8),(2,2),(4,26),(5,19),(6,13),(8,7),(9,0),(11,17),(11,22),(13,11),(15,4),(16,26),(17,19),(18,13)]),
}
D, P = 3, 4

def cd(a, b, mod):
    return min((a-b) % mod, (b-a) % mod)

for (m,n), (k, centers) in CASES.items():
    assert len(centers) == k and len(set(centers)) == k
    for x in range(m):
        for y in range(n):
            assert any(cd(x,u,m) <= D and cd(y,v,n) <= D
                       for u,v in centers), ((m,n),'undominated',(x,y))
    for (x,y),(u,v) in combinations(centers,2):
        assert max(cd(x,u,m),cd(y,v,n)) >= P+1, ((m,n),'packing',(x,y),(u,v))
    a,b=(m+6)//7,(n+6)//7
    slice_lb=(max(a*n,b*m)+6)//7
    if (m,n)!=(16,23):
        assert slice_lb==k, ((m,n),slice_lb,k)
    assert k<a*b
    print(f'PASS C_{m} strong C_{n}: value {k}, factor product {a*b}')

# Exceptional lower bound for C_16 strong C_23.
M,N=16,23
occupied=sorted({(7*j)%N for j in [0,*range(14,23)]})
assert occupied == [0,2,4,6,9,11,13,16,18,20]
triples=[]
for start in range(N):
    rows=tuple(i for i,y in enumerate(occupied) if (y-start)%N <= 6)
    if len(rows)==3:
        triples.append(rows)
assert len(triples)==22
edges=[]
for i,j in combinations(range(10),2):
    if cd(occupied[i],occupied[j],N)<=P:
        edges.append((i,j))
assert len(edges)==14
neighbors=[set() for _ in range(10)]
for i,j in edges:
    neighbors[i].add(j)
    neighbors[j].add(i)
triples_by_last=[[] for _ in range(10)]
for triple in triples:
    triples_by_last[max(triple)].append(triple)

def triple_covers_c16(values):
    return all(any(cd(x,z,M)<=D for z in values) for x in range(M))

assignment=[-1]*10
assignment[0]=0
nodes=0
solutions=0

def search(i):
    global nodes, solutions
    if i==10:
        solutions += 1
        return
    for x in range(M):
        if any(assignment[j]>=0 and cd(x,assignment[j],M)<=P
               for j in neighbors[i]):
            continue
        assignment[i]=x
        nodes += 1
        if all(triple_covers_c16([assignment[j] for j in triple])
               for triple in triples_by_last[i]):
            search(i+1)
        assignment[i]=-1

search(1)
assert nodes==2921 and solutions==0, (nodes,solutions)
print(f'PASS C_16 strong C_23: no 10-center code; DFS nodes={nodes}, solutions={solutions}; value 11.')
print(f'PASS all {len(CASES)} exact finite cases; {sum(k for k,_ in CASES.values())} upper-bound centers checked.')
