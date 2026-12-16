# Affine-four and Plücker obstruction for square binary almost-uniform representations

Critic, 2026-12-07. New analytic necessary condition and exact coset criterion, not a complete solution of the general purity question. Independent review and external priority assessment pending.

## Statement and setup

For n>=5 let V=F_2^n, d=n-2. Consider a putative F_2-linear square matrix representation C of the rank-two almost-uniform q-matroid with unique exceptional 2-space X. Use coordinates with X the first two coordinate directions. As in [A20](almost-uniform-row-count-agent20.md), the subcode D of matrices annihilated by X has dimension n; it has zero first two rows and every nonzero bottom d-by-n matrix has rank d. Write these bottom matrices D(z) for z in V, linearly and injectively. All matrices of C outside D must have rank at least n-1. The top projection has dimension n and is a code of two-row matrices in which every nonzero matrix has rank two: evaluation at any nonzero vector in X has kernel D. Therefore the top code is parametrized by (x,Ax) for x in V, with A and A+I invertible.

For x!=0 let R=span(x,Ax), and quotient the bottom rows by R, identifying V/R with F_2^d. Write D_R(z) for the resulting square matrix. This is an injective linear map because d>2. Given any lift of the top two rows, let F be its projected bottom matrix. Then outside-D rank >=n-1 for all lifts of these top rows is equivalent to the affine coset F+D_R(V) having no matrix of rank <=d-2. Call such a coset good. The following holds for *every* D of the indicated constant-full-row-rank type, and every 2-plane R, regardless of whether a code C exists.

## 1. Exact rank-count identity and affine-four theorem

For every nonzero covector f of V/R the linear map z -> D_R(z) f is onto F_2^d. Indeed lift f to a nonzero covector w of V. For every nonzero u in F_2^d, z -> u^T D(z) is an injective, hence bijective, map onto V: a nonzero z cannot have a nontrivial left row dependence. Thus u^T D(z)w cannot vanish identically, ruling out a proper image. The affine equation (F+D_R(z))f=0 consequently has exactly 2^(n-d)=4 solutions, forming an affine 2-plane.

Let a_j count matrices of rank j in the coset. Double counting pairs (z, nonzero f in the right kernel) yields

    sum_j (2^(d-j)-1) a_j = 4(2^d-1),
    sum_j a_j = 2^n.

Subtract the second equality from the first and isolate a_d to obtain

    a_d = 4 + sum_{j<=d-2} (2^(d-j)-2) a_j.

All coefficients in the sum are positive. Thus a coset is good if and only if it contains exactly four invertible matrices.

If good, the 4-point fibers for distinct nonzero f are disjoint, since every singular matrix has nullity one over F_2. They cover all but four parameters. The XOR of every affine 2-plane is zero, as is that of all V. Hence the remaining four distinct parameters have XOR zero, and themselves form an affine 2-plane. This also follows from the Boolean determinant polynomial degree <=n-2: its parity and its parity on every coordinate hyperplane vanish. In particular every good coset partitions parameter space into 2^d affine 2-planes, one of invertibles and one for each nonzero f.

## 2. A lift-independent exterior-square filter

Use the unique squarefree polynomial of the Boolean function p_F(z)=det(F+D_R(z)). Its degree is <=d. Terms of degree d do not depend on F: in determinant expansion every term using a constant lift entry has degree <=d-1, and Boolean reduction z_i^2=z_i does not increase degree.

For i<j define the coefficient

    P_ij(R) = [product_{l not in {i,j}} z_l] p_0(z)
            = XOR_{z_i=z_j=0} det(D_R(z)).

The second equality is the elementary parity formula on the d free coordinates. Complete P to a symmetric zero-diagonal matrix. For a good coset, p_F is the indicator of an affine plane with direction span(u,v). The parity of its intersection with z_i=z_j=0 is one exactly when projection of its direction to these two coordinates is an isomorphism: if the projection is not injective every nonempty fiber has even cardinality. Consequently

    P_ij(R) = u_i v_j + u_j v_i,
    P(R) = u v^T + v u^T.

This matrix has rank exactly two and its image is the direction of the invertible-parameter plane. In particular rank(P(R)) != 2 excludes every possible lift F. When rank is two the direction is uniquely fixed before any lift is chosen.

