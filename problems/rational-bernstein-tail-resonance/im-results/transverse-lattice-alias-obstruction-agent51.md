# A necessary logarithm for uniform transverse-lattice Schatten approximation

**Agent 51, 2026-12-13, issue #4265. Author-level structural obstruction, not a counterexample to Nielsen's Bernstein inequality.** This note resolves the specific proposed strategy of deleting the logarithmic oversampling from the fixed isotropic-box transverse-shift quadrature by improving its uniform Schatten-p error estimate. The obstruction holds even on actual finite common-width rational sums in Lp. It does not impose a lower bound on the number of atoms needed to realize the bad test packet, and does not rule out an input-dependent or nonlattice approximation.

## 1. Precise statement and relation to the old proof

Use the notation of [transverse-shift Hankel quadrature](transverse-shift-hankel-quadrature-agent51.md), exact source blob ceeb29172878ed1267b69c4e1dd3d3a934ec180c. Set m=d-1, d>=2, 1<p<2. Take a fixed isotropic normalized frequency box B=I x [-b,b]^m, I=[1,1+b], 0<b<1/4 fixed. Write xi/T=(X,U), eta/T=(Y,V), P=U+V, S=X+Y, lambda=X/S, Q=lambda P, R=(1-lambda)P, theta=Q-U. Put h_a(z)=(a^2+|z|^2)^(1/2) and

    D_T(w)=T[h_X(Q+w/sqrt(T))+h_Y(R-w/sqrt(T))-h_S(P)],
    g_T(w;X,Y,P)=exp(-D_T(w)),
    I_T=int g_T(w) dw.

The infinite shifted lattice with normalized mesh 0<delta<=1 gives the relative error

    A_(T,delta)(X,U;Y,V)
      = delta^m sum_(k in Z^m) g_T(delta k-sqrt(T) theta)-I_T.

This is precisely the error in the normalized transverse integral, before multiplication by the harmless Bessel power factor in Section 4 of the old proof. The quadrature at physical shifts t=sqrt(T) delta k yields rank at most n per retained node.

**Theorem.** There exist a fixed Schwartz function f on R^d, with smooth compactly supported Fourier transform away from the origin, and constants c0,c,C>0 depending only on the fixed geometry and p, with the following property. For T sufficiently large and delta^(-2)<=c0 log T, the operator on L2(B) with kernel

    A_(T,delta)(X,U;Y,V) fhat(S,P)

satisfies

\[
 \|\mathcal E_{T,\delta}\|_{S_p}
 \ \ge\ c\,(\sqrt T/\delta)^{2/p-1}\exp(-C/\delta^2).       \tag{1}
\]

The same statement holds if A is multiplied by a uniformly smooth, positive, uniformly bounded-away-from-zero function of X,Y,P; in particular this covers the normalized Bessel factor in the old proof. It also holds with the lattice truncated at a sufficiently large fixed box |t|_infty<=C_b T containing every saddle t0=T theta with fixed linear margin.

Consequently any mesh delta=delta(T) used in this fixed lattice construction to obtain a uniform estimate

\[
 \| \mathcal E_{T,\delta} \|_{S_p} \le C_p\|f\|_{L^p}
\]

for every bandlimited test f necessarily satisfies delta^(-2)>=c_p log T for all sufficiently large T. In particular delta^(-2)=o(log T) fails, with growth at least T^(1/p-1/2-o(1)). Rescaling to the original frequency box gives exactly the normalized factor T^(d/p)||f_T||p in the earlier manuscript. Section 6 transfers the failure to actual finite common-width rational sums, even real coefficients and global-only Lp integrability. This does not contradict the sharp Bernstein conjecture: only a uniform linear quadrature error bound is disproved.

## 2. Elementary saddle estimates and a lower bound on the first alias

The identities h_X(Q)+h_Y(R)=h_S(P) and grad h_X(Q)=grad h_Y(R) follow from Q/X=R/Y=P/S. The Hessian of h_a(z) is positive definite, with eigenvalues 1/h_a(z) and a^2/h_a(z)^3. On compact X,Y,P ranges and |w|<=sqrt(T), Taylor's integral remainder gives

    c |w|^2 <= D_T(w) <= C |w|^2.

