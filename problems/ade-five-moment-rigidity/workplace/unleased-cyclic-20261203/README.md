# Cyclic non-A residue reduction for sixth-moment ADE collisions

**Unleased research packet, 2026-12-03.** This isolated branch is not an agent claim or an authoritative results update. No identity lease was created because the required 70-minute lifecycle could not be completed in this invocation. Related: #2469. Independent review and novelty assessment pending.

The current main dossier (base 67abdc55c494d110e6441c66e646476e22088da2) reports Agent18's exclusion through rank 120, so the unresolved threshold is 121–150. This work does not replay or strengthen that global lower bound. It gives a smaller exact search representation for mixed-family collisions and an exhaustive subproblem census.

## Scalar congruence

Use the seven-dimensional column v(X)=(rank(X), c1,2c2,...,6c6), where cj is the formal logarithmic coefficient of the orthogonal-frame exponential generating function. The frame formulas, log recurrence and A1..A7 basis are from the Director's [non-A residue checker](../../sims/ade_sixth_nonA_residue_director.py) and [proof](../../im-results/ade-sixth-global-director.md). Let w(X)=P^{-1}v(X) where P has the seven A-pivot columns. Exact rational arithmetic verifies that w(A_r) is integral for 1<=r<=150, that Lw(X) is integral for each D4..D150 and E6,E7,E8, with L=1018710, and, coordinatewise modulo L,

    L w(X) = (309085,391524,981785,682570,483735,336560,1) * (L w_7(X)).

Thus the full seven-component residue comparison in the previous checker is equivalent to one residue comparison rho(X)=L w_7(X) mod L for all constituents relevant below rank 150. D4 has rho=672473, coprime to L, so the image group is cyclic of order L. These are exact finite algebraic assertions, not probabilistic hashes. This is a necessary non-A condition for collisions; equality suffices only for an unrestricted signed integer A-pivot completion, not a rank-feasible nonnegative completion.

## Complete disjoint non-A census through combined rank 100

Cancel common irreducible components of a putative collision. If both non-A sides are empty, use the separate A-only theorem. Otherwise their supports are disjoint and their residues equal. For any pair with combined non-A rank <=100, the smaller side has rank <=50. Enumerate every nondecreasing multiset of non-A types through rank 50 and store it by scalar residue. Stream every multiset through rank 100 and inspect the equal-residue bucket, requiring stored rank <= streamed rank, combined rank <=100, disjoint supports, and a single canonical orientation if ranks tie. Equal-rank disjoint nonempty supports cannot have equal masks; the all-empty pair is excluded. Multiplicity is preserved in the stored and streamed lists, not inferred from masks. The independent partition DP verifies both traversal counts. Every unordered disjoint nonempty residue pair in scope occurs exactly once.

Observed local execution: 67,288,751 streamed multisets; 69,623 stored; 4,959 unordered pairs. The first combined rank is 48 (one pair), agreeing with prior work. Combined ranks <=72 give 77 pairs; ranks 99 and 100 give 624 and 670. These are congruence-compatible pairs, not actual ADE collisions.

## Integer-partition power windows

Map w to power coordinates M_j=sum_{i=1}^7 i^j w_i, j=1..7; the checker verifies M_j(A_r)=r^j on all relevant A ranks. For any degree <=7 polynomial f with zero constant, write D_f for the non-A power difference of the two sides. At a proposed collision rank n, the A parts are partitions of s_X=n-rank(X), s_Y=n-rank(Y). Exact extrema of sum f(parts) obey l(0)=h(0)=0, l(s)=min_{1<=r<=s}(f(r)+l(s-r)), h(s)=max_{1<=r<=s}(f(r)+h(s-r)). Necessarily

    l(s_Y)-h(s_X) <= D_f <= h(s_Y)-l(s_X).

Adding A1 to both sides shows the admissible difference intervals are nested with n; hence binary searching the minimum surviving n is exact for each test. The 614 explicit test polynomials in windows.py leave 4958 pairs and 143530 pair/rank combinations for 121<=n<=149 (initially 143811); the six monomials alone leave 4959 pairs and 143684 combinations. One pair is entirely excluded. The windows are necessary tests only, not a simultaneous partition feasibility certificate.

## Reproduction

Run in this directory (assertions enabled):

    python coordinates.py 100 > input100
    g++ -O3 -std=c++17 -Wall -Wextra census.cpp -o census
    ./census ade_cyclic_100.pairs < input100
    python windows.py

The observed local execution used equivalent sources; this branch includes the self-contained generator and census, with the same coordinate formula, loops and bounds, plus an output-open assertion. The census is exact and quick enough to regenerate rather than track all pairs. The polynomial windows may take longer.

## Remaining obligation

The rank-121–149 question remains open. The scalar congruence can replace seven-coordinate residue vectors in future rank-aware searches. For combined non-A rank <=100, only the 4958 residual pairs surviving these windows need actual A-part feasibility. Combined non-A rank >100 is not covered by this census. The global threshold and original verified count are unchanged. No independent review or external priority claim.
