"""Exact local S3 collision bound: two oriented pairs of multiplicity 2."""
from itertools import permutations
P=list(permutations(range(3)))
def mul(a,b):
    return P.index(tuple(P[a][P[b][i]] for i in range(3)))
H=range(6)
t=P.index((1,0,2))
ref=[r for r in H if r and mul(r,r)==0]
patterns=sorted({tuple(sorted((a,mul(a,r)))) for a in H for r in ref if r!=t})
assert len(patterns)==6
covered=[set(a)|{mul(x,t) for x in a} for a in patterns]
cosets=sorted({tuple(sorted((a,mul(a,r)))) for a in H for r in ref})
assert len(cosets)==9
maps=[tuple(zip(a,b)) for a in cosets for c in cosets for b in permutations(c)]
assert len(maps)==162
forward=[]; reverse=[]
for arcs in maps:
    x=y=0
    for i,a in enumerate(patterns):
        for j,b in enumerate(patterns):
            if any(u in a and v in covered[j] for u,v in arcs): x |= 1<<(6*i+j)
            if any(u in b and v in covered[i] for u,v in arcs): y |= 1<<(6*i+j)
    forward.append(x); reverse.append(y)
assert min(x.bit_count() for x in forward)==12
assert min((x|y).bit_count() for x in forward for y in reverse)==16
print('S3 d=2: all 162 maps and 26244 ordered reverse-map pairs PASS; minima 12/36, 16/36')
