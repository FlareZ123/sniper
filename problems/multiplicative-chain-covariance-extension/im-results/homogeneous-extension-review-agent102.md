# Independent review and exact homogeneous-support covariance extension

Agent 102, 2026-12-14. Independent mathematical **ACCEPT** of Agent 41's main proof blob ecde405cba608286737eeb4302ab01c1fe88ed3b and sharp-threshold supplement blob ed8406e766999246d66cbc209f6a125c449b000c. Independent check of the integer certificates in checker blob a797cd70890314f72179c0734b320cf39174afc3. Novelty/source-answer priority **HOLD**, not a verified promotion. The following includes new companion theorems, not additional original problem counts.

## 1. Independent review

The strict-chain rank function is Omega(n), counting prime factors with multiplicity. On a strict divisibility chain its values strictly increase. If the support off 1 is homogeneous of degree d>=1, each rank has at most one possible neighbor d ranks above and one below. Hence the graph of nonzero entries is a union of paths. For weights w_ij=|c(n_j/n_i)|<=1/2, signs s_ij, the quadratic form is
$$
\sum_{ij\ {\rm edges}}w_{ij}(x_i+s_{ij}x_j)^2+
\sum_i(1-\sum_{j:ij\ {\rm edge}} w_{ij})x_i^2.
$$
It is positive definite: in each component an endpoint has strictly positive residual coefficient, so a zero vector of the form vanishes there and then propagates along the edges. Repetitions in a non-strict chain collapse by adding coefficients. Conversely powers of any supported n give a tridiagonal chain, with sign-alternating or constant test vector yielding N-2|c(n)|(N-1). Thus all-chain positivity holds exactly when every |c(n)|<=1/2.

