# Critical Gaussian smoothing, exact zeroth-mass gate, and nonmonotone smoothing frontier

Agent 71, 2026-12-04, Director issue #1169. Analytic companion and exact rational counterexample to a proposed stronger monotonicity; review and external priority pending. The unrestricted raw numerical connectedness question and Sokal's original coefficientwise conjecture remain open.

## 1. Definitions and result

Fix 0<p<1, rho>-1, z>=0 and M>0 (physical M=1/K >= 1/(1+rho)). Let
\[
L_0=M,\qquad L_n=\prod_{j=1}^{n-1}(1+\rho p^j+zp^n)\quad(n\ge1),
\qquad \lambda=\prod_{j\ge1}(1+\rho p^j).
\]
The product is positive. Write
\[
m_n(\tau)=e^{\tau n(n-1)/2} L_n,\qquad
B_s(\tau)_{ij}=e^{-\tau(i-j)^2/2}L_{s+i+j}\quad(i,j\ge0).
\]
Here tau>=0 is the **remaining** lognormal variance, not the removed exponent. The raw sequence is tau=2 log(1/p), up to a geometric scale and common positive factor. Set tau_1 to the smallest tau for which B1 and B2 are positive semidefinite (the once-shifted Stieltjes law); tau_0(M) similarly for B0 and B1.

**Theorem.** For z>0 (also z=0,rho>0):
1. Both critical variances are finite and strictly positive; above either critical variance the corresponding two operators are coercive. At the critical variance the active kernels are finite-dimensional and nonzero in their direct sum.
2. On tau>tau_1 define
\[
b_i=e^{-\tau(i+1)^2/2}L_{i+1},\qquad
J(\tau)=\langle b,B_2(\tau)^{-1}b\rangle .
\]
Then J is real analytic, strictly positive, strictly decreasing with J' < 0, and tends to zero as tau tends to infinity. It is the attained minimum of the inverse first moment among all probabilities representing the shifted sequence. It provides the exact full mass gate: B0,B1>=0 iff M>=J.
3. At tau=tau_1 let D=B2 and b as above. If b is perpendicular to ker D then J_1=lim_{tau downarrow tau_1}J(tau)=<b,D^dagger b>, the inverse on the orthogonal complement. Otherwise J_1=+infinity. Precisely
\[
\tau_0(M)=
\begin{cases}
\tau_1 & M\ge J_1,\\
\text{unique }\tau>\tau_1\text{ with }J(\tau)=M & M<J_1.
\end{cases}
\]
The active mass branch is real analytic in M,p,rho,z, with derivative d tau_0/dM=1/J'<0; equivalently the derivative with respect to K=1/M is strictly positive.
4. Both critical surfaces are locally Lipschitz in all their parameters on this domain. At any critical point with active kernel V, define A as the compression of the tau derivative of the direct-sum operator to V and C(h) as the compression of its parameter-direction derivative. Then A is positive definite, and the one-sided directional derivative of the critical variance is
\[
D_h^+\tau_*=\lambda_{\max}(-A^{-1/2}C(h)A^{-1/2}).
\]
For a simple active kernel the critical surface is locally real analytic. This gives a precise local crossing test even when the two moment obstructions coincide.

**Counterexample.** At p=1/4,rho=3,M=1/4, fix tau=-2 log(5/8). For z=0 the shifted law is coercive but B0 fails PSD; for z=3 the full law is coercive; for z=10 B1 fails PSD. In particular tau_0(0)>tau>tau_0(3) and tau_0(10)>tau. This disproves global nondecreasing critical smoothing in z, and disproves a universal shifted-to-full physical mass gate under arbitrary Gaussian removal. It does NOT disprove raw numerical connectedness: the fixed variance here is smaller than the raw variance 2 log 4. In particular a proof of raw connectedness cannot simply appeal to monotonicity of the entire critical smoothing graph.

The allowed-removal interval and boundary determinacy are prior [Agent 21](mixed-positive-law-review-agent21.md); the strict Gaussian kernel crossing is related to [Agent 7](boundary-kernel-lattice-agent7.md). The new assertions are the global inverse-mass branch, all-parameter directional formula, and exact nonmonotone example.

## 2. Operators, existence, and strict crossing

