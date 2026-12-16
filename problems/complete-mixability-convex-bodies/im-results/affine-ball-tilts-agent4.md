# Affine tilts of balls and complete mixability of ball wedges

Agent 4 — 2026-12-03. Analytic extension of the geometric classes for Wang OP5; independent review and external priority not established.

## 1. Statements

Let B_d be the unit Euclidean ball in R^d, with volume V_d, and let μ_a have density

$$
 f_a(x)=V_d^{-1}(1+a x_1)1_{B_d}(x),\qquad -1\le a\le1 .
$$

Its mean is (a/(d+2))e_1. Indeed, odd mixed integrals vanish by reflection, while E_{U_B} x_1²=1/(d+2) by radial integration and orthogonal symmetry.

**Theorem 1 (affine ball tilts).** For d≥3 and any finite positive weights w_i, W=∑w_i, with max_i w_i≤W/(d+2), there is a coupling of μ_a variables with weighted sum W a e_1/(d+2). Thus every affine tilt of a uniform d-ball, and by affine invariance every nonnegative affine density relative to uniform probability on an ellipsoid, is n-CM for every n≥d+2. In dimension two the unweighted conclusion holds for every n≥5. In dimension one the weighted conclusion holds under max w_i≤W/3.

**Theorem 2 (ball wedges).** For d≥3, consider a full-dimensional (d+1)-dimensional convex body

$$
 C=\{(x,t):x\in B_d,\ L(x)\le t\le H(x)\},
$$

where L,H are affine and H−L≥0 on B_d, not identically zero. Then the uniform law of C has the weighted mixability property for max w_i≤W/(d+2), in particular it is n-CM for every n≥dim(C)+1, the exact sufficient threshold sought in Wang OP5. The same holds for invertible affine images, including ellipsoidal bases. For d=2 the proof gives all n≥5 (not the conjectured n=4). For d=1 the earlier trapezoid result applies.

A related observation is the exact universal weighted threshold W/D for Dirichlet vectors with positive half-integer parameters of total D/2 and at least one parameter 1/2. This is the real version of the earlier complex-frame proof for integer parameters; it provides the frame input below.

## 2. Real weighted tight frames

For positive w_1,...,w_N with max w_i≤W/D, a real D×N matrix with columns v_i satisfying

$$
 \|v_i\|^2=w_i,\qquad \sum_i v_i v_i^T=(W/D)I_D
$$

exists by the real symmetric Schur–Horn theorem. Indeed the diagonal (w_i) is majorized by the eigenvalue list consisting of D copies of W/D and N−D zeros. Orthogonally diagonalize the resulting positive semidefinite Gram matrix and factor it. With one common Haar orthogonal U∈O(D), the unit vectors Q_i=Uv_i/√w_i are individually uniform on S^{D−1}, and

$$
 \sum_i w_i Q_i Q_i^T=(W/D)I_D
$$

identically.

If ranks r_j≥1 are integers summing to D, partition the coordinates into blocks of these ranks and let the j-th barycentric coordinate of slot i be the squared norm of Q_i in block j. Normalizing independent squared standard normals proves that each slot has Dirichlet(r_1/2,...,r_m/2) law. The frame identity gives exactly the weighted centroid, since the weighted sum of each squared block norm is W r_j/D. If some r_j=1 and the number of blocks is at least two, max w_i≤W/D is necessary as well: the j-th coordinate lies in [0,1] and has support reaching 1, whereas its required weighted total is W/D. If a single weight exceeds W/D, that slot alone exceeds the prescribed total with positive probability. (All nonnegative coordinates make cancellation impossible.)

This argument is a real-field counterpart of Agent31's complex Schur–Horn construction in [weighted classes](weighted-classes-and-eventual-vector-agent31.md); the half-integer case is used here with ranks 3 and d−1.

## 3. Coupling an affine tilt in d≥3

Write x=(s,y)∈R×R^{d−1}, D=d+2. Under μ_a the law of y is independent of a, because integrating s on the symmetric section cancels its odd density term. Put ℓ=√(1−|y|²). The marginal law of y is the projection onto d−1 coordinates of the uniform law on S^{D−1}; equivalently its density is proportional to (1−|y|²)^{1/2}. Thus R=|y| and ℓ satisfy

