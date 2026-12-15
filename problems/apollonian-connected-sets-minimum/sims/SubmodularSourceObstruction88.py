"""Exact integer certificate for the submodular source-position counterexample."""
from itertools import combinations

f = [0,6,6,9,4,8,7,10,6,9,9,12,7,10,10,12,
     6,12,9,12,8,12,10,12,9,12,12,12,10,12,12,12]
assert f[0] == 0
for a in range(32):
    for b in range(32):
        if a & b == a:
            assert f[a] <= f[b]
        assert f[a] + f[b] >= f[a | b] + f[a & b]

def distribution(parents):
    out = [0] * 32
    active = [0,1,4,5,6]
    for s in combinations(range(10), 8):
        mask = sum((parents[s[h+1]] not in s[:h+1]) << i
                   for i, h in enumerate(active))
        out[mask] += 1
    return out

tree = distribution([-1,0,0,1,2,3,4,3,2,0])
path = distribution([-1] + list(range(9)))
assert tree == [14,1,6,0,7,0,0,0,6,0,0,1,0,0,1,0,1,6,0,0,0,1,0,0,0,0,1,0,0,0,0,0]
assert path == [10,5,5,1,5,1,1,0,5,1,1,0,1,0,0,0,5,1,1,0,1,0,0,0,1,0,0,0,0,0,0,0]
assert sum(tree) == sum(path) == 45
assert (sum(x*y for x,y in zip(f,tree)), sum(x*y for x,y in zip(f,path))) == (230,227)
a,b,c,d=2,8,1,16
ingleton=f[a|b]+f[a|c]+f[a|d]+f[b|c]+f[b|d]-f[a]-f[b]-f[c|d]-f[a|b|c]-f[a|b|d]
assert ingleton == -3
print("PASS: normalized monotone submodular witness; tree 230 > path 227; Ingleton -3")
