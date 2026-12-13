from itertools import product, permutations, combinations
base_bull={(0,1),(0,2),(1,2),(0,3),(1,4)}
BULL={frozenset(tuple(sorted((p[i],p[j]))) for i,j in base_bull) for p in permutations(range(5))}
def hasbull(E,n):
    for W in combinations(range(n),5):
        if frozenset((i,j) for i in range(5) for j in range(i+1,5) if (W[i],W[j]) in E) in BULL: return True
    return False
assert frozenset(set(combinations(range(5),2))-base_bull) in BULL
for k in range(2,5):
    for M in combinations(range(5),k):
        assert any(len({tuple(sorted((x,y))) in base_bull for y in M})>1 for x in set(range(5))-set(M))
base={(0,2),(1,3),(2,3)}; root=(0,3); valid=0
for k in range(4):
    for profiles in product((3,15,0),repeat=k):
        E=base|{(j,4+i) for i,p in enumerate(profiles) for j in range(4) if (p>>j)&1}
        pairs=list(combinations(range(4,4+k),2))
        for mask in range(1<<len(pairs)):
            F=E|{p for j,p in enumerate(pairs) if (mask>>j)&1}
            if hasbull(F,4+k): continue
            valid+=1
            assert not hasbull(F|{root},4+k),(profiles,F)
assert valid==214
print('bull prime and self-complementary; type0 exact PASS valid patterns',valid)
