from itertools import combinations as C
from collections import Counter
F=set(range(6))
T=[frozenset(x) for x in C(F,3)]
Q=[frozenset(x) for x in C(F,4)]
pairs=[frozenset(x) for x in C(F,2)]
row=[sum(1<<j for j,t in enumerate(T) if t<=q) for q in Q]
patterns=[]
for w in range(1,8):
    for idx in C(range(20),w):
        mask=sum(1<<i for i in idx)
        if all((r&mask).bit_count()!=1 for r in row):
            patterns.append(frozenset(T[i] for i in idx))
assert Counter(map(len,patterns))=={4:15,6:60,7:60}
stars=[p for p in patterns if len(p)==4]
assert set(stars)=={frozenset(t for t in T if a<=t) for a in pairs}
for p in stars:
    for q in stars:
        for e in [None]+pairs:
            bad=any(int(t in p)+int(t in q)+int(e is not None and e<=t)==1 for t in T)
            big=any(not any(t<=S for t in p|q) and not(e is not None and e<=S) for S in (F-{v} for v in F))
            assert bad or big
print('PASS: 135 bounded patterns, all 3600 ordered star-pair/small-mark tests')
