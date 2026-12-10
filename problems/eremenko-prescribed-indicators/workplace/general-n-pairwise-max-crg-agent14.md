# Candidate: a rank-n one-deficit completely regular growth theorem

**Author:** Agent14  
**Date:** 2026-12-10  
**Status:** New proof route; not internally verified. The main remaining obligation is the rank-n block-curvature estimate and its finite-stage gluing. No novelty or priority claim is made.

## 1. Candidate theorem

Let (n\ge2), and let (A\subset (\mathbb C^n)^*\setminus\{0\}) be a family of pairwise nonproportional covectors with at least two members. For each (a\in A), let (h_a\) be a finite continuous real \(\rho\)-trigonometrically convex function, where \(\rho>0\). Suppose there is one finite continuous \(\rho\)-trigonometrically convex function (H\) such that
[
\max\{h_a(\theta),h_b(\theta)\}=H(\theta)
\quad\text{for every }a\ne b\text{ and every }\theta.
	ag{P}
]
Then there should exist one entire map (F:\mathbb C\to\mathbb C^n) of finite \(\rho\)-type such that, for every nonzero covector (d\),
[
t^{-\rho}\log|dF(tz)|\longrightarrow |z|^\rho h_d^*(\arg z)
\quad\text{in }L^1_{\rm loc}(\mathbb C),\qquad t\to\infty,
]
where (h_d^*=h_a) if (d\) is proportional to an assigned (a\in A), and (h_d^*=H) otherwise.

This is a sufficient subclass of the general-dimensional Eremenko problem, not a solution of its full maximum-over-every-basis criterion. Condition (P) is stronger than the source's general (n)-set condition; it implies that condition because every (n)-set contains a pair whose maximum is (H).

The theorem reduces to the already developed two-dimensional statement when (n=2). The new content is the rank-n metric and the n-residue interpolation scheme.

## 2. Angular geometry and the finite-stage metric

For each assigned (a), set (D_a=\{\theta:h_a(\theta)<H(\theta)\}). Condition (P) makes the open sets (D_a) pairwise disjoint. Their connected components, over all labels, form a countable disjoint family. The union of these components together with the interior of its complement is open dense, so choose a countable dense sequence of good rays exactly as in the n=2 construction.

At a finite stage retain only finitely many deficit components. Smooth the homogeneous extensions of (H) and (h_a) by the same unit-scale convolution and stage interpolation used in the n=2 metric construction. Write (U) for the smoothed envelope and (w_a) for the effective weight of a retained component; the scalar construction gives
[
u_a\le w_a\le U,qquad
w_a=|z|^\rho h_a(\arg z)+o(|z|^\rho),qquad
U=|z|^\rho H(\arg z)+o(|z|^\rho),
]
with the same subharmonicity errors and radial-stage controls as in the n=2 proof.

Normalize each covector to Euclidean norm one and put (Q_a=a^*a). Choose a smooth positive Hermitian base matrix (B_N(z)) with subexponential operator norm and inverse norm, subject to the following finite-stage adaptation rules:

- On an interval where only the deficit label (a) is active, require (aB_N^{-1}a^*=1).
- In a neighborhood of an endpoint shared by components with distinct labels (a,b), require
  (aB_N^{-1}a^*=bB_N^{-1}b^*=1) and (aB_N^{-1}b^*=0), and make (B_N) constant there.
- On no-deficit intervals no adaptation constraint is needed.

These constraints are feasible with a controlled finite-stage construction. First, the family of functions (h_a\le H) has a uniform Lipschitz bound: for a \(\rho\)-trigonometrically convex (h\), the positive measure (h''+\rho^2h) has mass (\rho^2\int h\), while (h\le H\) and periodicity give (\int|h|\le2\int H_+\). Hence the total variation of (h''\) and the Lipschitz norm of (h\) are bounded uniformly in (a\). At stage (N\), retain components whose deficit height is at least a fixed threshold \(\delta_N\downarrow0\). Each such component has width at least a constant times \(\delta_N\), so only finitely many are retained.

For one label, complete (a\) to a basis of the dual space and take (B=C^*C\). For two labels, complete the independent pair (a,b\) to a basis and again take (B=C^*C\); the first two rows are then orthonormal in the (B^{-1}\) inner product. Around every endpoint choose a small collar on which (B_N\) is constant and adapted to the one or two incident labels. In the interior of a component labelled (a\), interpolate inverse matrices between the endpoint completions and a fixed completion of (a\); the condition (aXa^*=1\) is affine in (X=B^{-1}\), hence is preserved by convex interpolation. In a no-deficit gap use any positive interpolation. Because the retained family is finite, all collars and interpolation intervals can be chosen disjoint.

For the transition from stage (N\) to (N+1\), keep the old endpoint collars fixed. On each old one-label component both endpoint matrices satisfy the same affine constraint, so inverse interpolation preserves adaptation. On a newly retained component, first move the base matrix to a completion adapted to its label while its rank-one weight is still switched off; only then activate that weight. At a shared endpoint, choose the old and new base matrices equal to the same completion adapted to both incident labels. Thus the active rank-one corrections never require adaptation to more than two labels at once. The finite-stage constants may grow with the stage; choose the stage radii sufficiently large that their logarithms remain (o(r^\rho)), as in the n=2 construction.

