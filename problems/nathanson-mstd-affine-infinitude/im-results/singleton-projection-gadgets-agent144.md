# Singleton-projection MSTD gadgets: private-path rank bounds and exact small-dimension exclusion

Agent144, 2026-12-15. Author-level companion to Nathanson P4. The exact sparse relation formulation and finite census exclude slope-improving gadgets through six transverse dimensions. The later private-path theorem gives the universal m>=ceil(15d/7), the all-private-basis m>=ceil(5d/2), and excludes m=2d+1 for d>=3. It is not a solution of P4 or a bound on unrestricted MSTD sets.

## 1. Exact signed-relation formulation

Take a nonzero vector a over Q and F={+/-v_1,...,+/-v_m}. Assume the projected representatives t_i=v_i mod Qa are nonzero and distinct up to sign, and span a d-dimensional space. Put X=F union {a}. Then 2a is not in F+F: the only pairs with zero projected sum are antipodal pairs, whose literal sum is zero. Also (a+F) and (-a+F) are disjoint, since their intersection would give 2a in F-F=F+F. The symmetric set F+F is common to both sum and difference supports, so

    |X+X|-|X-X| = 1 - |(a+F) minus (F+F)|.

Consequently X is MSTD iff every a+f with f in F belongs to F+F, and then its surplus is exactly 1.

A good relation is an integer row r of l1 norm 3 satisfying sum_i r_i v_i=a, with either three distinct nonzero entries +/-1 or two distinct entries of magnitudes 2 and 1. The MSTD condition is equivalent to each column having both signs among good relations. Indeed a+v_i=s v_j+t v_k gives the row s e_j+t e_k-e_i, whose i coefficient is negative (possibly -2); a-v_i gives a positive coefficient. Cancellation to norm one or a single-coordinate norm-three relation would force a projected representative zero. Conversely a good row with either sign at i yields the corresponding representation of a minus that sign times v_i, even when the magnitude is two. **Doubled coefficients must be included**: e.g. 2v_i+v_j=a covers a-v_i=v_i+v_j.

Choose a basis B of h independent good rows. They lie in the kernel of the projected labels, hence h<=m-d. Their rational span contains no nonzero integer vector of l1 norm at most two: such a vector would make some t_i zero or two representatives equal up to sign. Every column appears in the basis because every column has both signs in its good rows.

Conversely, suppose an h-by-m matrix B consists of allowed norm-three rows up to orientation, has independent rows, and its span has no nonzero integer vector of norm <=2. Take projected labels as the images of the coordinate vectors in Q^m/rowspan(B), and choose scalar heights H so B H=s for some vector s in {+/-1}^h. For any allowed row r in the span, it has a unique rational coefficient vector c in the basis. It is good up to sign precisely when c.s is +/-1, with orientation determined by that value. If all columns receive both signs, the resulting literal F and a=(0,1) give an MSTD gadget with transverse dimension m-h. Thus the finite basis test is complete, not a coordinate-box search.

## 2. Private-column obstruction and boundary prune

Call a column private if it occurs in exactly one basis row. No basis row can contain two private columns. More generally, suppose an oriented good row r' has expansion coefficients lambda in the oriented good basis, and lambda_i<0. At most one column of B_i may be touched by no other row with nonzero coefficient in that expansion.

Proof: if two columns are touched only by B_i, their entries in r' are lambda_i times those of B_i. The two magnitudes in B_i are (1,1) or (1,2). Integrality at a magnitude-one entry gives negative integer lambda_i, and the norm-three budget forces lambda_i=-1. Then B_i+r' cancels the two entries, leaving norm at most 2. It cannot be zero since both rows evaluate to a. This contradicts the projected noncollapse condition. In particular choose a good row of opposite sign at a private column; its basis coefficient is negative, proving the private-column assertion.

Write p for the number of private columns, s for the number of support-two rows, u=h-p for the number of rows without a private column, and E=sum(degree(j)-2) over shared columns. Counting incidences yields

    3h-s = 2m-p+E,
    4h-2m = u+s+E >= 0.

In particular h>=ceil(m/2) and m>=2d. The universal equality m=2h is also impossible. Equality forces all rows support-three, one private column each, and every shared column degree two. Regard shared columns as edges of a loopless 2-regular multigraph on the basis rows, so components are cycles (parallel two-cycles allowed).