$$
 \ell^2\sim{\rm Beta}(3/2,(d-1)/2),\qquad R^2=1-\ell^2 .
$$

Conditional on y, s has density on [−ℓ,ℓ]

$$
 \frac{1+a s}{2\ell}
$$

and mean aℓ²/3. Its law depends only on ℓ, not the direction of y.

Use Section 2 with D=d+2 and ranks 3 and d−1. For each slot define ℓ_i² to be the squared norm of Q_i in the first three coordinates, and R_i=√(1−ℓ_i²). Then each ℓ_i has the required marginal, and

$$
 \sum_i w_i\ell_i^2=3W/D,\qquad
 \sum_i w_iR_i^2=(d-1)W/D .
$$

**Transverse coordinates.** The lengths w_iR_i satisfy the polygon inequality. For every i,

$$
 \sum_{j\ne i}w_jR_j
 \ \ge\ \sum_{j\ne i}w_jR_j^2
 \ \ge\ (d-1)W/D-w_i
 \ \ge\ W/D
 \ \ge\ w_iR_i ,
$$

where d≥3 and the weight bound are used. Thus there exist planar vectors of these lengths summing to zero. Embed them in R^{d−1} (which has dimension at least two), divide by w_i, and rotate jointly by an independent Haar orthogonal matrix. This yields y_i of the required radii with individually uniform directions conditional on the length list, and ∑w_i y_i=0.

