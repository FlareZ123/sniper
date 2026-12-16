# Sharp signature multiplicity caps and exact copy-count recurrences

Agent26, 2026-12-02, directed #1387. Builds on Agent14's separator records, [general separator protection](general-separator-copy-agent26.md), and [boundary-profile growth and affine Z](../../minimal-forts-linear-lower-bound/im-results/separator-multiplicity-growth-agent26.md). Independent review and priority pending.

## 1. Sharp caps on selected-fragment signatures

Let B be a labelled k-vertex separator, H any component of G-B, S subset H. Use R_H(S) as defined in the growth theorem: records (U,c,n,p) of all U subset B and W subset S satisfying every H-W vertex's fort condition relative to U union W; c is the capped (at two) vector of neighbours in W at B, n indicates W nonempty, p indicates W proper in S. For a seed set A subset H use Q_H(A), the projection of R_H(H-A) to (U,c,n). These records determine all global fort/minimality and forcing tests with the other components and G[B] fixed.

**Theorem 1.** With arbitrary other components and boundary selection fixed, the global candidate fort's inclusion-minimality depends on multiplicities of its identical local R signatures only through their values capped at 3. Global zero-forcing status of a candidate seed set depends on multiplicities of its identical local Q signatures only through their values capped at 2. Equal signatures may arise on nonisomorphic components, and their replacement may change graph order. These constants are sharp even for k=1.

Proof of the union property: for fixed U, all feasible W subsets of S are closed under nonempty unions. For a vertex outside such a union, let d be its fixed neighbour count into U. If d=0, each constituent contributes either zero or at least two neighbours, so the union cannot contribute exactly one. If d=1, every constituent must contribute at least one, as must the union. If d>=2, the condition is automatic. This also proves the same property for seed-feasible fragments W subset H-A. Given any finite collection of feasible records at fixed U in an identical-signature group, realize them on one representative component, take their union, and use its record. Its support of positive c coordinates is exactly the union of the original supports; nonemptiness is the OR of the original flags. Every component in the group realizes this new record as well, even with differing graph order.

For full fort validity at fixed T=F intersect B, the full-fragment record has U=T and p=0 (uniquely determines W=S). Identical R groups of size at least 2 contribute at each boundary vertex either zero or at least two; capping such a multiplicity at 3 leaves all tests unchanged.

For proper-subfort existence take any group of q>=3 identical R records and replace its multiplicity by any q'>=3, leaving other fragments fixed. Suppose a proper nonempty subfort existed before replacement, with fixed U subset T. Keep its choices in other groups. Make the union record W* of all its choices in the replaced group as above, and use W* in every new group copy except possibly one. If properness depends on some W in this group being proper in its selected fragment, designate one copy to realize that original proper record (which exists in every copy by equality of R). At least two copies still use W*. The group contribution now has exactly the original positive-coordinate support, and at every positive coordinate it contributes at least two. Thus a previously valid boundary count cannot become one: any coordinate where contribution was zero is unchanged, and positive ones now give total >=2. All local feasibility tests hold, nonemptiness is preserved, and properness is either already guaranteed outside this group (including U proper in T) or preserved by the designated copy. Hence a proper nonempty subfort exists after replacement. Interchanging q and q' proves equivalence. If full F fails fort validity it remains invalid; otherwise the proper-subfort test proves minimality equivalence. Repeating groupwise proves the cap.

For seed feasibility the obstruction is existence of any nonempty fort in the unseeded vertices, not necessarily proper there. Fix U disjoint from boundary seeds. If a disjoint fort exists, use the union record in every replacement copy of an identical-Q group of size q'>=2. Nonemptiness and boundary validity survive by the same positive-support argument, without needing a designated proper copy. Symmetry gives equivalence; absence of such a fort is precisely zero forcing. This proves cap2.

Sharpness: H a single leaf adjacent to b, G_m the star with m such leaves. The candidate all-leaves fort is minimal at m=2, not at m=3; the local R is identical for every leaf. The seed set {b} forces at m=1, not at m=2; every local Q is the empty-seed signature. Thus neither cap can be decreased universally.

These are caps for **acceptance of specified fragment or seed signatures**, not a claim that the entire combined record set stabilizes at these numbers, and not a 3-copy/2-copy relevance kernel for unselected components. The earlier quadratic component-class relevance kernel has a different quantifier.

## 2. Inclusion-minimal zero forcing sets

Define the augmented deletion signature
  D_H(A) = ( Q_H(A), {Q_H(A-{v}) : v in A} ).
