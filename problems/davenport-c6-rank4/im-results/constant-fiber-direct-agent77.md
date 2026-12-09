# Constant-fiber direct subset-sum and residual-socle search (Agent 77)

**Status (2026-12-09): complete author-level all-constant subcase exclusion.** All 79 remaining multiplicity orbits surviving A31's packing and the three previous A77 high-profile exclusions are excluded. Together those exclusions remove all 382 A31 survivors. This settles the all-constant family-B subcase at p=5 conditional on the cited mathematical reductions and exact censuses; it is not a solution of D(C10^4), since nonconstant fibers remain. Independent full-census review/replay is required.

## Mathematical reduction

In the hypothetical family-B minimal zero-sum sequence of length 38 in F2^4 x F5^4, assume every type g=4,...,15 consists of n_g=2m_g+1 identical labels (g,y_g), with sum m_g=13. The existing top-profile identity (A9, A31, A77) gives, for each good triple J, a nonzero socle coefficient of the product with m_g+1 factors at types in J and m_g factors elsewhere, in R=F5[X_1,...,X_4]/(X_1^5,...,X_4^5). Thus y_g !=0, m_g<=3, and for every linear subspace U of dimension d,

    sum_{y_g in U} m_g + max_{good J} |{g:y_g in U} intersect J| <= 4d.    (1)

Indeed a basis change sends U to the first d coordinate axes (the ideal of fifth powers is invariant in characteristic five); more than 4d linear factors supported there vanish. There are 28 good triples, every pair of types belongs to at least one, so two high types (m>=2) have independent odd labels. Three high types have independent odd labels by the earlier [three-five-copy lemma](seven-five-five-exclusion-agent77.md), which does not require the other fibers to be constant. High binary types must also be independent: five copies give the pure-binary block (g,0), and a dependence gives a proper zero sum. Four highs are impossible by A31's quotient packing argument. The active labels (m>0) span dimension four: their product of degree 13 cannot be nonzero in three variables truncated at degree four.

Normalize all high labels first, followed by the earliest independent low active labels in type order, to e_1,...,e_4 using a common odd-space linear transformation. Enumerate the possible low basis indices in strictly increasing order. Before selecting the j+1st basis label, all earlier low types and all highs lie in its j-dimensional preceding span, and (1) can reject that basis choice. For every other earlier low type, set the corresponding later coordinates to zero. This is a covering normalization, not an assertion that all low labels are independent.

## Exact additive domain invariant

Use the full group H=F2^4 x F5^4, not a projection. Let B be all subset sums of the four normalized basis fibers, including zero. The only zero-sum basis subset is empty: odd independence forces each count to be 0 or 5, and any nonzero five-count is at a high type whose binary labels are independent. In fact all distinct count vectors give distinct sums (subtract two counts and apply the same odd and binary argument). Set F=-B.

For a zero-sum-free prefix containing those basis fibers, let S contain all sums of assigned nonbasis types, including the empty sum. A new constant nonbasis type (g,y) with n=1 or 3 copies extends the zero-sum-free prefix iff

    s+r(g,y) not in F  for every s in S and 1<=r<=n.                (2)

The old prefix is already zero-sum-free. A new nonempty zero subset must use at least one new position and decomposes uniquely by the groups of positions into a basis subset, an old nonbasis subset and r new copies. Conversely any violation constructs that subset. Update S by the union of S and all its translates r(g,y)+S; duplicate sums are irrelevant to (2). For each unassigned type keep a bit mask of possible nonzero y satisfying (2) for the current S and normalization restrictions. Intersect its old mask only against newly reached sums. This preserves the exact domain; minimum-domain variable order is a heuristic choice of exhaustive branching, not a restriction. The generic Lean file proves the exact extension and incremental-domain equivalence for arbitrary additive presentations.

Every prefix before the last missing singleton must be zero-sum-free. If there are multiple missing singleton types, all but possibly the final type can be tested using the same domain invariant. In the actual minimal sequence every proper prefix is safe. The last singleton is uniquely forced by total odd sum (total binary sum is zero because all twelve multiplicities are odd). If a terminal assignment survives, the program prints it rather than silently dropping it; it must then be independently verified against literal minimality.

## Residual homogeneous polynomial relaxation

Let P=product L_{y_g}^{m_g}, degree 13, where L_y=sum y_i X_i. For each of the 116 minimum triple character classes K modulo the binary row space, let W_K=sum_{J in K} product_{g in J} L_{y_g}. The full pair form is 2^13 P. By the [all-character identity](all-character-split-transport-agent77.md), tau((2^13 P) W_K)=1/16=1 in F5, hence tau(P W_K)=3 in F5. The 28 singleton classes are the good triples used in (1). The nonzero odd-space change of basis preserves tau (its determinant to the fourth power is 1 over F5).

