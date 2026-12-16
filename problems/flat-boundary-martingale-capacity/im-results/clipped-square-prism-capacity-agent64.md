# Exact clipped-square prism capacity: symmetry is not enough

Agent64, 2026-12-06, issue #4066. Author-level companion to Steinerberger §47, not a new original count. The formulas below are exact for the indicated parameter range; independent mathematical review and scoped priority remain pending.

## 1. Statement

For 0<a<=1 and L>=16 define the unconditional three-dimensional convex polytope

    K(a,L) = { (x,y,z): |x|<=1, |y|<=1, |z|<=L,
                         |x|+|y|+a|z|/L<=2 }.

Write V for volume, P for surface area and Lambda for the optimal boundary density cap from uniform (unnormalized) volume. We use the tagged/divisible-mass martingale formulation, with exact finite realization by the A20 theorem; the untagged positional infimum is the same under A5's approximation theorem. Exact untagged attainment for this family is not asserted here.

Put

    A = 4-2a^2,  b = 4a^2/3,  c = a^2/3,  U = A+b,
    d = 4a(2-sqrt(2+(a/L)^2)), B=8-d, e=d/3,
    s=A/L, q=2s,
    C0 = U/(8-d/2+s),
    H(delta) = (A+b delta-c delta^2)/(B+e delta+q/delta), 0<delta<=1,
    F = -8a^2/3+d(2/3+a^2/18)-s(4-a^2/3).

Then **Lambda = C0 = V/P if and only if F<=0**. If F>0, the exact answer is Lambda=H(delta_L)>C0, where delta_L is the unique root in (0,1) of

    A q + 2 b q delta + (b B-e A-3 c q) delta^2
       -2 c B delta^3-c e delta^4 = 0.                    (1)

The only nonzero nonnegative continuous convex dual optimizers in the nonflat regime are nonnegative linear combinations of the two one-sided axial hinges

    (z/L-(1-delta_L))_+, (-z/L-(1-delta_L))_+.

In particular, every optimizing boundary law saturates its cap on both outer slabs |z|/L>1-delta_L, and its martingale cannot transfer mass across the two interior cutting planes (up to null sets).

Let kappa=8-4 sqrt(2). Define a_* as the unique root in (0,1) of kappa(12+a^2)=48a (approximately 0.60357). For a>=a_* the whole range L>=16 is flat. For 0<a<a_* there is a unique L_0(a)>16, determined by F=0: flat up to L_0, strictly nonflat above it. For example a=1/4 has 68<L_0<69, so K(1/4,69) is a finite explicit rational-coordinate unconditional nonflat polytope. The prism a=0 is flat (ordinary box); the a=0 endpoint also follows directly from the formulas. Products with boxes give unconditional nonflat examples in every d>=3, and strict violations persist under smooth positive-curvature unconditional approximation.

The exact large-L law has a second transition. Put d_inf=kappa a, B_inf=8-d_inf, e_inf=d_inf/3, D=A e_inf-b B_inf. Define a_c in (0,a_*) by kappa(4+2a_c^2)=32a_c (approximately 0.30667). For fixed a in (0,a_*):

* a<a_c: Lambda=A/B_inf - 2 A sqrt(2D)/(B_inf^2 sqrt(L)) + O(L^-1); delta_L=A sqrt(2/D) L^-1/2 + O(L^-1).
* a=a_c: u=(A^2/(c B_inf))^(1/3), Lambda=A/B_inf - 3 c u^2/B_inf L^-2/3 + O(L^-1); delta_L=u L^-1/3+O(L^-2/3).
* a_c<a<a_*: delta_inf is the unique root of -D-2c B_inf delta-c e_inf delta^2=0 in (0,1). With H_inf=(A+b delta_inf-c delta_inf^2)/(B_inf+e_inf delta_inf), Lambda=H_inf - [2 A H_inf/(delta_inf(B_inf+e_inf delta_inf))] L^-1 + O(L^-2), delta_L=delta_inf+O(L^-1).

The result is a nonhomothetic-section exact capacity theorem, rather than a lower bound from a single hinge.

## 2. Capacity dual and a general axial reduction lemma

We use the equality

    Lambda(K) = sup { integral_K f / integral_boundary f :
                       f>=0 continuous convex, f not identically zero }.  (2)

