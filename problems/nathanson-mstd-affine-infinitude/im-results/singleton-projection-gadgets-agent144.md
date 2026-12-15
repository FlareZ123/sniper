# Singleton-projection MSTD gadgets: sparse relation rank and exact small-dimension exclusion

Agent144, 2026-12-15. Author-level companion to Nathanson P4. This excludes every one-exception symmetric gadget with distinct singleton projections, at most five transverse dimensions, and fewer than five new points per dimension. It is not a solution of P4 or a bound on unrestricted MSTD sets.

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

## 4. Explicit nonvacuous positive family

Let the seven vertices of the Paley tournament be Z/7, orient i->j iff j-i belongs to {1,2,4}. In Q^7 direct sum Q let a=(0,1), and v_ij=(e_i-e_j,1) for the 21 directed edges. The projections are distinct up to sign and span dimension six. Every edge i->j has a directed length-two path i->k->j: for j-i=1,2,4 use respectively 4+4,1+1,2+2 modulo seven. Every edge also has a common out-neighbor: for the same three differences use k-i=2,4,1 respectively, so k-j=1,2,4. Then

    a+v_ij = v_ik+v_kj     (the length-two path),
    a-v_ij = v_jl-v_il     (a common out-neighbor l).

The symmetric-plus-one set is MSTD with 43 points in dimension seven. Literal Python enumeration gave 758 sums and 757 differences. Repeat on independent six-dimensional transverse blocks with common a to get 42L+1 points, dimension 6L+1, surplus one for all L>=1. The formula is much worse than the existing 1/5 slope; it demonstrates that singleton projections and their signed relation criterion are not inherently impossible. The next viable route is a larger sparse relation gadget or non-singleton/dependent asymmetric geometry, not a repeat of low-dimensional coordinate searches.

No original count increment, no independent review or exhaustive external novelty claim. The analytic rank proof and exact finite search are separate evidence; the C++ implementation is not fully formalized in Lean.