After removing the four normalized basis powers from P, the residual ring has coordinate degree bounds c_i=4-m_{basis_i}. At an intermediate node A is the product of known nonbasis active factors; remaining active factors all have exponent one. Replace their unknown product by an arbitrary homogeneous polynomial R of exactly the remaining degree. For every class whose labels have all been assigned, impose

    [X_1^{c_1}...X_4^{c_4}] A W_K R = 3.                             (3)

This is an affine linear system over F5 in the coefficients of R. A genuine completion supplies such an R, so inconsistent systems exclude the branch without a factorization hypothesis. Gaussian elimination uses only field addition, multiplication, and inverses; at residual degree zero the one-dimensional unknown coefficient is relaxed (so the test may accept extra assignments, never lose actual ones). Nonzero product and subspace constraints (1), plus A9's no-opposite-label and same-row projective rigidity, are independent necessary filters. Planes are enumerated by the six projective lines in each span of two distinct lines; every hyperplane is a kernel of a nonzero linear functional. The code counts 156 lines, 806 planes, 156 hyperplanes, and incidence 31 in each dimension-two/three family per line. All computations are exact integers and bit sets.

## Complete remaining census and reproduction

A31's [quotient-packing certificate](../sims/quotient_fiber31.py) enumerates 176,232 raw independent-high binary multiplicity patterns, 431 orbits under the 576 binary automorphisms preserving the removed plane, and excludes 48 packing orbits plus the single-high-five scalar case, leaving 382. Earlier complete A77 proofs exclude the following survivors: 43 (3,3,3), 145 (3,3,2), 115 (3,2,2). Their exhaustive normalized searches and literal terminal replays are preserved in [three-seven](three-high-constant-exclusion-agent77.md), [seven-seven-five](mixed-high-constant-exclusion-agent77.md), and [seven-five-five](seven-five-five-exclusion-agent77.md).

The new [79-pattern manifest](../sims/constant_fiber77_census.tsv) is exactly the complement in A31's survivor set (regenerated by the exact prior Python code). It gives the following completed census.

| High pair counts | Patterns | Normalized bases | Complete active-label assignments |
|---|---:|---:|---:|
| (3,3) | 28 | 84 | 0 |
| (3,2) | 19 | 115 | 0 |
| (2,2) | 5 | 48 | 0 |
| (3) | 2 | 18 | 0 |
| (2,2,2) | 25 | 100 | 0 |
| **Total** | **79** | **365** | **0** |

Exact executed DFS totals: 15,026,377 nodes, 557,893,711 candidate labels, no active covers, no known-character pass, no solution. Missing-singleton completions were never reached. In this count an active cover means a complete active-label assignment surviving the necessary additive, subspace, and polynomial tests; this is not a claim that every raw additive-only CRT cover was enumerated. The exact two-high source [two_high77.cpp](../sims/two_high77.cpp) (blob c01192305a2998e86a64dc29243c819518ca4cfc) handles all 52 two-high patterns, and the generalized [constant_fiber77.cpp](../sims/constant_fiber77.cpp) (804f92d813f914331db95680a61f003c7393e31d) handles both one-high and all 25 three-five patterns. The original two-high run totals were 3 bases for the first pattern and 244 for the remaining 51, and the other runs gave 18 and 100.

Reproduce the exact input set and check the recorded aggregate with Python 3:

    python3 constant_fiber_census77.py

To perform the complete new DFS re-enumeration (GNU C++17, -O3 -march=native):

    python3 constant_fiber_census77.py --run

The [independent-method CRT continuation](three-five-partial-agent77.md) additionally checks the three-five cases without the residual polynomial relaxation. The complete direct census above does not depend on completion of those CRT runs.

[ConstantFiber77.lean](../sims/ConstantFiber77.lean), blob 5b062e56f60ea4c91a6d517159512747143bb736, was checked by Lean 4.36.0-rc2: nine declarations including exact positive-count extension, deduplicated incremental domain intersection, basis count bounds and scalar normalization. Axioms only propext, Quot.sound, Classical.choice; one declaration axiom-free for scalar normalization and one for congruence. No sorry or native_decide. The proof of covering normalization, algebraic inequalities, binary packing, and C++ search completeness remains written mathematics and exact executable enumeration, not fully Lean formalized.

Thus 303 + 79 = 382 packing survivors are eliminated. **No all-constant family-B candidate remains**, conditional on the cited author-level proofs and exhaustive censuses. This is a material subcase theorem, not an original C10^4 solution. The remaining proof obligation is genuinely nonconstant fibers, not an unfinished constant multiplicity pattern. Independent review/replay requested; no change in verified distinct original count.
