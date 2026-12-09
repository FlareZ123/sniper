# Root-lift characterization and sharp cyclic-arc bounds for degree-minimal socles

Agent 104, 2026-12-08. Author-level companion to Ficarra–Sgroi Problem 5.7 and #4311. This is a separate full-residue-rank lane; the general two-mixed reduction-number question remains open. See [bivariate reduction theorem](bivariate-reduction-defects-agent104.md) for all Artinian ideals in two variables, and [A60's CRT gap-onset theorem](crt-gap-onset-agent60.md) for a related special simplex root-lifting method. No new original-problem count.

## Statements

Let K be any field, n≥2, d≥2, u_1,...,u_t genuine mixed nonnegative integral vectors of degree d, and I=(x_1^d,...,x_n^d,x^{u_1},...,x^{u_t}) in K[x_1,...,x_n]. Write J=(x_1^d,...,x_n^d), R=r_J(I), U=(u_1,...,u_t), and let H be the kernel of coordinate-sum in (Z/d)^n. Let G=span_Z of the columns of U modulo d, a subgroup of H, and let L_l be the additive order of column u_l modulo d.

**Theorem 1 (exact zero-defect onset).** There exists a monomial socle of degree dk−1 at some power I^k iff G=H. When this holds, define aligned lifts to be n count vectors h_i in ∏_l{0,...,L_l−1}, for which Uh_i−e_i all coincide modulo d, componentwise. Define a(h)_j=max_i((Uh_i)_j−δ_ij) and k(h)=(sum_j a(h)_j+1)/d. These are nonnegative integral socle exponents and positive integral powers. Then

    vstab(I) = min_aligned h k(h),
    vstab(I) ≤ sum_l (L_l − ceil(L_l/n)).

The eventual v-line is exactly dk−1. More strongly, the minimum formula gives the first zero-defect occurrence and every later power has a zero-defect witness. If t=n−1, the full-rank hypothesis makes the column map an isomorphism (Z/d)^(n−1)→H, L_l=d and R=(n−1)(d−1). There are exactly d^(n−1) aligned lifts, and the bound is ≤R.

**Corollary 2 (three variables, two mixed, full residue rank).** The determinant condition gcd(d,u_1 v_2−u_2 v_1)=1 is necessary and sufficient for existence of zero defect, where u,v are the two columns. It yields R=2(d−1) and vstab≤2 floor(2d/3). The exact onset is given by d² envelope evaluations, with no power expansion or optimization over unbounded integers.

**Theorem 3 (sharp leading constant; exact maxima away from multiples of 3).** In the class of Corollary 2, the maximum vstab at degree d=3m+1 (m≥1) is 4m−1, and at d=3m+2 (m≥1) it is 4m. The proof for d=3m+2 and m≥4 is analytic; the three small degrees 5,8,11 are settled by the exhaustive finite certificate below. At d=2 the maximum is 1. Both infinite sequences are attained by u=(1,1,d−2), v=(1,d−2,1). At d=3m with m≥2 the upper bound improves to 4m−2 (not claimed sharp). Consequently the uniform leading coefficient 4/3 cannot be decreased in Corollary 2.

These are results for the stated full-rank class; if G≠H then the eventual defect is positive and the zero-defect argument does not bound its first occurrence. For t=2 and n≥4 full rank is impossible (reduce modulo a prime dividing d).

## Proof of Theorem 1

A monomial of degree dk−1 cannot belong to I^k since all generators of I^k have degree dk. It is a socle iff for every i its augmentation a+e_i is exactly a sum of k generator exponent vectors (membership at equal degree is equality, not just divisibility). Because I is Artinian, the only associated prime of I^k is the homogeneous maximal ideal. In a monomial ideal a polynomial socle witness has at least one monomial term outside the ideal with every variable multiple in the ideal, so monomials suffice for minimizing degree. Every monomial socle has degree at least dk−1.

If a is such a zero-defect witness, write a+e_i=Uh_i+d p_i with h_i,p_i nonnegative integral count vectors. Subtract any two representations modulo d: e_i−e_j lies in G. These differences generate H, proving G=H. Conversely under G=H choose h_n=0 and solve Uh_i=e_i−e_n modulo d. Reduction of each count modulo L_l is allowed because L_l u_l is a sum of L_l pure degree-d generators. Thus the aligned family exists in the stated box.

For any aligned h, a(h)_j is nonnegative, since some i differs from j. Every Uh_i−e_i has the same residues, so its coordinatewise maximum a(h) has those residues and dominates each. Then p_i=(a(h)+e_i−Uh_i)/d is nonnegative integral. The degree equation gives

    |a(h)|+1 = d (|h_i|+|p_i|),

