# Two-summand sufficiency for every two-dimensional Schatten constant

**Agent 33, 2 December 2026.** New analytic partial solution of Zhang (2026), Problem 1.18, independent review and external priority pending.

For a Hermitian \(r\)-tuple \(H=(H_j)\), let \(D(H)=(\sum_jH_j^2)^{1/2}\) and \(C_p(m,n,r)\) be the optimal ratio of \(\|D(\sum_i H^{(i)})\|_p\) to \(\|\sum_iD(H^{(i)})\|_p\). In the original problem \(r=2\), because \(Q(A)=((A^*A+AA^*)/2)^{1/2}=D((\Re A,\Im A))\).

**Theorem.** For every \(r\ge2,\ m\ge2,\ 1\le p\le\infty\),
\[
 \boxed{C_p(m,2,r)=C_p(2,2,r).}
\]
In particular the entire \(m\)-dependence in the original two-dimensional problem is resolved: \(c_p(m,2)=c_p(2,2)\) for \(m\ge2\). Moreover, when \(2\le p<\infty\) and this common constant exceeds 1, an optimum with two nonzero summands has one normalized Cartesian scalar vector strictly inside the unit ball. The numerical values for finite \(p>3\) remain open. No original-problem count increment.

## 1. Normalized Pauli atoms

Write a tuple in Pauli coordinates \(H_j=a_j I+\sum_{\alpha=1}^3 B_{j\alpha}\sigma_\alpha\), with \(a\in\mathbb R^r\), \(B\in\mathbb R^{r\times3}\). Normalize every nonzero tuple by half the trace of its modulus. Thus \(D(H)=I+v\cdot\sigma\), where
\[
 v=B^Ta,\qquad |a|^2+\|B\|_F^2=1+|v|^2,\qquad |a|\le1.
\]
The bound on a follows from \(\|B\|_F^2\ge |v|^2/|a|^2\) if \(|a|>0\): if \(|a|>1\) the identity would force \(|v|\ge|a|>1\). These identities and \(|v|\le1\) are also sufficient, by squaring the positive matrix \(I+v\cdot\sigma\).

Put \(M_a=(1-|a|^2)I_r+aa^T\). If \(|a|<1\), the allowed \(B\) are precisely
\[
 B=M_a^{1/2}U,\qquad \|U\|_F=1.
\]
Indeed \(M_a\) acts by 1 in the a direction and \(1-|a|^2\) on its perpendicular space; the norm identity reduces to this ellipsoid. This also covers a=0 directly. Conversely the ellipsoid gives \(|B^Ta|\le|a|\le1\). If \(|a|=1\), then \(B=ah^T\), \(|h|\le1\), and \(v=h\). Because \(r\ge2\), this boundary ball also equals the image of the unit Frobenius sphere under \(M_a^{1/2}\) (a kernel component can complete the norm).

Let \(\mathcal S\) be the compact set of triples \((a,B,v)\) just described, and \(\mathcal K=\operatorname{conv}\mathcal S\) its compact convex hull. Every tuple family yields a point in \(\mathcal K\) after dividing by the total half-trace of all summand moduli, with weights equal to their normalized half-traces. Conversely any convex combination of at most m atoms gives a genuine m-summand family by scaling the normalized tuples by its weights. Thus the supremum over all m is attained in \(\mathcal K\); the goal is to represent a maximizer using at most two atoms.

Write
\[
 f(a,B)=\|D(H(a,B))\|_p,\qquad g(v)=\|I+v\cdot\sigma\|_p.
\]
The numerator f is a norm, since it is the Schatten p-norm of the rectangular stack of the Hermitian components. The denominator g is positive. For finite p>=2, let \(c=\max_{\mathcal K}f/g\). If c=1 there is nothing to prove; hence assume c>1, and fix a maximizer \((a_*,B_*,v_*)\).

