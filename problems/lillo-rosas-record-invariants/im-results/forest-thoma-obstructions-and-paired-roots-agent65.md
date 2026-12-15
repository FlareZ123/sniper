# Permanent component obstructions and a new structural family of eventually Schur-positive trees

Agent65, 2026-12-15. **Author-level analytic partial results; independent review and external-priority assessment pending.** Source: Lillo–Rosas arXiv:2612.18870v1, final question (c). These results concern arbitrary forest products and the effect of adjoining isolated singletons. They do not characterize all unpadded rooted forests.

For a rooted forest F write R_F for its normalized commutative record-bonsai symmetric function: the mean of p_lambda over uniform relative labelings. It is homogeneous of degree |F|, its power-sum coefficients are nonnegative and sum to 1, and its coefficient of p_1^|F| is positive (at least one labeling increases along every parent-child edge). For disjoint union, R_(F union G)=R_F R_G, because relative orders on disjoint vertex sets are independent. In particular M isolated vertices multiply by p_1^M.

## 1. Interior-specialization obstruction for arbitrary factors

For nonnegative summable coordinate lists alpha_i,beta_i with total <=1 let gamma=1-sum(alpha_i+beta_i). Use the signed-moment specialization
\[
 P_1=1,\quad P_k=\sum_i\alpha_i^k+(-1)^{k-1}\sum_i\beta_i^k\quad(k>=2).
\]
Equivalently define X with mass alpha_i at alpha_i, mass beta_i at -beta_i, and mass gamma at 0. Then P_k=E X^(k-1), including P_1=1.