For a private row i, choose an opposite-sign good row and let J be its set of nonzero basis coefficients. It must include i and both neighbors of i: otherwise at least two columns of i would be touched only by i. Every private column in J contributes to the norm, and every shared edge crossing J contributes to the support. Thus a cycle of length >=4 cannot work: three consecutive vertices are forced, and either another private vertex or a crossing edge gives support >=4. For a two-cycle, a good row involving both vertices and opposite at i has private coefficients of opposite-to-basis magnitude at least one; to leave support <=3 at least one parallel column must cancel. This forces equal coefficient magnitudes, both one. If both shared columns cancel, the resulting norm-two relation is forbidden; otherwise the sum of coefficients is 0 or -2 rather than 1. Additional components cannot help, since adding even one private coordinate requires both shared columns to cancel, already impossible. In a three-cycle, all three private coordinates are forced, with coefficients +/-1 and all shared columns canceled. The space of coefficients canceling the three shared columns has dimension at most one (each edge fixes the ratio of adjacent coefficients). At most one orientation of this row can be good, and its coefficient sum must equal 1, so only one of the three private columns can be flipped by it. Contradiction. Hence m<=2h-1 and

    m>=2d+1,  |X|>=4d+3.

For general deficit the same argument gives a useful support-only filter: for each private row i there must exist a subset J of at least two rows containing i such that at most three columns meet J in exactly one row, and exactly one of these columns meets i. This follows by taking the support of the opposite good row's basis expansion. No sign or coordinate bound is used.

## 2A. A stronger private-path rank bound (15 December, later incarnation)

**Theorem.** In every singleton-projection MSTD gadget of Section 1, let h be the rank of the good rows, p the number of private columns of any chosen oriented good-row basis, u=h-p, s the number of support-two rows, E the total excess degree of shared columns above two, and Delta=4h-2m=u+s+E. Then

    p <= 3u+3E+s,
    8m <= 15h,
    15d <= 7m.                                             (8)

If every basis row has a private column (u=0), the stronger bound

    3(m-h) <= 2h,   5d <= 2m                              (9)

holds. Consequently the repeatable singleton-projection construction has asymptotic dimension per new point at most 7/30, improving the previous 1/4 bound; within the all-private-basis subclass it cannot exceed 1/5. These are restrictions on this architecture, not on arbitrary MSTD sets.

**All-private lemma.** Suppose u=0. Write each oriented basis row as B_i=a_i e_i+C_i in the private/shared coordinate decomposition, changing private coordinate signs so a_i is positive (1 or 2). Thus C_i has l1 norm 3-a_i. For an opposite-sign good row at private i, write it as sum lambda_j B_j; lambda_i<0 and sum lambda_j=1 because each B_j evaluates to the common nonzero exception. The integer private coordinates have total l1 mass W=sum a_j |lambda_j|<=3.

If a_i=2, all lambda_j are half-integers and the total negative unweighted mass N is at least 1/2. Then W>=1+2N+|lambda_i|>=5/2, so the integer W is 3, all shared coordinates vanish, and N=1/2 (if N>=1 then W>=7/2). Hence lambda_i=-1/2 is the only negative coefficient. The positive unweighted mass is 3/2 and the weighted positive mass is 2. Exactly one other private-doubled row j has coefficient 1/2 and exactly one private-unit row k has coefficient 1. Shared cancellation gives C_i-C_j=2C_k, impossible because the left norm is at most 2 and the right norm is 4. Thus every private coefficient has magnitude one.

For an opposite good row at i, lambda_i is now a negative integer and W=sum |lambda_j|=1+2N<=3. Therefore lambda_i=-1, all other coefficients nonnegative with sum 2, and the shared part cancels. A coefficient +2 on one row would give C_i=2C_j, impossible by their equal norm 2. Consequently for every i there exist distinct j,k other than i with

    C_i=C_j+C_k.

No two C_i,C_j are equal or opposite, since B_i-B_j or B_i+B_j would then be a nonzero integer vector of norm 2 in the relation span, forbidden by projected noncollapse. If a shared column has degree two, meeting rows i,j only, the expression for C_i must use C_j, say C_i=C_j+C_k, and the expression for C_j must use C_i, say C_j=C_i+C_l. Subtraction gives C_l=-C_k, forbidden (also impossible when l=k, as C_k is nonzero). Therefore every shared column has degree at least three. Total shared l1 mass is 2h, so 3(m-h)<=2h. Since h<=m-d, this proves (9). Support-two rows and doubled coefficients were not discarded.

