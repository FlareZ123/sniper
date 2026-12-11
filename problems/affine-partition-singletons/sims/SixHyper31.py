from itertools import product,combinations
from collections import Counter
P=17
inv=lambda a:pow(a%P,-1,P)
mask=lambda a:sum(1<<t for t in a)
def reps(n):
    m={mask(a) for a in combinations(range(P),n)}
    while m:
        A=min(m);a=[i for i in range(P) if A>>i&1];yield a
        for u in range(1,P):
            for v in range(P):m.discard(mask([(u*x+v)%P for x in a]))
roots={r:tuple(c for c in range(1,P) if c**4%P==r) for r in range(1,P)}
roots={r:c for r,c in roots.items() if c}
counts=Counter();out=[]
for a in reps(6):
    counts['orbits']+=1
    for d in product(roots,repeat=5):
        ds=(1,)+d
        if any(sum(c*x**v for x,c in zip(a,ds))%P for v in range(4)):continue
        counts['fourth']+=1
        for c in product(*(roots[r] for r in d)):
            cs=(1,)+c;counts['root vectors']+=1
            if any(sum(x**v*c**j for x,c in zip(a,cs))%P for j in range(1,4) for v in range(j)):continue
            counts['pole survivors']+=1
            out.append((a,cs))
print(dict(counts));print(out[:100])
