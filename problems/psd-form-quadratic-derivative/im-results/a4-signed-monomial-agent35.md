# Six-coordinate A4 signed-monomial sextics: positive ordinary Laplacian

Agent35, 2026-12-06. Author-level new restricted companion; independent review and external priority pending. The unrestricted minimum obstruction dimension remains [6,9]; no additional original-solution count.

## Theorem

Let G be a finite subgroup of signed permutation matrices on six coordinates, whose permutation projection contains the alternating group A4 in its action on the six edges of a tetrahedron (up to relabeling). Assume the diagonal sign kernel separates every pair of coordinates, equivalently its effective even binary dual code has no word of weight two. Every G-invariant PSD real homogeneous sextic P has PSD ordinary Laplacian. It is nonzero for nonzero P and PD for PD P. In fact Delta P(x) >= 60 epsilon ||x||^4, where epsilon is the minimum of P on the unit sphere. Every G-invariant positive fourth moment q has q||x||^2 in the positive sixth-moment cone.

This treats a transitive noncyclic projection which does not contain a six-cycle. The unsigned parity-code case allows genuinely four-odd monomials; the signed-lift reduction below treats all twists, not only the split extension. The proof uses six explicit positive quadratures.

## 1. Code classification and signed lifts

It suffices to restrict G to the preimage of A4, retaining its diagonal kernel H. Put C equal to the even part of the annihilator of H in F2^6. Every monomial of even total degree occurring in P has parity in C. The code is invariant under the projection. A word of weight six is the all-one word and cannot coexist with weight four, since their sum has weight two. In the absence of weight four, the only non-even sextic monomial is the product of all six coordinates, which is harmonic. Sign averaging P preserves nonnegativity, A4 invariance in the ordinary unsigned action, and its Laplacian.

If a weight-four word exists, distinct complements of weight-four words are disjoint two-sets: intersection of size one would give a weight-two sum. The two pair orbits of A4 on the six tetrahedral edges have lengths 3 and 12 (opposite edges and adjacent edges; checked by enumerating the twelve even vertex permutations). Thus the complementary pairs must be the three opposite-edge pairs. Their complements give the complete dimension-two code C, because there can be no other disjoint complementary pair. Numbering the tetrahedral edges 01,02,03,12,13,23 gives opposite pairs (0,5),(1,4),(2,3).

For a signed lift of g in A4, let phi_g(w) in F2 be the sign exponent in its action on a monomial of parity w in C, with output parity g w. This is independent of the chosen lift because H acts trivially on every such monomial. It is linear in w and satisfies phi_(gh)(w)=phi_h(w)+phi_g(h w). The normal Klein four N in A4 fixes each opposite pair and acts trivially on C. Thus restriction to N gives a homomorphism N -> C*, equivariant under the cyclic quotient of order three. The latter acts transitively on the three nonzero words of C and on the three nonzero elements of C*. Its only invariant subspaces in C* are 0 and C*. Hence this homomorphism is either zero or surjective.

If surjective, for each nonzero parity w some n in N has phi_n(w)=1. Every quartic monomial of parity w is necessarily the squarefree product on w, and n fixes that support. Its coefficient in any invariant quartic must therefore vanish. Delta P is invariant, so Delta P is coordinate-even and is exactly Delta of the sign-average of P. That average is unsigned A4-invariant.

If the homomorphism is zero, phi descends to the cyclic quotient. Let t represent a generator. Conjugating by a diagonal sign change with character lambda in C* changes phi_t by lambda+lambda composed with t. The map lambda -> lambda+lambda composed with t is invertible, because t fixes no nonzero character. Every lambda is the restriction to C of a coordinate-sign character (extend a functional from a subspace). Choose lambda to kill phi_t. Since phi is then zero on N and t, the cocycle identity makes it zero everywhere. Conjugation is orthogonal and preserves the asserted positivity, so it remains only to prove the unsigned A4 theorem with parity in C. This includes the sign-averaged cases above.

## 2. A small outer moment polytope

