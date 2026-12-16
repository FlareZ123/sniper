"""Exact sparse support witnesses and all 4096 tripartite support patterns."""
from itertools import combinations, product, permutations

def det(M):
    n=len(M)
    return sum((-1)**sum(p[i]>p[j] for i,j in combinations(range(n),2)) *
               __import__('math').prod(M[i][p[i]] for i in range(n))
               for p in permutations(range(n)))

M=[[1,0,0,1,0,1],[0,8,6,2,6,2],[0,6,6,0,3,3],
   [1,2,0,3,3,0],[0,6,3,3,6,0],[1,2,3,0,0,3]]
N=[[4,0,0,4,2,2],[0,4,2,2,4,0],[0,2,2,0,1,1],
   [4,2,0,6,5,1],[2,4,1,5,6,0],[2,0,1,1,0,2]]
E=[(i,j) for i,j in combinations(range(6),2) if i//2!=j//2]
for X,scale,same,edges in [(M,27,7,9),(N,24,6,10)]:
    assert X==[list(c) for c in zip(*X)]
    assert all(x>=0 for r in X for x in r)
    assert sum(X[i][i] for i in range(6))==scale
    assert sum(map(sum,X))==3*scale
    assert sum(X[i][j] for i,j in E if i%2==j%2)==same
    assert sum(X[i][j]>0 for i,j in E)==edges
    assert all(det([[X[i][j] for j in I] for i in I])>=0
               for k in range(1,7) for I in combinations(range(6),k))
    assert 3*same<scale
H={e for e in E if M[e[0]][e[1]]>0}
copies=set()
for perm in permutations(range(3)):
    for flip in product(range(2),repeat=3):
        f=lambda i:2*perm[i//2]+(i%2^flip[i//2])
        copies.add(frozenset(tuple(sorted((f(i),f(j)))) for i,j in H))
assert len(copies)==24
counts={}
for bits in range(1<<12):
    G={e for k,e in enumerate(E) if bits>>k&1}
    missing=[e for e in E if e not in G]
    cat=0
    for flip in product(range(2),repeat=3):
        sig=lambda i:i%2^flip[i//2]
        if any(sig(i)!=sig(j) for i,j in missing): continue
        if len(set((i//2,j//2) for i,j in missing))!=len(missing): continue
        signs={sig(i) for i,j in missing}
        if len(missing)==3 and len(signs)==1: continue
        cat=max(cat,1 if len(missing)==3 or (len(missing)==2 and len(signs)==1) else 2)
    assert bool(cat)==any(H0<=G for H0 in copies)
    if cat: counts[len(G),cat]=counts.get((len(G),cat),0)+1
assert counts=={(9,1):24,(10,1):24,(10,2):24,(11,2):12,(12,2):1}
print("PASS: exact PSD minors, separators, 24 sparse copies, all 4096 support patterns",counts)
