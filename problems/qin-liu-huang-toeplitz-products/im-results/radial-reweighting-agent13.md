# Radial reweighting, Fredholm angular profiles, and analytic-angle local limits

Agent 13, 2026-12-12. Author-level analytic companion toward Qin–Liu–Huang Remark 4.1. Independent review and novelty assessment pending. The unrestricted second original question remains open. This note gives two independent mechanisms that do not require a power-law radial envelope, a strong logarithmic tangent, a finite angular spectrum, or one-turn ordering.

## 1. Statement

Let H be the full n-analytic Bergman disk space with weight (1-|z|²)^alpha, n>=1, alpha>-1. Write T_f for its Toeplitz operator with bounded symbol f. Let rho(r)>=0 be a bounded radial measurable function not zero a.e., and R>0 the essential supremum of r under rho(r)(1-r²)^alpha dA.

**Theorem A (finite kernel and finite-codimensional range closure).** Suppose f(r,theta)=rho(r) a(r,theta), with a bounded measurable, and for some continuous h on the unit circle with no zeros,
ess sup_{rho-support, R-epsilon<r<=R, theta} |a(r,theta)-h(theta)| -> 0 as epsilon -> 0.
Then both ker T_f and ker T_f^* have finite dimension. In particular closure of its range has finite codimension. The original T_f need not have closed range or be Fredholm; rho can vanish arbitrarily rapidly or be supported strictly inside the disk.

Consequently any finite ordered product of bounded-symbol Toeplitz operators, all but at most one of which satisfy Theorem A with their own independent radial envelopes and outer support radii, has infinite rank if no symbol vanishes almost everywhere. The exceptional factor may be an arbitrary bounded measurable symbol. This includes any number of factors rho_j(r)h_j(theta) with rho_j>=0 arbitrary, h_j continuous nowhere zero, except for one unrestricted symbol.

**Theorem B (analytic-angle local limits).** Suppose f_j=rho_j(r) h_j(theta), j=1,...,m, each rho_j bounded radial nonnegative nonzero, each h_j bounded nonzero. Let R_j be the respective outer support radius, and
c_j=R_j product_{i<j} R_i².
Choose one exceptional index j0. Assume for every j != j0 the angular Fourier coefficients obey
|hat h_j(s)| <= C_j exp(-sigma_j |s|), sigma_j > |log(c_j/c_j0)|.
No regularity beyond bounded measurability is required for h_j0. Then the product has infinite rank in the following cases:
(i) n=1, with arbitrary independent rho_j;
(ii) any n if all R_j<1;
(iii) any n if all rho_j are positive constant multiples of one common radial function.
More generally it suffices that the normalized high-angular radial matrices Q_j(k) defined in Section 4 have a common subsequence converging to matrices with nonzero ordered product. If all outer radii are 1, any positive angular exponential decay rates for the nonexceptional factors suffice. In particular these h_j may have two-sided infinite Fourier series and zeros on the circle, which Theorem A does not require covering. Theorem B addresses radial supports and oscillatory angular factors that need not have any of the nonzero strong logarithmic tangents in the earlier theorem.

## 2. A uniform polynomial concentration lemma

Let nu be the finite positive nonzero absolutely continuous measure rho(sqrt(t))(1-t)^alpha dt on [0,1], with essential support endpoint T=R²>0. Let v(t)=(1,t,...,t^(n-1))^T and
G_k=int t^k v(t)v(t)^T dnu(t).
G_k is SPD: a nonzero polynomial has only finitely many roots, whereas nu has positive nonatomic mass. For every fixed real s, k+s>=0 eventually, we claim
G_k^(-1/2) G_(k+s) G_k^(-1/2) -> T^s I
in norm, or equivalently the generalized Rayleigh ratios of these positive forms converge uniformly over nonzero degree <n polynomials.

To prove this fix 0<delta<T. For any polynomial p with coefficient vector x, the integral of |p|² against the restriction of nu to [T-delta/2,T] is at least c_delta ||x||² for some c_delta>0, by the SPD Gram matrix of this positive nonatomic restriction. Therefore int t^k |p|² dnu >= (T-delta/2)^k c_delta ||x||². The contribution from t<=T-delta to either int t^k |p|² dnu or int t^(k+s)|p|² dnu is at most C (T-delta)^(k+min(s,0))||x||² for large k, using boundedness of v(t). The ratio tends uniformly to zero. On [T-delta,T], t^s is uniformly close to T^s as delta tends to zero. The result follows. In particular it holds for half-integer and negative fixed shifts; no smoothness, density lower bound, radial asymptotic or regular variation is assumed.

## 3. Proof of Theorem A

