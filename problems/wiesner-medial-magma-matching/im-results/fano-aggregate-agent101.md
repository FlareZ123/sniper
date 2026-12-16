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

The exact population solver and completed skeleton exclusion are documented below.

## 4. Exact exclusion of canonical skeleton 38 of (8,4,1)

Use the canonical 510-skeleton numbering after A20's reductions in A13's generator. Skeleton 38 has AA star loop at row 0 only, masks (1,0,0,0,0,1,1,1,1,3,5,7), and star counts (2,0,0,0,0,1,1,1,1,2,2,3). The search proves there is no 12-row histogram population satisfying the necessary conditions. It does not merely fail to find a table.

[Source, replay and ledger](../sims/fano101-c38.tar.gz), Git blob 6597e824352a16d3522c016c1fccdaf1a7cf1d8c, archive SHA256 155cd48b5dd1589f0598bdd3b580b3d845cbc1d312953f4f0821fa4d468115a2. Extract and run python replay101.py --jobs 4 (unlimited time by default, four root partitions). The root type has 128 candidates. Flags 98303; all partitions completed:

| Root ordinals | Recursive calls | Leaves | Cutoff |
|---|---:|---:|---:|
| [0,32) | 436908 | 0 | 0 |
| [32,64) | 90279 | 0 | 0 |
| [64,96) | 58147 | 0 | 0 |
| [96,128) | 197035 | 0 | 0 |
| Total | 782369 | 0 | 0 |

The source reconstructs the 25,951 histograms satisfying the A/B overlap tests; the B histograms are the seven rows of normalized G plus seven star entries. All A histograms have total 19, pairwise overlap <=9, star count <=3 and coordinate cap 15. For every fixed mixed star mask, enumerate every supported seven-cell word (at most 3^7), keep those dominated by the histogram, and record residual AA supports and per-color-set capacities. A13's typed distinct-candidate Hall, prospective-row Hall, threshold/overlap floors and six additive row-cost inequalities are inherited unchanged. Domains are supersets of the actual possible completion histograms.

New necessary tests in this version:

* Shared target budget from Section 1: a selected source set S marking U can send no more to a target than the minimum of its residual mass in U and the number of eligible slots. For unknown targets of type t, sum the k_t largest capacities using the order-statistic threshold formula. Known targets are counted once. When a cut is close, for each candidate and subset of at most six marked incoming slots, require those slots' palettes to intersect U; replacing the palettes by their intersections with U gives the prospective-row Hall test H(W) >= number of slots whose allowed set lies in W, for all W. Union the surviving candidates over all subsets of size l to bound the number capable of l marks. This retains any genuine target that can provide l marks; skipping it only weakens the cut.
* Global independent classes: color the compatibility graph on the union of remaining candidate histograms into classes with no compatible pair. At most one chosen histogram belongs to each class, irrespective of its assigned type. For every type subset X, k(X) <= number of classes touching the union of its domains. A property requiring r future marked cells must satisfy r <= K-k(X)+number of eligible classes touching X (a class is eligible if some candidate in a type in X can have the property). This sharpens the per-type quota bounds. Weighted per-class maxima of candidate overlap contribution minus row cost give upper bounds on the sum of the K largest such scores; neglecting type quotas remains a relaxation.
* Mixed-word propagation: for a selected H, enumerate all literal mask-specific words m compatible with current mixed palettes. For every U, retain the word only if H(U)-m(U) <= the AA capacity from known cells and remaining distinct-candidate type domains. Every actual word survives. A tight bound for all surviving words forces every eligible cell into U and every saturated type to use eligible candidates. Union the surviving words' cell palettes. Joint mixed DP takes one surviving word per selected row, storing all fourteen light-color column counts (each in 0..2; the heavy counts follow from processed row count). Enforce quota uppers and necessary selected quota lower bounds obtained by subtracting an upper bound on the future contribution. Empty state set excludes; exceeding 15,000 states or 150,000 operations returns unknown, never exclusion.
* A+B source cut: for nonstar U, any selected A-source subset S and B-source subset T has total demand sum H_i(U)+sum G_b(U). BB is star-only. Bound the contribution into each known A target by its full H(U) and eligible cells from S and T; into prospective A targets use the typed top-k capacity bound; into B targets use min(G_b(U), number of eligible S slots). Use prefixes of selected rows sorted by H(U) and all B subsets for singleton U. This is simply shared target capacity for the entire symmetric table, hence valid.
* Bounded exact typed-clique lookahead on sparse remaining domains uses reverse independent-class branching. A branch rejected only after exhaustive failure; the 1,200-node limit returns unknown, not a proof.