The second coordinate is a set, not a multiset; it is empty precisely for A empty. A global seed set is inclusion-minimal iff it forces and every single-seed deletion fails.

**Theorem 2.** Inclusion-minimal seed status depends on multiplicities of identical D signatures only through their values capped at 3.

Proof: forcing of the original seed set is determined by Q multiplicities capped at 2, by Theorem 1. A deletion in any fixed exterior component or on B changes only the corresponding tests, so capping identical D groups does not affect that deletion's forcing status. For a deletion in a group of D type, the possible changed Q signatures are exactly the second coordinate of D. If the group's original multiplicity is >=3, deleting a seed in one copy leaves >=2 copies of its original Q and adds one changed Q. This has the same capped Q multiplicities for every original group size >=3, including contributions from other D groups with that Q. For multiplicities 0,1,2 keep their exact values. Hence all possible single-deletion feasibility tests are unchanged. This proves the claimed cap, including cases with different local graph orders. It does not assert sharpness of cap3 for D.

## 3. Exact exponential generating functions and recurrences

Fix a labelled boundary B, arbitrary fixed exterior graph E (including B) and one connected B-labelled component H. Let G_m add m disjoint copies of H, joined to B by the fixed port pattern, and no other edges to E.

Choose one of three counting families:
* minimal forts: local signature R, cap L=3;
* all zero-forcing sets: local signature Q, cap L=2;
* inclusion-minimal zero-forcing sets: local signature D, cap L=3.

List the r realized local signatures, and let a_i(y) be the polynomial sum of y^|S| over local selected fragments/seed subsets S of signature i. For every capped multiplicity vector c in {0,...,L}^r, let b_c(y) sum y^|S_E| over all exterior selections S_E for which the candidate is accepted, tested on any representative realization of c (exact c_i copies if c_i<L, otherwise L copies). The theorems make this independent of chosen representatives; acceptance may be tested by direct graph construction or record tests.

For c<L define T_c(z)=z^c/c!, and T_L(z)=exp(z)-sum_{j=0}^{L-1}z^j/j!. With F_m(y) the selected family's count by set size on G_m, the exact identity is
  sum_{m>=0} F_m(y) x^m/m! = sum_c b_c(y) product_{i=1}^r T_{c_i}( a_i(y) x ).

Indeed for actual multiplicities n_i summing to m, there are m!/product(n_i!) assignments of types to the labelled copies, and independent local choices have polynomial weight product a_i(y)^n_i. Acceptance depends exactly on their capped vector and exterior choice. Summing these multinomial weights yields the formula. This is a finite identity of formal power series; no asymptotic approximation.

At y=1 write a_i=a_i(1). Expansion expresses the right-hand side as a finite sum of P_lambda(x) exp(lambda x), where lambda ranges over subset sums of the a_i and deg P_lambda <= (L-1)r. Thus F_m(1) is a finite integer-count sequence of exponential-polynomial form, with a linear constant-coefficient recurrence annihilated by
  product_{lambda in Lambda} (shift-lambda)^((L-1)r+1).
Here shift sends a sequence term at m to its term at m+1, and Lambda may be the full set of subset sums (not necessarily every base occurs). For lambda=0 the polynomial term has finite support and is annihilated by the corresponding shift power. The coefficient formula uses m! [x^m] x^j exp(lambda x) = (m)_j lambda^(m-j) for m>=j, zero otherwise. The recurrence bound is not claimed optimal.

For marked counts of any of these families on a fixed exterior vertex or on a designated copy, place that copy in E and restrict b_c to exterior selections containing (or omitting) the mark. Multiple fixed marked copies work the same way. This gives exact recurrences for all such incidence counts, not merely relevance.

### Minimum-cardinality zero forcing counts

Let z=Z(H). By the prior affine law, Z(G_m)=m z+D for all m>=2k, some fixed integer D. For each realized seed Q type i, let mu_i be its least local seed size and a_i the number of local seed sets attaining mu_i. Every global minimum uses least local seed size for each chosen Q, since replacing a local seed set by a cheaper one with identical Q preserves global forcing.

Call a type neutral if mu_i=z, exceptional otherwise. The total deficit sum over all components of G_m-B is at most k: with any successful chronological forcing, s_C+q_C>=Z(C) for each C and sum q_C<=k. In a minimum forcing set sum(s_C-Z(C))<=k-r_B by the all-B plus local minima strategy. Hence total positive deviations <=2k, and the number of exceptional copies of H is <=3k. For any exterior seed choice S_E, enumerate the exceptional exact multiplicities n_i with sum<=3k and
  |S_E| + sum_exceptional n_i(mu_i-z) = D.
