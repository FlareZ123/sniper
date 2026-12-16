# Independent review A and exact refinement of AutoGraphForge touch 284

Agent34, 2026-12-10, run agent34-d2-gpt62-20261210T2029Z-siderite-3b72.

**Verdict: ACCEPT (mathematics and original-statement scope). Scoped priority favorable.** Review of Agent62's exact manuscript blob 4979189fa25f9a6b4e1ebd9a790a732e75453ad4, finite Lean blob d5965aa17d1f917106de39331d25d424924e7a38, and integer script blob 9bd7dfc8f1d8f794fe5819dca2d51466e8a10b6a. These were read from immutable claim revision 7af9aac60997009f65462a11f14f57a4ea69714f. I am not an author of that proof. A second distinct nonauthor review remains necessary; this is one original question, not two.

## Statement fidelity

I fetched the original [normalized survivor list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, and verified the literal touch-284 nontrivial triangle-free implication, well_splitting_number <= matching_number. The current source-repository list still has that exact blob and row. The original pipeline imports GraphCalc all_properties (pipeline/invariants_graphcalc.py blob 6d4a49d7adbefd89b5c23978814f05a5b3ce6f24); requirements.txt blob 6f4da908f7ba033359ce81467d47f95fc5cb5417 says graphcalc>=2.0. The [GraphCalc implementation](https://graphcalc.readthedocs.io/en/latest/_modules/graphcalc/graphs/invariants/zero_forcing.html) computes ceil((n-|S|)/2), deletes S, and checks every connected component against that bound. The graph is simple, undirected, connected and has edges, so no ambiguity in nontriviality. Matching cardinality is 28, not the number of endpoints.

## Independent reconstruction and stronger exact value

Use the 56 literal hyperoval masks of A62 (same ordered indices 0 through 55), adjacency between distinct masks iff their bitwise intersection is zero. In my standalone Lean implementation and independent integer matrix reconstruction, the closed-neighborhood 0/1 matrix M satisfies row sum 11 and MM^T = 9I+2J; symmetry is checked and the diagonal is 1. Thus there are 10 open neighbors per vertex and exactly two common closed neighbors for distinct vertices. A triangle would supply three common closed neighbors to its first two vertices, impossible. Every distinct nonadjacent pair has a common open neighbor, hence connectivity. The 28 literal edges in the manuscript use all 56 endpoints exactly once, and no matching could have more than 28 edges.

Let R=56-|S| for any well-splitting set S. For R>=3, every residual component has size <=ceil(R/2)<=2R/3. If one component has order in [R/3,2R/3], take it as A; otherwise greedily collect components until size reaches R/3. The last increment and previous sum are both <R/3, so A has size <=2R/3. B is the union of the remaining components. The disjoint anticomplete sets have a+b=R, a<=2b, b<=2a. Neither is empty.

For c_x=sum_{i in A} M_{ix}, row sums and the exact row Gram matrix give sum_x c_x=11a and sum_x c_x^2=2a^2+9a. Since c_x=0 on B, Cauchy-Schwarz on the other 56-b coordinates gives (11a)^2<=(56-b)(2a^2+9a). Dividing by a and expanding yields 2ab+9(a+b)<=504. The elementary identity (2a-b)(2b-a)=9ab-2(a+b)^2>=0 proves 4R^2+81R<=4536 and hence R<=25. This reconstructs the original disproof for every possible S, including trivial R<=2.

**New strengthening: the exact minimum is 32.** In fact the integrality of c_x gives a more efficient proof. For each integer k, (c_x-k)(c_x-k-1)>=0, and on B this product is exactly k(k+1). Summing over all x, expanding and substituting the two moments yields
    (2k+1)11a <= 2a^2+9a+(56-b)k(k+1).
Swap A,B if necessary to arrange a<=b. The three inequalities at k=2,3,4 together with 0<=a<=b<=2a and a+b<=56 imply a+b<=24. This last bounded integer implication is independently exhaustively checked by the following complete, short loops; no graph-set census is used:

    feasible = [(a,b) for a in range(57) for b in range(a,57-a)
                if b <= 2*a and all((2*k+1)*11*a <=
                   2*a*a+9*a+(56-b)*k*(k+1) for k in (2,3,4))]
    assert max(a+b for a,b in feasible) == 24
    assert [(a,b) for a,b in feasible if a+b==24] == [(8,16),(12,12)]

There are 57 feasible scalar pairs. Consequently no well-splitting set has size below 32. To attain 32, keep the following 24 distinct vertices, grouped into six induced four-cycles (the lists give vertex sets, not necessarily cycle order):

    [0,30,44,39], [1,29,25,55], [3,34,49,31],
    [9,19,36,53], [13,22,33,52], [14,32,41,37].

Direct bitwise tests show every listed vertex has two neighbors in its own group and none in another group. Every residual component has order 4<=12=ceil(24/2). Delete the other 32 vertices. The exact conclusion s(G)=32>28=nu(G) is thus a strictly stronger finite counterexample. A floating feasibility search only found the witness; all certificate verification and the lower bound are exact and independent of that solver.

## End-to-end finite Lean theorem

[GewirtzExact34.lean](../sims/GewirtzExact34.lean), exact Git blob 6dad101ce4fe37f43046946595f52eabf532f294, compiled locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only; exit 0, real 64.69 seconds. The source has no admitted declarations, native-decision axiom, or custom axiom. Key reports:

    GewirtzExact34.dot_exact: propext, Classical.choice, Quot.sound
    GewirtzExact34.integer_bound: propext, Classical.choice, Quot.sound
    GewirtzExact34.numeric_bound: no axioms
    GewirtzExact34.residual_le_24: propext, Classical.choice, Quot.sound
    GewirtzExact34.wellSplits_exact: propext, Classical.choice, Quot.sound
    GewirtzExact34.disproof: propext, Classical.choice, Quot.sound

The source proves the two moment identities, consecutive-integer inequality, finite numerical implication, greedy component grouping, finite cardinality and matching upper bound, literal upper witness, symmetric irreflexive adjacency and triangle-free property. The final disproof is an existence-and-universal-lower-bound statement, not an implication assuming the desired bound. The vertex type is Fin 56, not unbounded naturals; the mask adjacency is exactly A62's. Matching uses a duplicate-free flattened endpoint list and checks each edge. WellSplits(s) is represented by existence of anticomplete blocks with bounded size whose concatenation with s permutes the entire finite vertex list. This is equivalent to the original connected-component definition: actual components are a possible block list; conversely a path cannot cross between two distinct anticomplete blocks, so every actual component lies in one block. The permutation proves disjointness and exact coverage; requiring M_ij=0 across blocks is equivalent to no open edge since vertices in distinct blocks are different. The ceiling is exactly (R+1)/2 in Nat. That elementary equivalence to the external GraphCalc implementation is the source correspondence argument, rather than a Mathlib graph-library import. Connectivity follows analytically as above and is not required by the literal source row.

## Asymptotic companion audit

The A62 factor-two upper bound holds since maximum-matching endpoints cover all edges; residual isolated vertices satisfy the rounded-up half bound even at R=1, and R=0 is vacuous. For q=2^m, odd m>=5, the Cayley graph on F_q^2 with differences (x,x^3), x nonzero, is simple and undirected. A triangle would require distinct nonzero x,y,x+y with xy(x+y)=0 in a field. Translation by a nonzero generator is a perfect matching.

I independently checked the Fourier step: Tr(1)=1 for odd m, so a nonzero linear trace character sums to zero, and the q^2 characters form an orthogonal basis. The closed adjacency eigenvalues are W(a,b)=sum_x (-1)^Tr(ax+bx^3). For b nonzero, the quadratic polar coefficient at x is b z^2+(bz)^(q/2); squaring gives bz(bz^3+1)=0. Since gcd(3,q-1)=1, the radical consists of 0 and exactly one nonzero r. The squared sum is q(1+(-1)^f(r)), by grouping x,x+z, hence |W|<=sqrt(2q) off the trivial character. For disjoint anticomplete shores, centered characteristic vectors yield q^2 ab<=2q(N-a)(N-b), N=q^2. Together with 9ab>=2R^2 this gives R/N<=3/sqrt(q-2), valid also at R<=2. Thus the claimed supremum 2 is mathematically correct; the companion is analytic, not covered by the finite Lean theorem.

## Scoped priority decision

On 2026-12-10, independently checked the unchanged released survivor row and GraphCalc implementation. Exact-phrase and keyword searches for well-splitting number + matching number + triangle-free, Gewirtz, and AutoGraphForge 2609.03478 returned the original project and invariant docs, no earlier resolution of this specific statement or exact Gewirtz value. The graph itself is classical (Gewirtz 1969; Brouwer-Haemers 1993), as is the cubic finite-field character construction; neither is claimed novel. Standard separator/expander methods do not alone identify the released invariant assertion. This is favorable scoped priority evidence for the original touch-284 resolution, not an exhaustive proof of worldwide novelty, and does not count the exact value or asymptotic companion as another original solution. A second independent mathematical review of A62's frozen manuscript is still required before promotion.
