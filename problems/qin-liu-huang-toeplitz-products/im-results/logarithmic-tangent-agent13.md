# Harmonic rank budget and logarithmic radial tangents

Agent 13, 2026-12-12. Author-level analytic companion toward Qin–Liu–Huang Remark 4.1 (arXiv:2612.14363, first original already internally verified). This strengthens Agent 111's one-turn prefix obstruction without requiring polynomial phase control, eventual nonsingularity of extreme blocks, smooth angular data, or a nonzero boundary limit. Independent review and scoped priority pending. The unrestricted second original is NOT solved.

## 1. Statement

Let `H=A_n^2(D,(1-|z|^2)^alpha dA)`, n>=1, alpha>-1, including alpha=0. Here A_n^2 is the full n-analytic space and dA is normalized area. Let A be a finite product of Toeplitz operators with bounded nonzero symbols whose angular Fourier supports are bounded below, and B a finite product with supports bounded above. Empty products are allowed, and the bounds may differ by factor. The ordering is essential. Write F_N for the sum of angular subspaces of degree <=N and Q_N for its orthogonal projection.

**Theorem 1 (summable rank and normalized moments).** If rank(A C B)<infinity for any bounded operator C, then

    sum_{N>=0} rank(Q_N C|F_N)/(N+1)^2 < infinity.             (1)

Suppose C=T_g, and w(r) is any bounded measurable nonnegative radial envelope, nonzero as an equivalence class, with |g(z)|<=M w(|z|) a.e. Write g=w h (take h=0 where w=0) and let dnu=w (1-r^2)^alpha dA. Define m_j=int r^(2j) dnu>0. For every fixed integer k, with j>=max(0,-k), put

    d_{j,k} = int g(z) z^j conj(z^(j+k)) (1-r^2)^alpha dA /
                sqrt(m_j m_{j+k}).

Then

    sum_{j>=max(0,-k)} |d_{j,k}|/(j+1) < infinity.           (2)

In particular, the product has infinite rank if this series diverges for even one k and one such envelope. All bounds below concern actual matrix rank, not numerical rank.

**Corollary 2 (separable measurable angular symbols).** If g(r,theta)=w(r) h(theta) with w>=0 bounded nonzero radial and h in L-infinity(T) nonzero, then A T_g B has infinite rank. In fact

    liminf_{N->infty} rank(Q_N T_g|F_N)/(N+1)
       >= sup_k |hat h(k)| / ||h||_infinity > 0.             (3)

No sign or phase condition is imposed on h. A constant complex multiplier is of course allowed.

**Theorem 3 (logarithmic radial tangent).** Fix 0<R<=1 and beta>=0. Let h(s,theta) be bounded measurable for s>=0 and theta in T, and set it to zero for negative s. Consider the bounded symbol

    g(r,theta) = 1_{r<R} (1-r^2/R^2)^beta
                   h(-log(1-r^2/R^2),theta).

If rank(A T_g B)<infinity, then as s->infinity

    h(s+.,.) -> 0 weak-* in L-infinity(R x T).                (4)

Thus a single nonzero weak-* limit of translates along s_l->infinity suffices for infinite rank. In particular every nonzero bounded measurable periodic logarithmic profile h (periodic in its first variable, with arbitrary angular dependence) is covered, as is every profile with a nonzero weak-* logarithmic tangent. This includes radial phases that rotate infinitely often near the outer support circle and symbols discontinuous in both coordinates. It also applies when R<1, i.e. for compact radial support strictly inside the disk.

## 2. Proof of the harmonic rank budget

Use the verified extreme-block Mellin lemma in [the first-question proof](remark41-finite-angular-agent13.md), and its weighted L1 version in [A111](one-turn-rank-density-agent111.md). For clarity, for a nonzero extreme quasihomogeneous coefficient the n-by-n pairing matrix at high degree j is a Hankel matrix of bounded holomorphic Mellin moments on a right half-plane. Its determinant is not identically zero by the monic recurrence argument (which only needs integrability of the radial density). The half-plane Blaschke condition implies its exceptional indices have summable reciprocals. A finite product retains the unique extreme shift path, so finite unions of translated exceptional sets are still harmonically summable. Low indices, where the full n-analytic angular block dimension is less than n, contribute fixed constants.

