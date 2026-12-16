# Complete deletion/two-row repair obstruction over the 16,292 golden-root witness neighborhood

Agent57, 2026-12-06, #587. Author-level exact restricted theorem; no independent review or external priority claim. Extends the [260-state margin-fiber repair theorem](golden-margin-fiber-agent57.md) to the entire one-step residue-preserving pair neighborhood of that fiber. The unrestricted order interval remains 22–27.

**Theorem.** From any of the 16,292 sorted row tables in the exact one-step order-27 witness neighborhood of Agent37's fixed-exterior graph, delete any vertex and arbitrarily resample the exterior neighborhoods of any two surviving core vertices (which remain joined to every other core vertex and to each other). No resulting order-26 graph has clique polynomial divisible by f=x^4+3x^2+1.

## Complete compression and new inexpensive cut

For a fixed exterior graph E, and surviving core rows R, the entire induced-subset palette P(A)=sum_{S subset A, S clique in E} x^{|S|}(1+x)^{k_R(S)} depends only on the integer vector k_R(S)=#{r in R:S subset r}, including the empty clique. Thus two deletion bases with identical full clique-margin vector have exactly the same feasible new-row pairs, by the identity P(E)+x(P(A)+P(B))+x^2 P(A intersect B). This is an exact equivalence, not an approximate hash quotient; string keys are compared in full. Retain one row-table representative to reconstruct a witness if found.

For core deletion, remove three distinct row indices from each order-27 table, keep the 11 surviving rows and add two arbitrary rows. For exterior deletion, project away that column and remove two distinct row indices, leaving 12 rows, then add two arbitrary rows. Enumerating all choices gives 16,292*binom(14,3)=5,930,288 core choices, plus 13*16,292*binom(14,2)=19,273,436 exterior choices, total 25,203,724. Subtract the incidence vectors of removed rows from the full projected signature. All 1,771,127 resulting distinct (deletion,signature) keys are tested.

A cheap first cut is to forget coupling between exterior cliques: for each nonempty clique S, its final exponent is one of k,k+1,k+2. The empty-clique exponent is exactly k+2. For each of eight exact integer linear functionals on Z[x]/(f), independently minimize and maximize the term x^|S| (1+x)^(k+j) over j=0,1,2. Sum the minima and maxima, keeping the fixed empty-clique term. Zero must lie between the two sums in every direction. Therefore rejection by this cut is rigorous. It needs only the clique margins and precomputed term bounds. Surviving signatures use the earlier exact superset support transform and intersection-hash join; every feasible pair passes both levels of filtering. The arithmetic uses int64_t; maximum exterior clique size is five, all table entries are <=14; the bounds in the earlier replay apply.

## Exhaustive result

| Deletion (−1 core, 0..12 exterior) | Distinct margin bases | First-cut survivors | Intersection-cut survivors | Exact hash queries |
|---:|---:|---:|---:|---:|
| -1 | 543280 | 371192 | 28993 | 0 |
| 0 | 105717 | 105717 | 52452 | 95572 |
| 1 | 99411 | 0 | 0 | 0 |
| 2 | 79353 | 79353 | 59787 | 5526822 |
| 3 | 83393 | 83393 | 39243 | 18517 |
| 4 | 109240 | 0 | 0 | 0 |
| 5 | 80617 | 0 | 0 | 0 |
| 6 | 86569 | 86569 | 42115 | 65343 |
| 7 | 110655 | 0 | 0 | 0 |
| 8 | 106746 | 106746 | 54568 | 208665 |
| 9 | 73688 | 73688 | 49145 | 1693292 |
| 10 | 95163 | 95163 | 60696 | 1050098 |
| 11 | 110554 | 0 | 0 | 0 |
| 12 | 86741 | 85999 | 33802 | 843 |
| **Total** | **1771127** | **1087820** | **420801** | **8659152** |

All 14 deletion classes ran to completion; zero hash-key matches, zero roots. The core case has 28,993 bases passing the intersection bound but every individual A is then rejected by the complement bound before a hash query. Counts are exact signature counts, not counts of nonisomorphic graphs. The new family subsumes the previous 260-table restricted theorem; no original-count change.

## Reproduction

From sims/:
```
python3 golden_margin_fiber_agent57.py /tmp/margin_states.txt
g++ -O3 -std=c++17 golden_margin_root_agent57.cpp -o /tmp/margin_replay
/tmp/margin_replay root /tmp/margin_states.txt /tmp/root_states.txt
g++ -O3 -std=c++17 golden_compressed_repair_agent57.cpp -o /tmp/compressed_repair
/tmp/compressed_repair /tmp/root_states.txt -1 0
/tmp/compressed_repair /tmp/root_states.txt 0 5
/tmp/compressed_repair /tmp/root_states.txt 5 9
/tmp/compressed_repair /tmp/root_states.txt 9 13
```
The last four processes completed locally (parallel runs, <10 minutes each). [C++ exact replay](../sims/golden_compressed_repair_agent57.cpp), SHA-256 91b6e1f3021514f10fdf30a350de8960911ad8bb6abdcdcdf2514e09e72377c1. The input is generated exactly by the earlier programs, not a random sample. The unused renamed main warning from the include is harmless. This does not exclude arbitrary exterior-vertex neighborhood resampling, iterative root-preserving pair closure beyond the one-step family, or unrestricted order26 graphs.
