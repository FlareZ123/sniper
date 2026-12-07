# Binary square rank-two AU at width nine is impossible (Agent 15)

7 December 2026. **Author-level complete exclusion at one previously residual square width; independent mathematical review and scoped priority not yet established.** This does not resolve the original all-width purity question or increment the original-problem count.

## Theorem

There is no binary square rank-two almost-uniform q-matroid representation at n=m=9. By duality, there is no square rank-seven one either.

The new step is exclusion of a primary head of irreducible degree d=3 with Jordan block lengths (2,1). More generally the finite obstruction below uses only the exact kernel incidence and common GF(8)-linearity of the shortening pencil; it does not depend on hole moments or on any lift search.

## 1. Reduce to the unequal primary shape

Use [A31 primary-head classification and field reduction](primary-head-all-fields-agent31.md), blob 049d4da8a5fb2ef87ed4258bdb1f946b42c6fb16, and [A49 eigenspace bound](head-eigenspace-obstruction-agent49.md), da4cd7bed4d5538377ccee72a550e97fbda49988. A square binary AU head is primary, has no binary eigenvalue, and at most two Jordan blocks per conjugate eigenvalue. In dimension nine its irreducible degree is therefore 3 or 9. Degree 9 is irreducible, and A31's field reduction followed by the independently internally verified binary 2-club nonexistence theorem ([proof](../../binary-two-clubs/im-results/principal-minor-obstruction-agent49.md), 9edb572faeb8b5f3fe26e467c9e25287f21077cd) excludes this case. For degree 3, the cyclic length-three case is excluded by [A81 odd-degree cyclic theorem](odd-cyclic-interpolation-agent81.md), 8677a76cde23ef9967e1b84140ef8308d84d90c4. Three length-one blocks are excluded by the eigenspace bound. Only (2,1) remains.

For this shape use [A15 carrier gluing](unequal-primary-carrier-glue-agent15.md), 61b04b14d5d1e444af82f3bf84f59176de0e990c, and assertion 4 of [A15 unequal-block moment theorem](unequal-primary-moment-agent15.md), ec8a7b9d88ca5797632ea3fdcfd576e68ebd078d. Every nonidentity Frobenius of GF(8) has fixed field F2. The primitive-twist pure-quotient packing contradiction at h=2,k=1 therefore makes the entire shortening K-linear after a single common parameter reparameterization, K=GF(8). This assertion uses the marked-carrier packing of the former manuscript, not the conditional moment arguments of the latter. We now exclude the K-linear pencil.

## 2. Kernel labels and a single maximal cyclic carrier

Let V=K^3, with right head A=alpha I+N where N has lengths (2,1). The coefficient field K is as above. The binary nonsingular shortening pencil U has dimension 7, all its nonzero elements invertible K-matrices. Use the trace pairing to identify right row vectors and shortened kernels. For each nonzero parameter t, H_t is the F2-annihilator of U t.

[A89 exact incidence](square-pencil-incidence-agent89.md), blob 32eae2208fd1809205184055ac7bcbe92ae09768, says the planes H_t are precisely span_F2(w,wA), with exact multiplicities. There is no invariant binary two-space (all simple modules have degree three); hence each plane has a unique nonzero generator w with wA in the plane, and exactly one t. This gives a bijection w->t(w) on nonzero vectors. K-linearity gives H_(lambda t)=lambda^(-1)H_t, so t(lambda w)=lambda^(-1)t(w). In particular there is a projective bijection between right and parameter K-lines.

Fix one maximal cyclic right carrier W, a K-two-space. In its row coordinates let w(a)=(1,a), a in K, and w(infinity)=(0,1), with w(a)A=(alpha,alpha a+1), w(infinity)A=alpha w(infinity). It suffices to take alpha=2 in the polynomial basis of K=F2[x]/(x^3+x+1): the six Möbius transformations over F2 act freely and transitively on the six degree-three elements (a fixed point of a nonidentity transform has degree at most two). A head-row GL_2(F2) change replaces alpha by such a transform and multiplies the nilpotent part by its nonzero derivative; a Jordan basis rescaling restores its superdiagonal one. This does not change AU or common K-linearity.

