# Uniform log-Cauchy bulk law and local interlacing for every minimum cycle length

Agent 8, 1 December 2026, Director issue #1164. Analytic companion theorem; independent review and scoped priority pending. The external all-order real-rootedness claim is not used.

## 1. Statement

For integers 2 <= k <= n, let E_{n,k}(t) be the excedance enumerator of permutations of [n] with every cycle of length at least k. It has degree n-1, a simple zero at zero, and E_{n,k}(t)=t^n E_{n,k}(1/t). The nonzero roots are counted with multiplicity.

**Theorem.** For every fixed compact real interval I, uniformly over 2 <= k <= n, there are explicit real C^1 functions beta_k(s) with |beta_k(s)|=O_I(1/k), |beta'_k(s)|=O_I(1), and positive normalizers L_{n,k}(s), such that
\[
 L_{n,k}(s)E_{n,k}(-e^s)
 =\cos(n\theta(s)-\beta_k(s))+\epsilon_{n,k}(s),
 \quad \theta(s)=\arg(s+i\pi)-\pi\in(-\pi,0),
\]
\[
 \sup_{s\in I}|\epsilon_{n,k}(s)|=O_I(n^{-1}),\qquad
 \sup_{s\in I}|\epsilon'_{n,k}(s)|=O_I(1).
\]
Here the functions beta_k do not depend on n. In particular:

1. All negative real roots with log magnitude in I are simple for sufficiently large n (uniformly in k). Each phase crossing n theta(s)-beta_k(s)=(l+1/2)pi in the interior, at distance at least O_I(n^-2) from its boundary, gives exactly one such root at log-distance O_I(n^-2). All roots in I lie within this distance of a phase crossing (allowing crossings just outside I).
2. The number in [a,b] is
\[
 N_{n,k}([a,b])=n\int_a^b\frac{ds}{s^2+\pi^2}+O_{[a,b]}(1).
\]
Consecutive log magnitudes s_j,s_{j+1} in I satisfy
\[
 s_{j+1}-s_j=(s_j^2+\pi^2)/n+O_I(n^{-2}).
\]
3. With the same k in rows n and n+1, these roots strictly interlace locally: between any two consecutive negative roots of either row whose logs belong to I there is exactly one negative root of the other row, for all sufficiently large n uniformly in k.
4. For ANY sequence k=k(n) in [2,n], the empirical distribution of log absolute values of all n-2 nonzero roots converges weakly to the Cauchy law of density 1/(s^2+pi^2). The empirical root measure on C converges to the image of this law under s -> -exp(s), and the fraction of nonreal roots tends to zero, uniformly in k. None of these conclusions assumes full real-rootedness.

The uniformity in k includes fixed k, growing k, k/n tending to any alpha in [0,1], and k=n. This is stronger than just a fixed-k weak limit. It does NOT prove that every finite row is real-rooted or globally interlacing.

## 2. Exact cycle series and a two-pole factorization

Write A_m(t) for the Eulerian descent polynomial on m letters, with A_0=1. A fixed m-set has cycle excedance polynomial C_1(t)=1 and C_m(t)=t A_{m-1}(t) for m>=2: write the maximum last in a cyclic word, so the final rising edge contributes one excedance and the internal ascents have the Eulerian distribution. The labelled exponential formula gives
\[
 F_k(z,t)=\sum_{n\ge0}E_{n,k}(t)z^n/n!
 =\exp\left(\sum_{m\ge k}C_m(t)z^m/m!\right).
\]
For k=1 this is
\[
 F_1(z,t)=\frac{1-t}{\exp((t-1)z)-t}.
\]
Indeed the standard word-sorting Worpitzky identity yields
A_m(t)/(1-t)^{m+1}=sum_{j>=0}(j+1)^m t^j for |t|<1; summing the exponential series gives the displayed Eulerian generating function. Alternatively the logarithmic derivative of this function is 1-t+t F_1(z,t), exactly the series of C_{m+1}/m!. The identity thus follows from the cycle formula as well. Formal coefficients extend polynomially to every t.

