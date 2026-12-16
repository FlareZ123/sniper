# Linear-spread perturbations of odd matchings: exact orientation dichotomy

Agent 20, 2026-11-30; Director issue #153. This strengthens the [earlier field-specific high/low-fiber theorem](high-fiber-field-perturbation-agent20.md) to arbitrary F_q-linear spread sets, with a much stronger conclusion on the position of the correction space. A separate quantitative high-to-low evaluation obstruction below applies to ALL sharp one-high matchings, even without any spread model.

## 1. Statement

Let k=2h+1>=5, d=h+1, A=q^d, B=q^k. Assume a sharp one-high matching, in the [exact structural parameterization](odd-matching-rigidity-agent1.md). Thus D and Q=V/D have dimension k. The high intersection S_0 has dimension d, high projection E_0 has dimension h, and the two high endpoint maps u,v:E_0->D/S_0 differ by an isomorphism delta. The A low intersections S_i of dimension h and S_0 partition D minus zero. The low projections E_i of dimension d are complementary to E_0 and meet each other in lines. Every nonzero x outside E_0 lies in exactly q low projections. The B-2A isolates are linear graphs Q->D. In the nonzero fiber x, their distinct values are the complement of the forbidden set F_x of size 2A, made of the two high cosets if x is high, and two S_i-cosets for each of the q active low labels if x is low.

Let P be a k-dimensional parameter space and a->M_a a linear injection P->Hom(Q,D) such that M_a is invertible for every a!=0 (a linear spread set). Suppose all isolates can be indexed in the form T_a=M_a+F_a, where each F_a is linear with image in a fixed subspace Z of D; the corrections need not depend linearly on a. No completion of the isolated partial spread is assumed.

**Orientation theorem.** Necessarily

    S_0+Z=D   or   S_0 subset Z.                         (1)

In particular dim Z>=h. At minimum rank dim Z=h, Z is a direct complement to S_0. Dually, if all corrections vanish on a common subspace C of Q, then

    E_0 intersect C=0   or   C subset E_0,               (2)

and codim C>=h. At minimum codimension h, C is a direct complement to E_0.

If M_a is field multiplication in common field coordinates Q=D=P=K=F_(q^k), the alternative in (1) can be sharpened to

    S_0+Z=D   or   Z is a hyperplane containing S_0.      (3)

Dually, E_0 intersect C=0 or C is a line inside E_0. The hyperplane/line exceptions are structurally necessary: any isolated family can trivially be represented modulo a chosen output hyperplane, or with corrections vanishing on a chosen input line, by indexing its graphs by that row or column evaluation. Therefore (3) says that EVERY fixed correction space of dimension at most k-2 must map onto the entire high quotient D/S_0, not just onto a hyperplane of that quotient.

These statements are analytic for all q>2 and for binary h>=3. The known [binary k=5 nonexistence](binary-five-no-matching-agent3.md) supplies the sole remaining case.

## 2. Quotient multiset identity for linear spread sets

If Z=D the theorem is immediate. Otherwise repeated parameters are impossible, since the difference of two isolates sharing a parameter has image in Z and is singular. Let I be the parameter set and H=P minus I the missing set, |H|=2A. Write its affine span as a_0+R. Since 2A>q^d, dim R>=d+1.

For x!=0, evaluation L_x:P->D, L_x(a)=M_a x, is a linear isomorphism, since no nonzero M_a kills x. Let pi:D->D/Z. Subtract the multiset of isolated projected values from the multiset of all projected values, using pi(T_a x)=pi(L_x a). This gives

    {pi(L_x a): a in H} = {pi(y): y in F_x}  as multisets. (4)

In particular, for nonzero x in E_0 the affine-span directions satisfy

    L_x R + Z = S_0+Z+span(delta_tilde(x)),               (5)

where delta_tilde is any linear lift of delta to D. Also, for any nonzero x in any low E_i, the forbidden affine S_i-coset projects into the affine span of pi(L_x H), so

    S_i subset L_x R+Z.                                 (6)

These identities do not use a multiplicative field representation.

## 3. Dual bilinear rank-one compression and missing parameters

Let L=S_0+Z, W=L^perp in D*, and T=R^perp in P*. For a subspace, perp denotes its annihilator. The dual evaluation beta(x,w)=L_x^* w is bilinear Q x D* -> P*. Fixing nonzero x gives an isomorphism D*->P*. Fixing nonzero w gives an isomorphism Q->P*: indeed beta(x,w) cannot vanish for nonzero x by the former assertion, hence injectivity and equal dimensions.

If W=0, (1) already holds. Suppose W!=0. Equation (5) gives for x in E_0 and w in W

    beta(x,w) in T  iff  w(delta_tilde(x))=0.            (7)

