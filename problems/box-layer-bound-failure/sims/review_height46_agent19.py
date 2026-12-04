"""Independent replay of Agent37's exact N(5,8)=46 construction."""
from itertools import combinations
from collections import Counter
B=[402164291274,337798633941,125198231373,385357541671,114278417654,124166875821,329407877806]
F=[267016316298,266910444974]
R=[1,2,0,3,4]; C=[1,2,0,4,5,3,6,7]
ALL=(1<<40)-1
def permute(m):
    return sum(((m>>(5*j+i))&1) << (5*C[j]+R[i]) for i in range(5) for j in range(8))
rows=[]
for m in B:
    base=m
    for k in range(3):
        rows += [m,m^ALL]; m=permute(m)
    assert m==base
for m in F:
    assert permute(m)==m; rows += [m,m^ALL]
assert len(rows)==len(set(rows))==46 and all(0<=m<=ALL for m in rows)
counts=Counter()
for m in rows:
    grid=[[m>>(5*j+i)&1 for j in range(8)] for i in range(5)]
    footprints=[(i,k,j,l,grid[i][j]) for i,k in combinations(range(5),2)
                for j,l in combinations(range(8),2)
                if grid[i][j]==grid[k][j]==grid[i][l]==grid[k][l]]
    assert len(footprints)==12
    counts.update(footprints)
assert len(counts)==552 and max(counts.values())==1
universe={(i,k,j,l,c) for i,k in combinations(range(5),2)
          for j,l in combinations(range(8),2) for c in (0,1)}
assert universe-set(counts)=={(3,4,j,l,c) for j,l in [(0,4),(1,5),(2,3),(6,7)] for c in (0,1)}
# Separate direct box check: every two layers' common-color graph is C4-free.
pairs=0
for m,n in combinations(rows,2):
    pairs+=1
    for col in (0,1):
        s=(m&n) if col else ((~(m|n))&ALL)
        for i,k in combinations(range(5),2):
            assert sum((s>>(5*j+i)&1) and (s>>(5*j+k)&1) for j in range(8))<2
assert pairs==1035
print('PASS: 46 layers; 552 unique footprints; direct common-color graph box test passes for 1035 pairs')