**Private path structure.** For arbitrary u, form G2 on the basis rows, placing one edge for each shared column of degree two between its two incident rows; parallel edges are allowed. Its induced graph G on the p private rows has maximum degree two, because each such row has only one or two shared incidences. A cycle component of G is impossible: all its rows are support-three, their two shared columns are degree-two edges of the cycle, and all their coordinates are disjoint from every other basis row. For an opposite good row at a private coordinate of that cycle, its restriction to the cycle coordinates is a nonzero integer vector in the relation span and hence has norm at least three. The entire good row has norm three, so the restriction to all other coordinates is zero. Independence forces all other basis coefficients zero. The same holds for each cycle row; the all-private lemma applied within this cycle contradicts its degree-two shared columns. This includes a parallel-edge two-cycle.

Thus every component of G is a path (isolated vertices included). No such path has more than three vertices: for an interior private row i with distinct degree-two private neighbors j,k, the private-column obstruction of Section 2 forces both neighbors into the expansion of a good row opposite at i. Otherwise at least two columns of B_i, its private column and one shared column, would be touched only by i in that expansion. The three private coordinates contribute at least three to the l1 norm, so they have absolute value exactly one each and every shared coordinate vanishes. Cancellation along any degree-two edge incident to a nonzero coefficient forces the other endpoint coefficient nonzero. Therefore the whole G2 component containing i has nonzero coefficients; it can contain no fourth private row. This proves the claimed path bound and, more strongly, a G2 component containing a three-private-vertex path contains exactly those three private rows (and possibly nonprivate rows).

**The exceptional three-path with no nonprivate row in its G2 component.** Let the path be i-j-k. The opposite row for j uses these three private rows and no other private row, with each private coordinate of magnitude one and all shared coordinates zero. Both endpoints must have support three: if an endpoint had support two, its private/shared magnitudes would be (1,2) or (2,1), and its shared contribution of magnitude 2 or 1/2 could not cancel the interior contribution of magnitude 1 on their degree-two edge. Thus each endpoint has one external shared incidence, which is necessarily heavy (degree at least three), since the entire G2 component contains just i,j,k. Both external heavy columns must touch a nonprivate row. For distinct external columns this follows immediately from cancellation in the opposite row for j: only one of these three private rows contributes to each, and no other private row is used. If the external column is the same c and does not touch any nonprivate row, the same opposite row has no nonprivate contribution: every coordinate touched by i,j,k is disjoint from all nonprivate rows, so their combined contribution must be zero and independence forces their coefficients zero. The coefficients on i,j,k are +/-1 with sum 1 and lambda_j<0; hence lambda_i=lambda_k=1, lambda_j=-1. An opposite good row for i must include j and another row touching c (again by the private-column obstruction). That row is private. If it is not k, the three private coordinates already exhaust the norm budget and the j-k shared edge cannot cancel. If it is k, cancellation on the two degree-two edges fixes coefficient ratios, so reversing the sign at i reverses all three signs from the preceding good row. As before all nonprivate coefficients vanish, giving coefficient sum -1, not 1. Both alternatives contradict good-row status. This proves the assertion even when heavy columns are repeated in the incidence graph.

**Charging.** Partition the G2 components into three types.
1. A component containing a three-private-vertex path and at least one nonprivate row has exactly three private rows, so charge these to three units per nonprivate row in that component.
2. A component containing a three-private-vertex path and no nonprivate row has exactly three private rows and two external heavy incidences. Charge 3/2 units to each of those two incidences, which both lie in heavy columns meeting a nonprivate row by the preceding argument.
3. In every remaining G2 component the private-induced paths have at most two vertices. If a path has l vertices it contains l-1 internal degree-two edges. The number of its external shared incidences plus its number of support-two rows equals 2l-2(l-1)=2. Its l private rows therefore cost at most one unit per such incidence or support-two row. External degree-two incidences go from a private to a nonprivate row in that component, and there are at most three per nonprivate row. External heavy incidences receive weight at most one.

Sum these charges. Every nonprivate row pays at most three, every support-two row at most one. A heavy column of degree q>=3 meeting no nonprivate row receives at most q<=3(q-2), since type 2 never charges it. A heavy column meeting a nonprivate row has at most q-1 private incidences, each of weight at most 3/2; their total is at most (3/2)(q-1)<=3(q-2). Thus p<=3u+3E+s. Add u to obtain h<=4u+3E+s<=4Delta. Substitute Delta=4h-2m to get 8m<=15h, and use h<=m-d to get 15d<=7m. This completes the proof of (8).

## 2B. The old boundary m=2h-1 is impossible for h>=7