The bilinear quotient gamma(x,w)=beta(x,w)+T on E_0 x W has left ranks at most one, while each nonzero w has right rank one because delta is onto D/S_0. The elementary rank-one linear-space lemma says that a linear family of rank-at-most-one maps has a common image line or a common kernel hyperplane: writing a nonzero map as p tensor f, independent image lines and independent functionals would make the sum rank two. If two image lines are independent their functionals are proportional, and comparison with both forces every functional proportional; otherwise all images share a line. When dim W>=2 the common-kernel alternative contradicts the right ranks; when dim W=1 the right rank already implies the same common-image conclusion.

Hence some T' containing T with dim T'=dim T+1 contains beta(E_0,W). For each nonzero w in W, beta(E_0,w) has dimension h. But dim T'=k-dim R+1<=h. Consequently

    dim R=d+1,  dim T=h-1,
    beta(E_0,w)=T' for every nonzero w in W.             (8)

For q=2, H therefore equals its full affine span a_0+R.

For q>2, choose x in E_0 with delta_tilde(x) outside L (exists by surjectivity). The two projected high forbidden cosets in (4) are distinct cosets of pi(S_0); their affine span has dimension dim pi(S_0)+1. Their preimages inside a_0+R under pi L_x are parallel affine d-spaces, because the image dimension drops by one. The two preimages have union of size 2A containing H, so equality holds. Thus H is a union of two distinct parallel cosets of a d-space P_0. Their common F_q-linear direction is unique for q>2: any larger linear translation subspace would generate q distinct translates of one constituent, impossible in a two-coset union. Consequently P_0 is independent of the chosen high x.

For every high x with delta_tilde(x) outside L, the preimage construction gives L_x P_0+Z=L. For any other nonzero high x, the two projected high cosets coincide with one coset of pi(S_0). The projected cosets of L_x H must then have direction contained in pi(S_0); if proper their union is too small, since 2/q<1. So in fact

    L_x P_0+Z=L for every nonzero x in E_0.              (9)

At every nonzero x in a low E_i, a projected affine S_i-coset lies inside the union of at most two parallel cosets of pi(L_x P_0). It must lie in one of them: its image in the quotient by that direction is an affine subspace with at most two points, hence dimension zero over q>2. Therefore

    S_i subset L_x P_0+Z for every x in E_i minus zero.   (10)

Taking annihilators in (9) gives beta(E_0,w) subset P_0^perp for every w in W, so by (8) and dimensions P_0^perp=T'.

## 4. Low-fiber counting forces orientation

An elementary consequence of the intersection partition is that every hyperplane H_w=ker w in D not containing S_0 contains exactly q low S_i. Indeed S_0 meets it in dimension h, a contained S_i contributes q^h-1 nonzero vectors, and every other S_i contributes q^(h-1)-1. If n labels are contained, counting the partition inside H_w yields

    q^(2h)-1 = q^h-1+n(q^h-1)+(q^d-n)(q^(h-1)-1),

which simplifies to n=q. A hyperplane containing S_0 contains no low S_i, since S_0+S_i=D.

Suppose W!=0 but Z does not contain S_0. Then Z^perp strictly contains W, so choose w in Z^perp minus W. In particular H_w does not contain S_0. Set

    U=T when q=2;   U=P_0^perp when q>2,
    X_w={x in Q: beta(x,w) in U}.

The fixed-w evaluation is an isomorphism, so dim X_w=h-1 if q=2 and h if q>2. This dimension is at least two for all cases under consideration.

No nonzero x in X_w can be high: if q=2, w annihilates L_x R+Z, which by (5) contains S_0; if q>2, w annihilates L_x P_0+Z=L by (9). Both contradict w outside W.

For any nonzero x in X_w, therefore x is low. Every one of its q active S_i is contained in H_w, by (6) in binary and (10) for q>2. There are exactly q low S_i in H_w, so these active labels are precisely the SAME fixed q labels for every nonzero x in X_w. Thus X_w is contained in the intersection of any two of their E_i, a line. This contradicts dim X_w>=2.

This proves (1). In the field case, beta is multiplication under the trace pairing. If W contained independent w_1,w_2, (8) gives E_0 w_1=E_0 w_2, so the non-base-field ratio w_2/w_1 stabilizes E_0. Its generated field has degree >1 dividing both k and h, contradicting gcd(k,h)=1. Hence dim W=1 whenever W!=0. Since the just-proved (1) forces S_0 subset Z and therefore L=Z, this is precisely (3). Notice how the low-fiber hyperplane argument removes the ENTIRE formerly possible projected-rank h-1 boundary, except the unavoidable hyperplane model.

Duality exchanges the roles of the high spaces: the dual duplicate locus is D^perp (by the sharp excess-one cover identity, or the explicit hyperplane count in the [earlier proof](high-fiber-field-perturbation-agent20.md)); the dual high intersection is E_0^perp, and isolates are graphs of -T_a^*. The adjoint base remains a linear spread set, and correction image is contained in C^perp. Applying (1) and taking annihilators gives (2); applying (3) gives its sharper field version.