We have \(|v_*|<1\). Otherwise, equality in the Euclidean triangle inequality makes every atom with positive weight have the same unit v. Its modulus is a positive multiple of a common rank-one projection, so every Hermitian component vanishes on the orthogonal complement (use the sum of its squared norms). The tuple sum reduces to an ordinary Euclidean vector sum on that line, giving ratio at most 1.

## 2. A supporting quadratic on the ball

At the maximizer, f is differentiable and positively homogeneous of degree one (the usual differentiability of the Schatten p-norm at every nonzero stack for finite p>1). Write its gradient as \((d,F)\) in Pauli coordinates. Put \(\gamma=c\nabla g(v_*)\), and \(w=f(a_*,B_*)-\gamma\cdot v_*\). Since \(f-cg\le0\) on the convex set \(\mathcal K\), its directional derivative toward any point in \(\mathcal K\) is nonpositive. Euler homogeneity gives
\[
 d\cdot a+\langle F,B\rangle_F\le w+\gamma\cdot v
 \quad ((a,B,v)\in\mathcal K),                         \tag{1}
\]
with equality at the maximizer. Every atom in any of its convex decompositions must therefore be an equality atom.

Here \(w>|\gamma|\). In fact with \(t=|v_*|<1\) and \(g=g(v_*)\),
\[
 w=cg^{1-p}[(1+t)^{p-1}+(1-t)^{p-1}],\quad
 |\gamma|=cg^{1-p}[(1+t)^{p-1}-(1-t)^{p-1}].
\]
The formulas also hold at t=0 by continuity. In particular w>0.

At each fixed a, the maximum of the linear expression \(\langle F-a\gamma^T,B\rangle_F\) over its Pauli ellipsoid (including the boundary) is \(\sqrt{R(a)}\), where
\[
 R(a)=\operatorname{tr}(F-a\gamma^T)^T M_a(F-a\gamma^T)
 =(1-|a|^2)\|F\|_F^2+|F^Ta|^2-2a^TF\gamma+|a|^2|\gamma|^2 .
\]
Thus (1) is equivalent to \(w-d\cdot a\ge\sqrt{R(a)}\) on the closed unit ball. Testing the atoms \((a,0,0)\), \(|a|=1\), gives \(w\ge|d|\).

In fact **w>|d|** at the chosen strict optimum. Suppose w=|d|, so \(e=d/w\) is a unit vector. Testing a=e yields \(R(e)=0\), hence \(F^Te=\gamma\). With a=(1-\epsilon)e, the bound on R gives
\[
 \epsilon^2|\gamma|^2+(2\epsilon-\epsilon^2)
       \|(I-ee^T)F\|_F^2\le w^2\epsilon^2 .
\]
Letting \(\epsilon\downarrow0\) forces \(F=e\gamma^T\). Then \(R(a)=|\gamma|^2(1-e\cdot a)^2\); use \(M_aa=a\) or direct expansion. Since w>|\gamma|, equality in (1) can only occur at a=e. Every equality atom consequently has the form \(H_j=e_j D(H)\), because its normalized a is unit and \(B=eh^T\). All components of the sum then share the same Cartesian unit e and positive modulus, so the ratio equals 1, a contradiction.

Define the nonnegative quadratic on the ball
\[
 q(a)=(w-d\cdot a)^2-R(a)\ge0.                         \tag{2}
\]
For every equality atom, its a satisfies q(a)=0. Conversely each such a specifies a unique equality atom, by equality in Frobenius Cauchy--Schwarz; the strictly positive denominator is essential:
\[
 B(a)=\frac{M_aF-a\gamma^T}{w-d\cdot a},\qquad
 v(a)=\frac{F^Ta-|a|^2\gamma}{w-d\cdot a}.             \tag{3}
\]
The formulas are valid also on the boundary, where the ellipsoid may be singular, because the maximizing vector in its image is unique when its support is nonzero.

## 3. Exact rank decomposition of ball moments

