from itertools import product, combinations
from collections import Counter

V = range(5)
P = tuple(frozenset(((i+1)%5,(i+3)%5)) for i in V)
# Hard position p forbids p and p-1. Soft positions forbid p alone,
# p and p+2, or p and p+3. Missing reps can be filled by soft singletons.
counts = Counter()
for h in range(3):
    for hard in combinations(V,h):
        if any((i-j)%5 in (1,4) for i,j in combinations(hard,2)):
            continue
        for types in product(range(3),repeat=5-h):
            it = iter(types)
            forb = [{p,(p-1)%5} if p in hard else ({p} if (t:=next(it))==0 else {p,(p+t+1)%5}) for p in V]
            allowed = [[i for i,A in enumerate(P) if not A & B] for B in forb]
            best = 11
            for a in product(*allowed):
                if any(sum(v in P[i] for i in a)>3 for v in V):
                    continue
                bad = sum(i!=j for i,j in combinations(a,2))
                best=min(best,bad)
            assert best<=9,(hard,types,best)
            counts[h,best]+=1
assert sum(counts.values())==783
print(sorted(counts.items()))
print('PASS: all 783 local patterns, load <=3, <=9 unequal pair assignments')