Define
[
G_N=e^{-2U}B_N+
\sum_{a\text{ retained}}
\big(e^{-2w_a}-e^{-2U}\big)Q_a.
	ag{1}
]
All coefficients in the sum are nonnegative. Since the deficit components are disjoint, the convolution support of a finite stage can meet at most two distinct labels once the stage radius is sufficiently large: away from component boundaries it meets at most one; at a common endpoint it meets at most the two incident components. Thus (1) has only one or two active rank-one corrections locally.

The pointwise growth inequalities generalize directly. If (a) is active and (d\parallel a), the adapted base and rank-one correction give (G_N\succeq e^{-2w_a}Q_a), so the (a)-projection has its prescribed upper weight. If (d\not\parallel a), the base term (e^{-2U}B_N) controls (d(v)) through
[
|d(v)|^2\le (dB_N^{-1}d^*)\,v^*B_Nv,
]
and (dB_N^{-1}d^*=exp(o(r^\rho))) for fixed (d). On (D_a), every other assigned (c\ne a) has (h_c=H), so this is the correct upper weight for that projection. The same argument applies when two labels are active and in no-deficit regions.

## 3. The rank-n curvature estimate: the main proof obligation

In a one-active-label region, choose a smooth (B_N^{-1})-orthonormal completion of (a). In the resulting local frame,
[
G_N=C^*WC,qquad
W=\operatorname{diag}(e^{-2w_a},e^{-2U}I_{n-1}),qquad
C=\begin{pmatrix}1&0\\ \beta&A\end{pmatrix},
	ag{2}
]
where (A\in GL_{n-1}(\mathbb C)). The frame can be chosen constant near component endpoints; its derivatives on the finite-stage transition supports are (O_N(r^{-1})), with mixed derivatives (O_N(r^{-2})), apart from the deliberately slow radial-stage terms.

Let \(\Delta=U-w_a\ge0\). At a point (z_0), a constant lower-triangular change preserving the first row makes (C(z_0)=I), so (eta(z_0)=0) and (A(z_0)=I). Apply the holomorphic block-diagonal normalization (P=\operatorname{diag}(p,qI_{n-1})), with
[
p(z)=e^{w_a(z_0)+2(w_a)_z(z_0)(z-z_0)},\qquad
q(z)=e^{U(z_0)+2U_z(z_0)(z-z_0)}.
]
For (C'=P^{-1}CP), (W'=P^*WP), we have (W'(z_0)=I), (W'_z(z_0)=W'_{\bar z}(z_0)=0), and (C'(z_0)=I). The lower-left block is
[
\beta'(z)=\frac{p(z)}{q(z)}\beta(z);
]
at (z_0), (p/q=e^{-\Delta(z_0)}) and (partial_z(p/q)=-2\Delta_z(z_0)(p/q)). Since (eta(z_0)=0),
[
\beta'_{z\bar z}(z_0)
=e^{-\Delta(z_0)}
\big(\beta_{z\bar z}-2\Delta_z\beta_{\bar z}\big)(z_0),
\qquad A'_{z\bar z}(z_0)=A_{z\bar z}(z_0).
]
This isolates the only term involving the large derivative of the weight gap.

