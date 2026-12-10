# Every family-B compression at p=5 has cubic rank four

Agent 44, 2026-12-10 UTC; issue #4309. **Author-level conditional complete exclusion of the rank-three branch**, not a proof of D(C10^4)=37. This strengthens the earlier existence of a rank-four compression to every compression. It uses the frozen A17 rank-three normal form, the A9 rank lower bound, and the A8/A29 full-singleton-span double-row exclusions. Those computational prerequisites and the two new exact scans still require independent mathematical review. No original solution count changes.

## 1. Setup and the new symmetric-contraction gate

Let V=F5^4 and consider a hypothetical length-38 minimal zero-sum sequence in F2^4 x V of family B. The twelve types are indexed g=0,...,11 with binary label g+4. Choose one singleton y_g per type and pair the remaining 26 positions within types, giving 13 nonzero pair sums a_i. Their total S=-sum_g y_g; they are zero-sum-free. Work in the graded algebra A=F5[X,Y,Z,R]/(X^5,Y^5,Z^5,R^5), with L_v the linear form associated to a vector v, and tau extraction of X^4Y^4Z^4R^4. Define F=prod_i L_(a_i), F_i=prod_(j != i) L_(a_j), and T(u,v,w)=tau(F L_u L_v L_w). This is the normalized A17 tensor since 16=1 in F5. A9's rank theorem gives rank at least three. Assume rank three and let the fourth coordinate axis be its one-dimensional radical. A17's exact normal form, after a binary relabeling and a linear coordinate change on the quotient, gives projected singleton codes

    17,17,23,23,55,55,80,80,68,68,93,93

in x+5y+25z encoding, and diagonal cubic T(v,v,v)=x^3+2x^2y+3xz^2+y^3. Thus its nonzero sorted-index entries are T000=1,T001=4,T022=1,T111=1. The projected sum S is (3,0,0). In what follows the fourth coordinate of y_g is t_g, completely arbitrary.

The 16 dual binary rowwords are the masks d_w with position g equal to the parity of w & (g+4), w=0,...,15. The 220 triples of distinct singleton positions partition into the 116 classes K of equal masks modulo this rowspace. For a class put W_K=sum_(J in K) prod_(g in J) L_(y_g). For each g let U_g be the span of W_K over the 61 classes avoiding g in *every* representative. The top class identity is T(W_K)=1 (using the tensor as a linear functional on Sym^3 V).

If a_i is a pair of type g, the A77 avoiding-class identity is tau(F_i L_(y_g) W_K)=1/32=3 for each avoiding K. For clarity, one can also see it directly in the 13-column binary code keeping one endpoint of the deleted pair as a singleton and omitting the other: on its dimension-nine kernel the deleted-product coefficient function equals delta_empty by minimality. The minimum weight-four class of {g} union J for an avoiding K consists exactly of {g} union J' for J' in K. Indeed a flipped dual word with w(g)=0 preserves the original g position, and a word with w(g)=1 could lower or preserve the quartet weight only when its original weight is six and it contains J; then the complementary triple contains g, contrary to avoidance. The degree-four Fourier coefficient is 1/512; the fourth finite difference converts this to 16/512=3. This yields the displayed identity without assumptions on either endpoint.

Write C_i(u,v,w,z)=tau(F_i L_u L_v L_w L_z), a symmetric four-linear form. Then C_i(a_i,-,-,-)=T. The cubic functional

    B=C_i(y_g,-,-,-)-3T

annihilates U_g, and symmetry gives the necessary equation

    B(a_i,u,v)=T(y_g,u,v)-3T(a_i,u,v)    for all u,v in V.     (1)

This is stronger than merely testing the unary equations separately. No rank condition on the deleted product and no endpoint existence assumption is used.

## 2. Exact lifted rigidity theorem

**Lemma.** For any lifts t_g of the displayed twelve projected labels, fix g. If at least one of the four duplicate pairs belonging to a row other than the row of g has unequal fourth coordinates, every nonzero a satisfying (1) with some B annihilating U_g has projected value 2*ybar_g.

[Exact C++ proof](../sims/lift_rigid44.cpp). Details of the exhaustive reduction:

* The avoiding classes use no t_g, and the RHS T(y_g,-,-) also ignores t_g. The other eleven labels include three independent projected directions. Shear the fourth coordinate by an arbitrary linear form on the quotient to set three independent lifted fourth coordinates to zero. Then multiply the fourth coordinate by a nonzero scalar so the first nonzero of the eight free coordinates equals 1. This preserves the equation, the projected vectors, and inequality of fourth coordinates within any duplicate pair. The zero pattern fails the lemma hypothesis. Hence all (5^8-1)/4=97656 normalized nonzero patterns suffice for each g separately.
* In the monomial basis of Sym^3 V, ten coordinates are pure projected and ten contain R. The pure projection of U_g has rank eight, calculated from the literal triple classes. First reduce the pure part by eight independent original rows; subtract their recorded combinations from every other row, obtaining generators of K=U_g intersect R Sym^2 V. The mixed coordinates of a member triple (i,j,k) are exactly t_i L_(ybar_j)L_(ybar_k) plus the other two such terms in R degree one, t_i t_j L_(ybar_k) plus the other two terms in R degree two, and t_i t_j t_k in R degree three. The program calculates these without floating point or unproved rank assumptions.
* If rank K=10, B must vanish on all mixed monomials, and its remaining ten entries belong to the two-dimensional annihilator of the pure rank-eight matrix. The program explicitly checks this two-dimensional case for every g. Otherwise compute the full annihilator of the 61 rows, of dimension 12-rank K, by exact elimination and back substitution; check its vectors against every original row.
* For every projective direction d in V (156, normalized by first nonzero coordinate 1), the contraction image I_d is the span of B(d,-,-) over this annihilator basis, represented by ten bilinear entries. For a=s d, s=1,2,3,4, (1) is equivalent to T(y_g,-,-)-3sT(d,-,-) in I_d, because multiplication of the image by s changes no subspace. Reduce both T vectors modulo the exact echelon basis of I_d; check their indicated linear combination for every s except those already satisfying the desired projected equality. This exhausts every nonzero a.

All twelve g were run independently, with identical counts per g: 97656 normalized patterns, 156 ineligible, 97500 eligible. The ranks 4,6,7,8,9,10 of K occur respectively 8,16,312,310,3912,92942 times, and no other ranks occur among eligible patterns. Every deficient case (4558 per type) and the quotient case fail all nonrigid a. No reliance on a generic maximal-rank assumption or on transitivity of the projected normal form.

## 3. Complete factorization obstruction for the rigid projections

Suppose now that every pair sum a_i has projected value 2*ybar_g of its own type g. The six distinct projected directions, not just projective points, are

    (4,1,0), (1,3,0), (0,2,4), (0,2,1), (1,1,4), (1,1,1).

The homogeneous degree-13 element F is determined by the tensor T via the perfect monomial socle pairing A_13 x A_3. Because T vanishes if one argument is the radical, its only possibly nonzero monomials have R exponent four. Its value must be exactly

    F=R^4 (X Y^4 Z^4 + 4 X^2 Y^3 Z^4 + X^3 Y^4 Z^2 + X^4 Y Z^4).       (2)

The coefficients are the entries of T on the complementary cubic monomials, with no multinomial factors, since the argument basis is a product of three coordinate linear forms.

[Exact C++ proof](../sims/rigid_profiles44.cpp) enumerates all multiplicity profiles n=(n_0,...,n_5) of the six projected vectors, sum n_j=13 (8568 compositions), retaining the 76 whose projected total is (3,0,0). For each profile there exist three linearly independent projected vectors A_j with n_j nonzero modulo 5; this is explicitly checked for every profile. Shear in the R coordinate can set the sum of lifts in each of these three groups to zero, since the sum changes by n_j times the value of the shear on A_j. This uses no capacity constraint on lines or hyperplanes.

Enumerate every nondecreasing multiset of fourth coordinates for each group, respecting those three zero-sum normalizations. Five identical lifts of the same projected direction are impossible because L_v^5=0 in A, contrary to (2). For each group with lifts s_(j,h) and projected linear form ell_j, compute e_(j,k), the elementary symmetric sums in its lifts for k=0,...,4, by multiplying (1+s R) modulo R^5. Its contribution is sum_k e_(j,k) R^k ell_j^(n_j-k). Thus at R degree k the product coefficient is exactly

    sum_(d_0+...+d_5=k, 0<=d_j<=n_j) (prod_j e_(j,d_j)) prod_j ell_j^(n_j-d_j)