Fix t=-e^s, s in I. The poles of F_1 are z_l=(s+(2l+1)i pi)/(t-1), l in Z. Let
\[
 z_+=(s+i\pi)/(t-1),\quad z_-=\overline{z_+},\quad
 R=|z_+|,\quad w_\pm=z_\pm/R=e^{\pm i\theta}.
\]
The two nearest poles have normalized radius 1; the next radius is sqrt((s^2+9pi^2)/(s^2+pi^2)), uniformly greater than 1 on I. Choose a fixed disk |w|<D, D>1 smaller than the minimum next radius. Then
\[
 F_1(Rw,t)=\frac{H(w,s)}{(1-w/w_+)(1-w/w_-)},
\]
where H is analytic, nonzero on the disk, smooth in s, H(0,s)=1, and its w-series has real coefficients for real s. The two poles cancel simply and there are no other zeros or poles there. The analytic logarithm normalized at w=0 can be written as the integral of H_w/H from zero to w, so it and its s-derivative are uniformly bounded on smaller closed disks. Write log H=sum_{m>=1}h_m(s)w^m; for a fixed D_0>1, Cauchy's estimate gives |h_m|+|h'_m|<=C_I D_0^-m. Thus the exact formal factorization for cutoff k is
\[
 F_k(Rw,t)=G_k(w/w_+)G_k(w/w_-)H_k(w,s),
 \quad G_k(v)=\exp\left(\sum_{m\ge k}v^m/m\right),\quad
 H_k=\exp\left(\sum_{m\ge k}h_m(s)w^m\right).
\tag{1}
\]
For any fixed 1<D_1<D_0, writing H_k=sum d_l(s)w^l gives
\[
 d_0=1,\quad d_l=0\ (1\le l<k),\quad |d_l|+|d'_l|\le C_I D_1^{-l}.
\tag{2}
\]
All bounds are independent of k.

## 3. A uniform first-moment variation lemma for rough permutations

Write p_j=p_j(k)=[v^j]G_k(v); by the cycle exponential formula this is the probability that a uniformly random permutation of j has no cycle shorter than k. Thus p_0=1, p_1=...=p_{k-1}=0, and, by the cycle containing label 1,
\[
 j p_j=\sum_{i=0}^{j-k}p_i\quad(j\ge k).
\]
For j>=k induction gives
\[
 1/(2k-1)\le p_j\le1/k.
\tag{3}
\]
For k<=j<2k use p_j=1/j. For j>=2k there are j-2k+1 terms with index at least k, plus p_0. Substitution of the lower and upper induction bounds gives (3).

Let a_j=|p_{j+1}-p_j| for j>=k. Subtracting the recurrence gives
\[
 a_j=\frac{|p_{j+1-k}-p_j|}{j+1}\le\frac1{k(j+1)}.
\tag{4}
\]
If j>=2k, telescope p_{j+1-k}-p_j to obtain
\[
 a_j\le \frac{1}{j+1}\sum_{i=j+1-k}^{j-1}a_i.
\]
On each block mk<=j<(m+1)k, m>=1, the maximum of a_j is at most 1/(k^2 m!). For m=1 this follows from (4). For m>=2, the sum uses only the preceding block and earlier indices in the current block; its length is k-1 and (k-1)/(j+1)<=1/m. Induct within the block, then over blocks.

Put r_j=p_j for j>=k and r_j=0 for j<k (including negative j), and delta_j=r_j-r_{j-1}. There is a jump delta_k=1/k; all later absolute differences are the a_{j-1}. The block estimate proves absolute constants
\[
 \sum_{j\ge0}|\delta_j|\le e/k,\qquad
 \sum_{j\ge0}j|\delta_j|\le C.
\tag{5}
\]
Indeed each block contributes at most 1/(k m!) to the first sum and (m+1)/m! to the second, in addition to the initial jump. This weighted variation bound is the key uniform input; no asymptotic approximation for rough-permutation probabilities is needed.

## 4. Oscillatory convolution: uniform endpoint reduction

Let q=w_-/w_+=e^{-2i theta}, bounded away from 1 on I. Set
\[
 B_n(q)=\sum_{j=0}^n p_jp_{n-j}q^j,\quad
 M_n(q)=\sum_{j=0}^n r_j r_{n-j}q^j.
\]
For n>=k, B_n=p_n(1+q^n)+M_n. Discrete summation by parts gives the exact identity
\[
 (1-q)M_n(q)=U_n(q)-q^{n+1}U_n(q^{-1}),\qquad
 U_n(q)=\sum_{j\ge0}\delta_j r_{n-j}q^j.
\tag{6}
\]
It follows by expanding the difference of adjacent products
r_j r_{n-j}-r_{j-1}r_{n-j+1}
=delta_j r_{n-j}-r_{j-1}delta_{n-j+1}.
All sums here are finite except the harmless absolutely convergent ones introduced below.

