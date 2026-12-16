"""Exact independent rational packing certificate for the exceptional r=39 C44 profile."""
from math import comb, gcd

n = [2,1,2,2,2,1,2,1,2,2,2,1,2,2,2,1,3,1,2,2,2,1,3,2,2,1,2,1,3,2,2,1,2,2,2,1,2,2,2,1,2,1,2,2]
triples = [[1,25,41],[7,25,35],[11,21,35],[11,25,31],[15,21,31]]
ws = [[-12,8,-104,-10,-120,336,296,0,0,0,0,0,-1,-103,8,-141,-59,-59,-141,8,-103,-1,12,-8,104,10,120,-40,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[21,1,-49,10,-78,159,127,0,0,0,0,0,28,-59,10,-66,-40,-40,-66,10,-59,28,-21,-1,49,-10,78,-32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[3,-20,-19,16,-42,78,34,0,0,0,0,0,25,-17,-2,-21,-19,-19,-21,-2,-17,25,-3,20,19,-16,42,-44,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[6,-25,37,20,42,-42,-34,0,0,0,0,0,56,26,-16,12,-44,-44,12,-16,26,56,-6,25,-37,-20,-42,8,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]]
N = comb(78,39)
K = N//176
assert sum(n)==78 and K==154642129938630863725 and gcd(396,K)==1
assert all(len(set(t))==3 and sum(t)%44==23 and all(n[i]==1 for i in t) for t in triples)
assert len(set(tuple(t) for t in triples))==5

# Compute each exact column from the 77 remaining indexed occurrences, independently of
# the packed Lean recurrence. These count 39-subsets containing one specified occurrence.
labels = [i for i,c in enumerate(n) for _ in range(c)]
D=[]
for i in range(44):
    f=[[0]*44 for _ in range(39)]
    f[0][0]=1
    other=labels.copy(); other.remove(i)
    for x in other:
        for j in range(38,0,-1):
            f[j]=[f[j][y]+f[j-1][(y-x)%44] for y in range(44)]
    D.append([f[38][(y-i)%44] for y in range(44)])
for t,w in zip(triples[1:],ws):
    assert len(w)==44
    for i in range(44):
        assert sum(a*b for a,b in zip(w,D[i]))==396*(int(i in t)-int(i in triples[0]))
print("PASS: all 176 exact column identities; 396 is a unit modulo K.")