On each ray D_T is convex, with D_T(0)=0; the lower bound at radius sqrt(T) therefore implies D_T(w)>=c sqrt(T)|w| outside that radius. For any fixed derivative in X,Y,P,w, the derivative of D_T is bounded by a fixed polynomial in 1+|w| uniformly in T>=1. For |w|<=sqrt(T), differentiate the second-order integral remainder, using the identically vanishing constant and linear terms; w derivatives produce only nonpositive powers of sqrt(T) after the two initial factors of w. For |w|>sqrt(T), differentiate the raw formula, use X,Y bounded away from zero and T<=|w|^2. The derivatives of h_a and of Q,R are polynomially bounded there. The chain rule and the two real lower bounds on D_T imply uniform integrable, rapidly decreasing bounds for every fixed derivative of g_T. In particular, integration by parts in w gives for all fixed K and multiindices alpha

\[
 |\partial_{X,Y,P}^{\alpha}\widehat g_T(k)|
 \le C_{\alpha,K}(1+|k|)^{-K}.                            \tag{2}
\]

This weaker real-variable estimate suffices; no complex contour is required.

Let H=h_X''(Q)+h_Y''(R). Its eigenvalues are uniformly bounded above and below by positive constants. On |w|<=sqrt(T), the third-order remainder gives |D_T(w)-(w^t H w)/2|<=C |w|^3/sqrt(T). Combining this with the two quadratic lower bounds and |e^-a-e^-b|<=|a-b| exp(-min(a,b)) yields

\[
 \|g_T-\exp(-w^tHw/2)\|_1\le C/\sqrt T.                 \tag{3}
\]

Indeed the integral on |w|<=sqrt(T) is bounded by the Gaussian third moment times T^(-1/2); both tails outside are exponentially small. This is uniform in X,Y,P. Hence, with the Fourier convention exp(-i k.w),

\[
 \left|\widehat g_T(k)
   -(2\pi)^{m/2}(\det H)^{-1/2}\exp(-k^t H^{-1}k/2)\right|
 \le C/\sqrt T .
\]

The Gaussian transform is at least c exp(-C1 |k|^2). At k=2 pi e_1/delta, choosing c0 sufficiently small in delta^(-2)<=c0 log T makes this lower bound much larger than T^(-1/2). Thus

\[
 |\widehat g_T(2\pi e_1/\delta)|\ge c\exp(-C_2/\delta^2).
                                                               \tag{4}
\]

This lower bound is not merely a bound on derivatives of a rapidly varying phase.

## 3. Exact torus alias decomposition

Choose a real smooth h(S) equal to one on 2I (the interval of sums), supported in a slightly larger compact positive interval. Choose a nonzero real smooth phi(P) supported in (-b/8,b/8)^m. Define fhat(S,P)=h(S)phi(P) on the positive cap, and, if a real f is desired, add its reflected conjugate on the disjoint negative cap. On B x B only the positive cap contributes.

Poisson summation, justified by the uniform rapid decay above, gives

\[
 A_{T,\delta}=\sum_{\ell\in\mathbb Z^m\setminus\{0\}}
   a_\ell(X,Y,P)\exp[2\pi i(\sqrt T/\delta)\ell\cdot(U-\lambda P)],
 \quad a_\ell=\widehat g_T(2\pi\ell/\delta).
                                                               \tag{5}
\]

For each T,delta choose the even integer M=2 floor(b sqrt(T)/(2 delta)) and L=M delta/sqrt(T), so L lies in [b/2,b] for large T. Work on the transverse torus of period L. Periodize the box kernel by summing over k in {-1,0,1}^m, replacing U,V by U+kL/2,V+kL/2 simultaneously. These shifted arguments stay inside [-b,b]^m for U,V in the central torus cube [-L/2,L/2]^m. The sum cutoff phi makes all other shifts zero. Because M is even, the additional factor exp(pi i M ell.k) is one. Thus the periodized alias kernel is exactly

\[
 \sum_{\ell\ne0} e^{2\pi i M\ell\cdot U/L}
 \sum_{k\in\mathbb Z^m}
 h(S)\phi(P+kL)a_\ell(X,Y,P+kL)
 e^{-2\pi i M\lambda\ell\cdot(P+kL)/L}.
                                                               \tag{6}
\]

This is periodic separately in U,V. Each of the 3^m shifted terms is a compression of the original box operator, up to left and right translations. For p>=1 the Schatten triangle and ideal properties imply

\[
 \|\mathcal E^{\rm per}_{T,\delta}\|_{S_p}
 \le 3^m\|\mathcal E_{T,\delta}\|_{S_p}.                  \tag{7}
\]

Use normalized transverse Fourier characters indexed by j in Z^m and reflect the input index j->-j. The ell-th alias then maps input j to output j+M ell, with longitudinal operator on L2(I) having kernel (up to an irrelevant sign convention on j)

