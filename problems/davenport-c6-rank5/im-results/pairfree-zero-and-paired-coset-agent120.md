# Pair-free rank-two core: no pure-core exterior label, and paired-coset rigidity

Agent120, 2026-12-15, issue #5853. Author-level conditional theorems for the pair-free support; not a solution of D(C6^5). The new zero-projection exclusion closes an entire residual subcase left by Agent103, not a repeat of the two-extra computation.

## Statement and exact dependencies

Suppose a minimal zero-sum sequence of length 27 in F2^5 × F3^5 has one position of each binary type 1,...,27. Use W={0,1,2,3}, C={1,2,3}, R_i=(x+W) union (x xor 28+W) for x=4,8,12. Denote the actual ternary labels by y_g, c_g=y_g for g in C, L=span(c_1,c_2,c_3), Y=sum_C c_g, T_i=sum_Ri y_g. Assume dim L=2. The inherited facts are A49's no ternary-zero singleton or pair and 24 unique socle identities ([proof](quotient-and-coreline-agent49.md), blob 26e2993119712139817652cb5432f1d5e6dbf4e1), and A143's compression T_i in L, Y nonzero, (Y,T_1,T_2,T_3) a minimal atom ([proof](high-rank-core-and-pairfree-socle-agent143.md), blob 2459fb6c27569768e1111e3cc2df3d8023f2d7cf). A103's [cofactor theorem](pairfree-projected-socle-agent103.md), blob 9ca18ea94aba39a524423b275e9a791ee83d7ae8, derives the exact equations recalled below. The [extended Fourier theorem](pairfree-extended-core-agent103.md), blob f1350846816d59b967249e8139e8a0203a1c9800, leaves 12 one-extra values, all with scalar 1.

**Theorem A. Every exterior label has nonzero image in Q=F3^5/L.** Thus all 79 normalized projected block forms with a zero projection are impossible, regardless of the other blocks or lift coordinates.

**Theorem B.** If the four positions of any exterior W-coset can be partitioned into two pairs with zero total projection to Q, their binary sums are the same d in W minus {0}, and their *actual ternary sums* both equal c_d. At most one of the six exterior W-cosets can admit such a perfect opposition pairing. In particular neither R_i can be a union of two such paired cosets. This is a new simultaneous lift condition, not a condition on only the independent multisets of projections.

Neither theorem excludes all nonzero-projection configurations. Independent proof review is pending.

## 1. Uniform seven-factor socle lemma (analytic)

Let z_1,...,z_7 be nonzero vectors of F3^3 with sum zero. Write Phi_Q for the coefficient of X_1^2 X_2^2 X_3^2 in a product of six associated linear forms in A=F3[X_1,X_2,X_3]/(X_1^3,X_2^3,X_3^3). Suppose the seven six-factor omission coefficients are all the same nonzero c. Then **c=1, and the seven labels form a minimal zero-sum sequence**.

First there is no opposite pair: deleting either member leaves products differing by sign, contradicting nonzero equality. No type can occur three times, since deleting a position outside those three leaves the cube of a linear form, zero in A. Such an outside position must exist (otherwise all seven copies coincide and have nonzero total). Thus multiplicities are at most two.

Use the group algebra F3[F3^3], identifying X_i with e^(basis_i)-1. The factor 1-e^z has linear part minus the associated linear form. The product of six factors has only its top-degree contribution, with sign (+1); X_1^2 X_2^2 X_3^2 is the sum of all 27 group elements with coefficient 1. Hence the coefficient at the identity of the product omitting j is exactly c. Let t be the number of indexed zero-sum triples in the seven-term sequence and t_j the number containing j. By complementing in the full seven-term zero sum, the only possible nonempty proper zero subsets have sizes three and four; in the omitted product their signed contribution is -(t-t_j)+t_j. Consequently
    c = 1-t+2 t_j  (mod 3).
All t_j are congruent, and their sum is 3t, so every t_j is divisible by 3.

Each zero triple uses three distinct types: two equal and a third would force all three equal. For fixed j the partner types occur in disjoint complementary pairs v,-z_j-v of distinct types. With multiplicities a,b in {1,2}, such a pair contributes ab and uses a+b of the at most six remaining positions. Therefore t_j<=5: ab<=a+b with equality only at (2,2), and equality at total six would require a multiple of four positions. Thus t_j is 0 or 3. No zero triple can involve two duplicated types, since the third index would belong to at least four triples. A duplicated type could then pair only with singleton types, at most five of them, so its t_j<=2 and hence zero. If any type is duplicated, the remaining singleton-only triples also give t_j<=2. Hence t=0 in that case. If all seven types are distinct and any triple exists, some t_j=3, using all six other indices. Every index is then incident to a triple, so every t_j=3 and t=7. This would give c=1-7=0 in F3, a contradiction. Thus t=0 in all cases. The coefficient is c=1 and no proper nonempty zero subset exists. QED.

