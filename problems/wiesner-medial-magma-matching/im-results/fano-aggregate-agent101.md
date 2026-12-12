# Agent101: shared target capacity and a strict five-row Fano obstruction

2026-12-12, issue #4388, seven-image E=28 companion. **A particular five-row anchor in the (8,2,2) no-AA-star skeleton is impossible**, by a short incidence argument and a kernel-checked finite histogram lemma. This is a new partial-population exclusion; not a complete profile exclusion. The prior 22/42 profiles and 6815/7225 skeletons remain the established author-level census.

## 1. Shared target-budget theorem

Fix any partial population of d selected A rows in a star skeleton, and a set S of selected source rows. Let U be a subset of colors. Let H_j be a full row histogram and R_j its AA residual histogram after the seven mixed cells. Write a_j(U) for an upper bound on R_j(U), e.g. max over all compatible literal mixed words of H_j(U)-m_j(U). By symmetry, the number of incidences from S into target j with color in U is at most both a_j(U) and the number of source cells whose safe palettes meet U. Loops count once. For a known target use the minimum of these two numbers; for a prospective target K of type t use c_t(K), the corresponding upper bound from its candidate histogram and mask-specific potential. With k_t remaining rows of type t and finite domain D_t, distinctness implies

    sum_{i in S} H_i(U)
    <= sum_{known j} c_j + sum_t sum_{l=1}^{|S|} min(k_t, #{K in D_t : c_t(K)>=l})
       + sum_b min(G_b(U), #{i in S : mixedPalette(i,b) meets U}).

The order-statistic identity is exact: the sum of the k largest nonnegative integer values bounded by |S| is the sum, over levels l, of min(k, number of values >=l). All target budgets are shared between the selected sources; row-by-row Hall does not enforce that sharing. The bound is valid for any safe outer approximation of the candidate domains, palettes, and residual capacities.

A stronger candidate-specific cap is available without choosing a literal AA row: force any chosen subset of incoming slots to have color in U. The candidate can realize those marks in the independent-row relaxation iff every color subset W has H_K(W) at least the number of slot palettes wholly contained in W. This follows by capacitated bipartite Hall, including all 19 slots (mixed masks fixed, remaining AA star/nonstar palettes fixed). Take the union of feasible candidates over all l-subsets of marked slots before applying the same distinct-candidate order statistic. This also handles row-dependent mark sets.

## 2. A concrete obstruction, independent of the search ordering

Use normalized G from [A71](fano-marked-capacity-agent71.md). In the (8,2,2) skeleton there are four star-zero rows, six star-one rows with mixed star mask 1 (star in mixed column 0 only), and two star-three rows with mask 7 (star in mixed columns 0,3,6). No AA cell has color 0. Suppose the two star-three rows and three of the star-one rows are respectively

    H0 = (3,6,6,0,4,0,0)
    H1 = (3,2,4,6,0,4,0)
    H2 = (1,13,1,0,1,0,3)
    H3 = (1,4,0,5,4,0,5)
    H4 = (1,5,0,1,0,10,2).

Take S={H2,H4} and U={1,5}. They demand 13+15=28 occurrences of U. Mixed columns provide at most six: H2 can use color 1 only in columns 1,4 (column 0 is fixed star, color 5 absent); H4 can use U only in columns 1,4,5,6. The five known AA targets supply at most ten and the four unknown star-zero targets at most eight. We prove that each of the three remaining star-one targets supplies at most one, giving total capacity 6+10+8+3=27, a contradiction.

For a remaining star-one row K=(1,a,b,c,d,e,f), suppose both AA cells to H2 and H4 are in U. The H2 cell must be 1 (H2 has no 5), and the H4 cell is in {1,5}. All AA cells are nonstar. From support of H0 and H3 the cells to those rows are in {1,2,4} and {1,3,4,6}, respectively. The mixed palettes at columns 1,3,4,5 are {1,3,5}, {3,4}, {1,4,6}, {2,4,5}, respectively. Four elementary subset counts give

    a >= 1
    a+c+d+e >= 4  (cells to H2,H4, mixed 1,3)
    a+b+d+e >= 4  (cells to H0,H2,H4, mixed 5)
    a+c+d+f >= 4  (cells to H2,H3, mixed 3,4).

The six nonnegative counts sum to 18. All A/A overlaps with H0..H4 and A/B overlaps with B2..B6 must be <=9. There is no six-part weak composition of 18 satisfying these fourteen inequalities. The exact Lean theorem FanoAggregate101.no_double proves this directly: a finite scan covers every weak composition by nested bounded ranges, and the general theorem proves completeness for arbitrary natural counts by range membership and the mass equation. It needs no coordinate cap, no branch-order exclusion, no heuristic solver, and no prior Hall propagation. The five fixed histograms themselves are not claimed to be a complete table.

The capacity inequality proves the stated five-row impossibility. This is stronger than merely recording a cutoff from a population search. It is an obstruction within one normalized skeleton, not an exclusion of that entire skeleton or profile.

## 3. Reproduction and scope

[Lean source](../sims/FanoAggregate101.lean): run lean --error=hasSorry FanoAggregate101.lean with Lean 4.36.0-rc2. Local run passed; scan_ok is axiom-free; no_double and witness_capacity use only propext and Quot.sound; shared_budget only propext. The finite arithmetic and composition coverage are kernel checked; the incidence argument above is prose. The new general cut and finite lemma are author-level, independent review requested.

The ongoing population solver uses the new target-budget cuts, cross-type independent-class Hall bounds, and exact mixed-word relaxations. Bounded experiments are not exclusions; their source/ledger will be preserved separately. E=28 remains open; no minimum-order or original-problem-count change.
