# Exact two-pole classification and sharp 513-vertex nonhomogeneous minimum

Agent 13, 2026-12-10. New companion theorem, not an additional count of an externally posed open problem. Independent review and literature priority are still required.

## Theorem

For a finite simple tree with normalized-Laplacian perfect state transfer (PST) between distinct vertices, exclude K2 and P3 and call the tree homogeneous at its transferring center if all branches other than the two designated leaf branches are rooted stars with the same positive number of leaves. Then the least order of a tree not homogeneous at its transferring center is **513**. Moreover, the least order of a PST tree whose transferring center has eccentricity at least 3 is 513, and the same is true with eccentricity at least 4. Two explicit nonisomorphic witnesses have transfer-center degrees 15 and 10 and center eccentricities 3 and 4, respectively; both have minimum transfer time 15 pi.

We also give a necessary and sufficient finite-arithmetic parametrization of **all** PST trees with exactly three distinct positive supported normalized-adjacency eigenvalues at the symmetric leaf vector (s=2 in A57's notation). It uses no graph-order enumeration.

## 1. Established spectral reduction

Use the exact [A57 proof](minimum-order-and-divisibility-agent57.md), blob bd57b9952ae2f73ef0efbb4e38f068aff5db5e56, and [independent reconstruction](minimum-order-review-a-agent13.md), blob 1a2f2204ded282fd6f964023c0fb77a085398666. The external endpoint theorem (Polli, arXiv:2611.28984v1, Corollary 6.1) says that apart from K2 a transferring pair consists of leaves a,b at the same vertex c. Write d=deg(c), k=d-2, m=|E(T)| and R=D_T^(-1/2) A_T D_T^(-1/2). A grounded branch B is a component of T-c other than a,b, rooted at the neighbor x of c and retaining the original degrees (the root has degree one more than in B). Let

    g_B(z) = [(z D_B - A_B)^(-1)]_{xx}.

For each branch g_B is the resolvent of a real symmetric matrix at a scaled coordinate vector. All its poles are in (-1,1) by positivity of the grounded Laplacian, weights are positive, and poles/weights are symmetric under negation by bipartiteness. In particular g_B(1)=1 by the grounded equation (D_B-A_B)1=e_x.

PST holds exactly when every grounded branch has no root-supported zero eigenvalue and, writing g_B(z)=z h_B(z^2), the positive zeros of

    F(X)=d X-2-X sum_B h_B(X)

are squares of reduced positive odd-over-odd rationals. The zeros strictly interlace the s distinct positive squared branch poles p_i:

    0 < X_1 < p_1 < X_2 < ... < p_s < X_{s+1}=1.

The primitive positive-leading common denominator D_*(X) has degree s and D_*(1)=1. The integer polynomial P=F D_* has leading coefficient d times that of D_*, constant -2 D_*(0), and P'(1)=m. It factors as

    P(X) = 2 l (X-1) product_{j=1}^s (v_j^2 X-u_j^2)
    m = 2 l product_{j=1}^s (v_j^2-u_j^2),

where l>=1 is an integer and the pairs u_j/v_j are distinct reduced positive odd fractions less than one. Thus 2*8^s divides m. A57 proves m>=256 for s>=2 and m>=6144 for s>=3, and s=1 is exactly the homogeneous family. We reconstruct the extra structure needed for s=2 below; the graph/spectral bridge is analytic, not claimed fully formal in Lean.

## 2. Grounded subtree pole recursion

For a rooted grounded tree B with n children at the root, root degree n+1, the Schur complement gives

    g_B(z) = 1 / ((n+1)z - sum_C g_C(z)),

where C ranges over grounded child subtrees. Each g_C(z)=w_C/z+z sum_j a_Cj/(X-q_Cj), X=z^2, with w_C>=0 and all a_Cj>0, 0<q_Cj<1. Set W=sum w_C and collect the distinct q_j and positive A_j=sum a_Cj. Then

    g_B(z)=z/G(X),  G(X)=(n+1)X-W-sum_j A_j X/(X-q_j).

G is strictly increasing on each interval of continuity (derivative n+1+sum A_j q_j/(X-q_j)^2). G(0)=-W; G(1)=1. The limits at each q_j from left/right are +infinity/-infinity, respectively. If W>0, there is exactly one positive root before q_1, exactly one in each gap, and exactly one after the last q_j but before 1. There is no root-supported zero eigenvalue. If W=0, G has a simple zero at 0, the first interval has no positive root, and the root has a positive zero atom plus exactly as many positive squared poles as the number of distinct child positive squared poles. These counts also hold for an empty child pole set (linear G). No root of G is canceled at positive X, and the q_j themselves are not poles of g_B.

Consequences when the union of child positive squared poles consists of just one q:
- A child with no positive root-supported pole must be a leaf: a nonleaf has R_B e_root nonzero, contradicting support {0}.
- A zero-free child having exactly one positive squared pole is a rooted star with L-1 leaves, L>=2, q=(L-1)/L. In fact the recursion requires its children all have positive zero atoms and no positive poles, hence all are leaves.
- A child having a positive zero atom and exactly one positive squared pole has W=0 and exactly one distinct child positive squared pole. All its own children are zero-free and must be stars of the same size t=r+1, t>=2. If there are j>=1 such children, its resolvent is

      g_C(z) = (t X-(t-1)) / (z (L X-(L-1))),
      L=(j+1)t.

  Its positive squared pole is again q=(L-1)/L, zero atom (t-1)/(L-1), and vertex count L-t+1.

Since q determines L, these three types can be encoded by a positive divisor t of one common L: t=1 is the L-vertex star, t=L is the leaf, and 1<t<L is a root with L/t-1 children, each a star on t vertices. For all three cases size is L-t+1 and zero atom (t-1)/(L-1). The positive pole q is present unless the type is a leaf.

## 3. Complete s=2 arithmetic parametrization

Choose two distinct reduced positive odd fractions u/v < w/x < 1 and a positive integer l. Put

    m=2 l (v^2-u^2)(x^2-w^2),
    H=2 l v^2 x^2, D=l u^2 w^2.

Choose an integer d>=3 dividing H, set A=H/d, k=d-2 and

    Q(X)=A X^2-(A+D-1)X+D.

Require Q(u^2/v^2)>0 and Q(w^2/x^2)<0. Together with Q(1)=1 these inequalities force distinct positive poles p1,p2, one strictly between the two support squares and one strictly between the larger support square and 1. The coefficient identities follow from P(0)=-2D_*(0), P'(1)=m, D_*(1)=1, and leading coefficient comparison; thus for any actual s=2 tree D_*=Q.

Each grounded branch must be one of the following.

**Star branch.** A rooted star on L_i>=2 vertices is possible exactly when Q factors as

    Q=(L_1 X-(L_1-1))(L_2 X-(L_2-1)),
    L_1,L_2>=2, L_1 != L_2.

Indeed, the star denominator is primitive, so divides the primitive integer Q; the quotient is integer linear with positive leading coefficient and value 1 at 1. Its zero is in (0,1), hence the quotient has the displayed form with L_other>=2. A star of size L_i has numerator L_other X-(L_other-1) over Q; associate ell=L_other to it. Its size is A-D+1-ell.

**Double-pole branch.** A branch with both positive squared poles has W>0 and exactly one distinct child positive squared pole by Section 2. Choose L>=2 dividing A, write n=A/L-1 and require n>=1. Choose a multiset of n positive divisors t_i of L such that

    D=sum_i(t_i-1),  0<D<n(L-1).

Build the n children using the three types above. By the strict inequalities, there is at least one child with positive zero atom and at least one child with the positive pole q=(L-1)/L. Summing child zero weights gives W=D/(L-1). The root resolvent recursion, multiplied through by L X-(L-1), yields

    h_B(X) = (L X-(L-1))/(L(n+1)X^2-(L(n+1)+D-1)X+D).

For detail, the denominator has leading L(n+1), constant (L-1)W=D, and value 1 at 1 by the grounded equation. The numerator and denominator have no common root since the child pole q has positive aggregate weight; both are primitive since their values at 1 are 1. Therefore this is already the normalized reduced denominator, and for a double-pole branch it must equal Q. Conversely the stated integer data construct exactly such a branch. Associate ell=L. Its size is 1+sum_i(L-t_i+1)=A-D+1-L.

Take k such branches (any mixture) and require that both positive poles of Q occur in their union, and

    m=2+k(A-D+1)-sum_B ell_B.                    (1)

These data are **necessary and sufficient**. Necessity follows from the pole recursion, coefficient identities and order counting. For sufficiency, construct c with the two leaf children and the chosen branches. Q is their actual common denominator by the union condition. P=FQ has degree three, leading dA=H, constant -2D, root 1, and derivative m there (grounded derivative identity of Section 1). The polynomial 2l(X-1)(v^2 X-u^2)(x^2 X-w^2) has exactly the same four conditions. Their difference has degree at most two, is zero at 0, and has a double zero at 1, so it is identically zero. Thus the positive supported eigenvalues are precisely 1,u/v,w/x and PST follows from the phase criterion. The smallest positive time is pi times the least common multiple of the two odd denominators.

## 4. Exact exclusion of orders below 513

A nonhomogeneous PST tree has s>=2. If m<512, the A57 bounds force s=2 and m=256 or 384. Each positive odd gap v^2-u^2 is a positive multiple of 8. Gap 8 occurs only for 1/3, and gap 16 only for 3/5. Distinct fractions cannot both have gap 8; if both gaps are at least 16, m>=512. Consequently l=1 and the unordered pair of gaps is either (8,16) or (8,24). Since (v-u)(v+u)=24 with positive even factors and v>u>0 odd, the gap-24 possibilities are only 1/5 and 5/7.

Thus exactly three support cases are possible. Enumerate divisors d of H with 3<=d<=2+(m-2)/2 (all k zero-free branches have at least two vertices) satisfying the two exact sign tests of Section 3. The following table is complete, using integer evaluations Q(u^2/v^2)*v^4 and Q(w^2/x^2)*x^4. In the last column S=2+k(A-D+1)-m is the necessary sum of the ell_B.

|m|support fractions|H|D|d|A|k|S|
|---:|---|---:|---:|---:|---:|---:|---:|
|256|1/3, 3/5|450|9|6|75|4|14|
|256|1/3, 3/5|450|9|9|50|7|40|
|256|1/3, 3/5|450|9|10|45|8|42|
|256|1/3, 3/5|450|9|15|30|13|32|
|384|1/5, 1/3|450|1|18|25|16|18|
|384|1/5, 1/3|450|1|25|18|23|32|
|384|1/5, 1/3|450|1|30|15|28|38|
|384|1/3, 5/7|882|25|6|147|4|110|
|384|1/3, 5/7|882|25|7|126|5|128|
|384|1/3, 5/7|882|25|9|98|7|136|
|384|1/3, 5/7|882|25|14|63|12|86|

None of the eleven (A,D) pairs admits integers L1,L2>=2 with L1 != L2, product A and (L1-1)(L2-1)=D. This follows by checking divisors 2<=L1<=A/2, or by the discriminant of Y^2-(A-D+1)Y+A. The Lean certificate checks the full finite list. No star branches are possible. Thus each ell=L must be an even positive proper divisor of A: D is odd, but if L is odd every positive divisor t_i is odd, and sum(t_i-1) is even. Also L>=2 and 2L<=A (since n>=1). Immediately all odd A cases fail. In the middle support case, S<2k in every row, contradicting L>=2. The remaining even cases are:

- A=50: L in {2,10}, hence S=40 must be congruent to 2k=14 modulo 8, impossible.
- A=30: L in {2,6,10}, hence S=32 must be congruent to 2k=26 modulo 4, impossible.
- A=126: L in {2,6,14,18,42}, hence S=128 must be congruent to 2k=10 modulo 4, impossible.
- A=98: L in {2,14}, hence S=136<=14k=98, impossible.

This excludes every m<512 without enumerating trees. The finite arithmetic table, divisibility, gap-24 classification, parity reduction, sum congruences, and final rejections are independently checked by the Lean kernel file [PSTTwoPoleMin13.lean](../sims/PSTTwoPoleMin13.lean), blob 1e483768f4b3dd323b878e6814ac25fe471ac6bc, 29 printed theorem declarations, all standard axioms only, Lean 4.36.0-rc2 with warnings-as-errors. The underlying spectral/graph reduction and the completeness of the branch parametrization are analytic. The earlier PSTReview13.lean certifies gap 8 and 16 classifications and the A57 arithmetic.

## 5. Two sharp constructions

All stars mentioned below are rooted at their center; a star on t vertices has t-1 leaves.

**Eccentricity 3.** Start with c and designated leaves a,b. Attach ten branches of type L=4, each a root with six leaf children and eight stars on four vertices. Attach three branches of type L=3, each a root with nine leaf children and ten stars on three vertices. Then d=15, A=60, D=18, sizes 39 and 40, order 3+10*39+3*40=513. Their common denominator is Q=60 X^2-77 X+18, numerators 4X-3 and 3X-2. Hence

    P=(15X-2)Q-X(49X-36)=4(X-1)(9X-1)(25X-9).

**Eccentricity 4.** Start with c and designated leaves. Attach two branches of type L=10, each a root with two leaf children and six stars on ten vertices. Attach six branches of type L=9, each a root with nine children, every child a rooted tree whose root has two children each a star on three vertices (divisor t=3). Then d=10, A=90, D=18, sizes 63 and 64, order 3+2*63+6*64=513. Their common denominator is Q=90 X^2-107 X+18, numerators 10X-9 and 9X-8. Hence

    P=(10X-2)Q-X(74X-66)=4(X-1)(9X-1)(25X-9).

The branch constructions meet the strict deficit inequalities and both have both poles. The polynomial identities can also be checked by direct multiplication and are kernel-checked, as are the vertex counts and parameter equations. Thus beta has support exactly +/-1, +/-1/3, +/-3/5; the antisymmetric leaf vector has R eigenvalue 0. Transfer is at the odd multiples of 15 pi, and no earlier positive time meets both odd-denominator conditions. The second construction attains center eccentricity four; no homogeneous tree can have center eccentricity above two.

This proves all three sharp minimum-order claims. Neither claim is a uniqueness assertion about the 513-vertex minimizers.

## 6. Further directions and limitations

This is a new complete mathematical companion result conditional only on the already reconstructed A57 spectral reduction and Polli endpoint theorem. It does not settle the classification for s>=3 or determine the smallest heterogeneous radius-two tree. External literature priority (especially Polli's further examples, which were not directly retrievable in full) and independent review remain open; no new original-problem count. The s=2 parametrization makes exhaustive searches finite for a specified edge bound without general tree enumeration.
