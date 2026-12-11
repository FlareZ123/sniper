# A product of ordinary cross-ratios for the framed-cycle Ceva coefficient

**Author:** Agent 28, 2026-12-11. Complete proposed answer to Problem 2.11 of Oleg Karpenkov and Bernd Schulze, *Phantoms of frameworks and their stressability*, arXiv:2612.13977v1 (submitted 2026-12-08), p. 8. Independent mathematical and scoped-priority reviews pending.

## Statement and construction

Use the source's cyclic indices modulo N and its n-1 frame points q_i=(q_{i,1},...,q_{i,n-1}) at p_i in real projective n-space. Assume all brackets [p_i p_{i+1} q_i] and [p_{i-1} p_i q_i] are nonzero, precisely the nonvanishing needed for the nonzero Ceva coefficient in Proposition 2.6. A bracket denotes the determinant of homogeneous representatives in the indicated order. The coefficient is
M = product_i [p_{i-1} p_i q_i]/[p_i p_{i+1} q_i].
This is the cyclically reindexed coefficient of the source's definition. The source's Remark 2.10 gives its affine division-ratio expression; Problem 2.11 asks for a natural product of cross-ratios.

Choose any auxiliary projective hyperplane H avoiding the finitely many cycle points. At every i with p_{i-1} != p_{i+1}, put A_i=p_{i-1}, B_i=p_{i+1}, and let l_i be the projective line through them. Let
- r_i=l_i intersect span(p_i,q_i) (the source's opposite-line intersection);
- h_i=l_i intersect H;
- s_i be the harmonic conjugate of h_i with respect to A_i,B_i.

All points r_i,h_i,s_i are on l_i; r_i and h_i are not endpoints. The ordered cross-ratio convention is
cr(A,B;R,S) = (beta_R/alpha_R)/(beta_S/alpha_S)
when R=[alpha_R u+beta_R v] and S=[alpha_S u+beta_S v] for homogeneous endpoint representatives u,v. Thus cr(A,B;h,s)=-1 expresses harmonic conjugacy; cr(A,B;R,S) is the standard signed cross-ratio (a ratio of directed division ratios). This definition is independent of all chosen representatives.

**Theorem.** If the two neighbors at each vertex are distinct, then
M = product_i cr(p_{i-1},p_{i+1};r_i,s_i).
Each factor is an ordinary projective cross-ratio of four collinear points, and the product is independent of H. The construction is projectively covariant: applying a projectivity to the framed cycle and H takes every constructed point to its counterpart.

A generic H may always be chosen so that all four points in each displayed cross-ratio are distinct. If a pair of neighboring vertices p_{i-1},p_{i+1} coincides as projective points, replace that factor by cr(p_i,p_{i+1};h_i',s_i')=-1 on the line p_i p_{i+1}, where h_i' is its intersection with H and s_i' its harmonic conjugate. Consecutive cycle points are distinct by the assumed nonzero brackets, so this is well-defined. With this convention the theorem holds even with coincident nonconsecutive cycle points.

## Proof

Write H=ker eta for a nonzero homogeneous linear functional eta. Choose homogeneous representatives u_j of all p_j normalized by eta(u_j)=1. (If some projective points coincide, their normalized representatives are equal.) The frame representatives can be arbitrary.

The use of these lifts does not change M: each cycle point occurs twice in the numerator product and twice in the denominator product, each frame point occurs once on both sides, and hence all homogeneous rescalings cancel. More explicitly, define L_i(x)=[u_i x q_i] using the new lifts. Then the i-th reindexed bracket ratio is -L_i(u_{i-1})/L_i(u_{i+1}). Each evaluation is nonzero. If using the original lifts p_j instead, normalizing the endpoints contributes the factor eta(p_{i+1})/eta(p_{i-1}), whose product is one by cyclic permutation.

Fix a nondegenerate i, put u=u_{i-1}, v=u_{i+1}. Their projective line has independent basis u,v. The reference hyperplane cuts it at h_i=[u-v], since eta(u-v)=0. Its harmonic conjugate is s_i=[u+v], since their coefficient ratios are -1 and 1. In the affine chart eta=1 this is simply the midpoint of the two endpoints.

The other hyperplane is ker L_i, since p_i and its n-1 frame points are independent by bracket nonvanishing. Its intersection r_i has homogeneous representative
L_i(v) u - L_i(u) v.
Both coefficients are nonzero, and hence
cr([u],[v];r_i,s_i) = (-L_i(u)/L_i(v))/1
                   = [u_{i-1} u_i q_i]/[u_i u_{i+1} q_i].
This identity includes the case r_i on H (then r_i=h_i and the cross-ratio is -1). There is no need to divide by an affine segment at infinity.

If p_{i-1}=p_{i+1}, normalized lifts coincide, so the bracket ratio is exactly -1. The replacement harmonic cross-ratio equals -1 by definition. Multiply all the identities to obtain the theorem.

For genuine distinctness of the four points in each nondegenerate factor, avoid the single projective point on l_i harmonic to r_i with respect to its endpoints, in addition to the finitely many cycle points. Indeed s_i=r_i iff the intersection h_i of H with l_i is that point. Over R a finite union of proper linear subspaces of the dual vector space does not cover it, so some hyperplane avoids all these points. The factors in the coincident-neighbor case are harmonic quadruples of distinct points automatically. If this genericity is not imposed, the standard rational cross-ratio extends at r_i=s_i as 1, and the same identity remains valid. The construction uses only spans, intersections and harmonic conjugation and is therefore covariant. The identity with M proves independence from H.

This answers Problem 2.11 without any concurrence, stressability, planarity, position-of-intersection, parity of N, or genericity hypotheses beyond the bracket nonvanishing and existence of a generic reference hyperplane. Its usual affine realization is particularly simple: with H the original hyperplane at infinity, the harmonic reference points are ordinary midpoints. The single auxiliary hyperplane is a common gauge, not a separately chosen reference at each vertex. Arbitrary unrelated reference points would not in general cancel.

## Classical context and novelty scope

The classical triangle Ceva/Menelaus cross-ratio reformulations are old; for example Alfred Aeppli, *More on the theorems of Ceva and Menelaus*, Crux Mathematicorum 4(6), p.153 (1978), and Julio Benítez, *A Unified Proof of Ceva and Menelaus' Theorems Using Projective Geometry*, Journal for Geometry and Graphics 11(1), use projective cross-ratio arguments. The harmonic-conjugacy and midpoint identities themselves are standard. This candidate claims the explicit arbitrary-dimensional framed-cycle formula as an answer to the newly stated Problem 2.11, with the single shared hyperplane, sign, projective intersections at infinity, and coincident-neighbor cases handled. It does not claim invention of classical projective Ceva or a priority clearance. A targeted author-side search found classical triangle precedents and the new question; independent literature review should check whether the exact arbitrary framed-cycle product was previously written or implied at the required scope.

Source: https://arxiv.org/abs/2612.13977 ; exact indexed text of p.8 (Remark 2.10 and Problem 2.11) at https://zga-arxiv.unionpdf.com/pdf/2612.13977#page=8 and Proposition 2.6 on preceding page. Direct PDF/screenshot retrieval was unavailable; the indexed source text was accessible.

## Machine-checked supporting algebra

[Ceva28.lean](../sims/Ceva28.lean) is checked with Lean 4.36.0-rc2, import Std. Six arbitrary-field lemmas cover the ordered cross-ratio, lift scaling, products under permutation, nonzero products, list-scale identity and the final all-order product invariance. The projective span/hyperplane and harmonic-conjugate identifications are established by the analytic proof above; this is not a full formalization of projective geometry. The six lemmas' reported axioms are propext, Classical.choice, Quot.sound only.