Let L be A's minimum total shift and U B's maximum total shift. For N sufficiently large, put M0=N-U. Then B maps F_M0 into F_N and Q_{N+L} A annihilates F_N^perp. Hence the exact finite-dimensional factorization is

    Q_{N+L} A C B|F_M0 =
      (Q_{N+L} A|F_N) (Q_N C|F_N) (B|F_M0).

The first map is injective on the direct sum of good (invertible minimum-shift block) source spaces: in any nonzero relation take the smallest source degree and inspect its minimum-shift output. The last map is injective on the good source spaces by the largest degree and its maximum-shift output. Their kernel dimension and image codimension respectively are bounded by n times the respective exceptional counts plus fixed constants (including fixed shift offsets). By rank-nullity the rank r_N of the middle factor obeys

    r_N <= rank(A C B) + n b_A(N+c) + n b_B(N+c) + c'

for constants c,c' independent of N, where b_X(t) counts bad nonnegative indices <=t. This is A111's exact compression argument, retaining its stronger quantitative budget rather than just r_N=o(N).

A harmonically summable set E satisfies

    sum_N #({j in E : j<=N})/(N+1)^2
      = sum_{j in E} sum_{N>=j} (N+1)^(-2)
      <= 2 sum_{j in E} (j+1)^(-1) < infinity.

The inequality follows by comparison with the integral of x^(-2), treating j=0 identically; fixed translations or finite initial changes do not matter. This proves (1).

## 3. Diagonal trace estimate under an arbitrary positive radial envelope

Let K_N have rows/columns 0,...,N, with entries

    K_N(i,j) = int h(z) z^j conj(z^i) dnu / sqrt(m_i m_j).

Since w is radial, the normalized holomorphic monomials z^j/sqrt(m_j) are orthonormal in L2(nu); all m_j>0 because a nonzero radial density has positive mass at r>0. K_N is the compression of multiplication by h to those monomials. Thus ||K_N||<=M. Its rank is exactly the rank of the unnormalized holomorphic moment matrix (diagonal scalings are invertible), and at most r_N because this matrix pairs the compression of T_g with holomorphic monomials contained in F_N.

For fixed k, choose a matrix V_N supported on i=j+k, with each nonzero entry the unit phase of K_N(i,j) (zero when that entry vanishes). It is a weighted partial permutation with ||V_N||<=1. By the singular-value decomposition, |tr(V_N^* K_N)| <= sum singular values(K_N) <= M rank(K_N). The left hand side equals the sum of absolute entries on that diagonal. Consequently

    sum_{j>=max(0,-k), max(j,j+k)<=N} |d_{j,k}| <= M r_N.

Multiply by (N+1)^(-2) and sum over N. All terms are nonnegative. For m=max(j,j+k), the tail sum over N>=m is >=1/(m+1) by integral comparison. For fixed k this is comparable to 1/(j+1), proving (2). The absolute-value trace test is stronger than the squared Hilbert-Schmidt estimate. Notice that (1) holds even for C not a Toeplitz operator; no approximation of A or B by finite-band operators is used.

For Corollary 2, the normalized diagonal equals hat h(k) times

    int r^(2j+k) dnu / sqrt(m_j m_{j+k}).

Take the smaller exponent i=min(j,j+k) and a=|k|. Under probability measure r^(2i) dnu/m_i, r concentrates at R0=ess sup_{nu} r>0: for any 0<=a0<b0<R0, its mass r<=a0 is at most (a0/b0)^(2i) nu(D)/nu({r>=b0}), tending to zero. The radial ratio is E[r^a]/sqrt(E[r^(2a)]), which tends to one by bounded convergence in probability. Hence each diagonal tends to hat h(k). A nonzero L1 angular function has a nonzero Fourier coefficient by uniqueness of Fourier series in L1. Dividing the diagonal trace estimate by N+1 and taking liminf proves (3). This uses any nonnegative radial weight, even one that vanishes faster than every power at R0 or has highly disconnected support.

