"""Exhaustive order-six symmetric signed-clique classification (Python 3)."""
from itertools import combinations
from collections import Counter

V = tuple(range(6))
E = list(combinations(range(1,6),2))
classes = Counter()
for bits in range(1<<len(E)):
    S={(0,i):-1 for i in range(1,6)}
    S.update({e:1 if bits>>k&1 else -1 for k,e in enumerate(E)})
    T={(i,j,k):S[i,j]*S[i,k]*S[j,k] for i,j,k in combinations(V,3)}
    def anti(X): return all(T[t]==-1 for t in combinations(sorted(X),3))
    def bal(X): return all(T[t]==1 for t in combinations(sorted(X),3))
    if anti(V):
        classes["all-antibalanced"]+=1
        continue
    if any(anti([i for i in V if m>>i&1]) and
           anti([i for i in V if not m>>i&1])
           for m in range(1,(1<<6)-1)):
        classes["two-block"]+=1
        continue
    if any(bal(X) for X in combinations(V,5)):
        classes["balanced-five"]+=1
        continue
    classes["exception"]+=1
    # Positive graph on the five remaining vertices is a connected C5.
    G={i:{j for j in range(1,6) if j!=i and S[tuple(sorted((i,j)))]==1} for i in range(1,6)}
    assert all(len(N)==2 for N in G.values())
    # A finite simple 2-regular graph on 5 vertices must be one C5.
    for i in V:
        W=[j for j in V if j!=i]
        G2={j:{k for k in W if k!=j and T[tuple(sorted((i,j,k)))]==1} for j in W}
        assert all(len(N)==2 for N in G2.values())
assert classes==Counter({"all-antibalanced":1,"two-block":935,"balanced-five":76,"exception":12})
print(dict(classes))