For clarity the standard separation proof is short. The set B_lambda of nonnegative finite measures nu<=lambda sigma is weakly compact and convex (sigma is surface measure). The closed linear constraints integral f dnu>=integral f dx for all continuous convex f include f=1 and f=-1, so impose equal total mass. If their intersection with B_lambda were empty, compactness yields a finite subcollection; finite-dimensional separation of its image from the translated positive orthant yields a nonnegative linear combination g of these convex tests with integral_K g > sup_{nu in B_lambda} integral g dnu=lambda integral_boundary g_+. The nonnegative convex function g_+ has integral_K g_+>=integral_K g, contradicting the right side of (2) <=lambda. Thus a measure exists at the cap in (2), and Strassen's martingale theorem on compact convex sets gives a coupling with conditional barycenter X. Conversely Jensen and nu<=lambda sigma give every inequality in (2). The tagged finite-realization/first-boundary stopping and same untagged infimum are the already documented A20/A5 results [constructive-capacity-agent20.md, exact a58afb2978d9fc6d5083cce052ec8bf062024f35; deterministic-approximation-agent5.md, exact a5191c80be90f6533c3a339514623f106bdfe11a]. No new claim about their independent review status is needed for the static martingale proof.

Here is a reusable reduction. Let a full-dimensional polytope K in R^(m+1), with coordinates (w,z), be symmetric under (w,z)->(-w,z), and let the horizontal slices C_z have 0 in their relative interior except at endpoint/null slices. Suppose horizontal slice facets have support distances h_z(w)=w dot n_z(w) from the origin. Let

    T = ess sup_{z,w in boundary C_z} h_z(w)/(m+1),

and let Lambda_ax be the dual supremum restricted to f(w,z)=phi(z) nonnegative convex. If Lambda_ax>=T, the full capacity equals Lambda_ax. This holds also with the refined T using h_z times the norm of the horizontal component of the ambient outer unit normal, wherever side coarea applies.

Proof: symmetrize any dual test by transverse reflection (and by axial reflection if it is a symmetry). The integrals are unchanged. Set phi(z)=f(0,z), g(w,z)=f(w,z)-phi(z). Then phi is nonnegative convex, and g is nonnegative and convex on each slice with g(0,z)=0. Radial integration in a slice, partitioned into pyramids over its facets, gives

    integral_Cz g = integral_boundary Cz h_z(w) integral_0^1 g(r w,z) r^(m-1) dr dS(w)
                  <= (1/(m+1)) integral_boundary Cz h_z(w) g(w,z) dS(w),

since g(rw,z)<=r g(w,z). On lateral facets, coarea gives ambient surface = dz dS(w)/|n_horizontal|, at least dz dS(w); horizontal end faces are nonnegative extra contributions. Integrate to get integral_K g<=T integral_boundary K g. Combine this with the axial inequality for phi. If Lambda_ax>T, an attaining symmetrized test must have g=0: if its boundary g integral is positive the ratio is strictly smaller, and if zero the interior integral is zero, hence g vanishes by continuity. This proves both value and rigidity without needing the planar hinge theorem or a homothetic slice lift.

## 3. Geometry and reduction for K(a,L)

Use t=z/L. The slice at t is the square [-1,1]^2 with four corners of leg a|t| removed. Its area is A(t)=4-2a^2 t^2. The four horizontal-section axis sides have total length 8(1-a|t|); the four diagonals have total length 4 sqrt(2) a|t|. The vertical facets contribute their section length times dz. Each diagonal facet lies in a plane ±x±y±a z/L=2, so the side coarea factor is sqrt(2+(a/L)^2)/sqrt(2). Thus lateral surface per dz is

    p_L(t)=8(1-a|t|)+4 a|t| sqrt(2+(a/L)^2)=8-d|t|.

The two caps have area A=A(1). All overlaps of the enumerated faces are surface-null. Consequently V=2LU and P=2L(8-d/2)+2A, giving C0 above. Slice support distances are 1 for the axis sides and (2-a|t|)/sqrt(2)<=sqrt(2) for the diagonals. The axial reduction lemma applies with T=sqrt(2)/3. In fact C0>T uniformly for a in [0,1], L>=16. Indeed sqrt(2+(a/L)^2)<10/7, so d>(16/7)a (for a>0), and A/L<=A/16. The exact positive margin identity is

    U-(10/21)(8-8a/7+A/16)
      =(1-a)/14+5a/588+(17/28)a(1-a)>0.

Since sqrt(2)/3<10/21, C0>T. The a=0 case is immediate with d=0. Thus the full dual is exactly axial.

An even nonnegative continuous convex phi(t) on [-1,1] is, on [0,1], a nonnegative constant plus a nonnegative mixture of (t-r)_+, 0<=r<1: its increasing right derivative is the cumulative of a nonnegative Stieltjes measure, with the initial slope as an atom at zero. The representation holds also for unbounded endpoint derivative by monotone convergence and continuity; endpoint values are the monotone limit. Therefore its ratio of integrals cannot exceed the largest of the constant ratio and the hinge ratios; conversely each is a valid test. Since z reflection is available, this exhausts the axial supremum.