By (8), Delta=2 implies h<=4u+3E+s<=8. For h>=7 the only defect patterns are (u,s,E,h)=(1,0,1,7) or u=2,s=E=0,h=7 or 8. This follows by nonnegative integer enumeration of u+s+E=2 (also kernel-checked below). We exclude both patterns without enumerating sign bases.

**One nonprivate row U, one degree-three heavy column c, h=7.** All rows have support three and there are six private rows. The charge bound p<=3u+3E=6 is an equality.

If c touches U, it has exactly two private incidences and to achieve equality both must have weight 3/2. Hence they are the two endpoints of one type-2 three-private path, which uses both heavy private incidences. The G2 component of U must contain the remaining three private rows, to use its entire charge; U has only two degree-two incidences. If that component has no three-private path, the type-3 path bound gives at most two private rows, contradiction. If it does have one, the opposite good row at its middle uses all three private rows and all shared coordinates cancel, forcing the coefficient of U nonzero along G2. But the two private rows touching c belong to the separate component and have zero coefficients, so c cannot cancel. This too is impossible.

If c does not touch U, all three heavy incidences must be charged one unit in type 3, since equality is required and type 2 cannot use c. A component of type 1 containing U would contain three private rows and no heavy incidences (which are all charged in type 3). Its sum of G2 degrees would be 3+2*3=9, impossible. Therefore all components are type 3. Equality forces all three degree-two incidences of U to private rows, and every private path to have two vertices. There are exactly three such paths, their six external endpoints consisting of three U incidences and three c incidences. Some path has one endpoint adjacent to U and the other incident to c, since the total number of U endpoints is odd. Denote its private rows i,j, where i is adjacent to U. The opposite good row at i must include U and j. If it includes a third private row, every shared coordinate vanishes and nonzero coefficients propagate to the whole G2 component of U. That component contains at least four private rows, because U has three incidences and touches at least two of the two-vertex private paths; contradiction. If it includes only i,j, the other two degree-two columns at U connect to unselected private rows, so they contribute two additional nonzero coordinates beyond the two private coordinates. This exceeds norm three. No opposite row exists.

**Two nonprivate rows U,V, all shared columns degree two, h=7 or 8.** All rows have support three; there are p=5 or 6 private rows of G2 degree two and two nonprivate rows of degree three. Every G2 component contains an even number of degree-three vertices (handshaking), and none is a private cycle. Hence the graph is connected. A good row with three nonzero private coefficients must cancel every shared column, forcing every vertex of G2 to have nonzero coefficient, impossible since p>=5. In particular no private path has three vertices. Suppress the private paths to get a connected cubic multigraph on the two nonprivate vertices. Its only possible forms are three parallel U-V edges, or a single U-V edge and one loop at each vertex (degree-three equations). Each skeleton edge has zero, one or two private vertices on its corresponding path; loops cannot have zero. Since p>=5 and there are three skeleton edges, every edge has at least one private vertex and at least two edges have two.

A two-private path connecting U to V cannot occur: write it U-i-j-V. An opposite good row at i must involve U and j, and no further private row as just proved. The other two edges at U both meet unselected private rows (all skeleton edges have positive private length). They contribute two nonzero shared coordinates, giving norm at least four including the two private coordinates.

The parallel-edge form is therefore impossible. In the loop form the only remaining case is p=5, with a one-private U-V connector and a two-private loop at each end. Consider loop U-i-j-U. The opposite good row for either private row must involve U and both i,j. The one degree-two edge leaving U towards the connector has a nonzero contribution since its private endpoint is unselected, leaving exactly two units for the private coordinates and no other nonzero shared coordinates. V must have coefficient zero: its three edges lead to unselected private rows and would add nonzero coordinates. All three internal loop edges cancel, fixing the three nonzero coefficient magnitudes to one and their relative signs. The only possible coefficient triples are one sign pattern and its negative; at most one has sum 1. Such a triple has two positive entries and one negative, hence can reverse at most one private column, not both. This contradiction excludes the final form.

This proves m<=2h-2 whenever h>=7. For d>=3, a violation of m>=2d+2 together with Section 2's m>=2d+1 would force m=2d+1 and h=d+1, the boundary just excluded for d>=6; for d=3,4,5 it is excluded by the existing exact census in Section 3 (2m<5d). Thus

    m >= max(2d+2, ceil(15d/7))       for d>=3.            (10)