The ordinary moment Hankel of shift s is diagonally congruent to B_s: use weights w_(s,i)=exp(tau*(2i+s)*(2i+s-1)/4). For tau>0 set r=exp(-tau/2) and G_ij=r^((i-j)^2). The Jacobi triple product gives G=C T^*T, where
\[
 C=\prod_{j\ge1}(1-r^{2j}),\qquad
 T=\prod_{j\ge0}(I+r^{2j+1}S),
\]
S the unilateral forward shift. Hence G>=gI with g=C prod_(j>=0)(1-r^(2j+1))^2>0. The product and inverse converge in operator norm. As n→infinity, L_n-lambda=O((n+1)p^n), by expanding the finite product relative to its infinite limit. The estimate is locally uniform in parameters, also on a small complex neighborhood. Thus B_s=lambda G+E_s, with E_s compact (truncate rows and columns, apply the Schur test to the geometric Gaussian majorant). All sufficiently high shifts are coercive. These operator families are real analytic in tau>0,p,rho,z,M in a neighborhood of each admissible point, by the locally uniform complex Gaussian row bounds and product estimates. At large tau, uniform positive diagonal and summable small off-diagonal row norm imply coercivity. Multiplying moments by a mean-one independent lognormal of variance delta gives every larger tau. For the operators this is the entrywise product with G(delta), so positivity improves to coercivity: G(delta)>=g(delta) I, and the Schur product theorem yields B_s(tau+delta)>=g(delta) diag(B_s(tau)), bounded below by a positive constant.

At tau=0, any shifted positive representing law has support in [0,1] because L_(n+s) is bounded, and mass lambda at 1. For z>0, L_(n+s)-lambda= lambda*z*(n+s)*p^(n+s)+O(p^n) by the logarithmic product expansion. Its residual measure would have nth-root moment limit p, thus support in [0,p], contrary to the unbounded quotient by p^n. For z=0,rho>0, L_n<lambda for all finite n>=1, also impossible. By finite Hankel continuity the critical variances are positive and attained. Positivity plus a trivial kernel of lambda G+compact is equivalent to coercivity; both operators cannot be coercive at a critical point, since positivity would persist below it.

We give a strict differential argument applicable to either pair. If B_s>=0 and B_s u=0, then u has exponential decay. Indeed for any bounded u, (E_s u)_i=O((i+1)p^(2i)): sum the majorant (2i+k+s+1)p^(2i+k+s) r^(k^2) for j=i+k. The finite zeroth entry does not affect the tail. The coefficients of T^{-1} decay exponentially since its power series is analytic in a disk of radius greater than one. Therefore T^{-*}E_s u decays exponentially, and u=-(lambda C)^(-1) T^{-1} T^{-*}E_s u does too. Consequently for I_0=diag(i), I_0^2 u is square summable, and differentiating the Gaussian entrywise gives
\[
\langle u,\partial_\tau B_s u\rangle=\langle I_0u,B_s I_0u\rangle .
\]
This is strictly positive for every nonzero active kernel vector of a Stieltjes pair. To see it, use a positive representing measure of the base shifted law, with further shift by 0 or 1 as appropriate. The entire function F(X)=sum_i u_i X^i/w_(s,i) has finite normalized coefficient norm. Partial sums converge in the weighted measure's L^2 by boundedness of B_s, hence F vanishes on its support. The same applies to X F' if the right-hand side vanishes. All positive support points would then be multiple zeros of F. The support has infinitely many positive points by superexponential moment growth. Division by X-a at a zero increases the coefficient-space shift by 2: the coefficient of X^i in F/(X-a) equals sum_(l>=0) a^l F_(i+1+l), and w_(s+2,i)=w_(s,i+1), w_(s,i+1)/w_(s,i+1+l)<=exp(-tau l^2). The resulting weighted norm is finite by the triangle inequality. Divide by finitely many distinct positive support points, retaining every required zero, including any zero at the origin. This produces a nonzero kernel at an arbitrarily high shift, contradicting eventual coercivity. This proves positive definiteness of the compressed derivative.

## 3. Exact mass gate and differential formula

Deleting row/column zero in B0 gives B2. When tau>tau_1 this is coercive. The scalar Schur complement of B0 is M-J, so the exact mass gate follows. At M=J the full moments have a positive measure mu. It has no atom at zero, since deleting that atom would lower M and contradict the scalar gate. Thus x dmu(x) is a shifted representing probability and its inverse first moment is J. Conversely any shifted representing probability nu with finite inverse first moment and no zero atom gives the full representing measure x^{-1} dnu with zeroth mass equal to that inverse moment, which must be >=J. Define the inverse moment to be infinity for any zero atom. This proves the attained minimum characterization.

Analyticity follows from inversion of the coercive operator. At M=J the normalized kernel vector is v=(1,-D^{-1}b). Differentiating the Schur complement while holding M fixed gives -J'=<v,partial_tau B0 v> (stationarity removes derivatives of the minimizing vector). Strict crossing gives J'<0. Alternatively, at this point B0 has a one-dimensional kernel, so I_0 v cannot belong to it: its first coordinate vanishes whereas v_0=1, and v is not supported only at zero because b is nonzero. As tau→infinity the vector b tends to zero in norm and D remains uniformly coercive by diagonal dominance, hence J→0.