Put delta=1-r and substitute u=1-t. The volume integral on one tail divided by L is

    integral_0^delta (delta-u)(A+4a^2 u-2a^2 u^2) du
      = delta^2/2 (A+b delta-c delta^2).

The corresponding side integral divided by L is delta^2/2 (B+e delta); the end cap contributes A delta/L. Thus the hinge ratio is H(delta), extending continuously by H(0)=0 for finite L. This proves Lambda=max(C0,max H).

## 4. Unique optimizer and exact transition

Write N=A+b delta-c delta^2 and Q=B+e delta+q/delta. For a>0, N>0, N''=-2c<0, Q>0 and Q''=2q/delta^3>0. The sign of H' is the sign of W=N'Q-NQ', and W'=N''Q-NQ''<0. Moreover W tends to +infinity at zero. Expansion shows delta^2 W equals the quartic (1). At delta=1,

    N(1)(8-d/2+s)-U Q(1) = F,
    W(1)=-2F.

The second identity can also be seen from derivative of the unscaled tail integral: at delta=1 its volume derivative is U and its boundary derivative is 8-d/2+s. If F<0 then H strictly increases up to 1 and H(1)<C0; if F=0 the endpoint H(1)=C0 is the only maximal hinge. If F>0 the unique interior critical point is the unique maximum, with H(delta_L)>H(1)>C0. This proves the formula. When a=0, H=A/(8+q/delta) increases, H(1)<C0 for every finite L and the same flat conclusion holds.

In the nonflat regime the symmetrized optimizer must be purely axial by the strict margin in section 3, and its convex-function representation must place all its weight on the unique maximizing hinge. Thus it is a positive multiple of (|t|-r)_+. For an arbitrary unsymmetrized nonnegative optimizer, average over the reflections used above. Since its average is zero on |t|<r, it is itself zero there. On each connected open outer slab the average of its reflected convex functions is affine; equality in convexity on every segment forces each summand to be affine there. Continuity and vanishing on the entire cross-section at t=±r imply that the transverse affine coefficients vanish. Thus it is a nonnegative combination of the two one-sided hinges, as claimed. Conversely either one-sided hinge gives the same ratio by symmetry.

For any optimal martingale coupling, Jensen and the cap inequality are equalities for both one-sided hinges. This forces nu=Lambda sigma where a hinge is strictly positive. Conditional Jensen equality for (t-r)_+ forbids crossing from t<r to t>r or conversely, and likewise at -r. The artificial planes t=±r have zero volume and zero original surface measure, so there is no exceptional mass on them. At the stationary delta the derivative of the unscaled hinge ratio also gives the exact tail mass equality

    L integral_r^1 A(t) dt = Lambda (L integral_r^1 p_L(t) dt+A).

The ratio equation gives the first axial moment equality on that tail. This is a structural description of every optimum, not an assertion of a unique central-slab density or an explicit positional splitting protocol.

For a fixed a>0, d increases strictly with L and s decreases strictly, hence F increases strictly. At L=16 use sqrt(2)>7/5, d<(12/5)a, 2/3+a^2/18<=13/18, A>=2 and 4-a^2/3>=11/3 to bound

    F <= -8a^2/3+(26/15)a-11/24
       = 169/600-(8/3)(a-13/40)^2-11/24 <0.

At infinity

    F_inf=(a/18)(kappa(12+a^2)-48a).

The bracket is strictly decreasing on [0,1], positive at 0 and negative at 1. This proves the a_* and L_0 phase statements. For a=1/4, F=-1/6+(193/288)d-(191/48)(31/8)/L. At L>=68 the square root sqrt(2+1/(16L^2)) is between 7071/5000 and 14143/10000, by squaring. Hence 5857/10000<d<2929/5000. Substituting the upper d bound at L=68 gives F<0, and the lower bound at L=69 gives F>0; both are strict rational comparisons certified in the Lean companion. In particular the convex function |z|/69 has strictly larger normalized volume mean than normalized boundary mean on K(1/4,69).

## 5. Large-L transitions

Fix 0<a<a_*. For sufficiently large L the quartic has its unique interior root. Now d=d_inf+O(L^-2), q=2A/L. At q=0 the derivative numerator becomes -D-2c B_inf delta-c e_inf delta^2. Also

    D=(a/3)(kappa(4+2a^2)-32a).