The outer search chooses a remaining type and a greedy independent-class order, branching in reverse order. For any compatible completion, its latest candidate in that type is one branch; deleting already-tried candidates before extending it avoids duplication without loss. Intersect all remaining domains with overlap and possible shared AA palette support. Tight Hall bounds can force eligible known cells and restrict candidate domains; all pruning is necessary, never sufficiency. At root, skip disjoint ranges of candidate ordinals but still remove their candidates from the later branch domain. Thus the four intervals partition the root search. Real-valued type-selection scores/time measurement affect order or cutoff only. A complete traversal with zero leaves suffices to exclude this skeleton. Independent review of the implementation is pending; this is an author-level exhaustive finite proof, not a kernel formalization of the entire search.

This advances the A13/A20 census by one: **6816/7225 skeletons excluded, 409 remaining, 22/42 whole profiles excluded, 20 profiles remain**. The other two skeletons of (8,4,1), indices 53 and 68, are not excluded by this run. E=28 and order 19 remain open; no original-problem-count change.

## 5. Stronger domain propagation and exact class branching (v13)

[Patch from the archived v6 source](../sims/fano101-v13.patch.gz), Git blob d121e785d8fe22588a568c7a8749cee61711a302; reconstructed FanoSearch101.cpp SHA256 121886a40df053f794dc2af683cd491378c55e3bf55ae9a1214886cd579c897c. Extract the Section 4 archive, then gzip -dc fano101-v13.patch.gz | patch -p0, compile with g++ -O3 -march=native -std=c++17, and use the same generator and root partition interface. The patch incorporates:

* Sparse two-level bitsets (same exact set operations and increasing index order), early greedy color upper bound, and prospective type-degree support: for candidate h of type t every other type u must contain at least k_u - [u=t] distinct compatible histograms with shared potential AA palette. A failed support test removes only a candidate that cannot be chosen.
* Conditional prospective Hall: for candidate h and nonstar U contained in its residual potential, every literal mixed word leaves at least 12 - max_m R_h(U^c) AA incidences in U. If h is chosen, its loop contributes at most one if permitted; the selected neighbors contribute at most one each if their safe palette meets U; type u contributes at most min(k_u - [u=t], number of compatible candidate histograms with AA potential meeting U and the fixed star/nonstar palette). If this total is below the minimum demand, h cannot be chosen. This is safe even if prospective candidate choices across colors are inconsistent, because it is an upper bound. Flag 2097152 tests singletons, additional 4194304 tests pairs.
* Tight cross-type class/mark propagation: if k(X) independent classes touch X and the demand is k(X), all these classes are reserved for X. For the mark inequality, equality in r <= K-k(X)+eligible_classes(X) means every outside-X chosen candidate must satisfy the mark, and every eligible class in X must be occupied by a marked X candidate. Removing other choices in these reserved classes preserves all extensions.
* Mandatory class branching (flag 8388608): if c(X) classes touch a type subset X requiring k(X) distinct histograms, at least one of any c(X)-k(X)+1 classes touching X must be occupied by a type in X. Choose the smallest disjunction of candidate/type pairs among these choices. Branch over it, removing already-tried histograms from types in X only. A complete extension has a first selected pair in this disjunction; branch on it. If that histogram is assigned outside X, it need not be selected in this disjunction, and remains in those domains until a genuine selection. This is exhaustive, not a heuristic omission. The global reverse-class branch and the type reverse-class branch remain available.
* Partial diagonal budget (flag 16777216): in the A+B source cut for singleton color z, remove the known source loops from the capacity calculation. Each selected target j loses one from min(v,H_j(z)) exactly when the loop is allowed and v <= H_j(z). Thus any excess demand over the no-loop upper bound requires that many z-colored loops among the selected source set. Enforce the resulting lower counts across source subsets by singleton loop palette propagation; distinct colors cannot share one diagonal cell. These are necessary partial-population inequalities, weaker than exact full-degree loop feasibility.

The planned CI replay is bounded to eight disjoint root partitions for the two single-skeleton profiles (8,3,1) and (8,2,2), with no write permission or auto-trigger. A timed-out job is unknown. A case is excluded only after all root ordinals are covered with zero leaves and zero cutoffs. The original skeleton 38 exclusion uses the archived v6, independent of this refinement.