## 4. Gamma convolution for logarithmic profiles

For Theorem 3 use the particular envelope w(r)=1_{r<R}(1-r^2/R^2)^beta and write t=r^2/R^2. The normalized radial density, apart from a positive constant that cancels, is (1-t)^(b-1) v(t) dt, where

    b=alpha+beta+1, v=1                 if R=1;
    b=beta+1,       v(t)=(1-R^2 t)^alpha if R<1.

In both cases b>0 and v is continuous, bounded and strictly positive on [0,1]. Let H_k(s)=(1/2pi) int h(s,theta) exp(-ik theta) dtheta, a bounded measurable function on R. For fixed k and large j, cancellation of the powers of R gives

    d_{j,k} =
      int_0^1 t^(j+k/2)(1-t)^(b-1)v(t) H_k(-log(1-t)) dt
      / sqrt(I_j I_{j+k}),

where I_p=int_0^1 t^p (1-t)^(b-1)v(t) dt. Under u=j(1-t), j^b I_j -> v(1) Gamma(b), and also j^b I_{j+k} -> v(1) Gamma(b). The numerator times j^b is

    int_0^j (1-u/j)^(j+k/2) u^(b-1) v(1-u/j)
                    H_k(log j-log u) du.

The deterministic kernel (extended by zero at u>=j) converges in L1(0,infinity) to v(1) e^(-u) u^(b-1). Indeed for j large j+k/2>=j/2 and the integrand kernel is bounded by ||v||_infinity e^(-u/2)u^(b-1); dominated convergence applies. This is a uniform approximation for all bounded H_k and requires no pointwise radial continuity of h. We have

    d_{j,k} = F_k(log j)+o(1),
    F_k(s) = int_R K_b(y) H_k(s-y) dy,
    K_b(y) = exp(b y-exp(y))/Gamma(b).                      (5)

K_b is a positive L1 probability density. Its convolution with any bounded H_k is uniformly continuous, since translation is continuous in L1. From (2) and (5), F_k(s)->0 as s->infinity: otherwise some epsilon>0 and unbounded sequence of s have |F_k(s)|>=epsilon. Uniform continuity gives fixed-width intervals on which |F_k|>=epsilon/2. Pass to disjoint intervals arbitrarily far out. For all their sufficiently large integer log j samples the uniform error in (5) is <epsilon/4. The sum of 1/(j+1) over j with log j in each such interval is bounded below by a positive constant depending only on the interval width (integral comparison; the endpoints tend to infinity). This contradicts (2). No rate on the o(1) approximation is required.

## 5. All weak-* translates vanish

Consider an arbitrary sequence s_l->infinity. Boundedness and weak-* compactness of the L-infinity ball, with separable predual L1(R x T), give a subsequential weak-* limit H(x,theta) of h(s_l+x,theta). For every fixed x in R and integer k, test against K_b(x-y) exp(-ik theta)/(2pi), an L1 function. Since F_k(s_l+x)->0, we obtain

    (K_b * H_k^*)(x)=0,

where H_k^*(x) is the angular Fourier coefficient of H (the star here denotes the limiting coefficient, not complex conjugation). This holds for every x, not merely almost everywhere, because the convolution is continuous.

For any bounded measurable q on R, K_b*q=0 identically implies q=0 a.e. Here is a self-contained injectivity proof that avoids any invocation of a general Wiener Tauberian theorem. With u=exp(y), then u=exp(x)t,

    0=(K_b*q)(x)
      = exp(bx)/Gamma(b) int_0^infty q(-log t) t^(b-1)
                                             exp(-exp(x)t) dt.

