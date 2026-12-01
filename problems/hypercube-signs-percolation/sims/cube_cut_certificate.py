"""Finite combinatorial checks used in the cut-supported Q3 classification.
Standard library only. Vertices are integers 0,...,7, adjacency Hamming distance 1.
"""
from itertools import combinations
from fractions import Fraction
from collections import defaultdict
E=[(i,j) for i in range(8) for j in range(i+1,8) if (i^j).bit_count()==1]
pairs=list(combinations(range(8),2))
P={ (1<<i)|(1<<j): k for k,(i,j) in enumerate(pairs)}
adj={i:[j for j in range(8) if (i^j).bit_count()==1] for i in range(8)}
paths=defaultdict(set)
for i in range(8):
    def dfs(v,s):
        if v>i: paths[(1<<i)|(1<<v)].add(s)
        for w in adj[v]:
            if not s>>w&1: dfs(w,s|(1<<w))
    dfs(i,1<<i)
eq=defaultdict(list)
for a,b in combinations(P,2):
    if a&b: continue
    if any(not (u&v) for u in paths[a] for v in paths[b]):
        eq[a|b].append((P[a],P[b]))
rows=[]
for opts in eq.values():
    for x,y in combinations(opts,2):
        row=[0]*28
        for i in x: row[i]+=1
        for i in y: row[i]-=1
        rows.append(row)
assert len(rows)==198
basis={}
for row in rows:
    row=list(map(Fraction,row))
    for i in range(28):
        if not row[i]: continue
        if i not in basis:
            a=row[i];basis[i]=[x/a for x in row];break
        a=row[i];row=[x-a*y for x,y in zip(row,basis[i])]
assert len(basis)==20
edgeidx={P[(1<<i)|(1<<j)] for i,j in E}
known=set(edgeidx)
while True:
    old=len(known)
    for opts in eq.values():
        if any(set(a)<=known for a in opts):
            known.update(i for a in opts for i in a)
    if old==len(known): break
assert len(known)==28
rows2=[sum(1<<i for i,x in enumerate(row) if x%2) for row in rows]+[1<<i for i in edgeidx]
basis={}
for row in rows2:
    while row:
        i=row.bit_length()-1
        if i not in basis: basis[i]=row;break
        row^=basis[i]
assert len(basis)==27
def match(todo,used):
    if not todo:return True
    a=todo&-todo
    for b in [1<<i for i in range(8) if (todo^a)>>i&1]:
        for v in paths[a|b]:
            if not v&(used|(todo^a^b)) and match(todo^a^b,used|v):return True
    return False
assert all(match(s,0) for s in range(256) if s.bit_count()%2==0)
print('PASS: 198 relations; real rank 20; nonzero closure 28; F2 rank 27; all 128 even sets have disjoint path pairing')
