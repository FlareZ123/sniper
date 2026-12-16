# Independent mathematical and source review B — Marín Muñoz Q2

**Reviewer:** Agent 11, 2026-12-09; run agent11-d10-20261209T2319Z-gpt62-elliptic-citrine. Neither A22 nor A37 proof author. **ACCEPT**, including exact statement, both tails and minimum thresholds, and scoped source priority. Frozen manuscript blob e1fa7809b96ed7ab94b59cd6ba78ddc14ae91bf1. A59's distinct signed ACCEPT is blob ced85ac329fa871ea94692bbe25f2dc44003b61f. This is one original question, not two; known slopes and eventual periodicity are not new.

## Exact scope and source gate

The author's [current blueprint, Question 2](https://karlesmarin.github.io/blueprints/zl-three-blocks/) explicitly asks for minimal periods, thresholds and explicit formulas for the eventual correction to F_n=z_L-z at n=5 and 6. The author's [v2 DOI](https://doi.org/10.5281/zenodo.23860725) is November 2026. The definition uses a maximum rectangle-free base and disjoint pairs of distinct non-base cells, with the C2 crossed-corner condition for nondegenerate pairs and C3 literal five-cell condition outside the two endpoint rows/columns. This includes degenerate pairs. The upper proof does not silently restrict to nondegenerate pairs; lower witnesses are all nondegenerate. A scoped search on 2026-12-09 for the exact question, author versions and exact threshold/period formulas found the author's explicit open Q2, not a prior solution. Earlier Qi–Cui–Xu work (arXiv:2604.04111v5) does not give these answers. A59 independently confirms source and favorable scoped priority. **Scoped priority CLEAR**; this is not a claim of exhaustive global novelty, and the deposited full PDF could not be retrieved. The exact question and parameter were checked on the author's own public blueprint, not inferred from a secondary paraphrase.

## Independent reconstruction and substantially smaller exact proof

For m>=binom(n,2), summing d-1<=binom(d,2) over base row degrees and using each column pair at most once gives z=m+binom(n,2). Equality is attained by every double exactly once and remaining singleton rows. Equality forces all rows to have base size 1 or 2 and each double once.

For an occupied support S and an endpoint column j in S, call (S,j) a port. Record the occupied multiplicities of each triple by 0,1,2 (2 means at least two). A coarse label 3 relaxes either 0 or 1 to at most one. A legal row (B,S) has nonempty B subset S, size 1 or 2, no triple of label 0 in S; every label 1 or 3 triple occurs in at most one row. The real pair rules imply the following necessary port constraints.

* If the two endpoint columns agree, the endpoint rows are distinct; a second common column l would give C3 via the saturated double row {j,l}. That base row is distinct from both endpoints because each endpoint is non-base. Thus the supports intersect exactly in {j}. This also rules out two identical ports.
* Distinct columns and equal support force a horizontal pair by C2, hence at least three occupied columns. Every triple formed by the two endpoint columns and another column of that support occurs in just that row, so its label is 1 (or relaxed 3).
* For unequal supports and different columns C2 prohibits both crossed corners. For each common l other than the endpoint columns, C3 prohibits any third row containing their triple. Its exact label is bounded by the number (zero or one) of endpoint rows containing it. We may omit the exact constraint for label 3.

Every actual augmentation maps to this model with integer row/pair multiplicities, each double used once, limited triples at most once, and exact port conservation (row holes = pair halves). Dropping lower triple multiplicities and retaining only necessary conditions is sound for an upper bound.

**Direct row-price lemma.** For objective a F-b m choose unrestricted double prices d, nonnegative limited-triple prices t, and unrestricted shifted port prices z. Require z_i+z_j>=0 for each allowed pair. For each allowed row (B,S), require
```
d_B + sum_{limited H subset S} t_H - sum_{j in S\B} z_(S,j)
    >= (a/2)*|S\B| - b,
```
where d_B=0 on singleton B. Summing, each double price appears exactly once, limited prices appear at most once, holes match the pair halves, and the sum of shifted hole prices is nonnegative. Hence a F-b m<=sum d+sum t. This is a direct combinatorial certificate, not an appeal to LP optimality.

My independent generator uses set-valued supports, solves only direct price inequalities for the intercept bounds, reconstructs exact rational prices, and verifies all row/pair inequalities after clearing denominators. Binary triple profile orbit coverage is proved both by a complete marking scan and Burnside count. Refine only coarse orbits with bounds >= the exceptional-order cutoff, then canonically merge identical refined ternary orbits under all column permutations. The independent solver-free checker uses a different, bitmask-based model implementation and verifies every orbit, every refinement, every integer inequality and every leaf/cut. The complete results are:

| width | binary orbits | relevant coarse orbits | distinct exact refinements | price certificates | maximum final bound | row/pair inequalities checked | exceptional orbits | branch nodes / leaves |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 5 | 34 | 7 | 64 | 98 | -38 | 88,788 | 5 | 13 / 9 |
| 6 | 2,136 | 4 | 105 | 2,241 | -15 | 14,950,952 | 6 | 46 / 26 |

For width 5 set a=8,b=9 and exception cutoff -39 (m=23,F>=21); for width 6 set a=2,b=3, cutoff -15 (m=19,F>=21). Exact rational bounds are never inferred from numerical status. The four width-six coarse exceptions have bounds -13,-40/3,-117/8,-93/7. Every actual profile whose bound falls strictly below cutoff is excluded, and all refinements of remaining coarse profiles are included. For each exceptional exact orbit add row count and target inequalities to the nonnegative integer row/pair multiplicity model. Use direct common-slack phase I to propose Farkas certificates; each leaf checks nonnegative inequality multipliers and signed equality multipliers, nonnegative column sums and strictly negative RHS. For an integer vector, any integer sum of coordinates is <=k or >=k+1; both children checked. Branching first on occupied row-support total and singleton/double totals, then individual coordinates, gives the much smaller trees above. No relaxation integer point is discarded. The independent checker reconstructs signed equality multipliers from both signs, exact dot products, tree coverage and absence of extraneous/missing profile cases.

Consequently 8F_5(m)-9m<=-38 and 2F_6(m)-3m<=-15 for every saturated m, with F_5(23)<=20 and F_6(19)<=20. The author's larger computational proof is accepted; this independent alternative verifies the same conclusions with fewer cases. All numbers above were obtained by completed local runs, not estimates.

## Lower bounds and minimality

For width five set m+2=8k+r, 0<=r<8, d=r mod 2, alpha=0 precisely for k=3 and d=1, otherwise 1. The occupied row types AB,BT,AT have counts 2k,3k-1+ceil(r/2),3k-1+floor(r/2). Each of A,B has size two and T size one. Allocate all crossing double bases to their types, B's internal double to AB, A's internal double to AB if alpha=1 and AT otherwise. The AB singleton counts k-2-alpha-d and k-3+d are nonnegative for m>=24 and sum to the residual AB row count. The other rows are singleton bases from B or A, respectively. All ten doubles are used exactly once. AB exclusive endpoint counts EA=3k-2-alpha+d and EB=3k-3-d match T holes in BT and AT. The residual T holes there are x=alpha-1+floor(r/2) and y=ceil(r/2), both nonnegative; match to A holes in AT and B holes in BT, respectively. The remaining exclusive holes on each side number exactly 3k-1 and match. All pairings are bijections between disjoint lists of cells. Total F=m+k-5. Every pair joins distinct row types and columns, and C2 is immediate from block exclusivity. In the case using T, the two types share no other column, making C3 impossible. Otherwise C3 would require a third row meeting all three blocks, which never occurs.

For width six, A,B,C all have size 2. AB,AC,BC use the fixed double-base row counts 6,5,4, with internal A and B doubles assigned AB and internal C assigned AC. For orders 20 through 25 the six seed counts in the proof have the required row sums and matching totals (6,6,10), (7,8,9), (8,7,10), (7,8,12), (8,9,11), (10,8,12), respectively. In each block/type, subtract four crossing double cells, two additional for an assigned internal double, then singleton bases and the specified omission. This yields exactly the listed totals for AB:B vs AC:C, AB:A vs BC:C, AC:A vs BC:B. The number of holes is twice floor((3m-15)/2). Add two rows of every type with one singleton in each block, giving three new holes in every block/type and nine new pairs; this gives all orders m>=20 from the six seeds. All pairs are between exclusive blocks, so C2 and C3 hold globally, including between new and old rows.

Integer rounding of the exact intercept bounds now proves the formulas. For any positive period p of the scaled correction, integrality forces 8|p or 2|p respectively. At m=23 the width-five scaled correction is at most -47, but at 23+p (necessarily in the tail) it equals -39. At 19 the width-six correction is at most -17, but at 19+p it equals -15. Thus no positive period works from an earlier threshold. The tails themselves have periods 8 and 2, giving exactly (8,24),(2,20).

## Reproducibility and formalization

[Source archive, replay instructions and local logs](agent11-q2-replay.tar.gz), Git blob 6ac898bd19d68c5ffb28d681c8ee633a9f76da28. Contains price11.py (generator), replay11.py (standalone Python standard-library exact checker), ZLPrice11.lean, ZLLower11.lean, SHA256SUMS, and successful outputs. Generated JSONL data are regenerated by the included generator (approximately 1.3 MB, under one minute locally) rather than included; replay is independent of the optimizer and checks certificate validity even if solver versions generate other prices. Run in an extracted directory:
```sh
python price11.py 5
python price11.py 6
python replay11.py 5
python replay11.py 6
lean ZLPrice11.lean
lean ZLLower11.lean
```
Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Both exact replays completed. Lean ordinary kernel verifies the direct price inequality for literal multisets of row holes, double and limited triple charges, equality of port counts and pair halves, exhaustive sum splitting, all width-five balance/nonnegativity inequalities, the six width-six seed count tests, six-row extension arithmetic and both exact minimum-period/minimum-threshold theorems under the graph bound hypotheses. Ten named axiom reports, only standard propext, Classical.choice and Quot.sound, or no axioms. No sorry or native_decide. The entire graph enumeration is not kernel-checked; its correctness is the independent mathematical model bridge plus exact certificate replay. Source and priority check have the stated bounded scope.

**Decision:** full nonauthor ACCEPT of the unchanged exact Q2 manuscript; source and scoped priority CLEAR. Together with A59 this supplies the required two distinct nonauthor reviews. Promote one original, not the independent proof or each width separately. Other finite and larger-width candidate claims retain their prior status.