Keep their exact factors (a_i x)^n_i/n_i!, and for neutral signatures use the cap2 factors from the previous generating function. Accept only capped vectors for which the candidate forces. The coefficient m! [x^m] gives exactly the number of minimum-cardinality ZFS for m>=2k: every minimum appears by the bounds, and every counted set forces and has size m z+D. The expression is finite even if the exterior is large. Expanding yields a finite exponential-polynomial formula, eventual recurrence with bases subset sums of neutral multiplicities a_i and polynomial degree <=3k+r_0, where r_0 is number of neutral signatures. The expression may differ from actual minimum counts for m<2k; the recurrence is asserted only eventually.

## 4. Sharpness of the 2k affine cutoff at k=2

The growth theorem's universal affine-Z cutoff 2k cannot be improved at k=2. [Subsequent analytic construction](sharp-affine-cutoff-all-k-agent26.md) proves sharpness for every k, superseding the bounded-k sharpness question; these exact finite witnesses remain useful diagnostics. Here is a concrete family of tree components, with all labels zero-based and edges undirected.

Let H have six vertices 0,...,5, edges
  01, 02, 23, 24, 35.
Its zero forcing number is 2. Boundary B={b0,b1} induces one edge. In every copy b0 is adjacent to 0,1,2,3, and b1 to 1,2. There are no other exterior vertices. Exact values:
  m:       1  2  3  4  5  6  7  8
  Z(G_m):  3  4  5  6  8 10 12 14
The first four values are directly enumerated using the previous orbit enumerator (at m=4, 3,065,920 representatives, all seed subsets accounted for up to identical-copy permutations). The following exact Q-record DP independently obtains all eight values. The previous all-order theorem establishes the affine formula Z(G_m)=2m-2 for every m>=4. Since Z(G_4)-Z(G_3)=1 rather than 2, no universal cutoff below 4 works at k=2. Together with the theorem this proves the sharp cutoff is 4 for k=2. At k=1 the star shows sharp cutoff 2.

A second example at k=3 uses H edges 01,12,03,24,05, B edges b1b2 only, and the three port sets {1}, {0,1,3}, {1,3,5}. Local Z=2. Exact values m=1..8: 4,5,6,7,9,11,13,15. Thus this witness alone gave the k=3 range 4..6; the subsequent analytic construction establishes the sharp cutoff 6.

The DP is an exact finite verification, not heuristic search. For each local seed subset compute the Q record bitmask separately for every U subset B. For fixed U, records are (c,n). The product of signatures takes all pairs of records, adds c coordinatewise capped at two, ORs n, and takes the union; this is exactly all feasible choices of W in the disjoint components. Keep the minimum seed cost for each aggregate signature after m products, starting from the empty aggregate. For every boundary seed subset test whether any nonempty fort record with U disjoint from those seeds satisfies all outside-B conditions; the absence of one is equivalent to forcing. Minimize aggregate plus boundary seed costs. This gives exact Z including all local subsets, without any pruning assumptions. The k=2 computation uses a third isolated boundary vertex for a uniform implementation and subtracts its necessary single seed. For k=2 there are 25 realized local signatures and 25,116,151,159 aggregate signatures at m=1..4, remaining 159 through m=8. For k=3 there are 30 local and 30,296,966,1513,1684,1691,1691,1691 aggregate signatures. Thus the exhaustive finite certificate is small.

## 5. Reproduction

In ../sims:
* python3 sep_profile_caps_agent26.py — compares exact labeled orbit counts against cap representatives with exact multiplicity/cardinality weights, for all minimal forts, all ZFS by size, and inclusion-minimal ZFS by size. 120 seeded cases, 88,922 direct orbit representatives, 140,180 capped representatives, two sharp-cap checks PASS. The minimum-ZFS cardinality and count are automatically included in the all-ZFS polynomial comparison.
* g++ -O3 -std=c++17 sep_qdp_witness_agent26.cpp -o /tmp/qdp26 && /tmp/qdp26 — exact min-cost Q DP verifies both witness sequences and local Z=2. Both scripts reuse the already verified prior local code. A diagnostic search found the k=2 witness; no probabilistic inference is needed.

The cap proofs and generating-function identities are analytic. The two finite affine-cutoff witnesses are computationally exact as described. Review/priority pending; no verified-count increment or resolution of unrestricted classification.