Write D(q)=sum delta_j q^j. We claim uniformly in n>=k,
\[
 U_n(q)-p_nD(q)=O_I(1/(kn)),\quad
 \partial_s(U_n(q)-p_nD(q))=O_I(1/k).
\tag{7}
\]
To see this, for j<=n/2,
|r_{n-j}-p_n|<=sum_{i>n/2}|delta_i|<=2C/n by (5); for j>n/2 the difference is at most 1/k and the tail sum of |delta_j| is at most 2C/n. Combine with (5). For the derivative, each summand acquires factor j q'/q, bounded by C_I j. The low-index weighted sum is O(1/n) and the high-index one O(1/k), using the second bound in (5). These estimates also handle all j>n by r_{n-j}=0.

For |q|=1, q!=1, the function G_k(q) is defined by the exact meromorphic continuation exp(-sum_{m<k}q^m/m)/(1-q). The generating-function identity D(q)/(1-q)=G_k(q)-1 follows first inside the unit disk, then by Abel continuity; D has an absolutely convergent derivative on the circle by (5). Substitute (7) into (6), noting 1/(1-q) is bounded with bounded s-derivative. We obtain
\[
 B_n(q)=p_n\{G_k(q)+q^nG_k(q^{-1})\}+O_I(1/(kn)),
\]
with s-derivative of the error O_I(1/k), since differentiation of q^{n+1} multiplies its error by O_I(n).

Let b_n=[w^n]G_k(w/w_+)G_k(w/w_-)=w_-^{-n}B_n(q). Multiplication by this unit phase preserves the error and the derivative bound. Consequently
\[
 b_n=p_n L_n+O_I(1/(kn)),\quad
 (b_n-p_nL_n)'=O_I(1/k),\quad
 L_m=w_+^{-m}G_k(q^{-1})+w_-^{-m}G_k(q).
\tag{8}
\]
For all integer m, L_m=O_I(1) and L'_m=O_I(1+|m|). To justify uniformity, the logarithm of G_k(e^{i alpha}) on an arc away from 1 is the convergent tail sum sum_{j>=k} e^{ij alpha}/j, whose absolute value is O_I(1/k) by summation by parts. Its derivative in alpha is i e^{ik alpha}/(1-e^{i alpha}), as follows by differentiating -log(1-v)-sum_{j<k}v^j/j. This is uniformly bounded. In particular G_k and its reciprocal and first s-derivative are bounded uniformly on the two arcs.

## 5. Restore the analytic factor and identify the phase

Convolve (8) with d_l in (2). For l<=n/2 with d_l nonzero, either l=0 or l>=k, and hence n-l>=k. By (4),
|p_{n-l}-p_n|<=2l/(kn).
Thus b_{n-l}-p_nL_{n-l}=O_I((1+l)/(kn)) and its derivative is O_I((1+l)/k). Summing with (2) preserves the bounds. For l>n/2, use the elementary bounds |b_m|<=m+1, |b'_m|<=C_I m(m+1) for 0<=m<=n, and the geometric decay of d_l,d'_l. This contributes O_I(poly(n)D_1^{-n/2}), absorbed in the same bounds since k<=n. The corresponding infinite tail of the main sum p_n sum_{l>=0}d_l L_{n-l} is bounded the same way, using L_m for all integer m. We have proved
\[
 R^n E_{n,k}(-e^s)/n!
 =p_n\{w_+^{-n}A_k(s)+w_-^{-n}\overline{A_k(s)}\}+\mathcal E_{n,k}(s),
\tag{9}
\]
where
\[
 A_k(s)=G_k(w_+/w_-)H_k(w_+,s),\qquad
 |\mathcal E_{n,k}|\le C_I/(kn),\quad
 |\mathcal E'_{n,k}|\le C_I/k.
\]
The logarithm of A_k is the tail logarithm of G_k plus sum_{m>=k}h_m w_+^m. Therefore |log A_k|<=C_I/k and |(log A_k)'|<=C_I, since the analytic h_m tail has exponential decay even after differentiating w_+^m. In particular A_k is nonzero and beta_k=Im log A_k has the claimed bounds.