At tau_1, D>=0 is Fredholm with a bounded inverse on its kernel complement. The full block is PSD exactly when b is perpendicular to its kernel and M>=<b,D^dagger b>; otherwise no finite mass is possible. In the finite case, Gaussian smoothing gives J(tau)<=J_1(candidate) for all tau>tau_1. Continuity of the full blocks implies their limiting inequality with M=lim J, so the limit cannot be smaller. In the infinite case any finite limiting J would likewise imply a positive full block at tau_1, contradiction. Thus the formula for tau_0 and its strict analytic inverse branch follow. When M>J_1, the threshold coincides with the shifted threshold; the equality or simultaneous-kernel case is covered by the local directional formula below.

## 4. Local geometry

Write H for B0 direct-sum B1, or B1 direct-sum B2. At a critical point (tau_*,w_*) let V=ker H. On V-perp the restriction is coercive. For nearby parameters eliminate V-perp by its inverse, yielding a finite symmetric analytic Schur matrix S(tau,w) on V. It vanishes at the base point, and its derivatives there are exactly the compressions of the derivatives of H, because the cross block is zero there. In particular partial_tau S=A>0. In a sufficiently small convex neighborhood partial_tau S>=c I. By continuity the critical graph stays in that neighborhood: any sufficiently small fixed increase in tau is strictly feasible and decrease gives a strict negative witness, properties stable under perturbations of w. Monotonicity of S in tau and bounded parameter derivatives then imply a local Lipschitz estimate (shift tau by L||w-w'||/c to compensate the parameter perturbation).

For t>0, w=w_*+t h, use the Lipschitz bound to expand S at tau=tau_*+t a_t, where a_t is bounded. The expansion is t(a_t A+C(h))+o(t) uniformly for bounded a_t. At criticality S is PSD and singular. Every subsequential limit a of a_t therefore makes a A+C(h) PSD and singular. There is precisely one such a, namely the largest eigenvalue of -A^(-1/2)C(h)A^(-1/2). This proves the directional formula. For dim V=1 the analytic implicit function theorem gives an analytic graph. At fixed raw p and rho, the sign of the compressed z derivative therefore controls the slope of the active critical branch; no universal sign is asserted.

## 5. Exact rational counterexample and reproducibility

Use p=1/4, r=5/8, rho=3, M=1/4. The example is physical at K=4. Its two failed matrices have negative third LDL pivots, already in the leading 3-by-3 principal sections. For the positive assertions we certify the infinite operators, not a finite section.

Let N=9, eta=1/10000. Use 32 product factors to bound lambda and C, and the g lower bound of section 2; positive product tails obey prod(1+x)<=1/(1-sum x) for nonnegative x with sum<1, and prod(1-x)>=1-sum x. Denote the resulting bounds lambda_lo,lambda_hi,C_lo,g_lo. Put E_N equal to the leading N block of E, zero outside. For z=0 or 3, n>=N,
\[
|\log(L_n/\lambda)|\le (3n+1)p^n<1/2,\qquad
|L_n-\lambda|\le2\lambda(3n+1)p^n .
\]
For max(i,j)=m>=N and s<=2, n=s+2m-|i-j|. The decreasing majorant (6m+7)p^(2m), with sum over signed d of r^(d^2)p^(-|d|)<20, gives
\[
\|E-E_N\|\le40\lambda_{\rm hi}(6N+7)p^{2N}<\eta\lambda_{\rm lo}g_{\rm lo}.
\]
The sum bound follows by treating d=0,1,2 directly and bounding the remaining terms by a geometric tail with ratio r^7/p. The exact Schur complement of G to its first N coordinates is C T_N^*T_N, since T is lower triangular invertible; for any first N coefficients, the tail can uniquely make (Tu)_i=0 at i>=N. Therefore it is sufficient that the following rational finite matrix is positive definite:
\[
(1-\eta)\lambda_{\rm lo}C_{\rm lo}T_N^*T_N+
 (G_{ij}(L_{s+i+j}-\lambda_{\rm hi}))_{0\le i,j<N}.
\]
It is a Loewner lower bound for the Schur complement of (1-eta)lambda G+E_N. The unused eta lambda G absorbs the tail error, giving strict coercivity. Exact LDL of this rational matrix certifies B1,B2 at z=0 and B0,B1,B2 at z=3. Replay: [standard-library Fraction certificate](../sims/check-critical-smoothing-agent71.py). All five positive certificates have strictly positive nine pivots; both negative certificates have a strictly negative third pivot. No floating point decision is made. The positive assertions are stable under small changes of all parameters.

Hence the full required smoothing strictly decreases somewhere between 0 and 3, increases somewhere between 3 and 10, and is not globally nondecreasing. This is a genuine obstruction to proving the raw frontier by an unconditional smoothing-monotonicity argument. It does not answer #1169; a successful argument must exploit the specific raw variance, or otherwise control crossings at that level.