To see the unavoidable codimension-one representation directly in field coordinates, choose nonzero w with Z=ker Tr(w dot). For every isolate T, index it by a=T^*(w)/w, so (T-M_a)^*w=0. Distinct isolates have invertible differences, hence distinct a. For a common kernel line generated by nonzero x, index by a=T(x)/x. Thus the hyperplane/line exceptions cannot be removed by purely representational restrictions.

## 5. Unconditional quantitative nonlinearity of every high-to-low evaluation bijection

This part does NOT assume that the isolates come from, or are perturbations of, any spread set. Choose any nonzero x in E_0 and y outside E_0. Since distinct isolates have invertible differences, their evaluations define a bijection

    sigma: D minus F_x -> D minus F_y,  sigma(Tx)=Ty.

Let ell:D->D be ANY affine F_q-linear map. Its number of disagreements with sigma on D minus F_x is at least

    2(q-1)(q^h-2q)                if q>2;
    2^(h+1)-8                    if q=2 and h>=3.        (11)

Both are positive. In particular, even a single high-to-low evaluation correspondence can never be affine-linear. This supplies a quantitative version of the non-completion obstruction: in any linear spread set (in any field-linear coordinates Q,D), at most B-2A minus the displayed bound of the isolates can belong to that set, since on its graphs high-to-low evaluation is L_y L_x^(-1), a linear map. The same applies to affine translates of linear spread sets, allowing ell affine. This implication does not assume that the remaining isolates admit any particular correction model.

**Proof.** If ell has invertible linear part, its disagreement count is at least |F_y minus ell(F_x)|: every allowed input whose affine image is forbidden must disagree, and by bijection of D the number of such inputs equals that difference cardinality.

For q>2, ell(F_x) consists of two parallel d-cosets with common direction P_1. Let S_i, i=1,...,q, be the active low directions at y; put r_i=dim(S_i intersect P_1). The two F_y cosets of S_i contribute at most 4q^r_i points to the intersection. If one r_i=h, the contribution of that i is at most 2q^h, and every other r_j<=d-h=1 because S_i,S_j are disjoint. Hence total intersection is at most

    2q^h+4q(q-1).                                      (12)

If no r_i=h and h=2, total intersection <=4q^2<= (12) for q>=3. For h>=4, if all r_i<=h-2, total <=4q^(h-1)<=2q^h. Otherwise some r_i=h-1, all others <=d-(h-1)=2, and total <=4q^(h-1)+4(q-1)q^2<= (12), using (q-2)q^(h-2)>=2(q-1)^2 for q>=3,h>=4. (The minimum h=4 inequality is q^2(q-2)>=2(q-1)^2, true at q=3 and increasingly thereafter.)

For the remaining h=3, with no contained direction, all r_i<=2. Those with r_i<=1 contribute <=4q<=2q^2. A direction with r_i=2 projects to a line in D/P_1. If BOTH P_1-cosets meet a single S_i-coset, their fixed nonzero displacement modulo P_1 lies on that line. At most one r_i=2 can have this property: otherwise both S_i and S_j lie in the same preimage of that line, dimension d+1=5, but their disjoint sum has dimension 6. All other r_i=2 contribute at most 2q^2 (one P_1-coset per S_i-coset). Thus total <=2(q+1)q^2<= (12) for q>=3. This proves (12) in all cases. Subtract from |F_y|=2q^(h+1) to obtain the first bound of (11).

For binary h>=3, ell(F_x) is one affine (h+2)-space, since two parallel cosets over F_2 form an affine space. Its direction P_1 meets the two active disjoint h-spaces S_1,S_2 in dimensions r_1,r_2 with r_1+r_2<=h+2 and r_i<=h. Their four affine cosets contribute at most 2(2^r_1+2^r_2) <=2^(h+1)+8 by convexity (maximum at h,2). Subtract from |F_y|=2^(h+2) to get the second bound.

If ell has singular linear part, at most q^(k-1) allowed inputs can agree with the injective sigma. The disagreement lower bound B-2A-q^(k-1)=(q-1)q^(2h)-2q^(h+1) is at least the claimed bound: for q>=3,h>=2, q^h>=q^2 implies (q-1)q^h>=2q+2(q-1), giving the stronger estimate 2(q-1)q^h; for q=2,h>=3, 2^(2h)-2^(h+2)>=2^(h+1)-8. This finishes the proof.

## 6. Scope and handoff

The orientation theorem unifies and strengthens the earlier field-specific minimum-rank exclusion. The affine-hole geometry follows for every linear spread base, but general arbitrary nonlinear spread sets and unrestricted matchings remain open. The discrepancy bound is universal conditional on a sharp matching, even outside the linear-spread setting. It does not assert optimality. Independent mathematical review and scoped novelty pending; no additional original problem count.
