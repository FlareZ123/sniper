from itertools import combinations
from collections import Counter

triangles = [tuple(map(int, s)) for s in """123 125 128 134 137 146 158 167
235 246 248 267 278 345 367 368 378 457 478 567 568""".split()]
edges = list(combinations(range(1, 9), 2))
counts = Counter(sum(set(e) <= set(t) for t in triangles) for e in edges)
assert counts == {2:22, 3:5, 4:1}, counts
assert len(set(combinations(range(1, 9), 3)) - set(triangles)) == 35
assert all(not all(t in triangles for t in combinations(v, 3))
           for v in combinations(range(1, 9), 4))
rows = [e for e in edges if e[0] != 1]
cols = triangles[:]
mat = [[sum((-1)**i for i in range(3) if t[:i]+t[i+1:]==e)
        for t in cols] for e in rows]
def det_bareiss(a):
    a = [r[:] for r in a]
    sign, prev = 1, 1
    for k in range(len(a)-1):
        p = next((i for i in range(k,len(a)) if a[i][k]), None)
        if p is None: return 0
        if p!=k:
            a[p],a[k] = a[k],a[p]
            sign=-sign
        v=a[k][k]
        for i in range(k+1,len(a)):
            for j in range(k+1,len(a)):
                num=a[i][j]*v-a[i][k]*a[k][j]
                assert num%prev==0
                a[i][j]=num//prev
            a[i][k]=0
        prev=v
    return sign*a[-1][-1]
assert det_bareiss(mat) == -1
pivots = [(''.join(map(str,t[1:])), ''.join(map(str,t))) for t in cols if t[0]==1]
pivots += [('35','235'),('45','345'),('36','367')]
for e,t in pivots:
    i=rows.index(tuple(map(int,e)))
    j=cols.index(tuple(map(int,t)))
    assert mat[i][j]==1
    assert sum(x!=0 for x in mat[i])==1 or sum(r[j]!=0 for r in mat)==1
    rows.pop(i)
    cols.pop(j)
    mat.pop(i)
    for r in mat:r.pop(j)
assert mat==[
[1,1,0,0,0,0,0,0,0,0],[-1,0,1,0,0,0,0,0,0,0],
[0,0,-1,1,0,0,0,0,0,0],[0,0,0,0,-1,-1,0,0,0,0],
[0,0,0,0,0,0,-1,1,0,0],[0,1,0,0,0,0,0,-1,0,0],
[0,0,0,0,0,0,0,0,1,1],[0,0,0,0,0,0,1,0,-1,0],
[0,0,0,0,1,0,0,0,0,1],[0,0,0,1,0,1,0,1,0,0]]
print("PASS: 21 triangles, 35 missing triples, incidence", dict(counts),
      "; unimodular 21x21 boundary; 11 exact singleton pivots.")