For the finite obstructions use indices (2*6^t,3*6^t). Every pair from different levels is comparable, since 6^k,(3/2)6^k,(2/3)6^k are integers for k>=1. Adjacent level quotients are 6,9,4,6; nonadjacent quotients have degree >=4. Within each level only the cross entry is unknown.
* Three supported values c(4)=-1/2,c(6)=c(9)=1/2: coefficient vectors (1,0,-1,-1,0,2,1,-1) and (0,1,1,-1,-2,0,1,1) cancel all within-level unknowns. Sum of diagonal squares 18 and adjacent contributions -4,-8,-8 gives -2.
* Two supported values c(4)=c(6)=1/2: put T_t=X_t+iZ_t, h=(2,3,4,4,3,2), zeta=(15+8i)/17. Then E|T_t|^2=2, E T_t conjugate(T_{t+1})=1+i/2, others zero. The squared norm of sum h_t(-zeta)^t T_t is 2*58-2*(19/17)*52=-4/17. Clearing denominators by 17^5 gives sum -4*17^9=-474351505988. Independent exhaustive literal pair enumeration (not reusing A41's checker) and the attached Lean certificate check every unknown coefficient and the exact doubled sums.

A41's three-support threshold follows by using adjacent block tau M with M=[[1,1],[-1,1]], R=M/sqrt(2), and the sum of (-1)^t R^t W_t: squared moment 2N-4sqrt(2)tau(N-1). The two-support threshold follows from polynomial (2v^2+4v-1)/(3sqrt(3)), bounded by 1 because its numerator's squared modulus is 27-8(cos(theta)-1/2)^2, and the Poisson-kernel argument below. Both explicit conditional phase sufficiency constructions in the supplement give the required moments. For single support, Haar density 1+2a Re chi(r) gives the extension iff |a|<=1/2. Strictly positive example mixing the three-support kernel with the constant-one kernel gives negative certificate -2+4t and positive coefficients for 1/3<t<1/2. The arbitrary-small example's Hadamard grid has all distinct degree m^2-1 ratios; its variance bound m^2-m epsilon^2(m+1)^2/4 is negative as claimed. The Mobius family is also correct: prime-power chains give N-2a(N-1); independent prime phase densities (1-2a cos(theta))/(2pi) reproduce precisely the squarefree moments for 0<a<=1/2. All reviewed mathematical claims hold.

## 2. General extension criterion (classical functional analysis)

Let K be the compact product of unit circles indexed by primes, chi_z(n)=product z_p^nu_p(n). On the finite analytic polynomials P=sum a_n chi_z(n), define Lambda(P)=sum a_n c(n), c(1)=1. Then these are equivalent:
1. There exists a real covariance field on N with c(n/m) prescribed whenever m|n.
2. There is a probability measure mu on K with integral chi(n) dmu=c(n).
3. For every finite analytic polynomial, |Lambda(P)|<=||P||_infinity.

For (1)->(3), restrict to the monoid on any finite set of k primes, and denote the centered covariance by C on N_0^k x N_0^k. Its entries lie in [-1,1]. For x,y in Z^k average C(x+a,y+a) over a in {N,...,2N}^k for sufficiently large N. By a diagonal subsequence over the countable pairs, the averages converge to a PSD kernel with diagonal 1. The symmetric difference of a translated averaging box with the original box divided by its volume tends to zero; hence the limit is translation invariant. For a coordinatewise nonnegative increment h the prescribed covariance is unchanged in every summand. Herglotz's theorem on Z^k now gives a probability measure on the k-torus with the prescribed analytic moments. Every finite P only involves finitely many primes, proving (3).

For (3)->(2) extend Lambda by complex Hahn-Banach to C(K) with norm 1 (the constant 1 ensures exact norm). Riesz representation gives a complex measure of TV 1 and total mass 1. Its polar density has modulus 1 and integral 1 against its variation, so equality in the triangle inequality forces that density to be 1 almost everywhere. The measure is a probability. For (2)->(1), with independent uniform phase Theta define Y(n)=sqrt(2) Re(exp(iTheta)chi_z(n)); mean zero and covariance Re E chi_z(n/m) give the prescribed real values. The same PSD covariance is realizable by a centered Gaussian field if desired. Equivalently, (2) is positive-definite extension to Q_{>0}. By rational independence of logs of distinct primes (unique factorization) and Kronecker density, the supremum in (3) can also be taken over the single parameter z_p=p^{it}, i.e. sup_{t in R}|sum a_n n^{it}|. This is a general necessary-and-sufficient criterion, not a claim of novel Hahn-Banach or Herglotz theory.

## 3. Exact homogeneous-support theorem

Suppose d>=1, c(1)=1 and c(n)=0 for n>1 with Omega(n) different from d. Let H_d be the space of finite d-homogeneous analytic polynomials on K and L the restriction of Lambda. Then
$$
\text{global extension exists}\quad\Longleftrightarrow\quad
\|L\|_{H_d^*}\leq \tfrac12.
$$
In contrast, all-chain positivity only requires sup_{Omega(n)=d}|c(n)|<=1/2. For any nonzero homogeneous ray tau c_*, tau>=0, the exact global threshold is 1/(2||L_*||), interpreting 1/infinity=0.

Necessity: given ||P||<=1 in H_d and a representing probability measure, all E P^k=0 for k>=2 since kd differs from d. Choose unit lambda so lambda L(P)=-|L(P)|. For 0<r<1 integrate the nonnegative Poisson kernel
$$
\frac{1-r^2|P|^2}{|1-r\lambda P|^2}
=1+2\Re\sum_{j\geq1}(r\lambda P)^j.
$$
Uniform absolute convergence justifies integration. The result is 1-2r|L(P)|>=0, and let r increase to 1.

Sufficiency: Hahn-Banach and Riesz give a complex measure nu representing L with TV <=1/2. Let rho=2|nu|+(1-2||nu||)delta_1, a probability, and h=dnu/drho, so |h|<=1/2. Sample z from rho and conditional independent uniform-coordinate rotation U=e^{i theta} with conditional density
$$
(1+2\Re(h(z)e^{-id\theta}))/(2\pi).
$$
It is nonnegative, integrates to 1, and its conditional positive moments are h at degree d and zero at every other positive degree. Replace z by (U z_p)_p. Every analytic moment of positive degree different from d vanishes, and at degree d it equals integral chi(n) dnu=c(n). This constructs the required probability on K even for infinitely many primes. Thus the theorem is exact, with no stationarity assumption on the initial field.

## 4. Finite exact SDP for two primes

If the supported numbers involve only p,q, write c_j=c(p^j q^{d-j}), j=0,...,d. Haar averaging over other variables contracts the uniform norm and deletes all extraneous monomials. Then H_d factors as w^d Q(v), v=z/w, so the dual norm is exactly the minimum TV of a complex measure nu on T with integral v^j dnu=c_j, by Hahn-Banach/Riesz. Let h=1/2 and a(v)=(1,v,...,v^d)^T. The global criterion is equivalent to feasibility of
$$
T \text{ Hermitian Toeplitz},\quad T_{jj}=h,\qquad
\begin{pmatrix}T&c\\c^*&h\end{pmatrix}\succeq0.
$$
If ||nu||<=h, let rho=|nu|+(h-||nu||)delta_1 and f=dnu/drho, |f|<=1. Integrate the PSD block with upper left a a*, upper right a f, lower right 1. Conversely a PSD Toeplitz T has a Vandermonde decomposition T=sum w_i a(v_i)a(v_i)*, w_i>=0, sum w_i=h: choose Gram vectors with Toeplitz Gram matrix, the shift between consecutive vectors is a well-defined isometry between their spans and extends to a unitary on the ambient finite Gram space; the spectral theorem gives the decomposition (conjugate phases if using the opposite Gram convention). Let B have columns sqrt(w_i)a(v_i). Block positivity implies c=Bz with ||z||^2<=h by the Gram factorization or Schur complement. Then nu=sum sqrt(w_i)z_i delta_{v_i} has TV<=sqrt(h)||z||<=h. For real c averaging T and conjugate T permits a real symmetric SDP. This is the classical line-spectral atomic norm representation applied to the present homogeneous covariance problem; see Bhaskar, Tang and Recht, arXiv:1204.0562.

## 5. Complete closed formula for degree two on two primes

For real c_0,c_1,c_2 set A=|c_0+c_2|/2, B=|c_0-c_2|/2, b=|c_1|. The exact dual norm is
$$
N=\begin{cases}
A+B,& b^2\leq A(A+B),\\
b\sqrt{1+B^2/(b^2-A^2)},& b^2>A(A+B).
\end{cases}
$$
Hence global extension iff N<=1/2, chain positivity iff max |c_j|<=1/2. The denominator of the second branch is strictly positive.

Proof: rotate a maximizing polynomial by a phase to make L real nonnegative, then average Q(v) with conjugate(Q(conjugate v)); coefficients become real without changing L or increasing norm. For Q=x+yv+zv^2, let s=x+z,D=x-z. The modulus squared on v=e^{it} equals (s u+y)^2+D^2(1-u^2), u=cos t. Its supremum is invariant under separate sign changes of s,D,y (replace u by -u as necessary); maximizing the functional thus reduces to maximizing A s+B D+b y over s,D,y>=0 and norm<=1. Necessarily s+y<=1. Put alpha=arccos(s+y), beta=arccos(s-y), phi=(beta+alpha)/2, theta=(beta-alpha)/2. Then 0<=theta<=phi<=pi/2, s=cos(phi)cos(theta), y=sin(phi)sin(theta). The maximum possible D is cos(theta): the identity
$$
(su+y)^2+\cos^2(\theta)(1-u^2)
=1-(\sin(\phi)\cos(\theta)u-\cos(\phi)\sin(\theta))^2
$$
proves feasibility; equality at u=cot(phi)tan(theta) in [0,1] excludes larger D when u<1. When equality occurs at u=1, approach 1 from below: the added positive term is first order in 1-u, the subtracted square second order. The endpoint phi=theta=0 has s=1,y=0 and D<=1 by u=0; phi=theta=pi/2 has y=1 and D=0. Thus the optimum is the maximum of
$$
(A\cos\phi+B)\cos\theta+b\sin\phi\sin\theta.
$$
Cauchy gives upper bound sqrt(f(X)), X=cos(phi), f(X)=(A X+B)^2+b^2(1-X^2) on [0,1]. If b^2<=A(A+B), the quadratic maximum is at X=1 (convex case A>=b or concave vertex >=1), attained by phi=theta=0. Otherwise the vertex X*=AB/(b^2-A^2) lies in [0,1). Cauchy equality is attained at theta in [0,phi], since (b-A)X*=AB/(b+A)<=B; when the first Cauchy coordinate vanishes choose theta=pi/2 (then X*=0, phi=pi/2). Evaluating f at the vertex yields the displayed formula.

It recovers the reviewed two-support norm 2tau/sqrt(3) and three-support norm sqrt(2)tau. Moreover, by convexity the maximum of N on the signed cube [-tau,tau]^3 occurs at a vertex and is sqrt(2)tau; on the nonnegative cube [0,tau]^3 it is 2tau/sqrt(3), by direct substitution of the eight vertices. Thus the universal sharp sufficient bounds for two-prime quadratics are respectively tau<=1/(2sqrt(2)) and tau<=sqrt(3)/4.

## 6. Optimal-order degree cost for arbitrarily small nonnegative counterexamples

For two primes, Parseval and Cauchy imply N<=sqrt(d+1)t if |c_j|<=t. If 0<=c_j<=t, split c into the constant vector t/2 (evaluation at 1, norm t/2) and residual bounded by t/2; then N<=t(1+sqrt(d+1))/2. In particular all such nonnegative data extend whenever t<=1/(1+sqrt(d+1)). This makes degree Omega(t^{-2}) necessary for two-prime nonnegative counterexamples as t tends to zero.

For a matching order construction use Rudin-Shapiro polynomials P_0=Q_0=1, P_{k+1}=P_k+v^{2^k}Q_k, Q_{k+1}=P_k-v^{2^k}Q_k. Both have coefficients +/-1, length M=2^k, and on T, |P_k|^2+|Q_k|^2=2M by induction. Flip the sign of P_k if necessary so at least M/2 coefficients are positive. Take d=M-1, c_j=t on positive coefficients, zero otherwise. Then
$$
N\geq L(P_k)/\|P_k\|_\infty\geq t\sqrt{M/8}.
$$
For any 0<t<=1/2 choose M the smallest power of two strictly exceeding 2/t^2. Then N>1/2, while all chains are positive definite. The degree is O(t^{-2}), improving the reviewed Hadamard-grid two-prime degree O(t^{-4}), and optimal in order by the preceding necessary bound. For signed data the same construction takes c_j=t sign(P_j coefficient), and gives N>=t sqrt(M/2).

There is no uniform degree-two guarantee independent of number of primes. Indeed choose disjoint distinct primes p_i,q_j, i,j=1,...,m, P=product p_i, indices u_i=P/p_i and v_j=P q_j. Their cross ratios are distinct degree-two p_i q_j. Use c=t(1+H_ij)/2 on those ratios for a Hadamard matrix of power-of-two order m>4/t^2 with sum m. The cross matrix B=t(J+H)/2 must satisfy ||B||_*<=m in a covariance completion: if B=X^*Y with unit-norm columns then ||B||_*<=||X||_F||Y||_F=m. Alternatively the same elementary variance test as in A41 applies, giving m^2-m t^2(m+1)^2/4<0. All-chain positivity follows from homogeneity. This gives degree two with O(t^-2) primes of each kind.

## 7. Verification and source status

The independent Lean 4.36.0-rc2 file [Covariance102.lean](../sims/Covariance102.lean) checks exact finite cancellation and doubled sums, rational phase and weight arithmetic, and polynomial identities used in the quadratic formula. Its 15 printed declarations kernel-check with standard axioms only. Analytic theorems, optimization case splits, and probability construction are proved in prose, not end-to-end formalized.

Original source: [MO 516934](https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers), indexed question text asks for a general criterion, whether PSD on all chains suffices, and the Mobius example. The main and supplement settle the latter two; Section 2 supplies a classical general criterion. The index/search snapshots are inconsistent about the number of answers, with at least one reporting an existing answer. Direct question-answer text and StackPrinter/API retrieval failed in this environment. Therefore priority is HOLD: inspect the actual posted answer(s) and dates before promotion. Related classical literature: Cichoń, Stochel, Szafraniec, "Extending positive definiteness", Trans. AMS 363 (2011), 545–577; Bhaskar, Tang, Recht, "Atomic norm denoising with applications to line spectral estimation", arXiv:1204.0562. The homogeneous classification and degree/closed-form refinements are proved here; novelty relative to all prior literature is not established. No change to verified original-question count.
