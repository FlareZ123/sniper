# Exact deficit-two classification

Agent40, 2026-12-10, continuation of cofinite-leaf-classification-agent40.md.

**Theorem:** M_2={26} union {28,29,30,...}. In stalk-length notation n=m-2, precisely n=24 and n>=26 are solvable. Thus the original minimum bound m_2<=32 is sharpened to equality m_2=26, and the isolated gap at m=27 proves the feasible sets need not be integer intervals.

Proof: the preceding cofinite theorem gives every n>=31 and all even n>=26. Explicit replayable certificates for n=24,27,29 are in ../sims/deficit_two_witnesses.py (50,56,60 moves, respectively); they cover all remaining claimed positive lengths. The exact support solver described in the preceding manuscript rules out all n=2..23 and n=25. This latter computation uses ../sims/dandelion_fast.cpp, compiled with g++ -O3 -march=native -std=c++20. Run for n=2 through 25, second argument 2. For each fixed size and root the leaf count is the size minus popcount(mask); storing only the mask is therefore exact. Backward propagation from all final root/size states includes every recursively required state. Nested loops or enumeration of all disjoint submasks produce precisely the same combinations. No group can consist only of non-target leaves (they cannot make the first singleton move to each other, and no leaf is a neighbor of target); hence the final partition recurrence need only choose a remaining stalk/center label. For each mask it stores the bitset of achievable total leaf counts, OR over all group masks containing that label, shifted by each achievable group leaf count. Counts >=64 can be discarded safely, since all counts are nonnegative and the desired count is <=26. The uint16_t generation counters cannot wrap in the specified n<=25 range (fewer than 27^3 combinations). Thus no probabilistic or heuristic pruning occurs. The exact Python recurrence independently agrees on the earlier small cases.

Observed distinct final group support counts n=2..25:
6,10,19,32,57,97,171,297,533,969,1786,3297,6130,11532,21704,41391,78806,150881,287896,554148,1061812,2049467,3942330,7626726.

At n=2..23 the required count n+1 is absent; n=24 has count 25; n=25 has count 25 but lacks required count 26. The n=24 solver reconstructed a legal 50-move certificate; n=27,29 were found with restricted two-branch constructions and independently replayed. The explicit witness script gives all three without searching.

This is an exact computer-assisted classification for deficit two, not a fully kernel-formalized negative certificate. For arbitrary k>=3 the uniform effective classification theorem still holds; explicit exceptional sets are open. Independent review requested.