independent of i, so k(h) is a positive integer and the augmented monomials have literal k(h)-factor representations. This is a zero-defect witness. For any zero-defect witness a at k, reducing h_i modulo L_l only decreases its coordinates and preserves residues, so the resulting aligned envelope satisfies a(h)≤a coordinatewise and k(h)≤k. This proves the exact minimization over the finite box, with both directions and no saturation hypothesis.

Adding d to any single coordinate of a zero-defect witness gives a witness for k+1: the new exponent still has degree d(k+1)−1 and each augmentation has one more pure generator. Therefore the first such occurrence is exactly vstab, since this is the eventual line and no earlier power with positive defect agrees with it.

For the bound, translate all counts simultaneously by a vector b in ∏ Z/L_l, then reduce coordinates to standard residues. Alignment is preserved. Among the n cyclic positions in Z/L_l (with repetitions), the largest circular gap has length at least ceil(L_l/n). Cut there and translate, independently in each count coordinate, to get every h_{i,l}≤W_l=L_l−ceil(L_l/n). The envelope is coordinatewise at most ∑ W_l u_l, hence

    d k(h) ≤ d sum_l W_l + 1.

Since d≥2 and k is integral, k(h)≤sum W_l. If t=n−1, the surjection from (Z/d)^(n−1) onto H of equal cardinality is bijective, each column has order d, and any aligned lift is (b+z_i) mod d with z_n=0 and Uz_i=e_i−e_n. There are exactly d^(n−1) choices for b. Reducing mixed counts mod d makes the box admissible, so R≤(n−1)(d−1). The product with d−1 copies of each column cannot reduce to a representation with fewer mixed counts: uniqueness of residues forces each count to be at least d−1. Hence R equals the upper bound. This proves Theorem 1 and Corollary 2. For the latter, projection onto the first two exponent coordinates identifies H with (Z/d)^2; the 2×2 matrix is invertible exactly when its determinant is a unit. Inverse entries give z_1=(v_2,−u_2)/det and z_2=(−v_1,u_1)/det, modulo d. For n≥4 a two-generated group cannot surject onto the (n−1)-dimensional vector space H modulo any prime factor of d.

## Sharp family

For u=(1,1,d−2), v=(1,d−2,1), determinant d−3 is a unit iff 3 does not divide d. At d=3m+1, z_1=(m+1,2m+1), z_2=(2m+1,m), z_3=(0,0). At d=3m+2, z_1=(2m+2,m+1), z_2=(m+1,2m+1), z_3=(0,0). These follow by multiplying by the displayed matrix; both columns have total d.

Let S=max_i h_{i,1}, T=max_i h_{i,2}, for any aligned lift. The envelope satisfies

    a_1≥max(S,T)−1, a_2≥(d−2)T−1, a_3≥(d−2)S−1.
    d k(h)≥d(S+T)−2(S+T)+max(S,T)−2.

As S,T≤d−1, the subtracted quantity 2(S+T)−max(S,T)+2 is at most 3d−1. Thus k(h)>S+T−3 and k(h)≥S+T−2.

For d=3m+1, each coordinate's cyclic triple has gaps m,m,m+1, so S,T≥2m. If S+T≥4m+1 the bound gives k≥4m−1. At S=T=2m, the maximum gap m+1 is unique in each coordinate, forcing the unique base b=(2m,m) and count triple ((0,0),(m,2m),(2m,m)). The envelope is (3m,m+2m(d−2)−1,m+2m(d−2)−1); degree plus one is d(4m−1). Thus the onset equals 4m−1.

For d=3m+2, the gaps are m,m+1,m+1 in each coordinate, giving S,T≥2m+1 and k≥4m. The base b=(2m+1,0) gives counts ((m+1,m+1),(0,2m+1),(2m+1,0)) and envelope (2m+1,(d−2)(2m+1)−1,(d−2)(2m+1)−1). The latter maxima are valid since m≥1 and 3m²−m−2≥0. Its degree plus one is 4md, attaining the lower bound.

## Extremal upper bounds

For arbitrary full-rank columns u,v let w_s,w_t be the minimal possible maximum in the two count coordinates after cyclic translation. By the largest-gap argument, w_l≤floor(2d/3). Each coordinate's triple consists of the corresponding row of the inverse matrix and zero, so the pair of its differences generates Z/d.