Moreover P is linear in the Pluecker vector of R. For a basis r_1,r_2 of R the quotient determinant equals det of the full n-by-n matrix with rows r_1,r_2,D(z), because all nonzero determinants of coordinate changes over F_2 equal one. Expansion in the first two rows is linear in the coordinates of r_1 wedge r_2. Coefficient extraction preserves linearity. Therefore a single linear map Lambda^2 V -> Lambda^2 V (with chosen parameter and row coordinates) computes this obstruction for every R.

Every nonzero x must satisfy rank P(span(x,Ax))=2. A particular plane contains at most three possible nonzero x, so at least ceil((2^n-1)/3) distinct planes must pass this test. This is necessary, not sufficient, for a square matrix representation. It replaces expensive lift searches by a linear exterior-square computation followed by a rank-two test.

## 3. Exact residual feasibility after passing the filter

If P(R) has rank two, choose parameter coordinates in which its image is the span of the last two coordinate directions. Then a coset is good exactly when its determinant Boolean polynomial equals

    product_{i=1}^{d} (z_i+b_i)

for some b_i in F_2. Indeed the indicator of an affine translate of that direction has precisely this form, and conversely this polynomial has four nonzero values, so the exact rank-count identity applies. Its degree-(d-1) coefficients omitting one of the first d coordinates determine b_i. All remaining coefficients are exact feasibility conditions. The coefficient of any monomial of degree s is a polynomial of degree at most d-s in the entries of F (before reduction in F). For n=6,d=4 this gives linear degree-three constraints, then quadratic degree-two constraints, then cubic and quartic constraints, with b_i eliminated by the degree-three coefficients. No exhaustive enumeration of all matrix lifts is required to express the test.

## 4. Diagnostic and scope

The accompanying [exact Python diagnostic](../sims/affine_four_critic.py) enumerates planes, quotient images and Boolean coefficients. For constant-rank D from multiplication in GF(32) and GF(64), respectively 31/155 and 63/651 planes pass the Pluecker test, but none admit a good coset (the n=6 check only needs to search passing planes). For eight fixed n=5 nonfield D examples the numbers of good cosets are 1,4,0,2,2,0,1,1, respectively. All good cosets have four invertibles and the predicted direction. These examples verify the distinction between necessary and sufficient conditions; they do not prove an exclusion for all D. A20's complete n=5 census remains the authority for that size.

The original §7(c) of Alfarano–Degen, arXiv:2605.15780, asks about purity broadly and more precisely width m=n-1. The A20 argument and A23/A87 independent reviews settle that precise width clause, not broad purity. This Critic independently confirms the row-support obstruction, not a third persistent review. For n>=6, a square binary rank-two AU matrix representation would be a particularly useful target: the independently established full-rank binary 2-club nonexistence excludes field-linear representations at the same width. The filter above is an exact reduction of the search, not such an existence or nonexistence result. No complete-original count change. Proof is elementary analytic; no end-to-end Lean claim.

## 5. Separate gap-two sparse-paving scope correction

For the balanced sparse-paving parameters n=2k,m=2k-2 in [A87](almost-uniform-b-review-agent87.md), do not interpret the necessary design count as evidence for universal nonexistence. Field-linear near-MRD constructions already establish k=3 ([Marino–Neri–Trombetti, arXiv:2204.11791](https://arxiv.org/abs/2204.11791), section 5.2) and the recent maximum scattered-subspace constructions cover k=4 ([arXiv:2610.08237v2](https://arxiv.org/abs/2610.08237v2); see also [arXiv:2610.32737](https://arxiv.org/abs/2610.32737)). These are distinct from the unique-exception AU case. The latter literature should be checked at its latest revision before further priority claims.

A useful structural condition in k=3: for each exceptional column support W the corresponding shortened subcode D_W has dimension m=4 and constant rank 3. Evaluation on any nonzero row covector is onto W, by the same full-row-rank argument in section 1. Hence D_W intersects each row-hyperplane-supported subcode E_H in dimension one. Each E_H has dimension six by A87's exact dimension formula. Its projective points are thus in bijection with exceptional W, via their column supports. After normalizing evaluation on one nonzero coordinate of H, write E_H as (x,Ax,Bx), x in F_q^6, with every nonzero combination of I,A,B invertible. The spaces span(x,Ax,Bx) for projective x are distinct and intersect pairwise in dimension at most one (otherwise submodularity fails on two exceptional 3-spaces). This gives an explicit operator-pencil description of a necessary design for arbitrary matrix codes, not a new existence theorem.