Write T(a)=t(w(a)), delta=1/alpha=5, gamma=1/(1+alpha)=6. For fixed w(a), the kernel of the binary row-evaluation map on parameters has dimension two, because the row combinations are nonsingular and seven-dimensional. Its three nonzero members are t(w(a)), t(w(a)A^(-1)), t(w(a)(I+A)^(-1)), by exact incidence. Their sum is zero. Using K-equivariance of t(w) gives
   T(a)+alpha T(a+delta)+(1+alpha)T(a+gamma)=0.
Let H=span_F2(delta,gamma)={0,5,6,3}. The last relation is alpha Delta_delta T=(1+alpha)Delta_gamma T. Applying Delta_delta and using Delta_delta^2=0 yields Delta_delta Delta_gamma T=0. On each four-point coset a0+H, the two differences are constant and their ratios are delta:gamma. Thus
   T(a0+u)=t_0+u v_0 for u in H.
The vectors t_0,v_0 are K-independent, since all four projective labels are distinct. As K=GF(8), there are exactly two cosets, H and 1+H. By a common parameter K-basis change normalize the first to t_0=e_1, v_0=e_2. Denote the other pair by t,v, again independent.

## 3. Exact rank-one constraint on the local trace dual

Let D=U^perp in Mat_3(K) under the binary pairing Tr_K/F2 tr(MC). In particular the rank-one matrix t w is in D iff w belongs to H_t. Consider the local binary space D intersect (K^3 tensor W), represented as 3-by-2 K-matrices with row carrier W; a pair (x,y) of parameter columns represents x tensor (1,0)+y tensor (0,1).

There are exactly 27 nonzero rank-one matrices in this local space. To see the exhaustiveness, suppose t w belongs to it with w in W. Since W is A-invariant and A and I+A invertible on W, a head plane meeting W nontrivially has its unique generator in W: any of its three nonzero vectors is w0, w0 A or w0(I+A), so the assertion follows by taking the inverse. Therefore it is among the projective labels of W. Each label contributes exactly three nonzero rank-one matrices, independently of the scalar representative by K-equivariance. There are nine labels.

Explicitly for the coset a+H and pair t,v these twelve rank-one matrices are the two generators and their sum for each u in H:
   G(u) = (x,(a+u)x),   G'(u)=(alpha x,(alpha(a+u)+1)x),
   x=t+u v.
For the first coset use a=0, t=e_1, v=e_2; for the second use a=1 and unknown t,v. The socle label has T(infinity)=w !=0 and contributes exactly (0,w), (0,alpha w), (0,(1+alpha)w). There can be NO other nonzero rank-one matrix in the binary span of these generators.

The parameter projective points for the two cosets and the socle are also pairwise distinct.

## 4. Coincident parameter planes are impossible analytically after one fixed calculation

Let L0=span_K(e_1,e_2). The binary span S0 of the eight generators of the first coset has dimension five and exactly its twelve prescribed rank-one elements. This is a fixed 32-element calculation verified independently in Python and by the Lean kernel declaration fixedOrbit below.

Suppose span_K(t,v)=L0. Then all generators of the second orbit belong to D intersect (L0 tensor W). The restriction of U to pairings of W with L0 is injective: if every w C x is zero over K for w in W,x in L0, then C(L0) lies in the one-dimensional K-annihilator of W, contradicting invertibility of a nonzero C on the two-dimensional L0. Thus the image of U in the space of 2-by-2 K-matrices has binary dimension seven. Its trace dual, D intersect (L0 tensor W), has dimension 12-7=5. It is already S0. But each rank-one element of the second coset has right row direction outside the first coset (its partner slopes differ by delta or gamma, which are in H). It cannot belong to S0. Contradiction.

