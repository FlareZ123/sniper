from itertools import combinations, product
H = [
[1,0,0,0,0,0,0,0,2,2,0,0,1,2,0],
[0,1,0,0,0,0,0,2,1,0,2,0,1,0,1],
[0,0,1,0,0,0,0,2,0,1,0,2,1,0,0],
[0,0,0,1,0,0,0,0,1,2,0,1,0,2,2],
[0,0,0,0,1,0,0,2,0,1,2,0,0,2,0],
[0,0,0,0,0,1,0,1,0,0,2,1,1,0,2],
[0,0,0,0,0,0,1,0,1,0,1,1,0,1,1],
]
assert len(H)==7 and all(len(r)==15 for r in H)
weights=[sum(v!=0 for v in r) for r in H]
assert max(weights)<=6
S=set()
for t in range(3):
    for support in combinations(range(15),t):
        for c in product((1,2),repeat=t):
            s=tuple(sum(a*r[i] for i,a in zip(support,c))%3 for r in H)
            assert s not in S, (support,c,s)
            S.add(s)
assert len(S)==451
print('row weights:',weights,'; distinct syndromes:',len(S))
