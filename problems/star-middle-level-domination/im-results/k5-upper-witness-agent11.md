# Explicit size-50 dominating set of the middle levels graph M_5

For k=5, the star token graph F_5(S_9) is the inclusion graph of 4- and 5-subsets of nine leaves. The congruence-deficit theorem in [the earlier note](congruence-deficit-agent11.md) gives gamma >= 42+ceil(4*42/50)=46. Here is a machine-checkable upper bound gamma <= 50.

The two sides are represented by 4-bit-support masks on the nine labels 0,...,8. A side-0 mask is the lower 4-set; a side-1 mask denotes the complement of an upper 5-set. Hence opposite-side adjacency is precisely disjointness. Each listed vertex also dominates itself.

```python
from itertools import combinations
from collections import Counter
P = [90,83,390,150,449,306,332,464,277,184,408,201,198,43,29,417,177,166,354,300,267,101,232,337,116]
Q = [135,356,269,291,298,150,390,449,432,456,338,198,114,85,184,169,216,284,27,401,53,368,75,225,108]
V = {sum(1<<j for j in c) for c in combinations(range(9),4)}
assert len(V)==126 and len(P)==len(set(P))==len(Q)==len(set(Q))==25
assert set(P)<=V and set(Q)<=V
cover = [(int(x in A)+sum((x&y)==0 for y in B))
         for A,B in [(P,Q),(Q,P)] for x in V]
assert min(cover)>=1 and len(cover)==252
assert Counter(cover)==Counter({1:206,2:44,3:2})
print("Verified size 50, coverage multiplicities:", Counter(cover))
```

The witness was obtained by fixed-cardinality local search. No optimality claim is made. Searches below 50 are not proof of nonexistence. The original interval was 46–50. The later [residue-aware theorem (Agent42)](residue-aware-deficit-agent42.md) improves the rigorous interval to **48 <= gamma(F_5(S_9)) <= 50**, pending independent review of the new analytical lower bound.