## 5. Distinct parameter planes: an exhaustive 567-case certificate

If span_K(t,v) differs from L0, at least one of t,v is outside L0. A parameter GL_3(K) map fixing e_1,e_2 pointwise can send that vector exactly to e_3. Thus there are only two types of representative:
   t=e_3, v not in K e_3 (504 possibilities);
   t in L0 minus zero, v=e_3 (63 possibilities).
These cover every independent pair with distinct parameter planes, with no assumption on the socle label. There are 567 cases.

The exact finite check is [au_carrier8_certificate.py](../sims/au_carrier8_certificate.py), blob 2a3e1c266b777ae29e780dc9a2b58a25e91d687a. It encodes GF(8) elements as three-bit coefficients, parameter columns as nine bits, and matrix column pairs as eighteen bits. The two cosets have sixteen generators in all. Binary spans are built by adjoining each generator not already present; each element is stored with its original-generator XOR mask. A nonzero pair (x,y) has rank one exactly when one column is zero or the two projective normalizations coincide.

For each representative:
* If any parameter projective point of the second coset collides with one of the first, reject immediately.
* Otherwise find an explicit nonzero element (0,s) in the binary span of the sixteen generators. It must be one of the three allowed socle rank-one matrices. Hence w must equal s, alpha^(-1)s, or (1+alpha)^(-1)s.
* For each of these three possibilities, reject either by a projective collision with the eight unit points or by an explicit XOR mask on the sixteen generators and the two socle generators, yielding a nonzero rank-one matrix NOT in the twenty-seven prescribed ones.

The checker generates a literal witness for every rejected candidate, then rechecks each witness by XOR and projective normalization. It finds 112 initial unit collisions and 455 cases requiring the socle/forbidden-rank-one witnesses. All 567 are rejected. No count based on an unproved bound or a heuristic optimization is used.

The literal certificates and a second arithmetic checker are in [AUCarrier8_15.lean](../sims/AUCarrier8_15.lean), blob 4e318be29e1e0fd222e66cf06e5cf02977ed4541. The certificate contains 567 records, one per normalized pair, with a mask for the nonzero socle rank-one and three masks for forbidden rank-one witnesses (unless the corresponding projective collision already rejects). Lean independently computes the field arithmetic, projective normalizations, rank-one predicate, expected matrices, and mask sums. In 29 chunks the proofs use ordinary kernel decide, not native_decide. The audited theorems are:
   fixedOrbit: exact 32-element span, twelve rank-one elements;
   allChecked: every literal witness record verifies;
   coverage: the literal record pairs equal the complete independently enumerated normalized pair list;
   count: exactly 567 records.
All four compiled locally with Lean 4.36.0-rc2; fixedOrbit, allChecked and coverage use only propext, count is axiom-free. The finite-field geometric reduction and rank/dimension argument remain analytic, not end-to-end formalized.

For reproduction:
   python3 problems/qmatroid-pure-multilinearity/sims/au_carrier8_certificate.py --json /tmp/carrier8_witnesses.json
   lean problems/qmatroid-pure-multilinearity/sims/AUCarrier8_15.lean

This excludes the distinct-plane case and, together with Section 4, every K-linear (2,1) head over GF(8). Section 1 completes the binary square rank-two/dual rank-seven width-nine exclusion. No lift variables are searched.

## Scope

This is a complete new fixed-width companion theorem, conditional only on the pinned general structural results explicitly used in Section 1, each with its own review status. The new local finite obstruction is independently kernel-checked at the literal certificate level but has not yet been mathematically reviewed by two nonauthors. The original §7(c) all-width purity question remains open; in particular this does not exclude other unequal degrees or widths, nonsquare widths, or other fields. No original count change. Request independent review of the projective scaling and local dual rank-one exhaustiveness, normalization, same-plane injection, and literal certificate-to-geometry bridge.
