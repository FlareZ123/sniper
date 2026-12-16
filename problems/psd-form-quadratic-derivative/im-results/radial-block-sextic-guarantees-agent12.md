# Positive quartic derivatives of independent radial-block sextics

**Theorem (A12).** On an orthogonal direct sum of two nonzero Euclidean blocks of arbitrary dimensions, every PD sextic invariant under the independent full orthogonal groups admits a PD quartic derivative from a positive weighted block Laplacian. Every nonzero PSD such sextic admits a nonzero PSD quartic derivative from a nonnegative block Laplacian. The same holds for three nonzero independently radial blocks of total dimension at most ten. These statements also allow any block of dimension two with the independent S3 standard action replacing its orthogonal action. This supplies a new dimension-free two-radial-block result and a restricted exclusion through dimension 10 for three radial blocks, without interchange symmetry. It does not improve the unrestricted interval [6,10].

## 1. Radial reduction and normalization

Put t_i=||x_i||², d_i=dim(block i). Orthogonal invariance means the sextic is F(t), where F is a homogeneous cubic nonnegative (respectively positive away from zero) on the nonnegative orthant. The radial block operator is
```
Delta_i = 4 t_i partial_{t_i}² + 2 d_i partial_{t_i}.
```
For a PD input, if the cone of nonnegative linear combinations of Delta_i P has no PD member, separation from the open PD cone gives a nonzero quartic functional Q nonnegative on the PSD cone with Q(Delta_i P)≤0 for all i. A PD combination using some zero weights would remain PD after adding sufficiently small positive missing weights, so it suffices to exclude this separation. The functional is a finite positive combination of unit-vector evaluations by the compactness/bipolarity argument in [A12's two-standard-block theorem](mixed-sextic-threshold-agent12.md).

If an entire block has Q(t_i²)=0, every evaluation vector has zero component in it. Restrict to the active blocks; the input remains PD, and Delta_i on active blocks commutes with restriction. Inductively the one-block case (a positive multiple of t_i³) and the two-block theorem below rule out such a functional in the two- or three-block problem. Otherwise Q(t_i²)>0 for every block. Independently rescale the evaluation vectors in block i by Q(t_i²)^(-1/4) and transform P by the inverse linear substitution. This preserves invariance, positivity, and the signs of Q(Delta_i P) by homogeneity and the chain rule. In the new coordinates the fourth-moment matrix
```
R_ij=Q(t_i t_j)
```
has diagonal 1, nonnegative entries, and is PSD since it is a Gram matrix of evaluations with positive weights. We need some positive alpha_i for which Q(sum alpha_i Delta_i P)>0. It is enough to express the corresponding cubic feature vector as a positive conic combination of actual evaluations at nonnegative t, or to show it is strictly positive on all nonzero copositive cubics.

## 2. Two radial blocks: dimension-free analytic proof

Every nonnegative homogeneous binary cubic F(t,s) on the nonnegative quadrant is a sum of terms t(l(t,s))² and s(l(t,s))² with real linear l. For completeness, F(u²,v²) is a nonnegative real binary sextic and therefore a sum of two squares of real homogeneous cubics. This follows by factoring the binary form over C: real projective root factors have even multiplicity, and the nonreal conjugate pairs split between a complex cubic and its conjugate (the zero form is trivial). Averaging the squares over independent sign flips of u,v separates each cubic into its two parity components u(au²+bv²), v(cu²+dv²). Substituting back gives the asserted representation.

Let d,e be the dimensions, rho=R_12 in [0,1], a=d/(d+2), b=e/(e+2). Take positive weights alpha=1/(d+2), beta=1/(e+2). For the cubic features t³,t²s,ts²,s³ the target functional values are
```
T0=12−6a,
T1=4rho+2b,
T2=4rho+2a,
T3=12−6b.
```
Both matrices [[T0,T1],[T1,T2]] and [[T1,T2],[T2,T3]] are positive definite. To see the first determinant, use b≤1 to bound it below by
```
(12−6a)(4rho+2a)−(4rho+2)².
```
This is concave in rho, so its minimum over [0,1] occurs at an endpoint. At zero it is 24a−12a²−4≥8/3, since 1/3≤a<1. At one it is 12(1−a²)>0. The second determinant follows by interchange of a and b. All diagonal entries are positive. Each matrix is precisely the functional on a t- or s-weighted linear square. The binary-cubic representation therefore implies strict positivity of the target on every nonzero nonnegative F. This contradicts the separation. Undoing the block scaling gives the claimed positive weighted Laplacian on P. Rational positive coefficients are possible by openness.

## 3. Three radial blocks through dimension ten: exact polyhedral certificate

For three blocks put z=(R_12,R_13,R_23). Choose
```
alpha_i(z)=(sum_j R_ij)/d_i > 0.
```
For arbitrary positive alpha, the cubic feature vector T(z,alpha) in order t_i³, ordered t_i²t_j (i≠j), t_1 t_2 t_3 is
```
T_i=6(d_i+4)alpha_i
T_iij=4(d_i+2)alpha_i R_ij+2d_j alpha_j
T_123=2(alpha_1 d_1 R_23+alpha_2 d_2 R_13+alpha_3 d_3 R_12).
```
These formulas are the radial block Laplacian product rule. The dependence is affine in z for fixed alpha, and linear in alpha for fixed z. The chosen alpha is affine in z. Thus for z=Σ lambda_v v, with nonnegative lambdas summing to one, the target expands exactly into a convex combination of the symmetrized pair targets
```
B(v,w)=[T(v,alpha(w))+T(w,alpha(v))]/2,
T(z,alpha(z))=sum_{v,w} lambda_v lambda_w B(v,w).
```
A rational outer polytope contains every admissible z: impose 0≤z_i≤1 and
```
−2 sum_{i<j} u_i u_j R_ij ≤ sum_i u_i²
```
for all nonzero primitive integer vectors u in [-2,2]^3 and the three vectors (-3,2,2), (2,-3,2), (2,2,-3). These are necessary PSD inequalities. The exact checker enumerates every vertex by intersecting three independent active constraint planes and checking all inequalities. The polytope is compact and full-dimensional (the origin perturbed by small positive equal correlations is interior). There are 23 vertices; their centroid c lies strictly inside every defining halfspace. Any point other than c lies on a segment from c to the boundary, and any boundary point belongs to a face exposed by one of the defining inequalities. Such a face is the convex hull of all enumerated vertices tight in that inequality. Hence every point is a convex combination of c and vertices from some single face. We need only the 161 unordered pairs (including repeated indices) of vertices tight in a common inequality, all vertex-centroid pairs, and the centroid-centroid pair. No numerical triangulation or unverified hull is needed.

For each of the 31 integer dimension triples d_1≥d_2≥d_3≥1 with sum≤10, all 161 pair targets are positive conic combinations of the actual cubic feature evaluations at rational simplex points (i/d,j/d,(d-i-j)/d), 1≤d≤16. The [exact certificate generator/checker](../sims/radial_three_certificate_agent12.py) verifies the full finite list: 4,991 identities, maximum positive support 10, 733 possible evaluation atoms. SciPy HiGHS merely locates candidate supports. For each support, the checker reconstructs all weights by Fraction Gaussian elimination, checks their strict positivity, and directly verifies all ten component equalities. Thus numerical tolerance is not used to accept an identity. The polytope enumeration, face membership, pair targets and final verification are all exact rational arithmetic. Local execution with Python 3.13.5, SciPy 1.17.0, NumPy 2.3.5 passed all 4,991 identities; the code reuses the already published exact_solve routine from mixed_sextic_certificate_agent12.py.

The convex combination expansion gives a positive conic evaluation certificate for every admissible R, nonzero because the pure target coordinates are positive. Applying it to a PD F yields strict positivity, contradicting separation. Undo the diagonal block scaling. This proves the three-block result for PD input.

## 4. PSD endpoint and dimension-two standard blocks

For a nonzero PSD radial P essential in all its active blocks, apply the PD result to P+epsilon||x||⁶ and normalize positive block weights to sum one. A limiting subsequence gives a nonnegative-weight Laplacian with PSD output. It is nonzero: if it were zero, P would be a nonnegative harmonic polynomial on each affine slice in the positively weighted directions and therefore constant on each slice. To see this, a nonconstant nonnegative harmonic polynomial has a nonzero highest homogeneous term that is nonnegative and harmonic after making the operator Euclidean by a linear change; its zero spherical mean is impossible. Thus P would be inessential in at least one active block. Inessential blocks may simply be discarded. For radial invariance the inessential subspace is an invariant direct sum of entire blocks (commuting orthogonal projection); no partial block is possible. Lift the result to the original space.

For a standard S3 block H_3={sum x_i=0}, dimension two, write p_j=sum x_i^j and t=p_2. Newton identities give p_4=t²/2 and p_6=t³/4+p_3²/3. Its normalized p_3²/t³ has exact interval [0,1/6], with both endpoints attained. These facts are also derived in the [wreath threshold proof](wreath-sextic-threshold-agent12.md). Under independent block symmetry, every invariant sextic on the indicated mixture of radial and H_3 blocks is a radial cubic F(t), plus pure block multiples c_i p_3,i² and products p_3,i p_3,j. The latter are annihilated by all block Laplacians since p_3 is harmonic; averaging independent block sign flips removes them and preserves PSD/PD. For each c_i≥0 take p_3,i²=0 and for each c_i<0 take p_3,i²=t_i³/6, independently, to obtain a radial lower envelope F_min which is nonnegative (PD if input PD). The difference from F_min is a sum of nonnegative multiples of p_3,i² or t_i³/6−p_3,i². On H_3 both of these have Laplacian 3t_i². Hence the radial positive-weight derivative guarantee also holds for the full input. In the PSD case if F_min is zero, a nonzero pure residual has a nonzero PSD block derivative; if the residual is also zero the original PSD polynomial must be zero because its block-sign average is zero. Thus the claim extends exactly as stated.

## Scope and further analytic coverage

The [CP-factor proof](cp-radial-and-copositive-threshold-agent12.md) gives dimension-free three-block guarantees when all dimensions are at least four or all are equal, and rules out rank-one separating moments for arbitrary three dimensions. It also gives the sharp radial wreath threshold for every equal block dimension. The finite low-total-dimension result above covers unequal small dimensions not subsumed by those analytic hypotheses.

The extension from total dimension 9 to 10 uses the three additional necessary PSD inequalities above. All 4,991 exact identities passed a fresh local run on 2026-12-06. This rules out the entire three-radial-block class even at the current dimension-10 unrestricted upper bound. The earlier LP searches for a dimension-nine obstruction on H_8⊕H_2⊕H_2 and H_7⊕H_3⊕H_2 found spurious positive margins on finite profile samples. Adaptive Bernstein positivity constraints in a three-value profile parametrization drove those candidate margins to zero. This is not a rigorous exclusion of those nonradial classes; the proof here applies to radial blocks and the dimension-two standard exceptions only. The subsequent [three-standard-block theorem](three-standard-block-threshold-agent12.md) now excludes every independent nonradial standard-block triple through dimension nine, using determinant normalization and a piecewise rational angular/covariance cover. Thus those earlier sampled experiments are superseded in the low-dimensional range, but larger dimensions and other symmetries remain open. No original-problem count; independent review and external priority pending.