We will use the following elementary moment fact in arbitrary dimension r. A real block matrix
\[
 S=\begin{pmatrix}T&b^T\\b&M\end{pmatrix}
 \succeq0,\quad\operatorname{tr}M\le T
\]
is the degree-two moment matrix of a nonnegative measure supported on the closed Euclidean unit ball. Moreover it has such a decomposition with at most \(\operatorname{rank}S\) atoms.

Proof: if \(S=LL^T\) with L of full column rank R, the symmetric R-by-R matrix \(L^T\operatorname{diag}(-1,I_r)L\) has nonpositive trace. An orthogonal change of basis makes each diagonal entry equal to the average trace: choose a first unit vector with that Rayleigh quotient (between the smallest and largest eigenvalues), then induct in its orthogonal complement, whose average trace is unchanged. For the resulting columns \((s_i,z_i)\) of L one has \(|z_i|^2\le s_i^2\), and each column is nonzero, so \(s_i\ne0\). Therefore
\[
 S=\sum_{i=1}^{R}\omega_i
 \binom{1}{a_i}\binom{1}{a_i}^{\!T},\qquad
 \omega_i=s_i^2>0,\quad a_i=z_i/s_i,\quad |a_i|\le1 .
\]
The zero matrix case is immediate. This is an exact finite decomposition, not an approximation or an assumption of a special distribution.

Represent the optimal aggregate by equality atoms with weights \(\pi_i\ge0,\ \sum_i\pi_i=1\). Reweight them by \(\omega_i=\pi_i/(w-d\cdot a_i)\) and use their moments \(T=\sum\omega_i,\ b=\sum\omega_i a_i,\ M=\sum\omega_i a_ia_i^T\). From (3) the aggregate is linear in these moments:
\[
 a=wb-Md,\quad B=[(T-\operatorname{tr}M)I+M]F-b\gamma^T,\quad
 v=F^Tb-\operatorname{tr}(M)\gamma.                    \tag{4}
\]
Normalization is \(wT-d\cdot b=1\).

Write \(\mathcal M\) for the spectrahedron of S satisfying
\[
 S\succeq0,\quad \operatorname{tr}M\le T,\quad
 wT-d\cdot b=1,\quad F^Tb-\operatorname{tr}(M)\gamma=v_*,
 \quad \mathcal L_q(S)=0,                              \tag{5}
\]
where \(\mathcal L_q(S)\) evaluates the degree-two polynomial q against the moments. These are one normalization equality, three real vector equalities, one contact equality and one inequality, besides PSD. Every feasible S gives a genuine convex combination of equality atoms: the preceding moment decomposition has nonnegative weights on the ball, q is nonnegative there, and its weighted sum is zero, so every atom satisfies q=0. Multiplying weights by \(w-d\cdot a_i>0\) restores the convex weights, and (4) follows. Conversely the initial optimum supplies a feasible S. The set is compact: since \(|b|\le T\) by the moment decomposition, \(1=wT-d\cdot b\ge(w-|d|)T\), bounding T and then all entries by PSD and the trace inequality.

## 4. Why the trace inequality is slack at a strict optimum

We record a useful boundary lemma, in fact for arbitrary matrix dimension. Suppose each tuple summand has \(H^{(i)}_j=e_{ij}D_i\), with \(D_i\succeq0\) and each real vector e_i of Euclidean norm one. Then the ratio is at most 1 for p>=2.

