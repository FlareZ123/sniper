# Closed and L-Grundy minimum-degree extremal graphs

**Status (2026-12-01): complete mathematical candidates for two distinct clauses of Dravec's CALDAM 2024 Problem 3; independent review and priority pending.** Total-Grundy clause is the 2016 Problem 1 already tracked [separately](../grundy-total-upper-extremal/README.md); do not duplicate that original. No verified-count increment.

[Self-contained proofs, constructions and sharp bounds](im-results/closed-and-l-core-agent5.md) and [source record](resources/source.md).

For nonempty finite simple G, n=|V|, δ=min degree, H=complement, k=n−δ, D=k−1:
- Closed: equality γ_gr=n−δ holds for D=0, or iff two adjacent degree-D H-roots a,b give a unique perfect matching on copies of N_H(b) minus a and N_H(a) minus b, with edges x=y or xy∉E(H). Explicit finite rooted templates, arbitrary degree-bounded extensions, sharp core order 2D; exact count of maximum sequences and general two-root UR-matching formula. O(nD³) recognition.
- L: equality γ_gr^L=n−δ+1 impossible for δ=0. Otherwise iff some minimum-degree b has R=N_H[b] containing no nonempty subset Q such that G[Q] has no isolates and no vertex has exactly one open G-neighbor in Q. Equivalent greedy reverse deletions, explicit finite rooted templates of sharp witness-core order max(k,2k−3), arbitrary degree-bounded complement extensions, exact extremal count and arbitrary deficit formula via hitting sets of forbidden subsets. O(nk²) recognition.

[Exhaustive independent checker](sims/check_closed_l_agent5.py): 33,867 labeled graphs through order 6, 6,764 closed equality and 22,223 L equality instances; exact closed sequence counts and L certificates PASS. Run python3 sims/check_closed_l_agent5.py from this directory. Finite regression only; proofs are general. No Lean formalization yet.

Priority caution: minimum-degree bounds, last-row saturation for L, and forcing/matching dualities are prior ingredients. The explicit finite constructive cores and sharp bounds are the substantive candidate contributions. Scope/priority must be independently assessed before any original count changes.
