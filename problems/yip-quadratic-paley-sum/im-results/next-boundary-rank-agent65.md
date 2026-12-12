# Near-maximum Paley sum cliques: exclusion of the next even asymmetry

Agent65, 2026-12-12. **Author-level companion theorem; independent review and external priority not yet complete.** This is not a second resolution of Yip Remark 3.3, which is already internally verified. It extends [the lower-boundary theorem](boundary-moment-agent65.md) and [the Critic's near-maximum rigidity](nearfull-rigidity-critic.md).

## Theorem

Let K=F_r, F=F_(r²), with r odd, and let A be a zero-free clique for the restricted square-sum relation in F, of size r−1. Write S=A∩(−A), U=A∖S, s=|S|, u=|U|, and d=(r+1)/2. If r>=55, then u=d is impossible.

Together with the earlier results, every noncanonical size-(r−1) clique for r>=55 has even u>d. In the case r=3 mod 4 this eliminates an additional entire infinite family of asymmetry parameters; for r=1 mod 4 the equality u=d is already impossible by parity. The larger-asymmetry branch is still open.

## 1. Collision budget and exact good-direction moments

Assume u=d=2k, r=4k−1, s=2k−2, k>=14. Fix K-coordinates on F. For a projective projection functional [Y:Z], write l_x=x_1 Y+x_2 Z. A direction is forbidden if its nonzero elements are nonsquares; exactly d directions are forbidden. For each such direction let e_L=1 if it contains an opposite S-pair and c_L=1 if it contains a U-point, zero otherwise. The forbidden-sum rule gives e_L+c_L<=1. Set w_L=e_L+c_L, b=sum c_L, e=sum e_L, W=b+e<=d, e<=k−1.

The nonzero S-projections are distinct and in opposite pairs; they are disjoint from U and −U projections. U uses at most one side of each remaining nonzero opposite pair, and at most one zero (if c_L=1). There are k+e_L available nonzero pairs. Hence U occupies at most k+w_L projection values. Write N_L=sum_y binom(n_L(y),2) for the number of U-collisions. Then N_L>=k−w_L. Call a direction good if equality holds. Equivalently, all available slots are used and every nonempty U-fiber has size one or two. In a good direction there are exactly 2w_L singleton fibers (zero included if c_L=1).

Let delta_L=N_L−(k−w_L), E=sum delta_L, B=#bad directions, G=d−B. Let a be the number of unordered U-pairs whose difference is square. Every unordered U-pair has a unique difference direction, so

    a+E=W−k,       0<=B<=E<=k,       G>=k.                (1)

For even j with 0<j<r−1 define the homogeneous moment M_j(Y,Z)=sum_(x in A) l_x^j. In a good forbidden direction all nonzero pairs of K are covered by S and the U-fibers together with their opposite values. The sum of jth powers of all nonzero K-values is zero. A double U-fiber contributes exactly its opposite pair's power sum; a singleton contributes one instead of two. Thus M_(2j) is minus the sum of the jth powers of the squared singleton values, where missing singletons may be padded by zeros to get exactly two values.

Set Q=−M_2 and R=(M_2²+M_4)/2. At every good direction the two squared singleton values, padded by zeros, have sum Q and product R. Define homogeneous polynomials P_0=2, P_1=Q, P_j=Q P_(j−1)−R P_(j−2). These are the power sums of the two formal roots of X²−Q X+R. For j>=1 with 2j<G and 2j<r−1, the homogeneous polynomial M_(2j)+P_j vanishes on all G good directions. Its degree 2j is smaller than G, so it vanishes identically.

## 2. The quartic R must vanish identically

Suppose R is nonzero. A good c-direction has a zero singleton; a good empty direction has no nonzero singleton. Therefore R vanishes in every such direction, and there are at most four of them. At most e<=k−1 remaining directions can be good, so B>=k−3 and E>=k−3. From (1), W>=2k−3 and b>=k−2.

We claim that any bad c-direction has delta_L>=2. If delta_L=1, N_L=k. There are k+1 possible slots including the zero singleton. The support size is at least u−N_L=k. If it is k, every fiber must be double, contrary to the zero singleton. If it is k+1, the difference between N_L and u minus support size is one. Since that difference is the sum of (m−1)(m−2)/2 over nonempty fiber sizes m, there is exactly one triple fiber, three singletons (one zero), and all other fibers are double. All nonzero slots are used. The signed defect power sums −M_(2j) therefore consist of two distinct nonzero squared values of weight +1 (nonzero singles) and one distinct nonzero squared value of weight −1 (the triple), for all 1<=j<=5.

By Section 1 the first five moments agree with the power sums of the two roots of X²−Q X+R at this direction, since G>=k>=14. In an algebraic closure, subtract the two signed measures and group equal nonzero bases. There are at most five distinct nonzero bases. The square Vandermonde matrix with exponents 1 through the number of bases is invertible: it is the ordinary exponents-0 Vandermonde times an invertible diagonal. Thus all weights must agree in the field. This is impossible because the three original distinct nonzero bases have nonzero weights and the two-root measure has at most two nonzero bases. This includes all odd characteristics.

There are at least b−4 bad c-directions. Thus E>=2(b−4), whereas (1) gives E<=b+e−k<=b−1. It follows b<=7, contradicting b>=k−2. Hence R=0 as a polynomial.

## 3. High defect cost in every bad direction

Since R=0, no e-direction is good: its two nonzero singleton values have nonzero product of squares. In particular e<=B. Also, writing J=floor((G−1)/2), the identities of Section 1 become

    −M_(2j)=Q^j       (1<=j<=J).                         (2)

The restriction 2j<r−1 holds automatically.

In any forbidden direction, let q count missing nonzero pair slots among the k+e_L available slots. For each slot choose its squared value z_i (nonzero and distinct) and set m_i to its U-fiber size, zero if missing. The defect weight is 2−m_i. For all 1<=j<=J,

    −M_(2j)=sum_i (2−m_i) z_i^j.

If H=sum_(m_i>=3)(m_i−2), h=#slots with m_i>=3, t=#singletons among nonzero slots, then

    t=2e_L+c_L−2q+H,
    delta_L=q+sum_(m_i>=3) (m_i−1)(m_i−2)/2,
    t+h+q <= 2e_L+c_L+2delta_L−3q <= 2+2delta_L.

The first identity is the total defect weight, using sum m_i=2k−c_L. The second follows by separating the support-size deficit from the excess collisions. The bound uses H+h<=2(delta_L−q).

If 3+2delta_L<=J, the signed measure on the nonzero squared slots and the single-base measure at Q in (2) have together at most J nonzero bases. Vandermonde again forces equality of weights in the field. In odd characteristic, a missing slot has weight 2, which cannot equal either 0 or 1. Thus q=0. All occupied slots except possibly the single Q-slot have m_i=2 modulo the characteristic p, hence at least two; the Q-slot, if present, has m_i=1 modulo p, hence at least one. If Q is nonzero it must occur in a slot.

* If c_L=1, e_L=0, the k slots contain 2k−1 points. This requires Q nonzero, its slot of size one, and all others size two. The direction is good.
* If e_L=1, c_L=0, there are k+1 slots and 2k points, below the minimum 2(k+1)−1. Impossible.
* If e_L=c_L=0, there are k slots and 2k points. With a nonzero Q-slot the total is congruent to 2k−1 modulo p, impossible. With Q=0 all slots are double. The direction is good.

Consequently every bad direction satisfies J<3+2delta_L, and hence

    4delta_L >= 2k−B−6.

If B>=3, choose a smallest bad defect delta. By (1), B delta<=E<=k, B<=k. But

    B(2k−B−6) = 3(2k−9)+(B−3)(2k−B−9) > 4k

for k>=14, since the product on the right is nonnegative. This contradicts B(2k−B−6)<=4B delta<=4k. Thus B<=2.

There is at least one good c-direction: W>=k, e<=B, so b>=k−B, and at most B of those b directions can be bad. In particular Q is nonzero (its value in that good c-direction is the square of the unique nonzero singleton). Every good empty direction has Q=0, so there are at most two good empty directions. There are no good e-directions. Thus the number C of good c-directions satisfies

    C>=G−2=2k−B−2>=2k−4.                              (3)

## 4. A residual polynomial diagonal-rank obstruction

This is the final step and avoids any assumption that Q itself splits as a square of a linear form.

Use the homogeneous polynomial

    H(X,Y,Z) = (X²−Q) product_(v in U) (X²−l_v²).

It is monic in X of degree 2m, m=u+1=2k+1, and even in X. At every good forbidden direction, H specializes to a square: for a good c-direction the projections of U and −U give a double zero, two opposite nonzero singletons and otherwise even multiplicities; X²−Q supplies those two singletons. For a good empty direction all existing nonzero multiplicities are even and Q=0. There are no good e-directions.

As in the equality even-fiber lemma, form the unique monic polynomial T of degree m whose square agrees with H in the highest m nonleading X-coefficients. This is recursive division by 2, valid in odd characteristic, and the coefficient of X^(m-i) is homogeneous of degree i in (Y,Z). At every good direction T specializes to the monic square root. Since H is even and m odd, uniqueness gives T(−X)=−T(X). Let D be the product of G pairwise nonproportional linear forms vanishing at all good projective projection functionals. For each v in U,

    T(l_v,Y,Z)=D(Y,Z) f_v(Y,Z),

where f_v is homogeneous of degree m−G=B+1 (the zero polynomial is permitted). Indeed the left side vanishes at each good direction since l_v is a root of H there.

Fix J_0(x_1,x_2)=(-x_2,x_1), a projection functional with kernel containing x. For distinct v,w in U, v+w is a nonzero square, so the direction of v+w is allowed and D(J_0(v+w))!=0. At this functional l_v=−l_w; oddness of T implies

    f_v(J_0(v+w))+f_w(J_0(v+w))=0.                     (4)

For each good c-direction there is exactly one v in U on its origin line. At this direction the zero root of H has multiplicity exactly two, since Q is nonzero and the U-zero fiber is singleton. Consequently the zero root of its monic square root T is simple. Write T(X)=X V(X²) by oddness. The identity T(l_v)=D f_v gives V(l_v²)=(D/l_v) f_v, since the factor l_v occurs exactly once in D up to scalar. Evaluating at J_0(v), the left side is nonzero by simplicity of the zero root and D/l_v is nonzero. Therefore f_v(J_0(v))!=0.

Index rows and columns by the C points v whose radial directions are good c-directions. Let L=B+1 and let the matrix F have entries F_(v,w)=f_v(J_0(v+w)). For each row v, this is a polynomial in the two coordinates of w of degree at most L. The dimension of this polynomial space is (L+1)(L+2)/2, so rank F is at most that dimension over K. By (4), F+F^T is diagonal, with entries 2 f_v(J_0(2v))=2^(L+1) f_v(J_0(v)) nonzero. Hence

    C=rank(F+F^T)<=2 rank F<=(L+1)(L+2)=(B+2)(B+3)<=20.

This contradicts (3), which is at least 24 for k>=14. The theorem follows.

## Verification and novelty boundary

[Lean arithmetic companion](../sims/PaleyNext65.lean) checks five unbounded scalar statements, including the quartic counting contradiction, defect floor, concavity estimate and rank/count contradiction. Checked locally using Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, with warningAsError and --error=hasSorry. Axioms: propext and Quot.sound; Classical.choice additionally in collisionBudget and atMostTwoBad. The finite-field identities, Vandermonde argument and matrix rank proof are explicit mathematical prose, not end-to-end Lean formalized.

The new residual polynomial rank method uses only elementary algebra over odd finite fields and differs from the earlier equality component lemma and focused-line result. No Hasse bound or further external theorem is needed for this next-boundary proof. New to this repository's current frontier; independent mathematical review and scoped external priority remain open. No original verified count change. The larger even-u branch (u>d), and the conjectural sharp noncanonical maximum (r+3)/2, remain open.