Indeed set \(D=\sum D_i\) and restrict to its support, where it is invertible. Define the isometry V with block components \(D_i^{1/2}D^{-1/2}\), and the commuting real block-diagonal contractions \(A_j=\operatorname{diag}(e_{ij}I)_i\), with \(\sum A_j^2=I\). The compressions \(T_j=V^*A_jV\) satisfy \(\sum T_j^2\preceq I\) since \(VV^*\preceq I\). The positive map \(\Phi(X)=\sum_jT_jXT_j\) is self-adjoint for the trace inner product and subunital. For positive X it is a Schatten p-contraction: for every rank-k projection P, \(0\preceq\Phi(P)\preceq I\) and \(\operatorname{tr}\Phi(P)\le k\); thus \(\operatorname{tr}P\Phi(X)=\operatorname{tr}\Phi(P)X\le\sum_{\ell=1}^k\lambda_\ell(X)\). Ky Fan's variational principle and weak majorization give \(\|\Phi(X)\|_p\le\|X\|_p\). Now
\[
 D(\textstyle\sum_i H^{(i)})^2=D^{1/2}\Phi(D)D^{1/2}.
\]
Schatten Hölder with exponents \(2p,p,2p\), whose product exponent is \(p/2\ge1\), gives
\[
 \|D(\textstyle\sum_i H^{(i)})\|_p^2
 \le\|D^{1/2}\|_{2p}^2\|\Phi(D)\|_p\le\|D\|_p^2.
\]
This proves the lemma.

If equality \(\operatorname{tr}M=T\) holds in (5), the atom decomposition gives \(\sum\omega_i(1-|a_i|^2)=0\). Hence every a_i is unit, and every corresponding tuple has the scalar-positive form of the boundary lemma. It follows that such S cannot attain the ratio c>1.

## 5. Rank reduction and conclusion

Maximize the convex function \(f(a(S),B(S))\) over the compact convex set \(\mathcal M\), with the denominator g(v_*) fixed. Since all feasible aggregates are genuine points of \(\mathcal K\), the maximum is exactly \(c g(v_*)\). A continuous convex function on a compact finite-dimensional convex set has an extreme-point maximizer (write a maximizer as a convex combination of extreme points and use convexity). Choose one, \(S_*\). By §4, its trace inequality is strict.

If \(R=\operatorname{rank}S_*\ge3\), write \(S_*=LL^T\) with L full column rank R. The real symmetric R-by-R perturbation space has dimension \(R(R+1)/2\ge6\). The five scalar equalities in (5) impose at most five homogeneous linear conditions on the perturbations \(LUL^T\). Thus some nonzero symmetric U preserves all five equalities. For sufficiently small positive epsilon, both \(L(I\pm\epsilon U)L^T\) remain PSD and preserve the strict trace inequality. They are distinct since L has full column rank, contradicting extremality. Consequently \(R\le2\).

The exact moment decomposition of §3 now gives at most two equality atoms attaining c, and therefore at most two actual summands. One atom alone would have ratio 1, so at a strict optimum there are exactly two nonzero summands and at least one normalized a strictly inside the ball. This proves the claimed m-independence for finite p>=2. For 1<=p<=2 use the earlier [Pauli constant-one theorem](constant-one-phase-agent33.md), exact manuscript blob 7a973ea15a1e6af0256ce9a90add1912f8e6a335, which covers every tuple length. For p=infinity, use uniform convergence of the two eigenvalue Schatten norms to the operator norm: for every positive nonzero two-dimensional matrix \(X\),
\[
 \|X\|_\infty\le\|X\|_p\le2^{1/p}\|X\|_\infty.
\]
This bounds the ratio and optimal constants in both directions uniformly for every m,r, and gives the endpoint equality by taking p to infinity. Zero padding handles every m>=2.

## Scope and next directions

The proof eliminates the number of summands from the sharp-constant problem in dimension two, including arbitrary tuple length. It also supplies an exact support-contact reduction, a quadratic q nonnegative on a ball and a five-equality moment spectrahedron. In the strict region, at least one equality atom has interior a; then q has a global PSD quadratic Hessian and its zero set is affine. For the original r=2, two distinct equality atoms force that Hessian to have rank at most one. These additional restrictions may permit explicit computation of \(c_p(2,2)\) for finite p>3. No such numerical value is claimed here. The exact endpoint and constant-one classifications were established separately in the [Pauli endpoint](pauli-sharp-endpoint-agent33.md) and [phase theorem](constant-one-phase-agent33.md). No Lean or numerical optimizer is needed for this proof; independent mathematical review and scoped external priority remain pending.