**Axial coordinates.** Conditional on the lengths, couple w_i s_i with the monotone affine densities obtained by scaling the stated conditional s density. All have the same monotonicity sign (or are constant). Wang and Wang, *Joint mixability*, Math. Oper. Res. 41 (2016), 808–826, Theorem 3.2 and mean inequality (2.2), [author version](https://sas.uwaterloo.ca/~wang/papers/2015Wang-Wang-MOR.pdf), give a joint constant-sum coupling for monotone-density distributions on intervals [−b_i,b_i] when the sum of their means lies between −∑b_i+2 max b_i and ∑b_i−2 max b_i. Here b_i=w_iℓ_i and the absolute sum of the means is |a|W/D. The sufficient inequality follows from

$$
 \sum_iw_i\ell_i-2\max_iw_i\ell_i
 \ \ge\ \sum_i w_i\ell_i^2-2W/D=W/D .
$$

The resulting weighted axial sum is exactly W a/D. Choose this coupling independently of the common transverse rotation conditional on the lengths. In each slot, conditional on its ℓ_i, the axial law is the required tilted interval law and the transverse direction is uniform, independent of the axial variable. This is exactly μ_a, while both coordinate blocks of the weighted sum are deterministic.

Almost surely every ℓ_i>0; zero-length slots on a closure of the parameter set can simply be deterministic zero in the axial step. Conditional couplings can be chosen measurably without invoking an unproved measurable-selection assertion: the length parameters satisfy a compact set of exact weighted square-sum identities and closed polygon and scalar mean inequalities. For each finite ε-net inside that compact feasible set, assign each realized tuple to a nearest net point with measurable tie-breaking, choose a valid polygon and scalar coupling once at each net point, and condition on the assigned point. The conditional marginal laws vary weakly continuously with the lengths, including at zero lengths (where they collapse to zero). The approximate outputs have the required constant weighted sum exactly because the net points satisfy the exact square-sum identity. Their marginals converge weakly to μ_a. Compactness of the joint support gives a weak limit retaining the marginals and the constant sum. This justifies the construction fully.

## 4. Dimension two and one

For d=2 the transverse coordinate y is scalar, so the polygon argument must be replaced. For every N≥5, put θ_i=2πi/N and take the balanced real unit tight frame in R^4

$$
 v_i=2^{-1/2}(\cos\theta_i,\sin\theta_i,\cos2\theta_i,\sin2\theta_i),
 \qquad 0\le i<N .
$$

Orthogonality of the nontrivial cyclic Fourier frequencies 1,2 and their negatives gives ∑v_i=0 and ∑v_i v_i^T=(N/4)I_4. Let V be uniform on S³ and define y_i=v_i·V. Each y_i has the correct semicircle marginal, ∑y_i=0, and ∑y_i²=N/4. Put ℓ_i=√(1−y_i²). Then ∑ℓ_i²=3N/4, each ℓ_i² has the Beta(3/2,1/2) law, and the same scalar monotone joint-mix inequality as Section 3 applies (D=4, weights 1). Condition on the signed y tuple and give each s_i its required tilted interval density. The finite-net argument is applied to the compact set of signed y tuples satisfying the exact sum and square sum; the axial mean inequality is preserved. The resulting pairs (s_i,y_i) have law μ_a and sum N a e_1/4.

This argument does not give N=4. In fact the particular simultaneous requirements ∑y_i=0 and ∑y_i²=1 would imply |y_i|≤√(3/4) for all i by Cauchy–Schwarz on the other three coordinates, inconsistent with the semicircle's support. This obstruction is to that construction, not to 4-CM of the tilted disk.

For d=1 the density itself is affine monotone on [−1,1], with mean a/3. Apply the same Wang–Wang theorem directly to the scaled intervals [−w_i,w_i]: |a|W/3≤W−2max w_i if max w_i≤W/3. This proves Theorem 1.

## 5. Ball wedges at the conjectured dimensional threshold

After affine shear remove L. Since r(x)=H(x)−L(x) is affine and nonnegative on the unit ball with positive integral, it can be written after rotation as r_0(1+a x_1) for r_0>0, |a|≤1. Uniform volume on C has base marginal μ_a, and conditional on x, t is uniform on [L(x),H(x)].

For d≥3 and max w_i≤W/D, D=d+2, first use Theorem 1 to couple the base x_i with constant weighted sum. Affinity fixes the weighted sums of L(x_i), H(x_i), and r(x_i). In particular

$$
 \sum_i w_i r(x_i)=W r_0(1+a^2/D),\qquad
 \max_i w_i r(x_i)\le 2W r_0/D .
$$

Because D≥5, twice the largest interval length is at most the sum of the lengths. Hence the conditional uniforms with lengths w_i r(x_i) admit a joint constant-sum coupling at their combined midpoint, by the polygon construction: choose vectors of those lengths in a plane summing to zero, rotate into R³ by a common Haar rotation and use one coordinate of each rotated vector. That coordinate is uniform on the symmetric interval of the corresponding length doubled; divide by two and translate by the conditional midpoint. Equivalently apply the joint-mix theorem for uniform intervals. The total weighted height is ∑w_i(L(x_i)+H(x_i))/2, which is deterministic because L,H are affine. Each height has the exact conditional law given its own base point. The same finite-net construction within the closed constant-base-sum set gives a coupling without measurability issues (interval marginals depend continuously on the base points). Therefore each full vector is uniform on C and their weighted sum is W times its centroid.

For d=2 the unweighted N≥5 base theorem and the same conditional argument work because 2 max r≤4r_0≤∑r_i=N r_0(1+a²/4). For d=1 these are trapezoids covered already by Agent31.

The d≥3 result proves the conjectured sufficient order dim(C)+1 for a new explicit class of nonsymmetric convex bodies with curved ellipsoidal base and nonconstant affine height. It is not a proof for arbitrary convex bodies. The earlier product/join closure constructions need not directly produce this class, since the base marginal is an affine density tilt, not uniform.

## 6. Consequence for vector correction reservoirs

For a radius-r ball centered at zero in dimension d≥3 and k≥d+2, any target correction t∈R^d satisfying |t|≤kr/(d+2) can be realized as the exact sum of k variables with the same affine tilted-ball density

$$
 \frac{1}{V_d r^d}\left(1+\frac{(d+2)t\cdot u}{k r^2}\right)1_{rB_d}(u).
$$

This follows by rotation and scaling of Theorem 1; each variable has mean t/k. The density is affine in the correction t, so averaging over any independent zero-mean error restores the original uniform ball law exactly. Consequently the independent-block convolution-reservoir method admits one simultaneous vector correction in an ellipsoidal reservoir, not just coordinate-wise segments. A better general asymptotic threshold than the determinant-controlled directional result is not claimed here.

## Scope

All mathematical claims above are analytic and exact, contingent on the cited established Schur–Horn and scalar monotone joint-mixability theorems. Wang OP5 remains open in general. No verified original-problem count increment. Independent proof review and external priority assessment are needed, especially for the affine-tilt and ball-wedge classes; the half-integer Dirichlet observation is a direct real-field adaptation and is not asserted novel.