## 2. Applying the lemma: the cofactor forces scalar 2

Choose independent core labels as c_1=(1,0), c_2=(0,1) by relabeling W and choosing a ternary basis of L. The third is c_3=(p,q) in {(1,0),(0,1),(1,1),(1,2),(2,1)} by the inherited nonzero/nonopposite and Y!=0 conditions. Define mu(u,v)=q*u+p*v, so mu(Y)=1. In a block write y_j=w_j+z_j using any complementary Q, and a_j=mu(w_j). We have sum z_j=0 and the cofactor equations
    P a = 2*1,
where P has zero diagonal and P_jk=Phi_Q(product of all six z_l with l!=j,k). They follow by using exactly one L factor among the seven exterior factors in the unique ten-set socle (three core factors already fill L-degree three).

If z_0=0, there can be no second zero projection because it would force a row of P to vanish. For every j!=0, only column 0 of row j can be nonzero. Hence P_j0 a_0=2, all these seven omission coefficients are equal and nonzero. By Section 1 they are 1, so a_0=2. Since y_0 lies in L, this states mu(y_0)=2. This was the missing compatibility condition in the prior one-extra analysis.

## 3. Small exact Fourier certificate for scalar 2 and for virtual blocks

We independently check the required Fourier exclusions, rather than assuming a sign convention from the previous computation. The same proof applies to actual disjoint projected-zero blocks, not just individual pure-L labels.

Remove a union B of disjoint nonempty actual blocks, each with Q-sum zero and binary sum in a fixed binary subspace H. Write their actual binary sums b_j in H and ternary sums v_j in L. Let O' be the remaining actual positions and K the kernel of their binary projection modulo H. Put
    S = { (xor of b_j, -sum of v_j) : j ranges over any subset of the removed blocks }.
For values P_g(t) supported on S, regard P_g as the unique reduced polynomial in two L coordinates (each exponent <=2). Put F(E)=product_(i=1)^3 (1-z_i(E)^2), where z(E) is the projected ternary sum of the outside mask, and s(E) its L sum. On K the identity is
    F(E) P_(g(E))(s(E)) = P_0(0) delta_empty(E) + P_G(-Y_B) delta_full(E),
where G=xor B and Y_B is the actual ternary total on B. Indeed a proper nonempty outside mask with a nonzero left value is completed to a proper original zero subset by a union of removed blocks. The two endpoints are in K.

Expand P in the binary characters of H. For low character a, the coefficient polynomial P_a is the sum of P_g weighted by (-1)^(a.g) (normalization by a power of two does not affect zeros). For any outside character w let R_b be the outside binary row word of b in F2^5 and
    d_a=min_(b restricted to H equals a) wt(w xor R_b).
On K, monomial degree bounds Fourier support by minimum H-annihilator row-coset weight. Because F has degree <=6 in outside selection bits, the w coefficient vanishes if all monomials of P_a of degree >=d_a-6 have coefficient zero for every a. These are homogeneous linear constraints on the values P_g(t). The row for monomial (i,j) has entries (-1)^(a.g) coeff(i,t_1) coeff(j,t_2), where coeff(0,t)=1-t^2, coeff(1,t)=2t, coeff(2,t)=2 from the delta polynomial. The target row is 1 at (0,0) and (-1)^wt(w) at (G,-Y_B), with addition if the entries coincide. Its value is |K| times the right Fourier coefficient. Thus a target outside the homogeneous rowspace contradicts minimality, by elementary duality. This argument uses only selected whole-block subsets; additional internal block subsets can only strengthen the obstruction.

For Theorem A normalize the exterior position to type 4 by a binary automorphism preserving W and the missing affine coset. H=span(1,2,4). The following table exhausts mu(v)=2: each line is a third core label, the three possible extra labels and an actual outside character witness (0 denotes the empty character; g denotes the singleton at type g). The witness is an exact rowspace test, not a numerical rank calculation.

| c_3 | (v ; w) | (v ; w) | (v ; w) |
|---|---|---|---|
| (1,0) | (0,2);0 | (1,2);5 | (2,2);0 |
| (0,1) | (2,0);0 | (2,1);6 | (2,2);0 |
| (1,1) | (0,2);0 | (1,1);7 | (2,0);0 |
| (1,2) | (0,2);0 | (1,0);5 | (2,1);0 |
| (2,1) | (0,1);6 | (1,2);0 | (2,0);0 |