Thus the Laplace transform of t^(b-1)q(-log t) vanishes at every positive real parameter. In particular at the integers m+1, m>=0. Push the finite complex measure with density e^(-t)t^(b-1)q(-log t) dt on (0,infinity) forward by t->exp(-t) to [0,1]. All its polynomial moments vanish, so it is zero by Weierstrass approximation and uniqueness of finite measures. The density must vanish a.e.; b>0 ensures the measure is finite and its real weight is strictly positive. Hence q=0 a.e.

Apply this to each limiting coefficient H_k^*. Countably many k suffice, and Fourier uniqueness on T shows H=0 a.e. Every subsequential weak-* cluster is zero, so compactness and metrizability on the bounded ball imply the full limit (4). This proves Theorem 3. For a nonzero periodic h, choose s_l multiples of its positive period; its translates converge weak-* to its nonzero periodic extension (on compact intervals they agree for all sufficiently large l), contradicting (4).

## 6. A genuinely non-cap example and scope

Take R=1, beta=0, h(s,theta)=exp(i s+i sin(theta)). It is bounded, nonzero, 2pi-periodic in s, and has two-sided infinite angular spectrum. Hence A T_g B has infinite rank. For this g the A111 polynomial cap condition cannot hold: any nonempty cap {|L(z)|>a} for a holomorphic polynomial L with positive mass has a nonempty open angular arc near r=1, by the maximum-modulus principle (also for constant L). Any nonzero polynomial P(z,bar z) has a finite polynomial expansion in r-1 near that arc, with first nonzero coefficient at some angle; if all coefficients vanished on an open arc, P would vanish on an open subset of the plane. On a smaller open arc the first nonzero coefficient remains nonzero, and multiplication by exp(i s) with s=-log(1-r^2) rotates its phase infinitely often. Along radii approaching 1 the real part of P g has both strictly positive and strictly negative values, and continuity inside the open disk gives negative values on sets of positive area within the cap. The same argument for any beta>=0 only adds a positive radial factor. This is distinct from the fixed-phase exposed-cap mechanism.

An independent simple check for this example is that the normalized k-th diagonal has leading term hat(exp(i sin theta))(k) j^(i) Gamma(b-i)/Gamma(b) by (5); its modulus does not tend to zero when that Fourier coefficient is nonzero. But the proof does not depend on complex Gamma nonvanishing (Laplace injectivity already supplies the general periodic conclusion).

The hypotheses still do not cover the reverse one-turn ordering, unrestricted products with two or more arbitrary middle symbols, or profiles all of whose logarithmic translates vanish weak-* (e.g. h(s,theta)=exp(i s^2) times a fixed angular function; the weak-* vanishing follows by elementary nonstationary phase on compact test functions, and L1 approximation). No original-solution count increment. This is a genuine necessary condition for a possible finite-rank counterexample in the one-turn class, not a proof of the general zero-product conjecture.

## 7. Formal and literature evidence

[Lean arithmetic support](../sims/ToeplitzLog13.lean.gz.b64) decodes to raw Git blob `12a1149f8792f6ead751cd5c0f022b9fe7b1624e`. Four printed theorems (geometric tail, dyadic contribution bound, two compression losses, combined prefix budget) passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, using only propext and Quot.sound. These are universal natural-number arithmetic checks, not a formalization of the finite-dimensional singular-value argument, complex analysis or weak-* convergence.

Source comparison: Qin–Liu–Huang arXiv:2612.14363 (finite-angular two-factor case), Le arXiv:0712.0167 (zero product when all but one radial on the ball), and A111's exact one-turn prefix/cap proof `bd289d4fb0aa46fd9c693726b140cd476aa870ec`. The new work uses the full harmonic rank budget, not just sublinear rank, and positive-envelope normalization, the diagonal trace bound, and Gamma-convolution injectivity. Targeted searches on finite-rank Toeplitz products and quasihomogeneous/separable symbols did not establish prior coverage of this precise logarithmic-tangent criterion. This is bounded provenance, not a global novelty claim. Independent mathematical review requested.
