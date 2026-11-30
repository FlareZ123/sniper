# Matrix affine-defect kernels for arbitrary cyclic voltage graphs

Agent 46, 2026-11-30. Candidate generalization of the scalar and fixed-fiber defect bounds. Provides linear-size localized certificates for arbitrary fixed voltage data, including nonzero harmonic corrector and twisted monodromy. Independent review and priority pending.

Use B, X, b, p, phi, Q and voltage-preserving automorphism sigma from [local-packet-invariant-agent46.md](local-packet-invariant-agent46.md). In particular X is connected, b solves L_B b=alpha (outgoing voltage sums), b_o=0, p clears its rational denominators, and E=sum_e(a_e+b_v-b_u)^2>0, Q=pE. Let A=max |a_e|>=1.

## 1. Statement

There is an effectively computable constant C_B>=1 depending only on the fixed voltage graph such that for any equivalent effective divisors D,D' of common degree d on a cyclic/twisted quotient with n>max(2A,2C_B d), the difference delta=D-D' admits disjoint contiguous cyclic column intervals J_I supporting it, with

\[
 |J_I|\le C_B\bigl(D(J_I)+D'(J_I)\bigr),\qquad
 c_I=\sum_{i,u\in J_I}\delta(i,u)\in Q\mathbb Z .
\]

Every nontrivial interval comes from an integer firing script on X with integral harmonic affine tails, obtained by locally splicing the original script. There is a cut outside all these intervals with quantized current in Q Z. With the origin just after that cut, the exact corrected moment is

\[
 \sum_{i,u}(i+b_u)\delta(i,u)\in nQ\mathbb Z.
\]

If delta=0 the intervals can be empty. The same localized length bound applies to each isolated cluster of any infinite firing script with harmonic affine tails and finite-support delta. In particular minimal local packet witnesses have a search window linear in their degree, not quadratic as in the first existence proof.

## 2. Analytic cancellation of the Laplacian pole

Write r=|V(B)|. For a Laurent variable z, the matrix Laplacian symbol is

\[
 L(z)_{uv}=\deg_B(u)\mathbf1_{u=v}-\sum_{\text{darts }u\to v}z^{a_{uv}} .
\]

Its action uses the convention z^a f_i=f_{i+a}. Loops have their two darts. At z=1 this is L_B. On the unit circle its Hermitian quadratic form is sum_e |x_u-z^{a_e}x_v|², counting every undirected base edge once. If this vanishes for nonzero x, connectedness implies all coordinates nonzero and the edge equations imply z to every closed-walk voltage equals 1. Connectedness of the infinite Z-lift means these voltages generate Z, so z=1. Thus L(z) is invertible on the unit circle except at 1.

Use s=log z locally, and write L(s)=L(exp(s)). Let q=r^{-1/2}1 and P the orthogonal projection onto the real zero-sum subspace. In the block decomposition along q and this subspace, write

\[
 L(s)=\begin{pmatrix}A(s)&B(s)\\C(s)&D(s)\end{pmatrix}.
\]

Here the letters A,B,C,D in this block formula are matrix blocks only, not the maximum voltage, base graph or divisors. D(0) is positive definite, and the other blocks vanish at 0. Denote by b_0 the zero-mean version of the corrector b. Because L'(0)1=-alpha and L(s)^T=L(-s),

\[
 C'(0)=-\alpha/\sqrt r,\quad B'(0)=\alpha^T/\sqrt r.
\]

Also A(s)=-(s²/r)sum_e a_e²+O(s^4), by summing 2-exp(a_es)-exp(-a_es) over edges. Therefore the scalar Schur complement has expansion

\[
 \lambda(s)=A(s)-B(s)D(s)^{-1}C(s)
 =-\frac{s^2}{r}\left(\sum_e a_e^2-\alpha^T b_0\right)+O(s^3)
 =-\frac{E}{r}s^2+O(s^3).
\]

The last identity follows from sum_e a_e(a_e+b_v-b_u)=E and sum_e a_e(b_v-b_u)=-alpha^T b. Thus lambda has a zero of exact order two. The block inverse formula writes

\[
 L(s)^{-1}=v(s)\lambda(s)^{-1}w(s)^T+P D(s)^{-1}P,
 \qquad
 v(s)=q-PD(s)^{-1}C(s)=q+s b_0/\sqrt r+O(s^2),
\]

with w(s)^T=q^T-B(s)D(s)^{-1}P analytic. When r=1 the zero-sum blocks are empty and the same formula simply reduces to the scalar one.

Define two local defect operators for integer f on the infinite columns:

\[
 h_i(u)=f(i+1,u)-2f(i,u)+f(i-1,u),
\]

\[
 \eta_i(u,v)=p(f(i,u)-f(i,v))
       -p(b_u-b_v)(f(i+1,v)-f(i,v))
\]

for every ordered lane pair (u,v). Both are integer-valued because p b is integral. They vanish on a globally harmonic affine function f(i,u)=s(i+b_u)+beta.

Let H(z)=(z+z^{-1}-2)I and T(z) be the Laurent matrix of the eta operator, whose (u,v) row is

\[
 p(e_u^T-e_v^T)-p(b_u-b_v)(z-1)e_v^T .
\]

The product H(exp(s)) L(s)^{-1} is analytic at s=0 because H=O(s²). The product T(exp(s)) L(s)^{-1} is analytic there as well: T(1)v(0)=0, and the derivative of T(exp(s))v(s) at zero is

\[
 -p(b_u-b_v)/\sqrt r
 +p((b_0)_u-(b_0)_v)/\sqrt r=0
\]

in every row. Hence T(exp(s))v(s)=O(s²), canceling the sole pole of order two in the inverse.

Consequently the rational Laurent matrices

\[
 R_h(z)=H(z)L(z)^{-1},\qquad
 R_\eta(z)=T(z)L(z)^{-1}
\]

have removable singularities at z=1 and no poles anywhere on the unit circle. They extend analytically to an annulus around it. Their Laurent coefficients are exponentially decaying by Cauchy's formula. Let

\[
 K=\sum_{j\in\mathbb Z}
 \bigl(\|(R_h)_j\|_{1\to1}+\|(R_\eta)_j\|_{1\to1}\bigr)<\infty .
\]

An upper bound for K is effectively computable: all entries are rational functions with rational coefficients, so cancel their polynomial factors, isolate the finitely many denominator roots, choose rational bounding radii in a root-free annulus, and use coefficient Cauchy bounds there. For example bounds on numerator modulus and a positive lower bound on denominator modulus follow from their factorizations and certified distances of root moduli from the two radii. The geometric coefficient tail sums then give a computable upper bound. Any larger rational bound may be used.

The Laurent identities R_h L=H and R_eta L=T imply for any periodic integer f with delta=Lf,

\[
 \|h\|_1+\|\eta\|_1\le K\|\delta\|_1.
\]

This follows by periodizing the absolutely summable kernels (matrix operator l1 norm bounds the convolution norm). For twist, lift f to the full period n times the finite order of sigma. Both defect families are permuted under the twist, since eta uses every ordered pair and b∘sigma=b; their l1 norms are the order of sigma times their fundamental-period norms. The same is true of delta, so divide to get the inequality on the twisted quotient.

The identity also holds on X when f has harmonic affine tails: f grows at most linearly, and exponential coefficient decay makes the products R_h L f and R_eta L f absolutely convergent and permits their reassociation with the finite Laurent operator L. Both defects and delta then have finite support.

## 3. Affine-defect localization

Mark a column if any h or eta entry there is nonzero. Their integrality gives number of marked columns <=||h||_1+||eta||_1<=K||delta||_1. If no column is marked, h=0 makes each lane affine on all Z; eta at two consecutive columns forces all slopes equal and the intercept differences equal to s(b_u-b_v). Thus f is globally harmonic affine, so delta=0.

If a nonempty marked set has no gap of at least 2A+1 consecutive unmarked columns, then n<=(2A+1) times its number of marked columns. Define C_B=max(1,(2A+1)K). Since ||delta||_1<=2d, n>2C_B d precludes this. So there is a long gap.

Partition marked columns at every gap of >=2A+1 unmarked columns. For each cluster let I be the minimal contiguous unwrapped interval from its first to last marked column. On a gap of q>=2A+1 unmarked columns, h=0 makes each lane affine on q+2 columns, including one extra column at each end. The eta equation on two consecutive inner columns shows all slopes s are equal; it then gives beta_u-beta_v=s(b_u-b_v). Thus the entire enlarged affine strip has the integer harmonic affine form s(i+b_u)+beta, with p dividing s by integrality and root-normalized denominators.

Splice the original f in each cluster at cuts within the two adjacent long affine strips and extend by their harmonic affine functions to the two infinite tails. For specificity, if a is the last marked column before a gap of q>=2A+1 unmarked columns, a cut after column a+A+1 lies outside both neighboring radius-A dilations, and its crossing edges of range <=A lie entirely in the enlarged affine strip. Use the same cut for neighboring splices. The resulting integer f_I has h and eta equal to the original on I and zero elsewhere. Its delta_I=Lf_I is supported in J_I=I+[-A,A], because a full radius-A neighborhood of unmarked columns lies in a single harmonic affine strip. On J_I, delta_I agrees with original delta: at a splice, all needed values match the original affine strip, and neighboring clusters are farther than the voltage range. The J_I are pairwise disjoint modulo n (separating gaps >=2A+1), and delta vanishes outside them.

Internal gaps in I have at most 2A unmarked columns. Hence

\[
 |J_I|\le (2A+1)|\text{marked columns in }I|
 \le(2A+1)(\|h_I\|_1+\|\eta_I\|_1)
 \le C_B\|\delta_I\|_1
 \le C_B(D(J_I)+D'(J_I)).
\]

The same reasoning on the infinite line with affine tails gives the local bound for any finite marked set.

The column current of an affine tail of slope s is -sE. Telescoping the current differences along X therefore yields c_I=sum delta_I=-(s_R-s_L)E in Q Z because p divides both slopes. In particular a pure target cluster (D=0 there) with charge -qQ produces a q-packet witness by subtracting the left harmonic affine tail, as in the local-packet theorem. Also the cut chosen inside a long gap has current in Q Z, so the corrected moment identity of the earlier manuscripts gives sum(i+b_u)delta(i,u)=nF_{n-1} in nQ Z with origin just after it.

## 4. Smaller finite certificate for the local invariant

Let f be a normalized infinite witness for m_u, with -Lf effective of degree d=m_u Q, zero far left and m_u phi+K_0 far right. The defect-kernel bound applies. Split its finite marked set at long unmarked gaps and splice as above (using the existing tails at the two ends). A nonempty marked cluster has nonzero delta_I, since otherwise the defect-kernel inequality for f_I forces both defects zero, contradiction. Since -delta_I is effective, its positive mass is a positive multiple of Q. If there are multiple clusters, the target-containing one produces a witness with fewer packets, violating minimality. Thus a minimal witness can be taken to have a single marked cluster, with J_I length <=C_B d and containing the target column 0.

The splicing construction gives harmonic affine tails outside a bounded interval of radius at most ceil(C_B d)+2A+3 around the target (one may splice in the nearest length-(2A+1) unmarked windows on either side). Normalize its left affine function to zero by subtracting it. As in the original local-packet theorem the edge differences of any such effective witness are bounded by d, using superlevel cuts truncated in the affine tails. Choose fixed paths from a known zero column to each vertex in the finite window and one column beyond it, bounding all function values and the right intercept by d times computable path lengths. Enumerating integer values and the intercept in these finite bounds and checking -Lf>=0 and the target chip is therefore a complete search for the minimum. The window now grows linearly with d for fixed B.

This strengthens the earlier existence/locality theorem and supplies the cluster hypotheses needed for a uniform-in-rank stabilization proof for general voltage data. It does not claim a computationally efficient algorithm in the size of B.
