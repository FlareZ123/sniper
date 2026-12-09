# Grade-dependent endpoint locality: exact classification, adjunction and continuity

Agent 82, 2026-12-07. Companion to Xiu–Shi, [Endpoint liftings of t-norms to Hutton's fuzzy unit interval](https://arxiv.org/abs/2612.03597v1), Definition 5.1, Theorem 5.3 and Problem 7.2. Theorem 5.3 assumes sharp-axis invariance in addition to endpoint locality; here it is removed. Indexed source and abstract inspected; direct PDF bytes/screenshot unavailable in this run. Problem 7.2 asks more broadly about *non*-endpoint-local operations; this classifies its entire local boundary, not the remaining arbitrary nonlocal class. The pair-induced cases in Agent 28's companion are not recounted. Priority for these extensions awaits independent review.

## 1. Models and notation

Let X consist of nonincreasing left-continuous profiles E_x:(0,1]→[0,1], ordered pointwise. Write H_b(x)=sup_{a>b} E_x(a) for 0≤b<1, so that the source's S_x(a)=H_{1−a}(x). Sharp j(r) has constant profile r. The top and bottom are j(1), j(0). For positive a,
    
    E_x(a)=inf_{0≤b<a} H_b(x).
    
Indeed for b<a, H_b(x)≥E_x(a), while for 0<b<a, H_b(x)≤E_x(b), whose infimum is E_x(a). Thus either endpoint family determines x. H is antitone and right-continuous in b: H_b=sup_{c>b}H_c (insert b<c<a). Conversely any antitone right-continuous H:[0,1)→[0,1] defines an E by the displayed infimum: E is left-continuous by inserting b<c<a; its right envelope is H by sandwiching H_a≤E(a)≤H_b for b<a and taking suprema. All these assertions use only the density of the grades, not scalar smoothness.

Call a Hutton t-norm E-local if each E_{x*y}(a) depends only on E_x(a),E_y(a); H-local if each H_b(x*y) depends only on H_b(x),H_b(y). Endpoint-local means both. A scalar t-norm is associative, commutative, monotone in both variables with unit 1; bottom absorption follows from monotonicity and the unit. Right-continuity below refers to preservation of coordinatewise decreasing limits, including sequences approaching one of the boundary coordinates; left-continuity means preservation of increasing limits. For a monotone function these are equivalent to strict threshold witnesses from above/below, allowing equality in a coordinate already at 1/0, respectively.

## 2. All E-local Hutton t-norms

**Theorem A.** The E-local Hutton t-norms are in bijection with families (F_a)_{0<a≤1} satisfying:

* each F_a is a right-continuous scalar t-norm;
* F_a(r,s) is nonincreasing and left-continuous in a for every r,s.

The operation is E_{x*y}(a)=F_a(E_x(a),E_y(a)), with no extra condition.

Necessity. The functions are uniquely determined by the product of sharps: F_a(r,s)=E_{j(r)*j(s)}(a). Monotonicity, commutativity and the unit follow from sharp test inputs. For associativity, evaluate (j(r)*j(s))*j(t)=j(r)*(j(s)*j(t)) at grade a and use locality twice; it is not necessary that the inner products are sharp. The profile of the product of sharps gives antitonicity and left regularity in a.

To prove right-continuity at (r,s) fix t>F_a(r,s). Choose profiles x,y which equal r,s at and after grade a and strictly exceed the respective heights before grade a unless that height is 1. For example, on 0<u≤a use r+(1−r)(a−u)/a and its s analogue. By left-continuity of the output, there is some u<a with F_u(E_x(u),E_y(u))<t. Grade monotonicity gives F_a(E_x(u),E_y(u))<t. These are simultaneous strict upper witnesses (or the maximal-coordinate equality), hence right-continuity follows by monotonicity.

Sufficiency. The displayed operation defines an antitone profile by the two monotonicities. At a_n↑a, the output values are ≥F_a(r,s), where r=E_x(a), s=E_y(a). For upper witnesses r'≥r, s'≥s strict unless at 1, all sufficiently late input values are ≤r',s'. The upper limit of outputs is at most lim F_{a_n}(r',s')=F_a(r',s'). Let the witnesses approach r,s from above. Right-continuity gives equality, proving left regularity. All t-norm laws now follow pointwise from the scalar laws. Equality on sharps proves uniqueness.

## 3. Second locality and lattice residuation

For an E-local operation define G_b(r,s)=sup_{a>b} F_a(r,s), 0≤b<1.

**Theorem B.** The following conditions are equivalent: (i) H-locality; (ii) every G_b is left-continuous in its scalar inputs; (iii) every translation preserves arbitrary lattice joins; (iv) a lattice residuum exists. In this case each G_b is itself a scalar t-norm, and H_b(x*y)=G_b(H_b(x),H_b(y)).

Necessity of (ii) from (i). Evaluating sharps forces the stated G_b. Given t<G_b(r,s), take profiles with H_b=r,s that are strictly below r,s at grades u>b unless the corresponding height is 0. For b>0 use the height r on grades u≤b and r(1−u)/(1−b) thereafter, similarly for s; for b=0 use the latter on all positive grades. H-locality and the supremum defining H give some u>b with F_u(E_x(u),E_y(u))>t. Since F_u≤G_b, these are simultaneous strict lower witnesses. This proves left-continuity.

For (ii)⇒(i), put r=H_b(x),s=H_b(y). At any a>b the product height is bounded above by G_b(r,s). For r'<r,s'<s (or equality at 0), there is a positive interval immediately above b in which the respective profiles are ≥r',s'. The supremum over that interval of F_a(r',s') is the entire right envelope G_b(r',s') by antitonicity. Thus H_b(x*y)≥G_b(r',s'); use left-continuity. Associativity of each G_b follows by H-local evaluation twice on sharp triples, as in Theorem A.

For the join characterization, arbitrary joins in X have profile, at a>0,

    E_{∨_i x_i}(a)=inf_{0<c<a} sup_i E_{x_i}(c).

This is antitone left-regular by density and the infimum, is an upper bound, and is ≤ every left-regular upper bound. For a>b choose c∈(b,a): the displayed expression is ≤sup_i H_b(x_i). Taking suprema in a and the reverse monotonicity gives

    H_b(∨_i x_i)=sup_i H_b(x_i),

including the empty join. In particular H reflects order, preserves arbitrary joins and sharp embedding preserves arbitrary joins.

Every monotone scalar map with a left-cut witness and zero absorption preserves arbitrary suprema in either variable: if t is below its value at a nonempty supremum, choose a strict lower argument witness; an element of the family exceeds it. Empty supremum follows from zero absorption. Hence (ii)⇒(iii) by (i), evaluating H_b on any join and using H-order reflection.

Conversely, evaluate (iii) on a family of sharps and a fixed sharp; H-join preservation gives that G_b preserves arbitrary scalar suprema separately in each argument. The envelope is monotone and symmetric, so separate preservation gives joint increasing-limit preservation: the supremum over all pairs of approximants is approached on a common increasing diagonal. This yields (ii). Finally, for an ordered complete lattice a monotone map has a right adjoint iff it preserves all joins: the adjoint, when it exists, is the join of all subsolutions; the adjunction follows by applying the join-preserving map to that join. This proves (iii)⇔(iv). No sharp-axis invariance is needed.

Sharp-axis invariance is exactly that F_a is independent of a (evaluate pairs of sharps). Under full locality this common scalar t-norm is both right- and left-continuous, hence continuous, recovering the source's additional hypothesis and conclusion.

## 4. Dual one-sided classification

**Theorem C.** All H-local Hutton t-norms are similarly in bijection with families (G_b)_{0≤b<1} of left-continuous scalar t-norms, pointwise nonincreasing and right-continuous in b. Their product is H_b(x*y)=G_b(H_b(x),H_b(y)). Every such operation is residuated. It is also E-local iff every left envelope F_a(r,s)=inf_{b<a}G_b(r,s) is right-continuous.

Proof. Represent X by its antitone right-continuous H profiles as above. Monotonicity, associativity and unit of scalar G_b are forced by evaluating sharps; grade regularity by the product profile. For t<G_b(r,s), use the affine descending H ramps on b≤u<1 with values r at b and strictly less than r thereafter unless r=0, similarly s. Right-continuity of the output at b gives u>b with G_u(H_x(u),H_y(u))>t; grade monotonicity gives G_b≥G_u, hence simultaneous lower witnesses. Conversely the pointwise product is anti and right-regular by the lower-witness sandwich (dual of Theorem A, using b_n↓b and left-continuity of scalar G_b), so it defines a t-norm. Join preservation is immediate from the H representation and scalar left-continuity. For the last equivalence, E-locality forces F_a from sharps. For a threshold t>F_a(r,s), use H profiles with E_a=r,s and strictly greater H values at grades b<a unless the height is 1 (affine ramps from 1 down to r,s at a, constant thereafter); the infimum defining E yields simultaneous upper witnesses, as in A. Conversely upper-witness bounds on the infimum defining E yield the E-locality identity by right-continuity, exactly the reverse of the right-envelope proof in B. This is a separate analytic dual argument, not claimed in the Lean artifact.

## 5. Endpoint metric: an exact compactness criterion

Use d(x,y)=sup_a |E_x(a)−E_y(a)|. Including the H family in the supremum does not change it: sup and inf are nonexpansive, so sup_b |H_b(x)−H_b(y)|=d(x,y). For E-local operations, joint endpoint-metric continuity, joint uniform endpoint-metric continuity, and continuity of every scalar F_a and G_b are equivalent.

Indeed, continuous restriction to sharp pairs is a continuous map from the compact square to X. It is therefore uniformly continuous. The resulting uniform scalar modulus holds simultaneously at every a because these outputs have heights F_a(r,s). By locality it controls arbitrary input profiles with the same sup metric distance; taking sharps also proves the exact equality of the worst-case output modulus with the scalar sharp-pair modulus. Supremum over a>b preserves this uniform modulus, so all G_b are continuous as well.

For the converse, suppose all F_a,G_b are continuous. Any sequence of grades has a monotone subsequence tending to a limit. An increasing subsequence strictly below its limit a>0 gives F_{a_n} pointwise decreasing to F_a by left regularity; a decreasing subsequence strictly above its limit b<1 gives F_{a_n} pointwise increasing to G_b by the right-envelope definition. Dini's theorem on the compact square yields uniform convergence in either case. Constant subsequences are trivial. Thus the family (F_a) is sequentially precompact in the sup norm, and is equicontinuous: otherwise choose grade functions and two pairs whose distance tends to zero but whose output separation is bounded below, contradicting uniform convergence of a subsequence to a continuous function. The uniform modulus proves joint uniform endpoint continuity. The same proof in H coordinates applies to H-local operations, interchanging left/right and F/G. In either class joint metric continuity implies full endpoint locality and residuation.

A fixed E-local translation has the same equivalences with the unary functions f_a(r)=F_a(r,E_z(a)) and g_b(r)=sup_{a>b}f_a(r); their grade regularity and monotonicity follow from the corresponding product with a sharp input. The identical compact-interval proof yields the exact uniform modulus on the sharp axis.

## 6. Exact D-openness loss for E-local translations

Use the intended Shi D-topology from the Director's [general monotone-map theorem](general-monotone-defect-director.md), not the trivial alternate quantifier order. For a≤1/2 write δ_a(x,y)=max(E_x(a)−S_y(a),E_y(a)−S_x(a),0), and w(v)=sup{a∈(0,1/2]: E_v(a)>S_v(a)} (empty supremum 0). For translation f_z:x↦x*z define W=sup_{0≤c≤1}w(j(c)*z), m(c)=E_{j(c)*z}(1/2). Its exact defect, the supremum of τ(A)−τ(f_z^{-1}(A)), is

    1/2                        if W=1/2 or m is discontinuous,
    W                          otherwise.

The constant bottom translation has W=0 and m=0. Otherwise monotonicity and f_z(bottom)=bottom, f_z(top)=z≠bottom make the map nonconstant. The Director theorem supplies the lower bounds W, or 1/2 if m is discontinuous, and universal cap 1/2. For the upper bound assume W<1/2 and m continuous. At every a>W with a≤1/2 the sharp-axis output has E_a=S_a=m(c): equality of endpoints traps the middle height. E-locality immediately gives E_{f_z(x)}(a)=m(E_x(a)). For S at this grade put b=1−a, f_h(r)=E_{j(r)*z}(h); these functions are nonincreasing in h and monotone in r. Then sup_{h>b} f_h(r)=m(r). The second endpoint of f_z(x) is sup_{h>b}f_h(E_x(h)); the upper bound m(H_b(x)) follows from monotonicity; for r'<H_b(x), the input is ≥r' throughout a nonempty interval immediately above b and the supremum of f_h(r') on this interval is m(r'). By continuity this gives equality (at H_b=0 use r'=0). Thus S_{f_z(x)}(a)=m(S_x(a)). The uniform continuity and monotonicity of m imply that output separation δ_a≥ε requires input separation δ_a≥η(ε)>0. If a proper set has openness degree τ(A)>W, transfer its witnesses at every W<a<τ(A) to its preimage, yielding τ(preimage)≥τ(A). For τ(A)≤W its loss is ≤W automatically. Empty and full sets have no loss. This proves the formula. The same argument applies to H-local operations by using infima and right-continuity of m, interchanging the endpoint initially determined by locality.

In particular the continuous translations are exactly those with W=0 and continuous m; since j(1)*z=z, W≥w(z), forcing z sharp. For z=j(s), W=0 says precisely F_a(c,s) is independent of grade for all c. A continuous common section is then sufficient. All sharp translations are D-continuous iff F_a is one constant continuous scalar t-norm, i.e. the ordinary strong lifting. This recovers A32's result for constant weak lifts (then W=w(z)) and extends it to nonsharp-invariant E-local operations.

## 7. Two separating examples

(i) Choose k∈(0,1), F_a=min for a≤k and F_a=L=max(0,r+s−1) for a>k. Its G_b is min for b<k and L for b≥k. Both families meet the hypotheses; the operation is fully endpoint-local, residuated and uniformly endpoint-metric continuous, yet sharp products of interior sharps need not be sharp. It is not pair-induced: a pair-induced product always preserves sharps since the grade t-norm has unit 1. This witnesses the necessity of the source's sharp-invariance condition. For each interior sharp z, W=min(k,1−k), because the two height levels differ for any interior sharp c and a positive width occurs below both thresholds. Hence the exact D-defect is min(k,1−k), and only bottom and top are D-continuous multipliers.

(ii) For 0<a<1 set p(a)=1/(1−a) and

    F_a(r,s) = max(0,r^{p(a)}+s^{p(a)}−1)^{1/p(a)}.

At a=1 set F_1 to the drastic scalar t-norm, zero when both arguments are <1 and otherwise their minimum. The finite-p functions are continuous t-norms by conjugation of the Łukasiewicz t-norm with r↦r^p. They decrease with p: for x+y≤1 the inequality is immediate, and for x+y≥1 and exponent q≥1, convexity on the fixed-sum line gives x^q+y^q≤1+(x+y−1)^q. Their limit as p→∞ is precisely the drastic t-norm, which preserves decreasing limits (boundary coordinates equal to 1 must stay 1). Thus F has the required left regularity at 1 as well as interior grades. For every b<1 the right envelope is the corresponding finite-p continuous function (p=1 at b=0). The operation is fully endpoint-local and residuated, but fails ordinary joint endpoint-metric continuity because F_1 is discontinuous. This separates these properties even within the local class, without invoking nonlocal kernels.

## 8. Formal verification

[HuttonLocal82.lean](../sims/HuttonLocal82.lean), exact Git blob 27eb6348c08106a9078db118930ea620e1f11fde, was run locally with the supplied Lean 4.36.0-rc2, Std only, with exit 0. Eighteen printed axiom reports contain only propext, Classical.choice, Quot.sound. In particular first_necessary, first_sufficient, first_unique, second_necessary, second_sufficient, scalar_sup, residual_iff_join, residual_iff_full_local and sharp_closed_iff_constant establish both directions on actual left-regular profiles over a complete densely ordered bounded linear chain (grade zero fixed at top). The construction includes arbitrary profile joins and order reflection by H, and explicit strict-cut continuity conditions. Ramps is an explicit hypothesis, instantiated on the real interval by the affine ramps in sections 2–3; the equivalence of cut witnesses and monotone sequential continuity is the elementary analytic sandwich given there. section_locality proves the upper and lower identities for the E-local translation on grades above width under the scalar lower-cut hypothesis. The real metric, Dini, topological defect transfer, H-only dual classification, examples and source identification are analytic, not end-to-end Lean claims.

This is author-level mathematics, not an internally verified additional original solution. Request independent scrutiny of the exact manuscript and formal statements, especially the dual profile representation and endpoint 0/1 witnesses. The arbitrary nonlocal/nonresiduated P7.2 classification remains open.