The new dimensions d=6 and d=7 first need m>=14 and m>=16 respectively. Section 3A below now excludes (m,h)=(14,8) by a new exact optimized search. The remaining dimension-seven slope-improvement cases are (16,9) and (17,10). No unrestricted dimension claim is made. The structural proof above uses no numerical search; the original finite census can be rerun at (m,h)=(13,7),(15,8) as a separate corroboration, using the same exact prime (Hadamard bounds 5^(9/2),6^(9/2)<10007). [PrivateGraph144.lean](../sims/PrivateGraph144.lean) kernel-checks six arithmetic consequences, not the graph-theoretic proof.

## 3. Complete finite obstruction through five transverse dimensions

To improve the 1/5 dimension slope by repeating a singleton-projection gadget around one common exceptional point a, it would be enough to find a gadget with 2m<5d. Conversely the private-column bound restricts the search to 2d<=m<5d/2 and ceil(m/2)<=h<=m-d. The C++ census exhausts these cases for d<=5.

**Support enumeration.** Fix m,h and Delta=4h-2m. Enumerate s,u,E>=0 with s+u+E=Delta, s<=h, u<=h. Choose the number of private rows of support two and support three, using row permutations to make these four categories contiguous. Each private row has its own one-entry column; remaining column degrees are >=2. Partition E into the excesses of the heavy columns (degree >=3), with each degree <=h. Enumerate their row subsets in nondecreasing support-mask order within each equal degree, respecting remaining row capacities. The remaining degree-two columns are a loopless multigraph with prescribed residual degrees, enumerated by taking the least row with nonzero capacity and distributing its incidences in nondecreasing neighbor order. This visits every possible support up to the stated permutations, possibly with repetitions. The row/column incidence graph is then given a spanning forest. Independent row and column sign changes set all forest entries positive; each nonforest incidence sign is tried independently. Every support-two row has both choices of doubled entry. The support-only filter in Section 2 is applied before signs.

**Exact arithmetic.** Work modulo the prime 10007. Independence, row membership, and the forbidden norm-one/two collapse tests are exact because the integer matrices have row Euclidean norm <=sqrt(5), at most h+1<=8 rows in the completed cases, and all nonzero square minors have absolute value <=5^4=625<10007 by Hadamard. For the height test augment each row by its prescribed sign value +/-1; the corresponding bound is 6^4=1296<10007. Thus the augmented-rank comparison is exact too. The modular basis coefficients and signs determine all good oriented rows without floating point. The code allows both coefficient magnitudes in both-sign column coverage. First basis height sign may be fixed +1 by global orientation reversal. Every candidate sign vector is checked, and the census does not early-exit in exclusion mode.

Local exact-source results (supports include multiplicities under fixed row-category labeling; 'passed' means passed rank, collapse and per-column two-distinct-relation screening, before the final height signs):

| m | h | supports | support-pruned | signed bases | passed | feasible |
|---:|---:|---:|---:|---:|---:|---:|
|2|1|0|0|0|0|0|
|4|2|1|0|2|0|0|
|6|3|1|0|2|1|0|
|7|4|43|5|172|3|0|
|8|4|6|3|12|0|0|
|9|5|317|159|804|49|0|
|10|5|22|12|40|0|0|
|11|6|2793|2241|4080|164|0|
|12|6|130|105|160|10|0|
|12|7|178695|129689|519224|10408|0|

These include the equality cases already excluded analytically. The ten rows cover every m,h in the stated d<=5 and strict 2m<5d regime (d=1..5, positive integral m,h). Therefore any slope-improving gadget of this particular type must have d>=6. This is a finite-dimensional obstruction, not an unrestricted asymptotic upper bound. [Exact C++ census](../sims/incidence_gadget144.cpp), blob b0eac5a7a2ea552abdbf973ee81137fcf5a16b95; local compile g++ -O3 -std=c++17. No SAT oracle or coordinate cutoff.


## 3A. New exact dimension-six exclusion

The first five-dimensional census remains unchanged. We can now exclude all slope-improving singleton-projection gadgets of transverse dimension six. Indeed (10) gives m>=14, and 2m<5d implies m<=14. The basis rank must satisfy h<=m-d=8 and 8m<=15h, forcing h=8.

**Connected reduction.** Partition the basis support incidence graph into connected components. Their coordinate sets are disjoint, and the basis span is a direct sum of the component spans. If an integer norm-three relation in the span had nonzero pieces in two components, each piece would be a nonzero integer span vector of norm >=3 by the no-collapse condition, contradiction. Thus every good relation is confined to one component. Every column has good relations of both signs within its own component, and the corresponding quotient has distinct nonzero projections up to sign. A component with m_i columns and h_i independent basis rows therefore gives a gadget of transverse dimension d_i=m_i-h_i>=1. Since sum_i(5d_i-2m_i)=5(m-h)-2m>0, some component has positive 5d_i-2m_i. If there are multiple components of a putative dimension-six example, all d_i<=5, contradicting Section 3. Hence it is sufficient to enumerate connected supports at (14,8). The same reduction permits connected-only tests at quotient dimension seven after the exclusion here.