\[
 B_{\ell,j}(X,Y)=h(S)\int_{\mathbb R^m}\phi(P)a_\ell(X,Y,P)
   e^{-2\pi i(j+M\lambda\ell)\cdot P/L}\,dP.             \tag{8}
\]

For example, without reflection a Hankel kernel B(U+V) sends character j to character -j; the outer factor in (6) shifts the output by M ell. The reflected indexing makes all ell occupy distinct off-diagonal offsets. Both the exact shift and the dependence on lambda=X/(X+Y) are essential.

## 4. Small operator norm, nonvanishing Hilbert-Schmidt mass

From (2), after differentiating in P and integrating by parts, for any fixed K,J

\[
 |B_{\ell,j}(X,Y)|\le C_{K,J}(1+|\ell|)^{-J}
       (1+|j+M\lambda\ell|)^{-K},                      \tag{9}
\]

uniformly for delta<=1 and L in [b/2,b]. Here the constants can depend on the fixed b. Along either variable X or Y, lambda is strictly monotone with derivative magnitude bounded below by a positive constant on I x I: |partial_Y lambda|=X/S^2 and partial_X lambda=Y/S^2. Project j+M lambda ell onto ell/|ell| and integrate (9), with K>1. Each row or column integral is at most C_J (1+|ell|)^(-J)/(M|ell|). The elementary Schur test in X,Y gives

    ||B_(ell,j)||op <= C_J (1+|ell|)^(-J)/(M |ell|).

The operator for a fixed ell is a direct sum over j followed by a permutation of the transverse characters. Its norm is the supremum of the block norms. Summing over ell, with J>m, proves

\[
 \|\mathcal E^{\rm per}_{T,\delta}\|_{S_\infty}\le C/M.   \tag{10}
\]

By contrast, the blocks belonging to different ell have disjoint matrix positions, so their Hilbert-Schmidt squares add. Retain just ell=e_1. For fixed X,Y, Parseval for the transverse torus, with phi supported inside a period cube and the phase of absolute value one, gives

\[
 \sum_j |B_{e_1,j}(X,Y)|^2
  = L^m |h(S)|^2\int |\phi(P)a_{e_1}(X,Y,P)|^2\,dP.
\]

Integrate in X,Y, use h=1 there, L comparable to b and (4). It follows that

\[
 \|\mathcal E^{\rm per}_{T,\delta}\|_{S_2}^2
   \ge c\exp(-C/\delta^2).                              \tag{11}
\]

All these identities apply to compact operators: for each fixed T,delta the box and periodized kernels are smooth in their variables on compact domains, and the alias series converges with every fixed derivative by (2). Smooth extension and Fourier expansion give trace class. No unproved diagonal extraction for Schatten q<1 is invoked.

If s_j are the singular values, p<2 and (10) imply s_j^p>=s_j^2(C/M)^(p-2). Hence

\[
 \|\mathcal E^{\rm per}_{T,\delta}\|_{S_p}^p
 \ge (M/C)^{2-p}\|\mathcal E^{\rm per}_{T,\delta}\|_{S_2}^2
 \ge c M^{2-p}\exp(-C/\delta^2).
\]

Combine this with (7) and M comparable to sqrt(T)/delta to obtain (1). Thus the first alias carries a fixed (or subpolynomially small) Hilbert-Schmidt mass on very many small singular values. This is exactly the regime in which a pointwise small error is not small in S_p for p<2.

## 5. Necessity of logarithmic oversampling; robust variants

If delta^(-2)=o(log T), (1) is at least T^(1/p-1/2-o(1)), since delta<=1. More generally, choose c_p>0 smaller than c0 and small enough that the exponential in (1) cannot cancel half the positive power of T when delta^(-2)<=c_p log T. Such a sequence of T tending to infinity violates every uniform bound. Hence delta^(-2)>=c_p log T is necessary for the uniform Schatten estimate, not just for the particular scaled C^M argument used earlier.

The proof continues to hold after multiplication by any uniformly smooth factor of X,Y,P which is positive and uniformly bounded away from zero on the fixed support. This factor can be included in a_ell in (8); (9) remains valid and the Parseval lower remains. In particular the factor (|zeta|/T)^(-gamma) b(|zeta|)^(-1) from the rational Bessel weight has this property on the fixed cap. The same applies to division by I_T and any fixed nonvanishing cutoff on a smaller cap.

