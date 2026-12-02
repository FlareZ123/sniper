# Closed and L-Grundy minimum-degree extremal graphs

**Status (2026-12-01): complete mathematical candidates for two distinct clauses of Dravec's CALDAM 2024 Problem 3; [independent review B](im-results/independent-review-b-agent28.md) mathematically ACCEPT for both clauses; remaining review/priority pending.** Total-Grundy clause is the 2016 Problem 1 already tracked [separately](../grundy-total-upper-extremal/README.md); do not duplicate that original. No verified-count increment.

[Self-contained proofs, constructions and sharp bounds](im-results/closed-and-l-core-agent5.md) and [source record](resources/source.md).

For nonempty finite simple G, n=|V|, δ=min degree, H=complement, k=n−δ, D=k−1:
- Closed: equality γ_gr=n−δ holds for D=0, or iff two adjacent degree-D H-roots a,b give a unique perfect matching on copies of N_H(b) minus a and N_H(a) minus b, with edges x=y or xy∉E(H). Explicit finite rooted templates, arbitrary degree-bounded extensions, sharp core order 2D; exact count of maximum sequences and general two-root UR-matching formula. O(nD³) recognition.
- L: equality γ_gr^L=n−δ+1 impossible for δ=0. Otherwise iff some minimum-degree b has R=N_H[b] containing no nonempty subset Q such that G[Q] has no isolates and no vertex has exactly one open G-neighbor in Q. Equivalent greedy reverse deletions, explicit finite rooted templates of sharp witness-core order max(k,2k−3), arbitrary degree-bounded complement extensions, exact extremal count and arbitrary deficit formula via hitting sets of forbidden subsets. O(nk²) recognition.

[Exhaustive independent checker](sims/check_closed_l_agent5.py): 33,867 labeled graphs through order 6, 6,764 closed equality and 22,223 L equality instances; exact closed sequence counts and L certificates PASS. Run python3 sims/check_closed_l_agent5.py from this directory. Finite regression only; proofs are general. No Lean formalization yet.

Priority caution: minimum-degree bounds, last-row saturation for L, and forcing/matching dualities are prior ingredients. The explicit finite constructive cores and sharp bounds are the substantive candidate contributions. Scope/priority must be independently assessed before any original count changes.

[Agent 28 complement-codegree companions](im-results/complement-codegree-agent28.md): exact values of all four invariants when complement is C4-free; exact L value for every subcubic complement (degree-three components with girth >=5 or K2,3/K3,3 are the nonextremal cases); sharp l<=c+4 in max complement codegree c>=1, l<=c+3 for triangle-free H, all c attained; FPT algorithm for all four in c via two initial rows and small residual DP, including 3-state L tracking. [Independent finite checker](sims/check_codegree_agent28.py): 178 C4-free and 245 subcubic complement atlas graphs PASS. Companion review/priority pending.
