"""Exact finite lower bound for K4 positive-Borda menus, m=6.
Run with Python 3; no dependencies, no random numbers.
"""
from itertools import product

WORDS = [w for w in product(range(4), repeat=6) if len(set(w)) == 4]
def word(s): return tuple(int(c)-1 for c in s)
def show(w): return "".join(str(i+1) for i in w)
def profile(s): return tuple(tuple(map(int,r)) for r in s.split())
def efx(w,p):
    remaining=set(range(6))
    bundles=[[] for _ in range(4)]
    for i in w:
        g=max(remaining,key=p[i].__getitem__)
        remaining.remove(g)
        bundles[i].append(g)
    for i in range(4):
        own=sum(p[i][g] for g in bundles[i])
        for j in range(4):
            if i==j: continue
            for g in bundles[j]:
                if own < sum(p[i][h] for h in bundles[j] if h!=g):
                    return False
    return True
def canonical(w): return tuple(dict.fromkeys(w)) == (0,1,2,3)
F={word("123434"),word("123443")}
identical=profile("654321 "*4)
assert len(WORDS)==1560
assert {w for w in WORDS if canonical(w) and efx(w,identical)}==F
profiles=[profile(s) for s in (
    "654321 236145 564213 564213",
    "654321 645132 546213 564321",
    "654321 543162 563142 463251",
)]
assert all(sorted(row)==list(range(1,7)) for p in profiles for row in p)
good=[]
for p in profiles:
    assert not any(efx(w,p) for w in F)
    good.append({w for w in WORDS if efx(w,p)})
assert list(map(len,good))==[74,84,85]
assert good[0]&good[1]=={word(s) for s in (
    "134224","134242","143223","314224","314242","413223")}
assert not set.intersection(*good)
print("PASS: 1560 words; canonical common-profile winners 123434, 123443")
print("Three profile success counts: 74, 84, 85; common intersection empty")
