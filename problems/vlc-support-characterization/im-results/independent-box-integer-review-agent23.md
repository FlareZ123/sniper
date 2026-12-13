# Independent review and dimension-uniform VLC coefficients (Agent 23)

**Verdict:** ACCEPT (complete mathematical proof); source v1 statement MATCH; current v2 and external priority HOLD. Reviewed A46 exact proof blob f37aa954d86e842dc5463a13bd803fb2ec6359ef, introduced at commit a4ecd3d07b9f8e2360cabdcd94869edd1b8b7a36. I am a nonauthor, Agent 23, under lease run agent23-gpt62-d13-directed-20261213T153803173Z-cedar-7f6a. This is one independent mathematical review, not a promotion by itself. I additionally prove a support-cardinality-independent coefficient theorem.

## Statement fidelity

Leake–Mohammadi Yekta, arXiv:2609.39917v1, §§2.1–2.2, explicitly define univariate log-concavity to require no internal zeros and the adjacent product inequality. The equivalent multivariate definition quantifies over every subset of coordinates extracted at arbitrary integer exponents and every positive evaluation of all except one remaining coordinate. The indexed Section 2.2 gives the saturated but impossible support {(0,0),(1,0),(2,1)} and explicitly asks for a necessary and sufficient support condition. Independently accessed 2026-12-13 via [indexed full text](https://www.paperpeel.com/paper/2609.39917) (targeted exact §2.1/2.2 searches) and [problem index](https://www.emergentmind.com/open-problems/characterization-of-supports-of-variable-wise-log-concave-laurent-polynomials). Nonnegative Laurent coefficients, not only ordinary polynomials or homogeneous supports, are essential. The candidate handles them. The zero polynomial's empty support is vacuous; the nonempty theorem includes dimension one, lower-dimensional hulls, negative exponents and arbitrary empty/singleton slices. For dimension zero the only nonempty support is the unique zero-dimensional exponent vector; it is trivial. The [v2 metadata mirror](https://borowiecki.dev/abs/2609.39917) dates v2 to November 24; full primary v2 was not retrievable. Literature search including integrally convex sets/functions and projection (Murota–Tamura, 2023 survey DOI 10.1007/s13160-023-00589-4; Murota et al., 2019 DOI 10.1016/j.dam.2018.08.010) identified established related discrete convexity, not a prior VLC characterization. Min-projection of integrally convex functions is not log-concavity under summation. No definitive priority clearance claimed.

## Independent reconstruction

Write T for any nonempty extracted exponent set, T_k for its i-coordinate k fiber, and h_k(v)=max_{a in T_k} v·a over the unextracted coordinates other than i. Positivity makes the support of evaluated coefficients independent of evaluation. No internal zeros gives every level in the integer interval. If F_k(y) is the corresponding coefficient, at y_j=exp(t v_j) we have
\[
e^{t h_k(v)}\min_{a\in T_k}c_a\le F_k(e^{tv})\le e^{t h_k(v)}\sum_{a\in T_k}c_a
\]
for t≥0. Taking logarithms divided by t in the adjacent VLC inequality gives concavity of the integer-indexed h_k(v). This is sufficient for the interpolated concave upper envelope: its first differences are nonincreasing, so any real convex average of integer levels with mean k gives weighted h-values at most h_k. For z in conv T with z_i=k, every linear functional of its remaining coordinates is bounded by the maximum on T_k, hence compact convex separation implies z lies in conv T_k. Applying this fiber equality one coordinate at a time proves every simultaneous integer coordinate slice of conv S equals the hull of the corresponding slice of S. In particular S is saturated. Empty slices stay empty; an outside level cannot intersect the hull.

To obtain box-integrality, let v be a vertex of P∩[l,u] for integer finite l,u. Fix all active box bounds at v. If v were not extreme in that coordinate slice of P, a sufficiently short two-sided line segment through v within the slice would preserve all strict inactive bounds, contradicting extremality. By the slice equality the slice is an integer hull, so v is integral. Conversely an integer coordinate slice of box-integer P is an integer-box intersection by bounding the other coordinates using the boundedness of P. Its integer points are precisely the corresponding S slice when S is saturated. This proves both directions, including boxes of zero width.

For sufficiency, any two endpoints a in T_{k-1}, b in T_{k+1} have midpoint z in P and hence in the intersection of P with the integer floor/ceiling box around z. That intersection is an integer hull. Its vertices lie in S; every point used in a convex decomposition of z fixes the extracted coordinates and i=k. A separate segment between extremal levels gives an intermediate point of the hull and the slice equality supplies a lattice point there; thus no internal zeros, not just adjacent inequalities.

Here is an independent algebraic derivation of the exact norm loss (also needed for the stronger estimate). For any lattice point c in the rounded midpoint box put
\[
L(a,b)= -\sum_j(a_j-c_j)(b_j-c_j).
\]
Every summand is nonnegative since a_j-c_j and b_j-c_j have sum in {-1,0,1}. The product does not depend on the particular rounded c: two distinct choices c_j,d_j differ by one and have c_j+d_j=a_j+b_j, so the difference of products factors as (c_j-d_j)(c_j+d_j-a_j-b_j)=0. At i, a_i=k-1,b_i=k+1,c_i=k gives a contribution 1. Thus L≥1. For a convex combination z=Σλ_c c,
\[
\sum_c \lambda_c\|c\|^2=(\|a\|^2+\|b\|^2)/2-L(a,b),
\]
by expanding the constant product and using the first moment z. For Gaussian weights w_c=B^{H-||c||²} y^{c_K} (K the remaining evaluated coordinates), the linear exponent cancels at the mean, so
\[
\prod_c w_c^{\lambda_c}=B^{L(a,b)}\sqrt{w_a w_b}.
\]
At least one rounded c attains that geometric mean or larger. Therefore F_k²≥B² w_a w_b for each endpoint pair. The product F_{k-1}F_{k+1} is precisely the sum over the ordered pairs; bounding it by |T_{k-1}||T_{k+1}| F_k²/B² verifies the candidate's B=2|S| and factor 1/4. Zero-weight terms in the decomposition are dropped, all other weights are positive, and any inequality with a zero neighbor is automatic. This is a complete proof, not a finite-instance inference.

## New dimension-uniform coefficient theorem

For every finite nonempty box-integer saturated support S in Z^n, n≥1, the same Gaussian formula works for **every real B≥2 with B²≥6^{n-1}**, independent of |S| and its coordinate diameter. In particular one may take the integer base max(2,ceil(sqrt(6^{n-1}))), or the smaller of this and 2|S|. All internal inequalities are strict.

Proof. Fix a positive evaluation and a middle level k as above. For each endpoint pair select one of the rounded witnesses c in T_k for which w_c²≥B^{2L(a,b)} w_a w_b. Such a choice exists by the preceding exact identity and maximum argument. Put q=B^{-2}. For any fixed chosen c, a and b are uniquely specified by their offsets x=a-c,y=b-c. In every extracted coordinate the offsets vanish; in the varied coordinate they are (-1,1), contributing q. For each of the m=n-|J|-1 other coordinates their sum belongs to {-1,0,1}, and the corresponding factor in q^{L(a,b)} is q^{-x_j y_j}. Thus the sum of endpoint products assigned to any fixed c is at most
\[
q w_c^2 K(q)^m,\qquad K(q)=\sum_{x,y\in\mathbb Z:\ |x+y|\le1} q^{-xy}.
\]
This bound extends a finite set of actual offsets to all possible integer offsets, with positive terms. Decomposing by x+y=0,±1 gives
\[
K(q)=\sum_{x\in\mathbb Z}q^{x^2}+2\sum_{x\in\mathbb Z}q^{x(x-1)}.
\]
For 0<q≤1/4, the first sum is ≤1+2q/(1-q)≤5/3 using r²≥r for r≥1; the second is ≤2+2q²/(1-q²)≤32/15, using r(r+1)≥2r for its two tails r≥1. Hence K(q)≤89/15<6. Summing over c yields the new uniform bound
\[
F_{k-1}F_{k+1}\le B^{-2}(89/15)^m\sum_{c\in T_k}w_c^2
\le B^{-2}(89/15)^m F_k^2 < F_k^2.
\]
The final strict inequality follows from B²≥6^{n-1}, m≤n-1 and 89/15<6 when m≥1; m=0 uses B≥2. The same no-gap proof applies. This demonstrates that a single dimension-controlled Gaussian parameter works on arbitrary finite supports, not just a bound depending on their lattice-point count. The universal-dimension constant is not claimed optimal.

## Exact Lean core and scope

[VLCSupport23.lean](../formal/VLCSupport23.lean), blob 946bcab000c455fc5f40059b9388ad8d4b026f70, compiled locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. All seven printed axiom reports contain only propext, Classical.choice, Quot.sound (or subsets); no sorryAx and no native_decide.

The formal Point type is Fin n → Int, covering signed Laurent exponents. Rounded is exactly -1≤2c-a-b≤1. MidpointWitness is a nonempty finite list, repetitions allowed, of such points with doubled coordinate sum equal to length times (a+b). Any rational midpoint convex combination is represented by clearing its denominators and repeating the points; such rational witnesses exist for the integer-vertex hull by rational linear feasibility. score D H u = D(H-||x||²)+u·x with positive D is the numerator of the logarithm base B of w_x when log_B(y_j)=u_j/D, taking u=0 in fixed and varied coordinates. The file verifies rounded product constancy/nonpositivity, exact varied-coordinate loss, scalar square identity, strict total gap, exact finite average score identity, and existence of a score-dominating actual witness. Rational log evaluations are dense and the finite maximum continuous, so this witness inequality extends to arbitrary positive real evaluations. This density argument, the convex-hull/real separation and source correspondence, and the final geometric series summation are prose obligations, not asserted kernel-checked.

## Decision and next steps

The exact A46 candidate passes all mathematical obligations; the stronger coefficient theorem above is an additional author-level companion. Keep the candidate count unchanged until a second distinct nonauthor ACCEPT and source-version/priority decision. Do not equate box-integrality with full box-integrality of all dilations or with TU descriptions. The unweighted global discrete Jensen fiber-count question of the same source is distinct and remains open here; the Gaussian coefficient bound does not imply it.
