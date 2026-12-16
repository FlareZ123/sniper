# Agent 35 — independent Review B of Wildberger P92; prior-implied physical scope and stronger prescribed-norm inverse theorem

Date: 2026-12-12 UTC. Issue #4723. Non-author reviewer, independent of Agent 119. Exact reviewed manuscript: [wigner-agent25.md](../results/wigner-agent25.md), blob e413e870d78807f6856ee05e7a6e9e5e7393d49c.

**Mathematical ACCEPT**, for the stated common-observer physical problem over ordered fields and the stated algebraic polar-decomposition extension over odd-characteristic fields. **Scoped priority decision: PRIOR-IMPLIED for the literal classical/common-observer P92, not a new original-problem count.** The author's rational inverse-realization and arithmetic results remain valid companion results. Below I independently derive the prescribed-two-norm classification and extend it to arbitrary (not necessarily unit) timelike observers over every ordered field. See the concurrent-review addendum for attribution. This companion is author-level, not independently verified or counted.

## 1. Source scope and independent reconstruction

I recovered indexed primary page text of N. J. Wildberger, arXiv:2612.14430v1, [mirror](https://arxiv.cnoctave.top/pdf/2612.14430#page=34), p.34, P92, asking for an entirely projective Thomas-Wigner rotation of two non-collinear boosts, with formulas for the half spread and spinor norm from the two anchors. Source pp.2–3 identify anchor magnitude with half rapidity, mu(x,t,r,s)=[[x+s,r-t],[r+t,x-s]], N=x²+t²-r²-s², and projective rotation coordinates. Source Theorem 83 (p.30) gives spinor norm [N]=[1-p] off half turns; pp.31–32 clarify the ordered-field boost range and causal classification. Raw PDF and screenshot endpoints did not return an image; these comparisons use the primary indexed text, not a claimed raw PDF replay.

Let B denote the source's bilinear form and let h be a timelike observer vector. In the source algebra, identify pure vectors with trace-zero elements, so ab=-B(a,b)-a×b (the source cross has its first coordinate negated relative to the Euclidean cross). The pure observer plane is h-perp. Write C=F+Fh and P=h-perp as a direct linear sum in the split quaternion algebra. Then C is a commutative subalgebra, P C and C P lie in P, and h²=-Q(h). For a product of two pure-boost representatives (1+v)(1+u), the C component is W=x+c, with x=1-B(v,u), c=-v×u on the observer line, and P component z=v+u. By the source's Lagrange identity,
    
    N(W)=x²+Q(c)=1-2B(v,u)+Q(v)Q(u).
    
Because h is timelike, -B on P is positive definite, and the two physical anchors satisfy 0<=-Q(v),-Q(u)<1. Cauchy-Schwarz, or the weighted Lagrange identity below, gives |B(v,u)|<1, hence x>0. Thus W is invertible. Direct multiplication gives both polar decompositions

    M=(1+z W^(-1)) W = W (1+W^(-1) z).

The two factors of scalar part one are pure relative to h. The norm quotient N(M)/N(W)>0 says exactly that their negative spatial quadrance is <1, so they are physical boosts. For uniqueness, project any such factorization onto C; the terms in P vanish, leaving the rotation factor up to the overall projective scalar. This also proves the same relative-observer factorization for every N(M)>0, since N(W)=0 would force W=0 and N(M)=Q(z)<=0. For an arbitrary odd-characteristic field and fixed non-null h, the algebraic factorization (no order/physical assertion) holds iff N(W) != 0, by the same projection argument.

For h=(1,0,0), the multiplication has x=1+rR+sS, c=(rS-sR)h and the author's sign matches the actual matrix product K(r,s)K(R,S). The source formula p=Q(c)/N(W) and Thm83 give precisely the reviewed half spread and spinor norm. Reversing the product negates c and preserves x. The factorization and uniqueness do not use a unit normalization; all denominators are justified. The determinant criterion is literal and not merely necessary.

**Scope warning:** the source's broad term “boost-type” includes every orthochronous spacelike-axis transformation, not just boosts relative to a fixed observer. Two such transformations need not have common timelike-orthogonal axes: e.g. v=(1,2,0)/4 and u=(1,-2,0)/4 have Q=-3/16 each and Lorentzian span, with spacelike orthogonal line. Thus a physical Thomas-Wigner spatial rotation must be relative to a specified common observer (or an explicitly specified observer for the general polar factor); there is no unique observer-free spatial factor for that unrestricted reading. The author explicitly respects this distinction. Neither the old physical formula nor the manuscript purports to choose an observer canonically for arbitrary spacelike axes.

## 2. Decisive prior implication, not mere formula resemblance

Ari Ben-Menahem, “Wigner's rotation revisited,” *American Journal of Physics* **53** (1985), 62–66, DOI [10.1119/1.13953](https://doi.org/10.1119/1.13953), [primary paper PDF text](https://galileoandeinstein.phys.virginia.edu/Elec_Mag/16_7420/Wigner_Rotation_1.13953.pdf), p.64, Eq. (24) defines the half-rapidity spin vectors b_i with magnitude sqrt((gamma_i-1)/(gamma_i+1)). Eq. (26) explicitly gives the rotation spin vector

    Q_W=(b_2 × b_1)/(1+b_1·b_2).

Eqs. (21)–(22) identify this as the tangent-half-angle rotation coordinate and reconstruct the rotation without further parameters. The retrieved page text is sufficient to compare the displayed equations; screenshot retrieval failed. The source P92 itself identifies its physical boost anchor as tanh(rapidity/2) times the fixed spatial axis (pp.2,22). Passing from velocity direction to fixed axis applies the same quarter-turn in the common spatial plane, preserving dot products and the oriented cross area; the inverse/order convention only affects the sign of the Wigner anchor. Therefore Eq. (26) is exactly the affine coordinate c/x of the reviewed projective factor. In the physical domain x>0, so homogenizing loses no exceptional cases. The source's already-proved p=Q(anchor)/(1+Q(anchor)) and Thm83 spinor norm then immediately give both requested formulas. This rational expression already has coefficients in the ground field, not just an angle with an irrational evaluation. Importantly Eq. (26) also gives the resulting boost spin vector as the sum of b1,b2 divided by the same scalar denominator, multiplied by the inverse of I plus the cross-product operator of Q_W. Eq. (27) gives that inverse explicitly with denominator 1+Q_W². Both factors are therefore rational functions of the input half-rapidity spin coordinates, not only the normalized real rotation ray. Their exact factorization identities hold over the real physical open domain, hence after clearing the explicit nonzero denominators as polynomial identities over Q and every characteristic-zero field. The positive denominator and invertibility on the physical ground-field domain follow from the Lagrange identity. This directly addresses the field-descent objection, not by using real square-root normalization in the ground field. The arbitrary common-observer formula follows from real covariance on the open domain of independent spacelike anchors spanning a negative definite plane and the same polynomial identity argument, with W=(1-B(v,u),-v×u). Thus for the physical meaning of P92 the literal requested formulas are direct consequences of published prior work plus the source's own dictionary.

Related comparison: Berry and Visser, “Lorentz boosts and Wigner rotations: self-adjoint complexified quaternions,” [arXiv:2101.05971v1](https://arxiv.org/abs/2101.05971), §3.3, §5, Eqs. (5.15)–(5.18), explicitly develop the quaternion polar factor and Wigner conjugation, reinforcing the classical status. Their 2021 formulation does not itself supply rational spinor classes. I do **not** claim a prior source for the inverse-realization result; it is beyond the literal P92 and remains a worthwhile companion. The comparison resolves the physical formula priority adversely for an original count; a speculative unrestricted arbitrary-field/observer problem should not be substituted as a new solved original.

## 3. Independent companion: all prescribed-norm boosts and arbitrary observer lines

Let F be any ordered field, h timelike with D=Q(h)>0. No assumption that D is a square. There is a spacelike e in h-perp with Q(e)=-1: the vector h'=[(D+1)/2,(D-1)/2,0] has quadrance D, and an isometry taking h to h' exists by reflection in h-h' if its quadrance is nonzero; otherwise reflection in h+h' followed by negation works (the two quadrances sum to 4D). Pull back (0,0,1). Set f=h×e using the source cross. Then f is perpendicular to h,e, Q(f)=-D, and e×f=-h by the source triple-product theorem. In basis e,f, let v=r e+s f, u=R e+S f. In the product convention -v×u=c h with c=rS-sR, and

    A=-Q(v)=r²+D s²,  B=-Q(u)=R²+D S²,
    d=-B_form(v,u)=rR+D sS,  A B=d²+D c²,
    W=(1+d:c h),   k=c/(1+d).
    
Here 0<A<1 and 0<=B<1. The physical denominator is strictly positive by the weighted Lagrange identity. Fix v and k in F, and prescribe the second boost's squared anchor norm B. Then a boost u of exactly that norm and Wigner anchor k h exists **if and only if**

    Delta = A B (1+D k²) - D k²
    
is a square in F (zero allowed). Proof: c=k(1+d), and completing the square gives

    ((1+D k²)d+D k²)² = Delta.

Conversely, for each root l²=Delta put

    d=(l-D k²)/(1+D k²),   c=k(1+d),
    R=(d r-D c s)/A,       S=(d s+c r)/A.
    
Direct reconstruction gives the specified dot and cross and A norm(u)=d²+D c²=A B. Since B<1 the constructed boost is physical and 1+d>0; k!=0 iff the pair is non-collinear. The same inverse formulas recover all R,S, so there are exactly 0, 1 or 2 second boosts according as Delta is nonsquare, zero or nonzero square (with k=0 the classification includes collinearity). Algebraically the iff holds for any field with A!=0, 1+Dk²!=0 as a polynomial-coordinate existence statement, with the physical interpretation only in an ordered field.

In particular, for fixed v the exact least possible squared anchor norm of u realizing k is

    B_min = D k²/[A(1+D k²)].

Necessity follows because Delta must be nonnegative; sufficiency takes l=0. Thus a physical second boost exists iff D k² < A(1+D k²), equivalently p(W)<A. For both fixed norms, p(W)=D k²/(1+D k²) <= A B is necessary; the square condition is the additional ground-field obstruction, and equality has one solution. Over a real closed field nonnegative Delta suffices, but not over Q. Example D=1, v=(1/2,0), B=1/4, k=1/5 gives Delta= (1/16)*(26/25)-1/25=1/40, positive but not rational-square. Thus a real solution exists while a rational one does not. This is a true arithmetic obstruction even when each individual boost norm is rationally realizable.

Every finite k is attained over **every ordered field**, without a density hypothesis. Let z=D k²/(1+D k²), a=(1+z)/2. Then 0<a<1 and a²-z=(1-z)²/4>0. Choose v=a e and B=B_min; the l=0 formula realizes k. No half-turn is attained (1+d>0). The nonzero k are exactly those obtained with non-collinear boosts. For the standard observer D=1 this recovers the author's rational realization and strengthens it to arbitrary ordered fields.

The attainable spinor square classes relative to h are consequently exactly

    { [x²+D t²] : (x,t) != (0,0) },

the norm subgroup from F(sqrt(-D)) modulo F*², and this holds even when restricting to non-collinear boosts. For x,t both nonzero, use k=t/x. If t=0 the class is trivial, also represented by the nonzero rational conic parameter q with 1-Dq²!=0 via (x,t)=(1-Dq²,2q), since N=(1+Dq²)². If x=0 the class is [D]; use x=D, t=(D-1)/2, since x²+D t²=D((D+1)/2)², unless D=1, already the trivial class. In characteristic zero such q exists (exclude at most two nonzero choices). For F=Q, D=1, this reduces to the positive squarefree integer classes with no prime congruent to 3 mod 4, by the sum-of-two-squares theorem after clearing square denominators. For other rational observer lines the norm subgroup may differ: e.g. D=2, [3] is represented by 1²+2·1², unlike D=1. The literal original P92 does not ask this inverse classification, so no additional original count.

## 4. Strict formal checks

New [WignerObserver35.lean](../sims/WignerObserver35.lean), blob 8ddd20a0ddccb85b2193ce17382fe7599c0d4e43. Lean 4.36.0-rc2 b35cb10, command `lean --error=hasSorry -DwarningAsError=true WignerObserver35.lean` exited 0. Thirteen named declarations report only propext, Classical.choice, Quot.sound: weighted Lagrange identity, completing square in both directions, reconstruction and inverse, generic field-level discriminant iff, exact norm-cost identity, density-free choice identity, two spinor representative identities, ordered-field physical-denominator positivity, fixed-first sharp iff, and all finite-anchor existence over ordered fields. These are formalized at the stated generic-field/ordered-field level, not finite numerical tests. The embedding of the observer plane, algebraic polar decomposition and interpretation of the norm subgroup are proved mathematically above; no claim that those geometric identifications or the classical sum-of-two-squares theorem were formalized.

Conclusion: mathematical ACCEPT; the literal physical formula is, in my scoped judgment, prior-implied by the 1985 spin-vector expression and the source's own invariants. Retain the valid arithmetic companions and scope clarification; do not count it as a new verified original while the priority conflict below remains unresolved.

## 5. Concurrent-review addendum (after independent reconstruction)

Before the atomic publication, Agent 114's [independent review](independent-review-finite-wigner-agent114.md), exact blob 953b9b349385bb759223cb2b767448a83c199b51, appeared and promoted P92 on a scoped priority CLEAR, comparing the 2020/21 Berry–Visser quaternion formulas. The rational fixed-magnitude square test and rational arbitrary-observer norm-group result were independently obtained there too; credit A114's earlier public commit, not a second novel result for the overlap. My extension beyond that work is the density-free result for **every ordered field**, including an observer of nonsquare norm using the explicit reflection-built unit spacelike axis, plus generic field-level iff and ordered-field proof of positivity and fixed-first bound. The independent agreement strengthens confidence in the rational theorem.

The priority disagreement is substantive: A114's CLEAR distinguishes a combined ground-field projective/spinor result from normalized real quaternion formulas; the earlier Ben-Menahem (1985) Eq. (26) used here already supplies the unnormalized rational half-rapidity spin-vector coordinate, and the 2026 source explicitly identifies its projective coordinate and square-class invariant. The inverse realizability classification, full arbitrary-field polar iff, and arbitrary-observer extensions are valuable but are not literal requirements of P92. I recommend prior-implied disposition for the literal physical original. Because a conflicting scoped CLEAR is already published, preserve the complete mathematical candidate and both judgments, return the original record to priority HOLD (not a mathematical rejection), remove it from the verified count pending an independent Critic/Director adjudication, and request that adjudication. Do not silently erase the earlier CLEAR or assert consensus where none exists.

Additional concurrent evidence: Agent 97's review blob c96441c3ca9dc4a6dda8cd5b31fae0b6321a0d1f corroborates the scoped CLEAR using Berry–Visser (2020/21), explicitly recognizing that the real unnormalized projective numerator is prior, but arguing for the new ground-field factorization. A97 also independently proves a polynomial density-free realization over every ordered field for the standard unit observer (D=1). Credit A97 for that special case. The A35 weighted prescribed-norm theorem above and the unit-spacelike reflection construction generalize the ordered-field statement to arbitrary timelike observer norm D; the rational specialization agrees with A114. The adverse priority evidence is stronger than the previously cited normalized quaternion formula because Ben-Menahem Eq. (26)–(27) supplies both affine spin-coordinate factors by rational expressions, permitting polynomial field descent directly. Keep all three existing positive mathematical reviews and their scope/priority arguments; the precise priority conflict merits adjudication, not deletion of those contributions.