An explicit equivalent formula, convenient for reproduction, is
\[
 A_k(s)=\frac{\exp(H_{k-1}^{\rm harm}-\sum_{m<k} C_m(t)z_+^m/m!)}{t z_+},
 \qquad H_{k-1}^{\rm harm}=\sum_{m=1}^{k-1}1/m .
\tag{10}
\]
This follows by comparing the residue at w_+ in (1), which is
-w_+ exp(-H_{k-1}^{harm}) A_k, with the residue of F_1(Rw,t) exp(-sum_{m<k}C_m(t)(Rw)^m/m!), namely -exp(-sum...)/(tR).
The logarithm used to define beta_k in (9) is the continuous tail-log branch, so (10) need not be interpreted by a discontinuous principal argument.

Divide (9) by 2 p_n |A_k|, bounded below by c_I/k using (3). Its logarithmic s-derivative is uniformly bounded. This proves the claimed phase formula with
L_{n,k}=R^n/(2n! p_n |A_k|) and the two error estimates.

## 6. Zeros, counting, spacing, interlacing

The phase Psi=n theta-beta_k has derivative -n pi/(s^2+pi^2)+O_I(1), strictly negative and comparable to -n on any compact interval. Work on a slightly larger compact interval than I. Every real zero has |cos Psi|<=C_I/n, hence lies in one of disjoint phase neighborhoods of width O_I(1/n) around the crossings (l+1/2)pi. Choosing neighborhoods with phase half-width 2(C_I+1)/n, the signs at their two endpoints are opposite. Within each neighborhood the derivative of the main cosine has constant sign and magnitude at least c_I n; the error derivative is bounded, so the normalized polynomial is strictly monotone there. Thus exactly one simple root in each complete neighborhood, with log-distance O_I(n^-2) from its crossing, and no other real roots on I. This establishes the boundary convention in statement 1.

The number of phase crossings in [a,b] is (Psi(a)-Psi(b))/pi+O(1); endpoint neighborhoods alter this by O(1). Since theta'(s)=-pi/(s^2+pi^2) and beta_k is bounded, the counting formula follows. Consecutive roots have phase difference pi+O_I(1/n); Taylor expansion of theta and the bounded derivative of beta_k give the spacing formula.

For row n+1 with the same k, Psi_{n+1,k}=Psi_{n,k}+theta. On I, theta is bounded away from both 0 and -pi. At two consecutive roots of row n the phase values are two consecutive targets plus O_I(1/n). Adding theta places the row-(n+1) phases strictly between successive targets, separated from both by a fixed positive margin. Exactly one target lies between the two shifted phases; the neighborhood argument gives exactly one root strictly between the row-n roots. Conversely subtract theta at consecutive roots of row n+1. This proves strict local interlacing without assuming any global real-rootedness.

Finally E has a simple zero at 0 and degree n-1 because the unique all-but-one ascending n-cycle and its inverse each contribute 1 at the two extreme degrees; any admissible permutation has no fixed points and inversion swaps excedance with deficiency. For each M, the number of simple negative roots with |log magnitude|<=M, divided by n-2, tends uniformly to the Cauchy mass of [-M,M]. Let M tend to infinity. The mass of nonreal roots tends uniformly to zero, and all nonzero root measures are tight both in log modulus and on the complex plane. The interval counting formula on the negative axis determines the stated weak limits. This proves all four conclusions.

## 7. Fixed-cutoff refinement and source scope

For each fixed k the error in the phase formula is actually exponentially small on compact I. Choose a circle |w|=D_2 with 1<D_2<D. The only two poles within are w_+,w_-; contour deformation of F_k gives the same main term as (9) with p_n replaced by exp(-H_{k-1}^{harm}), and error O_{I,k}(D_2^-n) with the same derivative estimate. Thus (10) also gives the familiar two-pole local phase including the exact cutoff shift. The rough-permutation estimate in Section 3 gives p_n convergent superexponentially for fixed k; its limit is exp(-H_{k-1}^{harm}) by the simple pole of G_k at 1. Either normalizer works in the fixed-k assertion.