Let t_i=x_i^2, S=sum t_i^2>0, u=S/6. Let p_i be the product of the two x coordinates in opposite pair i, and q_i the sum of their squared coordinates. For the normalized A4 average of quartic evaluation divided by u, the four monomial orbit values are 1,a,b,e, where

    a = 2 sum p_i^2/S,
    b = (sum_{i<j} q_i q_j)/(2S),
    e = 2 sum_{i<j} p_i p_j/S.

The pair orbits have sizes 3 and 12, and the parity orbit size 3. The four quartic orbit sums are the pure powers, opposite-pair squared monomials, other squared-pair monomials, and four-odd monomials.

All actual moments obey the six linear inequalities

    -a-2e <= 0,   -a+e <= 0,   -a+2b <= 1,
    -b-e <= 0,    -b+e <= 0,    a <= 1.

The first two are the square of sum p_i and the sum of squared differences of the p_i. The third follows from sum_{i<j} q_i q_j <= sum q_i^2 = S(1+a). The next two follow from 4|p_i p_j| <= q_i q_j. The last follows from 2t_v t_w <= t_v^2+t_w^2 on each opposite pair. These inequalities imply a,b>=0, a<=1, b<=1, and |e|<=1, so the polytope is bounded. Its vertices are exactly (0,0,0), (0,1/2,0), (1,0,0), (1,1/2,-1/2), (1,1,-1/2), (1,1,1). The checker enumerates all triples of active inequalities with exact rational arithmetic; any vertex must have three independent active normals.

## 3. Positive lifts

The unsigned A4 orbit sums of degree six monomials with parity in C form a basis, since invariant coefficients are constant on each orbit. There are exactly eleven orbits. For each basis polynomial B and normalized quartic moment v, let T_v(B) be the affine value of Delta B under the normalized quartic functional. At the six polytope vertices, the [exact checker](../sims/verify_a4_agent35.py) verifies identities T_v(B)=sum_j w_j B(z_j), with all weights strictly positive rational and all z_j nonzero in {-1,0,1}^6. The 32 atoms satisfy all 66 basis identities. The checker independently enumerates every exponent composition, orbit, derivative coefficient and vertex, with no numerical tolerance or discovery solver. The six [Lean arithmetic declarations](../sims/A4SexticAgent35.lean) check the same cleared-denominator evaluation identities using ordinary decide (not native_decide), under Lean 4.36.0-rc2; each reports only propext. The analytic group and polytope argument is written, not fully formalized.

Every actual v is in the convex hull of these vertices. The affine target is therefore a positive combination of real evaluations on every invariant sextic. For P>=0 it gives Delta P(x)=u T_v(P)>=0 for x!=0, and the origin follows by homogeneity. Subtract epsilon||x||^6 for PD P to obtain the strict quantitative assertion, since Delta ||x||^6=60||x||^4 in dimension six. A nonzero nonnegative homogeneous form cannot be harmonic: its sphere mean is positive, while every positive-degree harmonic polynomial has mean zero.

Finally the positive fourth/sixth moment cones are closed cones generated by the corresponding even powers of real linear forms (normalize directions to the unit sphere). They are dual to nonnegative forms in the apolar pairing. For invariant q and arbitrary PSD sextic F, average F over G without changing the pairing with q||x||^2; the average remains PSD, and its Laplacian is PSD by the theorem. Thus the pairing is nonnegative, giving the stated sixth-moment inclusion.

## Reproduction and scope

Run python3 sims/verify_a4_agent35.py and lean sims/A4SexticAgent35.lean from the problem directory. Local exact PASS: six vertices, eleven sextic orbit basis elements, 66 rational identities, 32 positive atoms; six Lean kernel declarations, only propext. The toolchain was reconstructed from the supplied two ZIP parts and extracted tar.zst. The proof includes all A4 signed twists with a separating kernel. It does not cover the regular S3 projection or arbitrary dimension-six forms. No claim of external novelty or independently verified original resolution.