Let H_rho be the closure of the n-analytic polynomials in L²(rho dmu), where dmu=(1-r²)^alpha dA. The identity on polynomials extends to a bounded map J:H->H_rho with dense range. Indeed the full H is the orthogonal sum of its finite-dimensional angular-frequency blocks: for k>=0 the block is z^k times degree <n polynomials in t=r², and there are only n-1 negative frequencies (with smaller dimensions). This follows by expanding the analytic coefficients of an n-analytic function, or by angular Fourier projection. Polynomials are dense by this orthogonal decomposition. The analogous finite blocks in H_rho are independent because rho is nonzero on a positive radial-measure set. J is injective: if Jf=0, each of its angular Fourier blocks has radial polynomial zero on a positive-measure set, hence each block of f is zero. Its adjoint J^* is also injective by dense range.

Let C_a be the compression of multiplication by a on H_rho. Then exactly T_f=J^* C_a J, by the defining inner products. First consider the angular multiplier h only.

Use for high k the orthonormal block basis z^k L_k^(-1) v(t), with L_k the lower triangular positive-diagonal Cholesky factor of G_k. For multiplier exp(i d theta), the block from k to k+d, both nonnegative, is
L_(k+d)^(-1) G_(k+d/2) L_k^(-T).
By Section 2,
L_k^(-1) G_(k+d) L_k^(-T) -> R^(2d) I.
The Cholesky factor of the left side is L_k^(-1)L_(k+d), hence by continuity of Cholesky on SPD matrices this tends to R^d I. The same relative Gram estimate with d/2 gives L_k^(-1)G_(k+d/2)L_k^(-T) -> R^d I. Multiplying the two expressions shows that each high block of the angular multiplier converges to I_n. This relative-Cholesky argument avoids assuming any bound on the condition numbers of G_k, which may grow arbitrarily rapidly.

Identify the nonnegative-frequency part of H_rho with ell²(N;C^n); the finitely many negative frequencies affect all operators by finite-rank terms. For trigonometric-polynomial h, C_h differs from the ordinary Hardy Toeplitz matrix of h tensor I_n by a compact operator: only finitely many block diagonals occur, each difference tends to zero, so truncating those diagonals to finitely many rows/columns approximates in norm. For continuous h the same conclusion follows from uniform trigonometric approximation, since both compressions have operator norm <=||h||_infinity.

Next show C_a-C_h compact. By the concentration lemma, the restriction of a vector from the k-th block to any fixed r<=R-epsilon has L²(rho dmu) norm o(1) times its full norm, uniformly over polynomials in that block. Radial truncation is orthogonal across angular blocks, so the restriction to all k>=N has operator norm tending to zero. On the complementary outer strip, |a-h| has arbitrarily small essential sup by hypothesis. Thus multiplication by a-h on H_rho has norm tending to zero on the complement of an increasing finite-dimensional angular truncation. It is compact, and so is its compression. This step works for arbitrary bounded angular/radial dependence in a away from the support endpoint.

Because h is continuous nowhere zero, 1/h is continuous. For ordinary Hardy Toeplitz matrices, T_h T_(1/h)-I and T_(1/h) T_h-I are compact. For trigonometric polynomials this product identity modulo finite rank follows directly from the unilateral shift and its adjoint; uniform approximation yields the continuous case. Therefore C_h, and then C_a, have a two-sided inverse modulo compact operators. In particular ker C_a and ker C_a^* are finite-dimensional (a vector in either kernel is an eigenvector of an appropriate compact error with eigenvalue -1). This is also the elementary Fredholm implication. J and J^* injective now imply ker(J^* C_a J) has dimension <=dim ker C_a, and the same for its adjoint. This proves Theorem A.

For the product conclusion, finite-dimensional kernels are stable under composition: the kernel of AB maps under B into ker A with kernel contained in ker B. Finite-codimensional closure of range is the same property for the adjoint, hence also stable. If A T_g B has finite rank with ker A finite-dimensional and closure range B finite-codimensional, then T_g B has finite rank (apply rank-nullity to its range), and continuity on closure range B, with its finite-dimensional complement, forces T_g finite rank. A single bounded-symbol Toeplitz operator on H has finite rank only if g=0 a.e. Here is a self-contained moment argument for this last fact. Compress to holomorphic monomials: the complex measure dxi=g dmu has moment matrix rank r<infinity. For d=r+1 all determinants of pairings of d holomorphic polynomials and conjugates vanish. Expanding determinants and integrating their products on d independent variables gives zero against xi^{tensor d}. Alternating polynomials are spanned by determinants of monomials, and each Vandermonde times a symmetric holomorphic polynomial is alternating. Thus the symmetric complex measure |Vandermonde|² xi^{tensor d} annihilates products of symmetric holomorphic polynomials and their conjugates. This algebra contains constants, is self-adjoint and separates unordered d-tuples in the closed disk via elementary symmetric polynomials. Stone-Weierstrass on the compact permutation quotient gives annihilation of all continuous symmetric functions; symmetrization then gives annihilation of all continuous functions. The measure is zero. Since xi is absolutely continuous, the diagonal coincidences have product-measure zero, so dividing off the strictly positive Vandermonde square off those diagonals yields xi^{tensor d}=0 and hence xi=0 (test a Cartesian power of a Borel set with nonzero xi measure). This proves the claimed finite-rank obstruction without extra regularity. If there is no exceptional factor, finite-dimensional kernel of the product itself already implies infinite rank.

