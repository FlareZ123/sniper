from itertools import product, permutations, combinations

def matrices(n):
    edges=list(combinations(range(n),2))
    for bits in product(range(2), repeat=len(edges)):
        A=[[0]*n for _ in range(n)]
        for (i,j),v in zip(edges,bits): A[i][j]=A[j][i]=v
        yield A

def group(A,parts):
    n=len(A)
    P=[]
    for choices in product(*(list(permutations(b)) for b in parts)):
        a=list(range(n))
        for b,c in zip(parts,choices):
            for x,y in zip(b,c): a[x]=y
        P.append(tuple(a))
    return [(a,b) for a in P for b in P if all(A[i][j]==A[a[i]][b[j]] for i in range(n) for j in range(n))]

def reduced(A,parts):
    return all(A[i]!=A[j] for b in parts for i,j in combinations(b,2))

for n in (2,3):
    parts=[tuple(range(n))]
    checked=0
    for A in matrices(n):
        if not reduced(A,parts): continue
        checked+=1
        assert all(a==b for a,b in group(A,parts))
    print(f'n={n}: {checked} block-reduced internal graphs, no non-diagonal pair')

parts=[(0,1),(2,3)]
checked=nd=0
for A in matrices(4):
    if not reduced(A,parts): continue
    checked+=1
    G=group(A,parts)
    if all(a==b for a,b in G): continue
    nd+=1
    assert len(G)==4 and sum(a==b for a,b in G)==2
    assert A[0][1]==A[2][3]==0
    assert all(sum(A[i][j] for j in parts[1])==1 for i in parts[0])
    assert all(sum(A[i][j] for i in parts[0])==1 for j in parts[1])
assert nd==2
print(f'n=4 two-pair partition: {checked} block-reduced internal graphs, {nd} non-diagonal templates; both have TF group V4 and diagonal subgroup C2')