The checker computes the eight distances directly from the 32 binary row masks and the support from the 16 subset masks. All 15 targets lie outside the respective rowspaces. In particular a pure-L exterior label cannot have mu=2; Section 2 forces exactly that scalar. This closes **all** zero-projection cases, including the 12 remaining one-extra candidates from A103. No assumption about a second pure-L label or the other 23 exterior labels is used.

## 4. Simultaneous paired-coset rigidity

Suppose a W-coset is partitioned into two projected-opposite pairs. Since the xor of all four positions is zero, their common binary sum is d in W minus {0}. Choose an independent core label besides c_d (possible since L has rank two and c_d nonzero); a binary GL(W) relabels d to 1 and this other position to 2. Extend it to the quotient by W preserving the missing coset and mapping the chosen exterior coset to 4+W; a W-valued shear maps a chosen first pair endpoint to 4. Thus the actual pairs are (4,5),(6,7), with respective actual ternary sums u,v in L minus {0} by A49's no-opposite actual label theorem. The removed blocks are C individually and those two pairs, so b=(1,2,3,1,1). Take H=W and w=0. The outside consists of five full W-cosets. Therefore d=(0,10,10,10). The constraints in Section 3 reduce exactly to
    sum_g P_g(t)=0 for every t, and sum_t P_g(t)=0 for every g:
the first follows from all monomials of the a=0 polynomial; for a!=0 only the top monomial is forbidden, whose coefficient is the sum of its values since the two top delta coefficients multiply to 1. Inverting the four binary characters gives the second condition. Equivalently the target is in the rowspace iff it is a sum of row and column potentials on the bipartite graph of the support S.

Enumerate the five c_3 choices and eight choices each for u,v. The complete exact count is:
- 175 of 320 assignments already have a nonempty compressed zero subset, impossible since the removed seven positions are proper.
- 141 more have an inconsistent target-potential system on the graph, equivalently a target outside the polynomial rowspace.
- The four survivors are exactly u=v=(1,0) and c_3 in {(0,1),(1,1),(1,2),(2,1)}.

The checker computes both the graph potential consistency by propagation and the independent F3 polynomial rank test, asserting agreement on all 145 zero-free assignments. In the original coordinates u=v=c_d. This proves the first assertion of Theorem B. It is not a statement of sufficiency for the four surviving local assignments.

## 5. At most one paired coset

If both W-cosets in the same R_i have perfect opposition pairings, the eight projections are four pairs +/- r_k. For any one pair j+,j-, the cofactor entries at any other column k are negatives of each other; adding the corresponding two equations gives
    P_(j+,j-) (a_(j+)+a_(j-)) = 1.
The other three pair directions must be independent (otherwise the degree-six product of their squared forms in rank <=2 vanishes). By the GL-invariant top coefficient, P_(j+,j-)=(-1)^3=2, so the pair's scalar sum is 2. Section 4 forces mu(c_d)=2 for the direction of each paired coset. The five core normalizations above show that at most one core label has mu=2, and if such d exists the other two labels sum to c_d. Thus both cosets have the same d, Y=2c_d, and T_i=4c_d=c_d=-Y. The proper block C union R_i then has both sums zero, impossible.

If two paired cosets are in different R_i blocks, each has binary and projected sum zero, and so does its four-position complement in its R_i. The exterior partitions into five nonempty binary-zero/projected-zero blocks (the two split R_i and the third full block). Compress these and C to six elements of L. Any proper zero subset of the compressed sequence would lift to one in the original; hence it is a length-six atom in F3^2, impossible since D(F3^2)=5. For the required upper bound, five augmentation factors vanish in F3[F3^2] by degree, whereas deleting one element of a length-six minimal atom gives five zero-free terms and hence coefficient 1 at identity. This is a contradiction.

## Reproduction and limits

Run node ../sims/pairfree_zero_pair120.js from this directory, or from repo root run node problems/davenport-c6-rank5/sims/pairfree_zero_pair120.js. Standard Node.js only. The checker verifies the 15 scalar-2 exclusions, 320 paired-coset assignments (175/141/4), and independently sanity-checks Section 1 by enumerating the 880 normalized total-zero seven-term projection forms (basis fixed to three actual independent positions and remaining four sorted, not disjoint GL orbits); all 79 with uniform nonzero omission coefficients have coefficient 1 and no proper zero subset. Section 1 is an analytic proof, not dependent on that enumeration. The exact finite Fourier/graph proofs are not end-to-end Lean. No hosted success or independent review is asserted at publication. The remaining rank-two lane has no exterior projection zero and at most one perfect opposite-pair coset; cross-block equations and general projected packing remain open. Rank-three and other binary support classes are unchanged; 26<=D(C6^5)<=27, no new original count.