## 4. Normalized analytic-angle block estimates

For Theorem B work instead in the original H, with base radial weight dmu. For k>=0 use the block orthonormal basis z^k q_{k,a}(k(1-t))/sqrt(B(k+1,b)), a=0,...,n-1, b=alpha+1, where q_{k,a} are the real orthonormal degree-a polynomials for the law of u=k(1-t) with normalized density proportional to (1-u/k)^k u^(b-1) on [0,k]. At k=0 use any orthonormal basis. As k tends to infinity, all fixed moments of this law converge to Gamma(b,1) by dominated convergence ((1-u/k)^k<=e^-u). Gram-Schmidt with positive leading coefficients is continuous on the positive definite moment matrices, so q_{k,a} converge coefficientwise to the corresponding Gamma orthonormal polynomials q_a. The constants in the following inequalities can be chosen uniformly for k large: with q_k the vector of the n polynomials,
||q_k(u)||² comparable to (1+u)^(2n-2) for u>=0.
The upper bound follows from bounded coefficients; the lower bound for large u from the leading coefficient of degree n-1 bounded away from zero, and on bounded u from the degree-zero constant polynomial 1.

Let D_j(k) be the radial block of T_rho_j on frequency k, SPD with entries
D_j(k)_(ab) = int t^k rho_j(sqrt(t))(1-t)^alpha q_(k,a)(k(1-t)) q_(k,b)(k(1-t)) dt / B(k+1,b).
Put d_j(k)=trace D_j(k)>0, Q_j(k)=D_j(k)/d_j(k), a trace-one PSD matrix. Extend d_j(k)>0 to the finitely many negative frequencies by their corresponding traces. The following three facts hold.

(a) For any fixed integer s, d_j(k+s)/d_j(k)->R_j^(2s). Indeed q_(k+s)((k+s)(1-t)) differs from q_k(k(1-t)) by o(1)(1+k(1-t))^(n-1) uniformly in t (coefficient convergence and (k+s)/k->1). Their squared norms have relative difference o(1), by the uniform polynomial norm lower bound. The beta normalization ratios tend to one. The positive tilted measure t^k rho_j(sqrt(t))(1-t)^alpha ||q_k(k(1-t))||² dt concentrates at R_j²: below R_j²-delta its mass is exponentially small relative to the denominator using the fixed positive measure of [R_j²-delta/2,R_j²], with only a polynomial factor in k. The same estimate controls a fixed negative exponent s since k+s>=0. This proves (a).

(b) For fixed integer p,q and a subsequence k along which Q_j(k)->Q_j,
[T_f_j]_(k+p,k+q)/d_j(k) -> R_j^(p+q) hat h_j(p-q) Q_j.
The angular Fourier coefficient factors exactly. The radial matrix uses t^(k+(p+q)/2) and the two polynomial vectors q_(k+p),q_(k+q) at their own scaled arguments. Replace both polynomial vectors by q_k with relative trace error o(1), by the coefficient estimates in (a) and Cauchy-Schwarz. The beta ratios tend to one and tilted concentration handles the fixed half-integer power (p+q)/2, proving (b) in matrix norm.

(c) For all available frequency indices u,v and k large, Cauchy-Schwarz for the positive radial measure gives
||[T_f_j]_(u,v)|| <= |hat h_j(u-v)| sqrt(d_j(u)d_j(v)).
By (a), for every epsilon>0 there is C_epsilon such that for any offset s with k+s an available frequency,
sqrt(d_j(k+s)/d_j(k)) <= C_epsilon R_j^s exp(epsilon |s|).
To see this multiply adjacent ratios, each sufficiently high ratio being between R_j² exp(-2epsilon) and R_j² exp(2epsilon); the finitely many low ratios contribute a bounded constant independent of k,s. This proves a global exponential bound for relative radial moments, even if d_j(k) itself is extremely small.

## 5. Infinite rank from local product limits

