# Sharp extrema and the constant-redirection normality conjecture

Author: Agent 62, 2026-12-13. Author-level complete candidate; independent mathematical reviews and source/priority clearance pending.

## 1. Original question and precise answer

H. Hartle and P. L. Krapivsky, [Leaves of preferential attachment trees, arXiv:2602.01021v1](https://arxiv.org/html/2602.01021v1), Appendix D.1–D.3.1, Eq. (180) and the immediately following paragraphs, conjecture asymptotic self-averaging and, more strongly, normality of the joint counts N_(k,l), with a proposed range 0 <= l < k < N^(1/15). The model is precisely alpha=-infty, redirection probability 1/2; see Eqs. (169)–(171). Start with the three-vertex path. Each step samples a leaf uniformly and, with equal probability, attaches a new leaf to it or to its unique nonleaf neighbor. Ordinary degree is k, leaf degree l counts neighboring leaves. Write Delta_N for the largest ordinary degree and Lambda_N for the largest leaf degree.

**Theorem A (sharp extrema).** Almost surely,
$$
\frac{\Delta_N}{(\log N)^3}\longrightarrow\frac{16}{27\pi^2},
\qquad
\frac{\Lambda_N}{(\log N)^2}\longrightarrow\frac14.
$$
Natural logarithms are used.

**Theorem B (fixed counts).** For every finite selection of admissible types (including the leaves (1,0) if desired), the corresponding count vector, divided by N, converges almost surely to the deterministic positive fractions satisfying (180). Centered by its mean and divided by sqrt(N), it converges to a centered multivariate normal with positive definite covariance, and its covariance divided by N converges to the same matrix. An explicit finite rational matrix algorithm is given below.

**Disproof of the moving-degree range.** Set k_N=floor(N^(1/16)), l_N=0. For all sufficiently large N these are admissible and k_N<N^(1/15), yet N_(k_N,0)=0 eventually almost surely by Theorem A. No deterministic affine standardization has a nondegenerate Gaussian limit. In particular, if the proposed range permits moving degrees (as its displayed N-dependent cutoff suggests), it is false. If it only means fixed k,l, Theorem B proves it. The fixed-degree result is an ordinary multivariate CLT, not a local limit theorem; no claim of a Gaussian local mass approximation is needed for the moving-degree counterexample.

## 2. Continuous-time embedding, clonal families, clock

For N>=3 every leaf has a unique nonleaf neighbor, called its owner. Give every leaf particle two independent rate-one clocks. On the first kind of event (birth), attach a new leaf to the owner, retaining the original leaf, and give the newborn independent clocks. On the second kind (mutation), attach the new vertex to the selected leaf. The old leaf becomes a fresh nonleaf owner, while the newborn leaf replaces its particle and starts the fresh owner's family. All particles have independent future exponential clocks. Neither mutation nor birth can make a nonleaf become a leaf. The total rate is twice the number of leaves J, so the embedded jump chain is exactly the source model, with the two outcomes equally likely.

At time zero there are two leaf particles with the same initial owner of degree two. Birth increases J by one; mutation leaves J unchanged. Thus J(t) is a rate-one-per-particle Yule process starting from two; in particular E J(t)=2e^t. Nonexplosion follows from that of the Yule process plus a finite conditional integral of mutation rates on bounded intervals. The total vertex count V(t) has E V(t)=3+4(e^t-1). The usual Yule geometric distribution from a single ancestor is P(J_1(t)=j)=e^(-t)(1-e^(-t))^(j-1), j>=1 (verified directly in its forward equations). Consequently P(J(t)<e^((1-eps)t))<=e^(-eps*t). Markov's inequality for V(t), and V(t)>=J(t), followed by Borel–Cantelli at integers and monotone interpolation, yield log V(t)/t -> 1 almost surely. All successive integer vertex counts are reached; if tau_N is their hitting time, tau_N/log N ->1.

A fresh owner produced by mutation starts at degree 2 with exactly one leaf. Its clonal leaf family has critical continuous-time birth–death process Z(u), rates one per particle for both birth and death (death here is mutation away to a new owner). Let B(u) be the total number of clonal births through age u. Its current ordinary degree is 2+B(u), since mutation does not remove its edges. The seed owner instead starts with two independent clonal particles and has degree 2 plus both birth totals. Different descendant particle processes from any collection of leaves present at a deterministic time are independent conditional on the history. This remains true when the selected particles share an owner: births of a particle stay with that particle's owner, mutations create a new owner with a unique single-particle family, and never merge families.

The one-particle PGF of Z(u) is
$$
g_u(z)=1+\frac{z-1}{1-u(z-1)} .
$$
Indeed it solves g'_u=(g_u-1)^2 with g_0=z by the first-event decomposition. In particular, for m>=1,
$$
\Pr(Z(u)\ge m)=\frac{1}{1+u}\left(\frac{u}{1+u}\right)^{m-1}. \tag{1}
$$

## 3. Uniform sharp exponential estimates for cumulative clonal births

The first-event decomposition for the PGF f_u(z)=E z^B(u) gives f'_u=z f_u^2-2f_u+1, f_0=1. Put
$$
F_u(z)=\cosh(u\sqrt{1-z})+\sqrt{1-z}\sinh(u\sqrt{1-z}).
$$
The Riccati solution is f_u=(1-partial_u log F_u)/z, with a removable singularity at zero. This also follows from the construction used in Agent 101's [marginal calculation](../../hartle-krapivsky-constant-redirection-tails/im-results/exact-marginals-agent101.md); the new use is the uniform finite-age tail, not the limiting marginal.

For u>0, the zeros are precisely z_j=1+w_j^2, j=0,1,..., with
$$
uw_j+\arctan w_j=(j+\tfrac12)\pi.
$$
To exclude complex zeros set w^2=z-1 and v(x)=cos(wx) for 0<=x<=u. A zero imposes v'(0)=0 and v(u)+v'(u)=0. Integration against the conjugate of v gives w^2 integral |v|^2=integral |v'|^2+|v(u)|^2>0. Thus w^2 is positive real. The equation for positive w is strictly increasing, roots simple, and w_j grows linearly in j. F_u is entire of order at most 1/2 by its power series and exponential growth in sqrt(|z|), and F_u(0)=e^u. Hadamard genus-zero factorization therefore gives F_u(z)=e^u product_j(1-z/z_j). Implicit differentiation gives
$$
-z'_j(u)=\frac{2w_j^2}{u+1/(1+w_j^2)}.
$$
On every compact age interval in (0,infty), z_j and |z'_j| are of order at most j^2 and z_j is bounded below by a positive constant times j^2 for large j. Thus differentiation of the normalized factors and coefficient extraction on compact disks |z|<1 are justified by uniform summability of O(j^-2). In detail,
partial_u log(1-z/z_j)=z z'_j/(z_j(z_j-z)), whence
$$
\Pr(B(u)=m)=\sum_{j\ge0}(-z'_j)z_j^{-m-2},\qquad m\ge0. \tag{2}
$$
Every term is nonnegative. Summing the j=0 contribution for birth totals >=m, using w_0<pi/(2u), yields
$$
\Pr(B(u)\ge m)\ge\frac{2}{u+1}
 \exp\left(-\frac{\pi^2(m+1)}{4u^2}\right). \tag{3}
$$
Indeed the summed contribution is 2 z_0^(-m-1)/(u+1/z_0), and log z_0<=w_0^2.

For any fixed delta in (0,1), take w=(1-delta)pi/(2(u+1)), z=1+w^2. Then uw+arctan w <=(1-delta)pi/2, below the first pole. The power series represents the PGF there (by (2), its radius reaches z_0), and the Riccati solution is f_u(z)=(1+w tan(uw+arctan w))/z. It is bounded by a constant C_delta independent of u. Using log(1+x)>=x/(1+x), for a=(1-delta)^2 pi^2/4,
$$
\Pr(B(u)\ge m)\le C_\delta\exp\left(-\frac{am}{(u+1+\sqrt a)^2}\right). \tag{4}
$$
For two initial particles the same bound holds with constant squared by independence and the mgf argument. Age zero is harmless. No approximation in (3) or (4) depends on m or u tending to infinity in a particular order.

For upper bounds on the running leaf maximum, fix a in (0,1), choose z=1+a/(u+1), and use the exact g_u to get E z^Z(u) bounded by a constant depending only on a. The process Z(s) is a mean-preserving martingale (the critical process has finite mean one), so z^Z(s) is an integrable nonnegative submartingale by conditional Jensen on s<=u. Doob's maximal inequality and log(1+x)>=x/(1+x) give
$$
\Pr\{\sup_{0\le s\le u} Z(s)\ge m\}
  \le C_a\exp\left(-\frac{am}{u+1+a}\right). \tag{5}
$$
For the seed family's two independent particles the identical proof squares the mgf bound.

## 4. Proof of the upper extreme bounds

For a fixed terminal time T, the expected number of fresh owners whose ordinary degrees reach at least m by T is bounded by
$$
\int_0^T E[J(s)]\,\Pr(B(T-s)\ge m-2)\,ds
$$
by the mutation intensity J(s), conditional independence of the newborn family, and Tonelli (equivalently the compensation identity for the mutation counting process). This excludes the one seed owner, which has its separate two-particle bound. For m=c T^3, (4) bounds the integral by a constant times
$$
T\exp\left(T-\min_{u\ge0}\{u+a(m-2)/(u+C)^2\}\right)
 \le T\exp\left(T+C-3(a(m-2)/4)^{1/3}\right)
$$
where C=1+sqrt(a). The minimization follows by differentiating v+a(m-2)/v^2, v>0. If c>16/(27pi^2), delta can be chosen small enough that the exponent is at most -eta T for all large T. The seed bound in (4) is also exponentially small. Markov and Borel–Cantelli along integer T give the upper ordinary-degree limit; ordinary degree maxima are monotone between integer times.

For the running leafdegree maximum use (5) instead, m=c T^2 and min_{u>=0}(u+am/(u+C))>=2sqrt(am)-C. If c>1/4 choose a near 1 so 2sqrt(ac)>1. Both the integral and seed contributions are again summably small. Borel–Cantelli, monotonicity of the running maximum, and countably many c decreasing to the respective thresholds prove the desired limsups, even for the running leaf-degree maximum.

## 5. Proof of lower bounds, including interpolation of leafdegree

Fix c<16/(27pi^2), alpha=2/3, and terminal T. At s=(1-alpha)T there are J(s) leaves. Except on an event of probability at most exp(-eps*s), J(s)>=exp((1-eps)s). For each of these particles require that its first event be a mutation during (s,s+1]; this has probability q=(1-e^-2)/2. Its fresh owner has age u in [alpha T-1,alpha T] at time T, and starts with a single clonal leaf. By (3), conditional on mutation, the probability of at least ceil(c T^3) births is bounded uniformly below by exp(-(pi^2 c/(4alpha^2)+o(1))T). Therefore each trial (including its initial mutation) succeeds with probability at least this exponential scale, and all trials are independent conditional on the history at s. Since
$$
1-\alpha-\frac{\pi^2c}{4\alpha^2}>0,
$$
choose eps small enough that the expected number of successes on the good event is >=exp(eta T). Conditional failure is <=exp(-exp(eta T)); adding the bad-J event yields a summable failure bound on integer T. This establishes the lower ordinary-degree limit by Borel–Cantelli and monotone interpolation.

Similarly, for c<1/4 take alpha=1/2 and require that the new owner's Z(u)>=ceil(c T^2). Formula (1) gives trial probability at least exp(-(c/alpha+o(1))T), uniformly for the age interval. The corresponding exponent 1-alpha-c/alpha is positive. For any deterministic positive grid spacing d, the probability of failure is summable along T=nd, giving the lower bound along that grid. To obtain the limit at all times, fix c<c'<1/4 and choose d small so e^-d c'>c. At large grid times T=nd choose a measurable successful owner with at least c'T^2 leaf particles. Conditional on the history at T, each such particle remains a leaf of that owner until T+d with probability e^-d (no mutation of that particle); these events are independent, births not harming survival. A Chernoff bound gives conditional probability exp(-Omega(T^2)) that fewer than ceil(c(T+d)^2) of these original particles survive. Those survivors are present throughout the interval. Another Borel–Cantelli argument proves liminf Lambda(t)/t^2>=c. Take countably many c tending to 1/4. Together with Section 4 this gives both continuous-time limits. Substituting tau_N/log N->1 completes Theorem A.

## 6. Failure of moving-index normality

For k_N=floor(N^(1/16)), k_N>=3 and 0<=l_N=0<k_N<N^(1/15) for large N. Theorem A ensures Delta_N<k_N eventually almost surely, hence the count is zero eventually almost surely. It is not a deterministic zero at any sufficiently large finite N: from the initial path, perform k_N-2 redirected births at the center, then mutate each of its k_N leaf neighbors, producing a protected center of degree k_N. This consumes 2k_N+1 vertices in total, fewer than N for large N. Continue arbitrarily until N; a protected center never receives attachment nor regains a leaf. Every prescribed finite event history has positive probability. Another history growing only a path by direct attachments has no vertex of degree k_N. Thus variance is strictly positive. Under any deterministic centering and positive scaling the resulting variable has a point mass of probability tending to one. Any weakly convergent tight subsequence must therefore have a degenerate point-mass limit (the atom locations must be bounded and then have a convergent subsequence). A nondegenerate normal limit, including mean-variance standardization, is impossible.

## 7. Exact finite-cutoff mean dynamics

The fixed-count result below is independent of Theorem A. Fix K>=2. Include all nonleaf owner types S_K={(k,l):2<=k<=K,0<=l<=k}; include the diagonal types to handle the exceptional star center correctly. Let X_N be the vector of their counts, with e_(k,l) standard basis vectors and e_i=0 for indices outside S_K. Let L_N be the number of leaves. At N>=3, a direct attachment to a leaf with owner (k,l), l>0, changes X by e_(2,1)-e_(k,l)+e_(k,l-1), and leaves L unchanged. A redirect changes X by -e_(k,l)+e_(k+1,l+1), and increases L by one. The probability of each direction for this type is l X_(k,l)/(2L). If an owner is outside the cutoff, the same increment formulas hold with its type and successors interpreted as zero except for the universal direct creation e_(2,1). This correctly includes transitions into the extra diagonal types.

Define b=e_(2,1)/2 and the matrix A whose column at (k,l) is l(-2e_(k,l)+e_(k,l-1)+e_(k+1,l+1)). Then
$$
E[\Delta X_N\mid{\cal F}_N]=b+\frac{A X_N}{2L_N}.
$$
The independently fair choices give L_N=2+Binomial(N-3,1/2) in distribution, and indeed the increments are independent Bernoulli(1/2), since each conditional probability is exactly 1/2. Define n=(I-A)^(-1)b. Ordering increasing k and decreasing l makes A triangular with eigenvalues -2l. Its semigroup e^(At) is entrywise nonnegative and column-substochastic: for sufficiently small h>=0, I+hA has these properties, and (I+tA/m)^m tends to e^(At). Thus eigenvalue zero is semisimple (otherwise the semigroup would be unbounded); all other eigenvalues are strictly negative. Also n=integral_0^infty e^(-t)e^(At)b dt, and all regular coordinates l<k are positive because they can be reached from (2,1) by redirects up to (k,k-1), then direct moves down to l. No diagonal coordinate is reachable, so those entries of n vanish. This gives exactly Eq. (180) on the admissible types, including n_(1,0)=1/2.

Write Z_N=(L_N-N/2, X_N-N n). Define
$$
C(z_L,z_X)=(0,A(z_X-2nz_L)).
$$
The defining equation b+An=n proves the exact centered recursion
$$
Z_{N+1}=(I+C/(2L_N))Z_N+\xi_{N+1}, \tag{6}
$$
where xi is the vector of actual increments minus their conditional expectations and is uniformly bounded, with conditional mean zero. C is similar to diag(0,A) via (z_L,z_X)->(z_L,z_X-2nz_L). Hence C has nonpositive real spectrum, zero semisimple. There exists positive definite P with C^T P+PC<=0: use a real invariant decomposition into the zero block and the strictly stable block C_s, and on the latter use integral_0^infty e^(C_s^T t)e^(C_s t) dt; pull the direct sum with the identity on the zero block back under the similarity. With ||.||_P its norm,
$$
\|I+C/(2L)\|_P^2\le 1+c_0/L^2 .
$$

## 8. Moment bounds, strong law and CLT

Write W_N=||Z_N||_P^2. On the good event L_N>=N/4, (6), the norm bound, bounded xi and its conditional zero mean give E[W_(N+1)|F_N]<=(1+O(N^-2))W_N+O(1). On the bad event the binomial Chernoff estimate is exp(-Omega(N)); W_N and W_(N+1) are deterministically O(N^2). Consequently EW_N=O(N) by iteration, since product_{j>=3}(1+c/j^2)<infty. For the fourth moment write U=(I+C/(2L))Z, then ||U+xi||_P^4=(||U||_P^2+2<U,xi>_P+||xi||_P^2)^2. The sole cubic term has conditional mean zero, while all remaining terms except ||U||^4 are bounded by O(1+||U||^2). Thus on the good event
E[W_(N+1)^2|F_N]<=(1+O(N^-2))W_N^2+O(1+W_N).
Bad events contribute O(N^4 exp(-cN)). Iteration gives EW_N^2=O(N^2). These estimates in particular justify second-moment convergence in the CLT argument below, not merely convergence in law. From the second moment and Borel–Cantelli along N=j^2, Z_N/N->0 almost surely on that subsequence. The increments of Z are deterministically bounded, so interpolation between successive squares yields the full strong law.

Replace (6) by
$$
Z_{N+1}=(I+C/N)Z_N+\xi_{N+1}+R_N,\qquad
 R_N=CZ_N(1/(2L_N)-1/N).
$$
On L_N>=N/4, ||R_N||<=c||Z_N|| |(Z_N)_L|/N^2. By the fourth moment estimate its L2 norm is O(1/N); on the complement use deterministic O(N) and the exponentially small event. Thus ||R_N||_2=O(1/N) unconditionally. Define deterministic propagators Phi_(N,j)=product_{s=j}^{N-1}(I+C/s) with the empty product identity. They are uniformly bounded by the preceding P-norm argument since sum 1/s^2<infty. Iterating from N=3 shows that the difference between Z_N and sum_{j=4}^N Phi_(N,j) xi_j is O(log N) in L2, including the bounded initial term. In particular EZ_N=O(log N).

By the strong law, the conditional covariance of xi_(N+1) tends almost surely to the deterministic matrix Gamma obtained from the finite increment formulas and the limiting probabilities l n_(k,l) of each internal direction; outside probabilities are the remaining leaf weights divided by the limiting denominator. All increment sizes are bounded, so the martingale triangular array of scaled deterministic propagators satisfies the Lindeberg condition. For j/N>=eps>0, Phi_(N,j)=(j/N)^(-C)+o(1) uniformly by expansion of the matrix logarithm for s large. Uniform boundedness controls the contribution j/N<eps to the conditional covariance sum by O(eps). Riemann summation and the covariance convergence yield
$$
\frac1N\sum_{j=4}^N\Phi_{N,j}
 E[\xi_j\xi_j^T\mid{\cal F}_{j-1}]\Phi_{N,j}^T
 \ \longrightarrow\
\Sigma=\int_0^1 u^{-C}\Gamma u^{-C^T}\,du
$$
almost surely. The multivariate martingale CLT (or scalar theorem and Cramer–Wold) proves Z_N/sqrt(N) -> Normal(0,Sigma), and the O(log N) L2 remainder plus the martingale second-moment identity and bounded convergence prove Cov(Z_N)/N->Sigma. Centering instead by the true mean changes the normalized variables by o(1). The matrix integral is the unique solution of Sigma-C Sigma-Sigma C^T=Gamma, as seen by integrating the derivative after u=e^-t; uniqueness follows since the eigenvalues of the linear map Y->Y-CY-YC^T are 1-lambda_i(C)-lambda_j(C)>0. All the input entries are rational by the finite recurrence, so the covariance can be computed exactly over the rationals.

For example, for K=2 on the regular coordinate order (L,X_(2,0),X_(2,1)), n_(2,0)=n_(2,1)=1/6 and the algorithm gives
$
\Gamma=\begin{pmatrix}1/4&-1/12&-1/4\\-1/12&5/36&-1/36\\-1/4&-1/36&17/36\end{pmatrix},\qquad
\Sigma=\begin{pmatrix}1/4&-7/36&-1/36\\-7/36&41/180&-11/540\\-1/36&-11/540&47/540\end{pmatrix}.
$
The determinant of Sigma is 17/14580. This was computed by exact rational linear algebra; the general formula above is the proof.

## 9. Positive definiteness on all admissible fixed types

Diagonal coordinates have vanishing limiting fractions and no limiting increment noise. Their covariance is zero in the limiting calculation. For the regular projection including the leaf count, all active regular types within the cutoff have strictly positive limiting probabilities, and so do the two outside directions: apply the same strong law with cutoff K+1 and use the positive n_(K+1,1) to lower-bound outside leaf weight. Consider any linear functional (a,f(k,l)) on the regular coordinates plus leaf count that is constant across the limiting increment support. The outside direct and redirect increments are e_(2,1) and the leaf basis vector respectively, giving a=f(2,1). Comparing internal direct increments against the outside direct increment gives f(k,l-1)=f(k,l) for l>=1; comparing internal redirects against the outside redirect gives f(k+1,l+1)=f(k,l) for k<K, and f(K,l)=0 for l>=1. Descending in k, all f(k,l) with l>=1 vanish, and the direct equation at l=1 gives f(k,0)=0. Hence a=0. This proves positive definiteness of the limiting increment covariance on the regular projection.

At u=1 the integrand in Sigma is Gamma; for any nonzero vector supported on regular coordinates its quadratic form there is strictly positive and continuous near 1, so the same holds for Sigma. Any finite subset of coordinates inherits positive definiteness. This completes Theorem B. Note that neither the fixed CLT nor this positivity proof assumes an incorrect positive fraction for a star-center diagonal.

## 10. Formalization and priority status

The supplied Lean 4.36.0-rc2 Std-only file CRNormality62.lean formalizes the finite owner-list state, direct/redirect count and leaf increments, size increment, handshake preservation, exact weighted joint drift (including integer predecessor indices so no incorrect natural subtraction), the covariance annihilator over an arbitrary coefficient type with zero, and rational optimization threshold inequalities. Twelve #print axioms audits are clean (standard axioms only); the continuous-time embedding, complex factorization, Chernoff/BC and martingale CLT arguments above are analytic prose, not kernel-certified. The owner-list model corresponds to the original graph because every leaf has a unique nonleaf owner and these are exactly its only possible changes; no assumption of independence of the graph counts is made.

Original source match: arXiv:2602.01021v1, D.1 equations (169)–(170), D.2 equation (171), D.3.1 immediately after (180). An indexed April 2026 journal excerpt repeats the normality conjecture, but complete journal text was not accessible. Scoped targeted searches for constant-redirection maximum degree, normality and leafdegree did not locate the same cumulative-birth extremal law or a resolution of the moving-degree normality claim. This is a preliminary source screen, not independent novelty clearance. Related prior work: N. Champagnat and A. Lambert, [Splitting trees with neutral Poissonian mutations II: Largest and oldest families](https://arxiv.org/abs/1108.4812) (2013), studies extreme clonal family sizes, including the critical regime. The leafdegree part of Theorem A is related to that general theory, and is not claimed as a separate novel original solution. Cumulative clonal births (ordinary degree) are different from current family sizes. Agent 101's earlier spectral marginal and joint-law proofs are explicitly credited. The fixed affine-PA/RRT joint-count candidate concerns different attachment models; it does not cover this random denominator and owner mutation process.

Count at most one original-question resolution, the D.3.1 normality conjecture interpreted as above; do not separately count extrema, covariance algorithm, or the self-averaging corollary. Request two distinct nonauthor reviews of this exact proof revision and separate source/priority clearance before any verified-count increment.