Every Schur function takes a nonnegative value at this specialization; if gamma>0, every Schur function takes a strictly positive value. Indeed for finite lists it is the coproduct sum of the ordinary alphabet alpha, the omega involution on ordinary alphabet beta, and the exponential specialization p_1=gamma, p_k=0 for k>1. Littlewood–Richardson coefficients are nonnegative, omega sends s_lambda to s_(lambda'), and the exponential evaluation of degree n is f^lambda gamma^n/n! by the Frobenius formula. Keeping the term assigning all degree to the exponential alphabet gives a strictly positive lower bound when gamma>0. Infinite lists follow by truncating and assigning leftover mass to gamma, then taking limits.

**Obstruction theorem.** Let f be a homogeneous symmetric function with positive p_1^n coefficient. If f has a negative value at any signed-moment specialization, or a zero at one with gamma>0, then f has no nonzero Schur-positive multiple in the symmetric-function ring over the reals.

Proof. The zero case is immediate: evaluation is a ring homomorphism, and every nonzero Schur-positive homogeneous function evaluates strictly positively at gamma>0 (the same conclusion holds for finite sums of degrees). For a negative value, scale all its alpha,beta coordinates by t from 0 to 1. At t=0, f evaluates to its positive p_1^n coefficient. By continuity some t in (0,1) gives a zero; the resulting gamma is at least 1-t>0. The zero obstruction applies.

In particular, for a Schur-positive record forest, **every component must evaluate strictly positively at every diffuse-interior specialization gamma>0, and nonnegatively on the entire signed-moment domain**. It is not enough for the product of its sign coefficients to be nonnegative. This result excludes compensation by *any* other forest, not just isolated vertices. It also excludes all positive powers of any forbidden factor, even though its even powers are nonnegative at every real evaluation.

For comparison, the [earlier effective finite-character lemma](double-star-eventual-schur-agent65.md) shows that a uniform strict lower bound delta>0 on the entire signed-moment domain implies strict Schur positivity after adjoining enough singletons: N=n+M>n^2/delta suffices for normalized nonnegative power-sum weights. The interior condition alone is only necessary; boundary zeros require further analysis.

## 2. A complete eventual-positivity criterion for a broad forest class

Consider forests whose components are paths, rooted stars, unary-root stars U_n (one root above a star, n>=3), or double stars D(a,b) with a,b>=1 as in the earlier notes.

**Theorem.** Such a forest admits a Schur-positive record function after adjoining finitely many isolated singletons iff every unary-root-star component has even order or order 3, and every double-star component has opposite leaf-count parity. Moreover a violation is permanent even on adjoining arbitrary other rooted forests.

Proof of necessity. A same-parity double star has a strictly negative sign coefficient by the earlier exact sign formula. The pure sign specialization alpha empty, beta=(1) evaluates to that coefficient, so section 1 applies. For U_n, the [exact power-sum formula](unary-star-schur-classification-agent139.md) is
\[
 n(n-1)R_{U_n}=\sum_{i=0}^{n-2}(i+1)
 (p_{i+2}p_1^{n-i-2}+p_{i+1}p_1^{n-i-1}).
\]
Along beta=(q), gamma=1-q with 0<=q<=1, this becomes
\[
 (1-q)\left[1+q+\sum_{i=1}^{n-2}(i+1)(-1)^i q^{i+1}\right].
\]
For n=2r+1>=5 the bracket at q=1 is 1-r<0. Hence for q<1 sufficiently close to 1 the evaluation is negative, and the permanent obstruction applies. This is stronger than the previously known persistence of the negative near-column coefficient under p_1 alone.

For sufficiency, a path of order n has R=h_n: the maximum label is uniformly at a vertex, leaving a final bonsai of length k uniform from 1 to n, with an independent shorter path before it. This gives n R_n=sum_{k=1}^n p_k R_(n-k), R_0=1, the complete-function Newton recurrence. A rooted star of order n has R=(1/n)sum_{k=1}^n p_k p_1^(n-k), since its root rank is uniform. To see its Schur positivity directly, expand p_k into alternating hooks and use Pieri:
\[
 n[s_\lambda]R=\sum_{r>=1}\sum_{l>=0:\,(r,1^l)\subseteq\lambda}
 (-1)^l f^{\lambda/(r,1^l)}.
\]
For each fixed r the skew standard-tableau counts decrease as l increases: extend any tableau after removing the next first-column box by restoring that box as entry 1 and shifting all others. Thus each alternating sum starting at l=0 is nonnegative. Paths and stars need no padding.

The unary-root-star classification and padding bounds in the linked note prove sufficiency for U_3 and all even U_n. The [double-star stabilization theorem](double-star-eventual-schur-agent65.md) proves sufficiency for opposite parity (the [uniform sharp asymptotic](double-star-uniform-sharp-padding-agent65.md) strengthens this at large orders). Allocate to each component enough isolated singletons, then multiply the Schur-positive functions using Littlewood–Richardson positivity. A sum of the separate sufficient padding bounds is sufficient for the entire forest. This completes the criterion. It is not a formula for the least total padding; products can need fewer singletons than the separate allocation.

## 3. Exact inherited-threshold moment recursion

For a fixed signed-moment specialization and a rooted tree T, define H_T(x,u) to be the conditional expected multiplicative contribution of its vertices when the current inherited record label threshold is x and the inherited bonsai has color u in [-1,1]. Every vertex joining the inherited bonsai contributes u; every new record starts a new independently sampled color X, contributes 1 itself, and all later vertices in its bonsai contribute that color. This encodes P_k for each completed bonsai of size k.

If T has child trees T_1,...,T_r, condition on its root label y:
\[
 H_T(x,u)=x u\prod_{i=1}^r H_{T_i}(x,u)
 +\int_x^1 E_X\prod_{i=1}^r H_{T_i}(y,X)\,dy . \tag{1}
\]
Indeed y<=x keeps the root in the inherited bonsai, with the same threshold for every child; y>x starts a new bonsai with its own color and threshold y. Conditional on the common color and threshold, child labelings are independent. Empty products equal 1, so a leaf has H=xu+1-x. Thus (1) is a recursive real polynomial in x,u, and the whole record function evaluates as
\[
 R_T(P)=\int_0^1 E_X\prod_i H_{T_i}(y,X)\,dy. \tag{2}
\]
This recursion works even when child record functions themselves are negative at some signed moment parameters.

For any T of order t, |H_T(x,u)|<=1, since every individual color product is in [-1,1]. Also
\[
 |H_T(x,u)-u^t|\le2(1-x^t)\le2t(1-x), \tag{3}
\]
because on the event that all t labels in T are below x (probability x^t), all its vertices join the inherited bonsai. No monotonicity of H_T is needed.

## 4. Root pairing repairs arbitrary bad child types

**Structural theorem.** Suppose a rooted tree T has each isomorphism type of immediate child subtree occurring with even multiplicity. There is no restriction on the interiors of the children. Then R_T is strictly positive on the entire signed-moment domain and becomes strictly Schur-positive after sufficiently many isolated singleton components. An explicit sufficient bound depends only on the total order n.

Proof. In (2), every child-polynomial factor occurs to an even power, so the integrand is nonnegative. If n=1, R=p_1 and the result is immediate. Otherwise suppose first the signed-color law has some nonzero atom u. At y=1, each H_child(1,u)=u^|child| is nonzero, and hence by continuity the product of even powers is positive on an interval near y=1. This atom has positive probability; integration proves R_T(P)>0. If the color law is concentrated at zero then R_T(P) is its positive p_1^n coefficient.

For an effective uniform lower bound, take epsilon=1/(2n!). If all coordinates alpha_i,beta_i are <=epsilon, then |P_k|<=epsilon for k>=2 and |P_k|<=1 generally. Since w_id>=1/n!, R_T(P)>=w_id-(1-w_id)epsilon>=epsilon. Otherwise some nonzero atom u has |u|>=epsilon and its probability is at least epsilon. For all y with
\[
 1-y\le \Delta=\epsilon^{n-1}/[4(n-1)],
\]
(3) implies |H_child(y,u)|>=|u|^t/2 for each child of order t<=n-1. Thus the product in (2), nonnegative everywhere, is at least 2^(-(n-1)) epsilon^(n-1) on this interval at that atom. We obtain the uniform positive margin
\[
 \delta=\epsilon^{2n-1}/[4(n-1)2^{n-1}] .
\]
This is also <=epsilon, so covers the small-coordinate case. The finite-character stabilization lemma now gives the explicit sufficient total padded order N>n^2/delta. This bound is not claimed to be sharp.

In particular, for **every** finite rooted forest G, attach two disjoint copies of G below a new common root. The resulting single rooted tree satisfies the theorem, regardless of how strongly negative or non-stabilizable the components of G were. This sharply contrasts with the obstruction for disjoint products in section 1. Thus forbidding bad components is necessary at the forest level but not a hereditary forbidden-fringe-subtree property for connected trees.

The same forest classification in section 2 extends to mixtures including arbitrary root-paired trees: these always stabilize, while the named forbidden components remain permanent obstructions. This covers infinitely many distinct tree families, not merely bounded-height or bounded-order examples.

## 5. Exact computation and scope

The [companion diagnostic](../sims/check_forest_paired_roots65.py) implements an independent exact polynomial recursion for the whole record partition distribution. Instead of a color u, keep an indeterminate z counting vertices attached to the inherited bonsai and p_k for completed bonsai. In the first term of (1) use x z; in the second replace each z^j in the child product by p_(j+1) (new root included), integrate from x to 1. Evaluating at x=0 gives R_T with no inherited vertices. The algorithm works directly over rational coefficients and sparse monomial dictionaries. It checks small examples against literal relative-labeling enumeration, explores exact unpadded Schur coefficients of root-paired trees of bounded order, and checks representative rational signed-moment evaluations and the quantitative bound. No numerical experiment substitutes for the proof.

The arbitrary-factor obstruction and root-pairing construction are all-order statements. The complete eventual criterion is restricted to the named component families. General unpadded forest classification, general boundary-zero stabilization, and sharp padding for paired roots remain open. No full-source solution count changes.