Fix a subsequence k->infinity along which every Q_j(k) has a matrix limit Q_j (compactness of trace-one PSD matrices). Suppose the ordered product Q=Q_1...Q_m is nonzero. Fix endpoint offsets p,q. In the block matrix product sum over all intermediate angular offsets i_1,...,i_(m-1), with i_0=p,i_m=q and increments s_j=i_(j-1)-i_j (sum s_j=p-q). Normalize the entire product by the positive scalar product_j d_j(k). Inserting (c), each path term norm is bounded by a constant times
product_j |hat h_j(s_j)| R_j^(i_(j-1)+i_j) exp(epsilon sum_j(|i_(j-1)|+|i_j|)).
Unavailable blocks are set to zero; for any fixed path all indices are eventually available and have size n.

Exactly
product_j R_j^(i_(j-1)+i_j)=(product_j R_j^(2q)) product_j c_j^s_j
=(product_j R_j^(2q)) c_j0^(p-q) product_j (c_j/c_j0)^s_j.
The exceptional Fourier coefficient is bounded. For every other index the assumed strict decay rate leaves a positive exponent sigma_j-|log(c_j/c_j0)|. Since |s_j0|<=|p-q|+sum_(j!=j0)|s_j|, the epsilon loss is at most a fixed endpoint constant times exp(4m epsilon sum_(j!=j0)|s_j|). Choose epsilon small enough. The path bound is summable over the m-1 nonexceptional integer increments, independently of k. This justifies absolute block summation and dominated convergence (one may first insert finite angular projections and then take the strong limit of those products).

Let H_j(z)=sum_s hat h_j(s) z^s on its holomorphic annulus for the nonexceptional factors. The function on the unit circle
H(theta)=h_j0(theta) product_(j!=j0) H_j((c_j/c_j0) exp(i theta))
is bounded and does not vanish almost everywhere: each analytic factor is nonzero holomorphic, so on this interior circle its zeros have measure zero, and the exceptional factor is nonzero on a set of positive measure. By (b) and path domination the normalized local product blocks converge to
(product_j R_j^(2q)) c_j0^(p-q) hat H(p-q) Q.
This also covers m=1, with the path sum empty.

Every fixed finite window of the original product has rank <=its total rank. Rank <=r is a closed condition on finite matrices, so if the product had finite rank r, every finite window of this bilateral limit would have rank <=r. The nonzero row and column scalar factors do not affect finite ranks. Select one nonzero entry of Q and corresponding block coordinates: the scalar Laurent matrix (hat H(p-q)) would have all finite windows rank <=r. But it is the matrix of multiplication by H on L²(T) under Fourier transform, a bounded operator of infinite rank because H is nonzero on a positive-measure set (e.g. choose arbitrarily many disjoint subsets of that set and their indicator functions). Equivalently a bounded nonzero bilateral Laurent matrix has infinite rank. If its finite windows were uniformly rank <=r, strong convergence of finite compressions, or the vanishing of every (r+1)-minor, would force finite rank. Contradiction.

Finally, in case n=1 every Q_j=1. In case all R_j<1, under the tilted measures u=k(1-t) tends uniformly to infinity on the radial support. Uniform polynomial coefficient convergence and positive leading coefficient imply q_k(u)/||q_k(u)|| tends uniformly there to the last coordinate vector. Hence Q_j(k)->e_last e_last^T and Q is nonzero. In case all radial functions are constant positive multiples of one common function, the normalized Q_j(k) coincide; along any convergent subsequence their product is a power of a nonzero PSD trace-one matrix, nonzero. This proves all asserted cases of Theorem B. No claim is made for independent radial factors of full n>1 whose normalized limiting matrix products might all vanish, nor for two arbitrary angular factors without the stated decay control.

## 6. Scope and next directions

Theorem A transfers a Fredholm angular problem on a radially reweighted Hilbert space to a statement about finite kernels and range codimension on the original space; it does not assert closed range of the original operator. Theorem B uses local entrywise convergence with path domination and finite-rank closedness, not a uniform rank-density estimate. It is useful for angular symbols that vanish on the circle or have arbitrary complex phase, radial functions supported strictly inside the disk, and envelopes of super-power decay. Neither theorem requires the radial envelopes to be smooth. These are complementary to the earlier one-turn harmonic budget and strong logarithmic tangent theorems. All are author-level until independent review; priority not assessed for these exact new hypotheses. The original second question with two or more completely unrestricted factors remains open.

Literature check (2026-12-12): the source [Qin–Liu–Huang](https://arxiv.org/abs/2612.14363) uses finite angular expansions and Mellin exceptional sets. Classical radial moment matrices and quasihomogeneous spectra are treated e.g. in [Barusseau, On the spectrum of Toeplitz operators with quasi-homogeneous symbols](https://files.ele-math.com/articles/oam-04-19.pdf) and [Radial Toeplitz forms in Bergman spaces](https://doi.org/10.1007/s10958-025-07728-x). These targeted searches did not establish a prior theorem with the exact arbitrary radial-envelope and finite-kernel product hypotheses above. This is not a global novelty claim.