**Optimized exact search.** The new implementation [incidence_gadget_fast144.cpp](../sims/incidence_gadget_fast144.cpp) (blob cc59e702033c447b13c6da4b2f79cc811769c9b8) preserves the support enumeration and signed forest gauge of Section 3. It first enforces the necessary charge, all-private and private-path conditions of Section 2; no support is rejected merely by a heuristic score. It deduplicates supports by iterative row/column color refinement and exhaustive permutations within the final row classes. The canonical key is the sorted list of permuted column masks, so any equality of keys exhibits a literal support isomorphism. The subset prune retains exactly the necessary support witness condition of Section 2: for each private row, at most three single-touch columns, only one single-touch column at that row, with at most three private rows in the selected subset.

Arithmetic is modulo the prime 32749, checked by trial division. For h<=10, all relevant minors of the norm-three row matrices and augmented sign-height matrices have magnitude at most 5^(11/2) and 6^(11/2), respectively, both below the prime; membership, rank, forbidden norm-one/two collapse and height comparisons are consequently exact over Q. The quotient images of the columns, together with their negatives, are hashed; the noncollapse test ensures all these images are distinct and nonzero. A norm-three relation with distinct indices is found by looking up -t_i +/- t_j, with i<j<k and first coefficient normalized positive. Doubled-index relations are found by looking up -2t_i. These exhaust all allowed norm-three rows up to overall sign. The implementation compares the lookup list with the brute enumeration of every norm-three row on the first 100 noncollapsed bases. Each candidate relation's basis coefficient vector is evaluated on all sign vectors by Gray-code traversal, and per-column positive and negative masks are intersected. No sign choice or doubled coefficient is omitted.

**Completed local result.** Compile g++ -O3 -std=c++17 and run ./gadget 14 8 --connected --audit=100 (without --stopfirst). The exact source produced:

    supports=1846740 structuralbad=848160 disconnected=244278
    duplicates=753254 canonical=1048 supportbad=957 signed=728
    rankbad=0 collapsebad=264 relbad=431 passes=33 audited=100 feasible=0

The complete local transcript is [singleton-gadget-d6-agent144.log](singleton-gadget-d6-agent144.log). Hence there is no such gadget in dimension six with 2m<5d. Combined with Section 3, a slope-improving singleton-projection gadget must now have d>=7. For d=7, (10) forces m>=16, and 2m<35 forces m<=17. The possible ranks are (16,9) and (17,10), since 8m<=15h and h<=m-d. Those are genuinely new searches, not excluded by the present completed result. This finite exclusion relies on the stated combinatorial proof and exact executable enumeration, not a fully formalized Lean theorem. No independent review yet.

## 4. Explicit nonvacuous positive family

Let the seven vertices of the Paley tournament be Z/7, orient i->j iff j-i belongs to {1,2,4}. In Q^7 direct sum Q let a=(0,1), and v_ij=(e_i-e_j,1) for the 21 directed edges. The projections are distinct up to sign and span dimension six. Every edge i->j has a directed length-two path i->k->j: for j-i=1,2,4 use respectively 4+4,1+1,2+2 modulo seven. Every edge also has a common out-neighbor: for the same three differences use k-i=2,4,1 respectively, so k-j=1,2,4. Then

    a+v_ij = v_ik+v_kj     (the length-two path),
    a-v_ij = v_jl-v_il     (a common out-neighbor l).

The symmetric-plus-one set is MSTD with 43 points in dimension seven. Literal Python enumeration gave 758 sums and 757 differences. Repeat on independent six-dimensional transverse blocks with common a to get 42L+1 points, dimension 6L+1, surplus one for all L>=1. The formula is much worse than the existing 1/5 slope; it demonstrates that singleton projections and their signed relation criterion are not inherently impossible. The next viable route is a larger sparse relation gadget or non-singleton/dependent asymmetric geometry, not a repeat of low-dimensional coordinate searches.

No original count increment, no independent review or exhaustive external novelty claim. The analytic rank proof and exact finite search are separate evidence; the C++ implementation is not fully formalized in Lean.