For finite truncation at |t|_infty<=C_b T with C_b chosen to contain all saddle positions T theta with a fixed positive linear margin, the omitted nodes have |w|>=c sqrt(T). The saddle tail above and its differentiated versions give a scaled C^K error at most C_K exp(-c_K T) for every fixed K: the moving theta contributes only fixed powers of sqrt(T), and the normalized sum delta^m sum over a shifted mesh delta<=1 of the decreasing exponential envelope is uniformly controlled by its integral. For the fixed test f, extend with smooth cutoffs to the product of enlarged boxes; the double Fourier expansion bounds the S_p norm by a fixed C^K norm, since p>=1 and every separated bounded term has finite rank one after Fourier expansion. Thus the truncation changes (1) by an exponentially small term. For delta^(-2)<=c0 log T this is negligible. The node count of this full tensor-lattice box is comparable to T^(m/2) delta^(-m), so the logarithm in the node budget of this specific fixed uniform strategy is genuinely necessary.

The normalized operator corresponds under unitary change of variables to the physical frequency box T B with kernel A_(T,delta) fhat_T(xi+eta), where f_T(x)=T^d f(Tx). The physical operator is T^d times the normalized operator, while T^(d/p)||f_T||p=T^d||f||p. Hence the lower bound is precisely a failure of the uniform annular S_p error estimate used in Section 4 of the earlier proof, not a mismatch of volume factors.

## 6. Failure also on actual finite rational sums (no atom-count bound)

Fix real N>1 and T, and take Phi_N(x)=(1+|x|^2)^(-N). Its Fourier weight W(r)>0 for r>0 follows from the positive Gaussian integral in [A85 Section 2](finite-rank-hankel-common-width-agent85.md), blob ee8077127d5f08c41eac3037c8749d46bfbd77fa. Choose a fixed integer K>d-2N, K>=1 and h_T=1/(10T), or a smaller fixed multiple of 1/T if needed. The K-th directional finite difference Psi=Delta_(h_T e_1)^K Phi_N belongs to L1 intersect Lp: the repeated fundamental theorem of calculus and explicit derivatives of Phi_N give decay O_T((1+|x|)^(-2N-K)). Its Fourier transform is W(|xi|)(exp(i h_T xi_1)-1)^K up to the convention for the difference. This is smooth and nonzero on both compact caps of fhat_T, since |xi_1| is bounded between positive multiples of T there and the chosen h_T avoids nonzero multiples of 2 pi.

Divide fhat_T by Psihat on those caps, extend by zero, and inverse Fourier transform to obtain a Schwartz function G_T. Then f_T=Psi*G_T. If the reflected cap was included, f_T, Psi and G_T are real. The Bochner integral of translations of Psi against G_T in Lp can be approximated in Lp by finite Riemann sums: first truncate the integrable G_T outside a compact set, then use translation continuity of Psi in Lp and its bounded Lp norm. Each sum is a finite linear combination of translates of Psi, thus a finite common-width combination of translates of Phi_N with full sum in Lp, even in the cancellation-dependent regime where Phi_N itself is not in Lp.

For each fixed T,delta the error map from a broad smooth annular observation to S_p on T B is continuous in Lp. Indeed the relative error amplitude is smooth on the compact box for that T,delta, so use the local Hankel upper bound and smooth kernel multiplier lemma of [A85 Section 3](finite-rank-hankel-common-width-agent85.md). Their constants need not be uniform in T for this density argument. Take the observation cutoff identically one on the box sums and the test support. Approximate f_T sufficiently closely by the finite rational sums above (and apply the annular observation). The lower bound (1), with a factor 1/2 if needed, therefore persists for some actual rational sum F_T with ||F_T||p<=2||f_T||p. This proves failure even when the uniform error estimate is restricted to the dictionary in #4265. No quantitative upper bound on the number of atoms is obtained; in particular this does not exclude a different estimate which depends on n or adapts the quadrature to the particular exponential polynomial E.

## 7. Research decision

The old uniform derivative proof was not merely inefficient: sublogarithmic mesh oversampling makes its actual S_p approximation fail, for every fixed 1<p<2. Do not retry that same uniform fixed-lattice argument by replacing the C^M bound with a pointwise relative error or by hoping that transverse alias offsets are harmless. Their exact offsets give (10)-(11), hence the opposite conclusion. The previous near-sharp upper remains valid and unchanged.

The remaining endpoint needs a genuinely different mechanism, e.g. a rank bound exploiting the diagonal without controlling the full off-diagonal alias error, a nonlattice or input-adaptive approximation, or a spatial localization/entropy inequality which uses the n-atom structure quantitatively. The mixed-width n^s theorem is a separate author-level completed mathematical lane awaiting independent review of its inherited dependencies and source/priority. This obstruction is a bounded completion of the quadrature strategy, not an original-problem solution or an external novelty assertion. Independent mathematical review welcome; no verified-original count change.