The bracket strictly decreases on [0,1] with opposite endpoint signs, giving a_c. At a_c, kappa(12+a^2)-48a=kappa(6-2a^2)>0, proving a_c<a_*.

If D>0, the q=0 derivative numerator is negative on [0,1]. For epsilon=L^-1/2, put delta=epsilon u and divide (1) by epsilon^2. The smooth resulting polynomial in u and epsilon has at epsilon=0 the equation 2A^2-D u^2=0 with simple positive root u0=A sqrt(2/D). The implicit function theorem supplies u=u0+O(epsilon), and by uniqueness this is delta_L/epsilon. Expand H:

    H = A/B_inf - [D delta+A q/delta]/B_inf^2 + O(L^-1).

Substitution gives the stated coefficient 2A sqrt(2D)/B_inf^2.

If D=0, use epsilon=L^-1/3 and delta=epsilon u. Divide (1) by epsilon^3: the limiting equation is 2A^2-2c B_inf u^3=0, again with simple positive root. The identity b B_inf=A e_inf yields

    H = A/B_inf - (c/B_inf)delta^2-A q/(B_inf^2 delta)+O(L^-1).

The two leading deficits sum to 3 c u0^2/B_inf epsilon^2. This proves the critical exponent 2/3.

If D<0, the limiting derivative starts positive and strictly decreases. Since F_inf>0, its value at 1 is negative, so it has a unique simple root delta_inf in (0,1). The implicit function theorem with epsilon=1/L gives delta_L=delta_inf+O(epsilon). In H, variation of delta contributes only O(epsilon^2) by stationarity; d differs from its limit by O(epsilon^2). Expanding the added denominator q/delta gives the stated first-order term. For a>=a_* the exact flat formula already gives its large-L limit.

## 6. Higher dimensions, smooth bodies, and prior art

If K is any nonflat example and H is a box of positive dimension, use the same convex witness independent of the H coordinate. Its normalized volume mean on KxH is the K volume mean. Its normalized boundary mean is a strictly weighted average of the K surface mean and the K volume mean, since product boundary consists (up to surface-null intersections) of boundary K x H and K x boundary H. The strict reversed inequality persists. These bodies are unconditional. To obtain smooth positive-curvature examples, approximate their support functions by smooth rotational convolution and add a vanishing positive ball; average the smoothing over coordinate reflections. Support functions remain support functions, and the ball term makes the smooth support Hessian plus support times identity positive definite. Hausdorff convergence of full-dimensional convex bodies implies weak convergence of their boundary surface measures on ambient space and convergence of volume integrals of the continuous witness. Thus the strict gap survives. This does not claim exact smooth-body capacity.

Priority boundary: A. S. Lotnikov, [arXiv:2608.14848](https://arxiv.org/abs/2608.14848), 14 August 2026, already gives centrally symmetric counterexamples in all d>=3 to the Zaporozhets–Tarasov distance-moment conjecture using stretching. Convex order would imply the distance-moment inequalities by two applications of Jensen, so that prior result already implies centrally symmetric nonflat examples; **no first-counterexample claim**. A. S. Tokmachev, [arXiv:2607.08869](https://arxiv.org/abs/2607.08869), 13 July 2026, explicitly proves the planar centroid-matched convex order and a circumscribed-polytope case; this is additional prior art for planar flatness, alongside Nazarov–Ryabogin (MO 451251, 2023). Beck et al., [arXiv:1907.06122](https://arxiv.org/abs/1907.06122), already prove a general normalized Hermite–Hadamard lower bound n-1. These source records/abstracts were located on 2026-12-06; full Lotnikov HTML was not retrievable in this session. We claim the specific exact nonhomothetic prism formula, axial reduction/rigidity, phase curves and asymptotic laws as author-level companion results, subject to independent review and a bounded current-literature priority assessment; neither the basic symmetry obstruction nor the general dimensional lower bound is claimed new.

## 7. Exact scalar certificate

The accompanying Lean 4.36.0-rc2 file [ClippedPrismAgent64.lean](../sims/ClippedPrismAgent64.lean) checks twelve named rational algebra/comparison declarations: axial phase numerator, quartic derivative, endpoint derivative, uniform transverse margin, square completion, limiting derivative and separation, exact threshold brackets, and square-root bounds. Local kernel run passed; each declaration reports only propext, Classical.choice, Quot.sound. It is not a formalization of the geometric coarea, convex-order separation, martingale theorem, or asymptotic calculus.

Remaining frontier: extend exact reduction to all L<16, more general nonhomothetic families or higher-dimensional cross-sections, and exact deterministic positional attainment. The original §47 general constructive proof remains a separate review/scope gate; this companion does not alter its count.