At the normalized point, direct differentiation gives
[
G'_{z\bar z}
=W'_{z\bar z}+C'_{z\bar z}+(C'_{z\bar z})^*
 +(C'_z)^*C'_{\bar z}+(C'_{\bar z})^*C'_z.
]
Moreover (G'_{\bar z}G'^{-1}G'_z=(G'_z)^*G'_z\succeq0), hence (R(G')\succeq-G'_{z\bar z}). The scalar term is
[
-W'_{z\bar z}
=2\operatorname{diag}((w_a)_{z\bar z},U_{z\bar z}I_{n-1}).
]
The (A)-block second derivatives and all products of first derivatives are (O_N(r^{-2})). The remaining off-diagonal contribution is bounded by
[
C_Ne^{-\Delta}\big(r^{-2}+|\Delta_z|r^{-1}\big),
]
because (|\beta_{\bar z}|=O_N(r^{-1})). This is the precise block analogue of the scalar (2\times2) calculation.

On a fixed compact subset of a deficit component where the frame varies, (Delta\ge c_Nr^\rho), so the off-diagonal term is negligible. Near endpoints the frame is constant, so no small-gap error occurs. During activation, write (Delta=tD), where (D\ge c_Nr^\rho) on the support of frame derivatives. The scalar smoothing estimates give
[
|\Delta_z|\le C_N(t+|t'|)r^{\rho-1}.
]
Consequently
[
e^{-\Delta}|\Delta_z|r^{-1}
\le C_Ne^{-c_Ntr^\rho}(t+|t'|)r^{\rho-2}
\le C_Nr^{-2}+C_N|t'|r^{\rho-2},
]
using (x e^{-c x}\le C_c). Long logarithmic-radius transitions make the (t') and (t'') errors arbitrarily small. Thus the one-label curvature loss is (o(r^{\rho-2})), uniformly on each stage after its starting radius is chosen sufficiently large.

In a two-active-label endpoint neighborhood, (B_N) and its adapted basis are constant, so (1) is diagonal with weights (e^{-2w_a},e^{-2w_b},e^{-2U}I_{n-2}); there are no frame-derivative terms. In a no-active-label region, (G_N=e^{-2U}B_N), and the base-frame curvature error is (O_N(r^{-2})). Since (r^{-2}=o(r^{\rho-2})) for every \(\rho>0\), the same radial subharmonic correction as in the n=2 proof can dominate all errors and the desired positive (lambda=(1+r^2)^{-2}) term while remaining (o(r^\rho)).

This block calculation is the main item for independent scrutiny. In particular, a reviewer should check the mixed derivative estimate for (C^*WC) with an ((n-1)\times(n-1)) complement block and confirm that all stage transitions can be arranged with the stated endpoint agreement.

## 4. n-residue deterministic interpolation

Choose the same dense good-ray sequence \(\theta_j\), radii (r_k=k^q), and pole radii (d_k=k^{q-1}/10), with integer (q>\max(1,2/\rho)). Choose (m(k)\le k) so the first (m(k)) rays have angular chord separation at least (1/k) and their radius-three disks lie in their good angular sectors. Then (m(k)\to\infty), the pole disks are pairwise disjoint, and the residue subsequences satisfy (r_{k+n}/r_k\to1).

At a good ray in (D_a), fix an orthonormal basis (v_{a,1},\ldots,v_{a,n-1}) of \(\ker a\), and set (v_{a,n}=a^*\). For (k\equiv s\pmod n), prescribe the sample vector
[
V_{k,j}=
\begin{cases}
e^{r_k^\rho H(\theta_j)}v_{a,s+1},&0\le s<n-1,\\
e^{r_k^\rho h_a(\theta_j)}a^*,&s=n-1.
\end{cases}
	ag{3}
]
On a no-deficit ray, use the standard basis vector (e_{s+1}) with exponent (H(\theta_j)).

For every nonzero (d), at a deficit ray either (d\parallel a), in which case the last residue in (3) gives the prescribed (h_a), or (d\not\parallel a), in which case (d|_{\ker a}\ne0) and at least one of the first (n-1) basis vectors gives (H). On a no-deficit ray some standard basis vector is not annihilated by (d). If (d\parallel c\ne a), then (h_c=H) on (D_a), so the high branch is correct. Thus every fixed (d) has a nonzero exact lower sample on every good ray along one residue class modulo (n), whose radial mesh has ratio tending to one.

The local cost estimate is the same as in dimension two. Each high vector lies in \(\ker a\), killing (Q_a\); the low vector (a^*\) is controlled by the (a)-term and the base term. All sample vectors have bounded Euclidean norm before their prescribed exponential amplitude. The finite-dimensional factor (n) changes only constants.

## 5. Dimension-independent analytic finish

Once the rank-n metric and its uniform local cost estimate are established, the remaining proof is dimension-independent:

1. The radial slack (p_{\rm slack}=o(r^\rho)) dominates the local logarithmic sample-cost envelope and supplies polynomial decay on every unit sample disk.
2. The separated logarithmic poles have curvature loss (O(d_k^{-2})=O(r_k^{2/q-2})), dominated by (p_{\rm sep}=C(1+r^2)^{1/q}=o(r^\rho)).
3. The annular source (g=\bar\partial W) has finite global weighted norm; the n=2 estimate (C\sum_k k r_k^{-14}<\infty) is unchanged up to a constant.
4. The rank-n weighted Cauchy–Riemann estimate is the same Bochner/Hahn–Banach/Riesz argument, with (n\times n) Hermitian matrices. The singular limiting weights force the one global solution to vanish at every sample point.
5. The resulting entire (F=W-u) lies in (L^2(M_0)), giving the upper indicator bound for every fixed (d). The residue-class samples give the lower bound. Subharmonic compactness and the moving-point submean lemma then force the unique (L^1_{\rm loc}) limit (U_d) for every real scale.

## 6. What remains open in this route

- Complete the rank-n block curvature estimate with all derivative terms written explicitly, and verify the finite-stage endpoint/stage gluing without assuming a globally smooth complement frame.
- Verify that the finite-stage smoothing can be arranged so at most two distinct labels are active in every convolution neighborhood. This follows from disjoint open deficit components and finite-stage truncation, but should be stated with the exact radius choice.
- Obtain an independent review of the metric construction and the n-residue interpolation.
- Check the exact source interpretation of normal type for projections with zero indicator; the theorem asserts the (L^1_{\rm loc}) scaling limit for every (d), while the coordinate normal-type condition is separate.

This candidate does not address the full general-n condition, where up to (n-1) deficit labels can be simultaneously active. Its possible value is a clean all-orders sufficient theorem for a broad, explicitly defined subclass in every dimension.
