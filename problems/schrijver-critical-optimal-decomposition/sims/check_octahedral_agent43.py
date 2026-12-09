"""Exact corroboration of Agent 43's octahedral obstruction (stdlib only)."""
from itertools import combinations, product

def mm(a,b):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*b)] for row in a]

def subdiag(a,c):
    return [[x-(c if i==j else 0) for j,x in enumerate(row)] for i,row in enumerate(a)]

M = [[4 if i==j else 0 if i//2==j//2 else 1 if i%2==j%2 else 3
      for j in range(6)] for i in range(6)]
# Real symmetric M satisfies polynomial with roots 0,6,12: exact PSD.
assert M == [list(c) for c in zip(*M)]
assert all(x>=0 for r in M for x in r)
assert all(x==0 for r in mm(mm(M,subdiag(M,6)),subdiag(M,12)) for x in r)
assert sum(M[i][i] for i in range(6))==24
assert sum(map(sum,M))==72
E=[(i,j) for i,j in combinations(range(6),2) if i//2!=j//2]
assert sum(M[i][j] for i,j in E if i%2==j%2)==6
for T in product(*[(2*i,2*i+1) for i in range(3)]):
    assert sum(i%2==j%2 for i,j in combinations(T,2))>=1
# Exact all-subgraph sanity check for the structural lemma.
counts=[0,0,0]
for mask in range(1<<len(E)):
    edges={e for j,e in enumerate(E) if mask>>j&1}
    if any(all(e in edges for e in combinations(t,2)) for t in combinations(range(6),3)):
        continue
    counts[0]+=1
    if any(all(f[i]!=f[j] for i,j in edges) for f in product(range(2),repeat=6)):
        counts[1]+=1
    else:
        assert any(all((f[i]-f[j])%5 in (1,4) for i,j in edges)
                   for f in product(range(5),repeat=6))
        counts[2]+=1
print("PASS: integer PSD, optimality and separation; triangle-free octahedron subgraphs",counts)