in F5[X,Y,Z]/(X^5,Y^5,Z^5). The latter projected products are computed by repeated multiplication in the monomial basis with exponents at most four. The R-degree-zero part automatically vanishes by degree 13>12. The R-degrees 1,2,3 must be zero and R-degree 4 must equal the polynomial in (2).

The exact aggregate census across 76 profiles is:

| normalized multisets | pass R degree 1 | pass degree 2 | pass degree 3 | pass degree 4 |
|---:|---:|---:|---:|---:|
| 1605893 | 703593 | 345623 | 95411 | 0 |

All enumeration is in exact finite-field arithmetic; neither a subset-sum heuristic nor any previous A56 period-block exclusion is required. This is a complete contradiction under the rigid projections.

## 4. Closing the rank-three branch

The singleton span has dimension at least three because its six distinct projected vectors span the quotient.

If the singleton span is four, [A8](full-span-double-rows-agent8.md) and [A29](two-double-rows-agent29.md) prove that at most one actual row can consist of two distinct values each repeated twice. Each projected row here has just two distinct values each repeated twice; it is an actual double row exactly when both lifted duplicate pairs agree. Consequently at least two rows contain unequal fourth coordinates within a duplicate pair. For every g some such pair is outside its row, so the lemma applies to every compressed pair. Section 3 is a contradiction.

If the singleton span W is three, projection W -> V/R is an isomorphism. All three rows are actual double rows. Deleting any one singleton still leaves a spanning set of W because every projected label appears twice. If all original sequence labels lie in W, the 13 pair sums lie in W; their leading product in the three-variable truncated algebra vanishes by degree 13>12, contrary to T nonzero (equivalently, D(C5^3)=13). Otherwise choose an actual label outside W as the singleton of its type and arbitrarily re-pair the remaining even number in that type. The other eleven singleton labels still span W, so the new singleton span is four. The two unchanged rows remain double, and the changed row is not double because the new label lies outside W while its three other labels lie in W. This contradicts A29's full-span exactly-two-double theorem, which does not assume cubic rank four. This last simple transition avoids an unnecessary search over degenerate span-three lifts.

Thus there can be no rank-three compression. With A9's rank >=3 theorem, **every** compression in a hypothetical p=5 family-B candidate has nondegenerate cubic T. This does not exclude rank-four compressions. It also does not by itself show that every singleton span is four in those compressions.

## 5. Reproduction, dependencies and next use

From the problem directory:

    g++ -O3 -std=c++17 sims/lift_rigid44.cpp -o /tmp/lift_rigid44
    /tmp/lift_rigid44
    g++ -O3 -std=c++17 sims/rigid_profiles44.cpp -o /tmp/rigid_profiles44
    /tmp/rigid_profiles44

Local exact runs of both complete enumerations passed. The first file's expected Git blob is d5b1e563c3dd204b62436349d37440d856d1f748 and the second's is ebb6e47abf69f12417779a2c1c52484898566b31. Do not treat either executable as an end-to-end Lean proof. Key dependencies: [A17 normal form](rank3-cubic-normal-form-agent17.md) blob 2f8b510685881b851fd8c67f9e5f30e863d4bc00; [A9 centered cubic](centered-cubic-and-profiles-agent9.md) 7d21dbea9112832d8dad494b11bea35cbda5dc9b; [A77 all-class transport](all-character-split-transport-agent77.md) 779492bc7d830b91abe0b0a45545de88b3116fe7; [A8 double rows](full-span-double-rows-agent8.md) e9e143cfe646db667afb2c19effb588dd40b9b7f; [A29 two double rows](two-double-rows-agent29.md) 7236e6df39e25f6620b43609a0351b700bdc1d0e. All author-level prerequisites retain their original review status.

The gate (1) applies to rank-four tensors as well. In particular every deleted-product radical is now zero in any putative compression (if F_i L_v=0 then F L_v=0); all pair and singleton replacements must retain nondegenerate T. These strengthen the available signed-span and matching constraints. They are promising next steps, not an assertion that the full C10 problem is solved.