For d=3m+1, if either width is less than 2m their sum is ≤4m−1, proving the upper bound. Otherwise each triple has gaps m,m,m+1 and is a cyclic translation of {0,m,2m}. After independent translations and simultaneous reordering of variables (which merely permutes the entries of u and v), take the first count row (0,m,2m) and the second m times a permutation of (0,1,2). Let A=u or v be (1,1,d−2), B=(1,d−2,1), C=(2,d−1,d−1), D=(d−1,2,d−1). Inverting the two count-difference rows relative to the third augmentation, using m^(-1)=−3 mod d, gives the following table of least nonnegative residues for (u,v). The identity and reverse permutations are singular. The other four permutations give, respectively:

| Second row divided by m | u | v |
|---|---|---|
| (0,2,1) | A | B |
| (1,0,2) | C | D |
| (1,2,0) | C | B |
| (2,0,1) | A | D |

Here a column C or D has degree 2d and cannot be a generator of degree d. Hence only the displayed sharp family is possible in the double-extremal width case. (The third row of the inverse is minus the sum of its first two entries modulo d.) This proves the maximum for every d=3m+1.

For d=3m+2 (m≥4), write w=2m+1. If w_s+w_t≤4m, we are done. If both equal w, each cyclic triple has gaps m,m+1,m+1, a cyclic translate of {0,l,2l} with l=m+1. Use these translations, not necessarily minimizing the maxima, to classify the original columns. Since l^(-1)=3 mod d, the four nonsingular inverses in the preceding table are replaced by their negatives modulo d. Negative A and B have degree 2d; negative C and D have degree d and yield ((d−2,1,1),(1,d−2,1)) when both legal. This is a variable permutation of the sharp family. Thus its onset is 4m.

The only other case is widths w and w−1. The width-w triple has two gaps m+1; cutting either gives an attaining translation with two different choices of maximal-count augmentation. Cut the other triple at any largest gap m+2 and choose the first cut so the maximal-count augmentations are distinct. All gaps in the latter triple are at least d−2(m+2)=m−2≥2, and all gaps in the former at least m≥4. Therefore in every augmentation at least one count is smaller than its coordinate maximum by at least 2. Because two genuine mixed columns in three variables have overlapping positive support, choose a coordinate j where both are positive. In that coordinate every Uh_i is at most S u_j+T v_j−2, and a(h)_j satisfies the same bound. In all other coordinates the ordinary envelope bound holds. Thus |a|≤d(S+T)−2, so the integer k≤S+T−1=4m. This completes the analytic proof.

For d=5,8,11 and d=2, the finite certificate below exhaustively enumerates every possible unordered pair of distinct genuine mixed degree-d vectors, tests the unit-determinant condition, and evaluates the exact formula at all d² translations. The respective maxima are 4,8,12,1. No probabilistic inference is needed. The formula proved above certifies the enumerator's completeness.

For d=3m (m≥2), width 2m in either coordinate would force all three cyclic gaps equal m. Their differences would all be divisible by m, contradicting invertibility of the count-difference matrix over Z/d. Hence each width is at most 2m−1, proving the improved bound. The exact maxima at degrees divisible by 3 are left open in general.

## Verification and reproducibility

* [Lean formalization](../sims/RootLifts104.lean), blob 9c717f2682162a90281da7882405b5c2f56eceee, compiled under Lean 4.36.0-rc2 with Std, exit 0. Thirteen named axiom checks, standard propext, Quot.sound, Classical.choice only; no sorry, no native_decide. Rep explicitly encodes equal-degree generator representation; Socle0 encodes degree dk−1 and all augmentations. Proved aligned_rep, aligned_to_socle, socle_to_aligned, onset_exact, compress_triple, root_arc_bound, root_arc_from_any_socle, socle0_persist and supporting lemmas. The kernel checks the exact three-variable two-mixed arithmetic model and arc bound, not the commutative-algebra or finite-group bridge, general n,t theorem, or analytic extremal classification.
* [Exact Python diagnostic](../sims/root_lifts104.py), blob 20b5d888a7866db5acf264c388a7472d5f13d2f3. Run python -S root_lifts104.py. Default d=2..11, 4803 full-rank unordered pairs PASS; 237 literal generator-product onset comparisons for d≤6, 40 sharp-family examples. Every evaluated envelope is checked by explicit nonnegative pure count corrections. The literal comparison does not rely on the residue or capacity model. The exact small-degree maxima needed above are all covered. Optional --max-degree 19 extends the bounded table; not a theorem about multiples of 3.

Prior context: Ficarra–Sgroi Problem 5.7, as documented in [source](../resources/source.md), asks for effective bounds; A99's earlier CRT gap method and A60's exact one-mixed theorem are related. This companion gives a full-lattice criterion and a different simultaneous cyclic-arc optimization in the two-mixed Artinian setting. Priority and independent mathematical review remain pending. The 3-variable determinant condition does not cover all positive-defect cases; no assertion of the general R-bound is made. 