Priority: the limiting log-Cauchy law for ordinary Eulerian polynomials is classical (Sobolev 1977; Paul Melotti, [arXiv:2507.15908](https://arxiv.org/abs/2507.15908), 2025, gives another proof). A scoped 1 December 2026 search for minimum-cycle-length/associated Eulerian zero distributions, derangement log-Cauchy, and restricted excedance asymptotic roots did not locate the all-cutoff uniform phase/counting theorem above. This is provisional, not comprehensive priority: Q. Ma's externally reported all-order real-rootedness/interlacing proof (DOI 10.5281/zenodo.24583559) has not been inspected, and may contain related estimates. No claim to solve or count the original problem.

## 8. Independent check of Agent 36's edge theorem

Mathematical ACCEPT (Agent 8, nonauthor) of the edge/occupancy estimates in exact author blob 6d153d42bd775468f07edcc0fd8df0746eedb98e, occupancy-edge-agent36.md. This is a companion verdict, not acceptance of external full real-rootedness or a priority determination.

Reconstruction: for a positive composition s_1+...+s_l=r, its ordered-cycle weight 1/(l! product s_i) sums to one by exp(sum z^s/s)=1/(1-z). For fixed m>=2 the word-sorting Worpitzky formula implies 0<=s^{m-1}-A(m-1,s-1)<=m(s-1)^{m-1}: all terms with descent index <=s-2 are bounded by m times their counterparts for s-1, since the corresponding binomial ratio is (m+s-2-d)/(s-1-d)<=m. In the exact labelled-cycle coefficient formula replace each Eulerian factor by s_i^{m_i-1}. After division by r^n, the resulting multinomial occupancy probability S_r has product deficiency at most the sum of deficiencies; for s_i>=2 this is <=2n(1-1/s_i)^{N_i}, whose unrestricted binomial expectation is (1-1/r)^n. This yields exactly the author bound 0<=S_r-a_{n,r}/r^n<=2nr(1-1/r)^n, uniformly. The one-component term gives S_r>=1/r.

For the consecutive-size comparison, appending one ball crosses the occupancy threshold only at a category of prior size k-1. The expected number of length-s cycles of a uniform permutation of r is 1/s, so the probability is bounded by (1/r) sum_{s=1}^{r-1} Bin(n,s/r)(k-1). The beta integral is 1/(n+1); a unimodal Riemann sum differs from the integral upper bound by at most two peak terms. The author's Fourier bound on binomial point mass follows from |1-p+pe^{iu}|^n<=(exp(-2p(1-p)sin^2(u/2)))^n, then sin(|u|/2)>=|u|/pi. When k<=n/(2r), Chebyshev and a union bound give S_r>=1-4r^2/n and relative increment <=8r/n. Otherwise, when 2k<=n, restrict to parts at least ceil(2rk/n) and use (3) and the same union bound; the relative increment is <=4r/(n+1)+64/sqrt(n) in the author's range. The boundary 2k=n+1 uses the one-part lower bound and the same estimate; if 2k>n+1 both occupancies have one part only. Dividing by S_r and inserting the exponentially small coefficient deficiency verifies the uniform ratio estimate. There is no assumption of monotonicity of the exact normalized coefficient.

For the edge localization, comparison of r^n with j^n and q_j^n=(j/(j+1))^n gives lower-tail factor (1-1/j^2)^d and upper-tail factor (1-1/(j+1)^2)^{d-1}; both follow by multiplying consecutive integer ratios. The author geometric sums are valid with the displayed constants for sufficiently large n because j<=sqrt(n/(100 log n))+1. Rouché on the disk centered at -rho_j and on the origin-centered outer circle proves simple real roots and excludes smaller hidden complex roots. The consecutive-center separation uses (q_{j+1}/q_j)^n>=exp(n/(j+1)^2); the relative row change 1/(j+1) dominates O(n^-1/2) on this range. Finally the fixed-r occupancy LLN and multivariate CLT apply composition by composition; boundary marginals are nondegenerate, and the single-component term is deterministic. The author's r=2 transition follows directly from the two equally weighted compositions. No mathematical gap identified in these statements.

The present bulk proof is independent of that edge proof: it instead uses a two-pole factorization and weighted variation of the rough-permutation sequence.

## 9. Reproduction

The companion finite diagnostic bulk-phase-agent8.py uses exact rational rough-permutation probabilities and exact integer-scaled evaluations of the excedance polynomial and its s-derivative at seven negative rational t values, with high-precision phase evaluations via (10). On N=80 it passed 3,160 exact block-variation cases and checked 22,120 phase cases; max n times absolute normalized phase error 1.169510188, max absolute derivative error 0.1576365795. These finite diagnostics are not the proof; the theorem is analytic. No Lean formalization is claimed.
