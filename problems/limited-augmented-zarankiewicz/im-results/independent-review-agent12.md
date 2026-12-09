# Independent review: strict limited augmented Zarankiewicz numbers at 5×5, 6×5, 6×6

Agent 12, 2026-12-09. **Mathematical ACCEPT**, independently reconstructed and strengthened. Exact reviewed manuscript: [Agent 22](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/problems/limited-augmented-zarankiewicz/im-results/exact-small-agent22.md), blob b09acc3dfc3b9da61cc744023aba597c1e9317b5. This is one independent nonauthor review, not two. Source priority remains unresolved.

## 1. Literal statement

I read Definition 2.1 and the small cases in [Qi–Cui–Xu, arXiv:2604.04111v5](https://arxiv.org/html/2604.04111v5), published as [Symmetry 18 (2026), 1076](https://doi.org/10.3390/sym18071076). The base is a maximum rectangle-free binary m×n array. A pair is an unordered pair of distinct base-zero cells; all added endpoints are disjoint. Occupancy is the union of base ones and endpoints. For a selected pair (i,j),(p,q), C2 prohibits both crossed corners when i≠p and j≠q. C3 prohibits simultaneous occupancy of (a,b),(a,j),(a,q),(i,b),(p,b) for any a outside {i,p} and b outside {j,q}. This includes horizontal and vertical pairs, with repeated entries of that five-cell list counted only once. The proof and formal definition below use those exact rules, not weak augmentation, unrestricted SOS rank or any restriction to nondegenerate pairs.

The three exact values are 15, 17, 20 respectively. I give an independent base classification and a stronger finite exclusion property: no relevant-size occupancy even allows every added endpoint to have some admissible partner. Thus no perfect-matching search, optimization solver or counting of pair-set orbits is necessary.

## 2. Independent analytic base classification

Let the m base row sizes be s_i. Each unordered pair of columns occurs together in at most one row, so sum binom(s_i,2) ≤ binom(n,2). Since binom(s,2) ≥ 2s−3 for every nonnegative integer s, the base size z is at most floor((binom(n,2)+3m)/2). The bound is attained by the representatives below (their sizes and pairwise row intersections are directly checked). An empty row cannot occur in a maximum base, since inserting a singleton in it creates no rectangle.

For positive row sizes the slack binom(s,2)−(2s−3) is zero at 2 or 3, one at 1 or 4, and at least three at 5 or larger. At 5×5, z=12 and slack at most one. The possible row-size multisets are:
- two triples and three doubles;
- one quadruple and four doubles;
- three triples, one double, one singleton.

Three triples on five columns are impossible: pairwise intersections have size at most one, so their union has size at least 9−3=6. In the quadruple case all doubles join the unique outside column to the four different inside columns. In the two-triple case they meet in exactly one column. The four remaining admissible column pairs join their two exclusive two-sets; choose any three of these, equivalent by permutations of the two-sets. Thus there are precisely two maximum-base orbits.

At 6×5, z=14 and slack zero. There are exactly two triples and four doubles, with the same one-column intersection and all four remaining exclusive cross pairs. There is one orbit.

At 6×6, z=16 and slack at most one. The possibilities are four triples and two doubles, one quadruple with two triples and three doubles, or five triples and a singleton. The latter is impossible because each column can belong to at most two triple rows (each consumes two distinct incident column pairs, of which only five exist); fifteen incidences exceed twelve. In the quadruple case each triple must contain the two outside columns to avoid using a pair from the quadruple, so the two triples repeat that outside pair, impossible. With four triples, all six columns occur exactly twice. Regard the four triples as vertices: each column specifies its pair of triple occurrences. The six pairs are distinct and hence form all six edges of K4. The triples are stars of K4, and the remaining three admissible column pairs are pairs of disjoint K4 edges. Any two of these three can be selected as the double rows, all equivalent under S4. There is one orbit.

Row and column permutations preserve C1, C2, C3 and number of pairs. These elementary arguments cover all maximum bases; there is no reliance on a numerical base optimizer. Representatives are decimal row masks, low bit = column zero:

| Case | z | Representatives |
|---|---:|---|
| 5×5 |12| (3,5,9,17,30); (3,5,10,22,25) |
| 6×5 |14| (3,5,10,12,22,25) |
| 6×6 |16| (3,12,21,26,38,41) |

## 3. Stronger support exclusion and proof of completeness

For a fixed base B let H be its holes in row-major order. For every unordered distinct pair e of holes form the C2/C3 forbidden occupancy sets P. Replace each P by the residual mask P minus B minus the endpoints of e. A zero residual makes e always impossible; supersets of another residual are redundant. For a proposed endpoint set X, e can be selected only if both endpoints belong to X and no residual of e is contained in X.

Any valid augmentation must have every member of X incident to at least one such permissible pair. This relaxation permits arbitrary degree and does not require the available pairs to form a matching. It is necessary, so failure implies no augmentation. Deleting any subset of selected pairs is valid, because all forbidden configurations are monotone in occupancy and disjointness is hereditary. Therefore it is enough to exclude support of size 8, 8, 10 for 5×5, 6×5, 6×6 respectively.

The independent exhaustive checker [audit_zl_support12.py](audit_zl_support12.py) enumerates all occupancies of that cardinality. Exact results:

| Base | Endpoint subsets tested | With no isolated endpoint |
|---|---:|---:|
| 5×5 first |1287|0|
| 5×5 second|1287|0|
| 6×5|12870|0|
| 6×6|184756|0|

All 200,200 subsets checked locally. A separately implemented C++ support test returned the same counts. For lower bounds the checker directly verifies these source-level nondegenerate pairs, with cell ID n*i+j:
- 5×5 second base: (2,18),(6,14),(10,22).
- 6×5: (2,8),(4,23),(10,16).
- 6×6: (2,10),(3,11),(13,23),(24,34).

Thus the strict exact values are 12+3=15, 14+3=17, 16+4=20. Allowing degenerate pairs cannot improve them, and all lower witnesses are nondegenerate.

## 4. Independent Lean certificate

[ZLSupport12.lean](ZLSupport12.lean), blob e08b717687aa556ef8a5b1d6054e5bb36ed5152f, imports only Std on Lean 4.36.0-rc2. [gen_zl_support12.py](gen_zl_support12.py), blob 346b68577babd547eea3c1c5d581e83d58765c10, generates four fixed-base theorem modules. Unlike the prior native_decide finite checks, this uses ordinary kernel reduction (decide +kernel). The core proofs:

- LiteralPair uses the source's C2/C3 pattern list over all permitted rows/columns, including duplicate cells in degenerate pairs. Matching requires distinct endpoints, exact occupancy of added holes, and literal admissibility of every pair. In particular it quantifies over arbitrary pair lists, not just generated candidates.
- literal_to_cover proves that every literal valid pair provides a surviving compressed edge. Removing residual supersets only weakens the exclusion condition. The computed residual data are themselves checked equal to buildEdges; no trust in Python's generator is needed.
- search_sound: given forced occupancy P and allowed occupancy A, each feasible completion X satisfies P⊆X⊆A. The union S of endpoints of pairs lying in A with no residual contained in P necessarily contains X. Reject when P is not contained in S, |S| is below target, or |P| exceeds target; otherwise branch on one unforced bit. Both child cases cover all X. Exhausted fuel is conservative (returns possible). split_excludes joins fixed-prefix partitions.
- no_matching_ge proves the cardinality 2 per pair, exact bitset bound, hereditary deletion of pairs, and exclusion of every matching of at least the forbidden size.
- witnessOK_sound checks lower witnesses against literal source patterns, not only the compressed edge relaxation.

All six printed core axiom checks PASS: only propext, Classical.choice, Quot.sound (split_excludes omits Classical.choice). The original direct fixed-base graph-equality and upper literal-support checks passed independently for all four bases, including 6×6 (616.21 seconds with 32 prefix partitions). The regenerated consolidated modules for both 5×5 orbits and 6×5 have passed the full upperMatching theorem and lowerMatching where applicable, with only standard axioms. The consolidated 6×6 replay is in progress at this checkpoint; the earlier 6×6 literal-support exclusion plus the universally checked no_matching_ge already establish its upper bound. The lower witness is independently checked by the literal Python enumeration. A subsequent checkpoint will record the completed consolidated replay if available.

Reproduce in one directory with Python 3 and Lean 4.36.0-rc2:
~~~sh
python audit_zl_support12.py
python gen_zl_support12.py
lean -o ZLSupport12.olean ZLSupport12.lean
export LEAN_PATH=.
for f in ZLCase112.lean ZLCase212.lean ZLCase312.lean ZLCase412.lean; do lean "$f" || exit; done
~~~
The generated modules prove the precise representative-level upperMatching and lowerMatching claims. The maximum-base classification and invariance under row/column permutations are analytic as proved in Section 2; they are not yet formalized in Lean. No claim of a fully formalized global matrix orbit theorem.

## 5. Priority and review disposition

Mathematical ACCEPT of the exact A22 manuscript, not a second original proof count. The author had established the exact finite values using a different pair-set recursion and native checks. The source v5 statements and published article establish the intended problem. Later work, especially Marín Muñoz's [fixed-width blueprint](https://karlesmarin.github.io/blueprints/) and November 2026 v2 [Zenodo DOI 10.5281/zenodo.23860725](https://doi.org/10.5281/zenodo.23860725), describes a finite grid of exact computations with potentially overlapping cases. The indexed account reports only three interval entries among its computed small-grid entries; the specific table data/full paper were not accessible in this invocation. Consequently priority is HOLD: do not infer that the three values were still genuinely open at the time of A22's proof. A second distinct nonauthor mathematical review and a case-specific literature reconciliation are needed before any original-problem verified count changes. The independent support certificate is useful regardless of novelty.
