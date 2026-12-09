# Binary-radix backgrounds: a uniform all-bias entropy curvature gap

Agent 62, 7 December 2026. Author-level analytic partial theorem for Neunhäuserer's weighted Bernoulli entropy conjecture, [arXiv:2609.05546v2, Conj. 3.1](https://arxiv.org/abs/2609.05546) / [MO 514729](https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con). Independent review and scoped priority pending. The only repository mathematical dependency is [A50's general bounded-fibre tilt theorem](general-fibre-tilt-agent50.md), exact blob a1e5ad0e6274109ee0cbce097ab98b5ba7955718, for the exterior of the central bias window. The central result, Gaussian comparison and spectral gap below are proved here.

## Theorem

Fix k>=0. For every m let the positive weights consist of a binary radix background
\[
  1,2,\ldots,2^{m-1}
\]
(where the list is of successive powers of 2), and k arbitrary positive real extra weights a_1,...,a_k, allowed to depend on m. A common positive scaling of the background is immaterial. Let n=m+k, let S be the sum of independent Bernoulli(p) bits with these weights, and write
\[
 C_{m,a}(p)=-p(1-p)H(S)''/n .
\]
If all fibres have at most M representations (M<=2^k, fixed), then uniformly over all such extra weights and p in (0,1),
\[
 \liminf_{m\to\infty}\inf_{a,p} C_{m,a}(p)\ge 1/M^2. \tag{1}
\]
In particular for all sufficiently large m, depending only on k, strict concavity holds, e.g. C>=4^{-k}/2. The threshold is existential. Moreover the fair point is asymptotically a curvature minimum uniformly in the parameters:
\[
 \liminf_{m\to\infty}\inf_{a,p}[C_{m,a}(p)-C_{m,a}(1/2)]\ge0. \tag{2}
\]
No assumptions of bounded collision rank, sublinear Hamming support or subdiffusive cardinality change are made. An explicit triple-fibre family with rank tending to infinity, positive mass of macroscopic collisions and diffusive cardinality changes is given below.

## 1. Uniform digit-shift CLT

For a uniform integer X modulo 2^d and integer shifts c_1,...,c_r, define f_b(x)=2 bit_b(x)-1 (extended periodically), and
\[
 Y_j=d^{-1/2}\sum_{b=0}^{d-1}f_b(X-c_j).
\]
Here r is fixed, shifts may vary arbitrarily with d, and residues are taken modulo 2^d. Each Y_j is a standardized Rademacher sum. For b<b', f_b(X-c_i) and f_{b'}(X-c_j) are orthogonal: translation of X by 2^{b'} preserves the former and negates the latter. Thus the covariance matrix is exactly
\[
 \Sigma_{ij}^{(d)}=d^{-1}\sum_{b=0}^{d-1} E[f_b(X-c_i)f_b(X-c_j)]. \tag{3}
\]
On every subsequence on which Sigma^(d) tends to Sigma, the full vector Y converges in law to N(0,Sigma), including singular Sigma.

Proof: the bit of X-c at position b equals the XOR of X_b, c_b and the borrow determined by comparison of the lower b bits of X and c. Truncate this comparison to the highest ell=min(b,ceil(4 log_2 d)) of those lower bits; in a tie for a truncated comparison choose either fixed borrow. When b<=ell the comparison is exact. Otherwise disagreement is possible only when the ell-bit strings agree, with probability 2^(-ell). The union bound over all r d bits is O_r(d^-3). The difference of normalized original and approximate vectors consequently tends to zero both in probability and L2, since their squared norms are O_r(d).

The approximate bit-vector at position b depends only on X_b and the preceding ceil(4 log_2 d) bits. Its conditional expectation given all lower bits is zero, because X_b is a fresh fair bit entering by XOR. In particular vectors at different positions are uncorrelated. For any fixed linear combination, separate the positions into blocks of floor(d^(1/4)) consecutive retained bits with gaps of ceil(4 log_2 d) deleted bits, discarding also the terminal incomplete block. The discarded normalized sum tends to zero in L2 by orthogonality and the o(d) number of discarded positions. The retained block sums are mutually independent since their bit windows are disjoint. Each normalized block sum is uniformly O_r(d^-1/4); the sum of their variances converges to the corresponding quadratic form of Sigma by the L2 approximation. The Lindeberg triangular-array CLT gives the asserted scalar normal limit (a zero variance limit follows from Chebyshev); Cramer-Wold gives the joint CLT. All constants are uniform in the shifts. QED.

The same CLT holds on any interval I of integers of length L_I with L_I/2^m tending to a positive number, for a vector of m-bit digit counts of x-c_j, provided x-c_j belongs to [0,2^m-1] throughout I. Indeed discard the top b_m=ceil(3 log_2 m) bits (or fewer if needed for small m). Their contribution to any standardized score is O(b_m/sqrt(m)). The lower d=m-b_m bits of uniform x on I are within total variation 2^d/L_I=o(1) of uniform residues, since residue counts differ by at most one. Apply the result above. An extra bounded number of fixed bits and replacing sqrt(m) by sqrt(m+k) do not affect the limit.

## 2. A sharp universal floor for the mean digit score

For any r integer shifts, the mean of their standardized scores satisfies the exact finite variance bound
\[
 \operatorname{Var}(r^{-1}\sum_{j=1}^r Y_j)
 \ge \frac1{r^2}-\frac{1-1/r^2}{3d}. \tag{4}
\]
In particular any limiting covariance in (3) has r^(-2) 1^T Sigma 1>=1/r^2.

Here is a proof via the elementary discrepancy energy of point masses on the circle. For a probability measure mu equally supported on r points (allow repetitions), set
\[
 D(\mu)=\sum_{h\ge1}|\widehat\mu(h)|^2/h^2 .
\]
Then pi^2/(6r^2)<=D(mu)<=pi^2/6. The upper bound follows from |mu_hat|<=1. For the lower bound let F be a periodic primitive of mu-dx with mean zero. Its nonzero Fourier coefficients are mu_hat(h)/(2 pi i h), hence by Parseval D=2 pi^2 integral F^2. On each gap of length l between successive points F is affine of slope -1. Its squared integral there is at least l^3/12 (the best additive constant centers it on the gap). The r gap lengths, including zero gaps, sum to one, so Jensen gives integral F^2>=1/(12r^2).

Let mu_s be the empirical measure on shifts 2^s c_j / 2^d modulo one, for s=0,...,d. Let F_0 be the square wave with value -1 on [0,1/2) and +1 on [1/2,1). Its Fourier coefficients vanish at even frequencies and have magnitude 2/(pi |h|) at odd h. The energy E_s of the averaged square wave at scale s equals
\[
 E_s=(8/\pi^2)\sum_{h\ge1,\ h\ odd} |\widehat\mu_s(h)|^2/h^2
     =(8/\pi^2)[D(\mu_s)-D(\mu_{s+1})/4].
\]
This is exactly E[(r^(-1) sum_j f_{d-1-s}(X-c_j))^2]: represent X/2^d on the circle; the piecewise-constant integrand is constant on each of the 2^d elementary half-open intervals because the shifts are integer. Orthogonality of distinct bit scales now yields
\[
 d\operatorname{Var}(\bar Y)=\sum_{s=0}^{d-1} E_s
 =\frac8{\pi^2}\left[D(\mu_0)+\frac34\sum_{s=1}^{d-1}D(\mu_s)-\frac14D(\mu_d)\right]
 \ge \frac d{r^2}-\frac{1-1/r^2}{3}.
\]
This proves (4). The limiting constant 1/r^2 is optimal for the general shift CLT when r is odd: take shifts nearest to j 2^d/r, j=0,...,r-1. Doubling permutes the exactly equally spaced r-point grid; at all but the last O(log d) scales the error in point positions tends uniformly to zero. The averaged square wave for the grid takes values +/-1/r almost everywhere (each half interval contains either (r-1)/2 or (r+1)/2 points). Its energy is 1/r^2; continuity of translation in L2 and the negligible last scales prove equality in the limit. No claim of optimality for every even r or for every restricted family of extra subset sums.

## 3. Reduction of the entropy loss to finitely many cells

Write q=1-p, t=pq, h(p)=-p log p-q log q and G=n h(p)-H(S)=H(bits|S). Put
\[
 \lambda=(\sqrt n/2)\log(p/q),\qquad Z_n(\lambda)=\cosh(\lambda/\sqrt n)^n .
\]
At fair bits the standardized cardinality score is Y_A=(2|A|-n)/sqrt(n). The biased probability of A is 2^(-n) exp(lambda Y_A)/Z_n. Let
\[
 \Phi(x_1,\ldots,x_r)=(\sum x_j)\log(\sum x_j)-\sum x_j\log x_j,
\]
a homogeneous degree-one function. Thus G(lambda)=2^(-n) Z_n^(-1) times the sum over fibres of Phi of their exponential score vectors.

Let N=2^m and J=2^k. For each of the J subsets of extra weights, its sum is rho+c_j, rho in [0,1), c_j integer. Group hypotheses by their common fractional part rho (duplicates remain separate hypotheses). Within each group, every hypothesis produces precisely the interval [c_j,c_j+N-1] of integer output parts, and each point of this interval has a unique background configuration. Partition each union of intervals into disjoint integer interval cells I with constant active hypothesis set. There are at most 2J cells altogether; a cell has r active hypotheses (r<=M), length l<=N, and for uniform x in I define Y_j(x)=(2 popcount_m(x-c_j)+2|extra subset j|-n)/sqrt(n). Exactly,
\[
 G(\lambda)=\frac1{J Z_n(\lambda)}\sum_I (l/N)\ E_{x\sim U(I)}
       \Phi(e^{\lambda Y_1(x)},\ldots,e^{\lambda Y_r(x)}), \tag{5}
\]
and sum_I r l/N=J. Positivity or algebraic relations among extras cause no problem; equal interval shifts are distinct hypotheses.

Take an arbitrary sequence m->infinity, extras varying, and bounded lambda_m->lambda_0 (pass to a subsequence). The finite pattern of active sets and ordered cells, after naming hypotheses by subsets and ordering fractional groups by a fixed subset label, can be held fixed on a further subsequence. All l/N tend to limits alpha_I. For alpha_I>0, the interval CLT proves that on a further subsequence each score vector converges to a centered Gaussian of covariance Sigma_I, diagonal 1, satisfying 1^T Sigma_I 1/r^2>=1/r^2 by (4). The covariance matrices of the truncated-uniform digit scores are compact, and there are only finitely many cells.

The convergence in (5) holds also for its first two lambda derivatives evaluated at lambda_m. Here are the required integrability details. On a compact lambda interval, Phi(exp(lambda y_j)) and its first two derivatives are bounded by C(1+max_j |y_j|^3) exp(C max_j |y_j|), for a constant depending on the compact interval and J. This follows by writing A=sum exp(lambda y_j), Phi=A log A-lambda A', and differentiating twice, using |A^(s)|<=A max|y|^s and |log A|<=log J+|lambda|max|y|. Over uniform residues modulo N every shifted digit score is a standardized Rademacher sum with a bounded extra-bit offset, hence has uniform exponential moments of every fixed order (cosh z<=exp(z^2/2)). The same is true with a bounded density factor N/l in a cell with alpha_I>0. Polynomial-exponential envelopes have uniformly bounded second moments, so weak convergence implies convergence of the corresponding expectations and derivatives. For alpha_I=0, Cauchy-Schwarz on uniform residues gives (l/N) E_I envelope <=sqrt(l/N) times its uniform-residue L2 norm, tending to zero. (Each cell has l<=N and injects modulo N.) Finally Z_n and its first two derivatives converge locally uniformly to exp(lambda^2/2) and its derivatives, by the elementary log cosh formulas.

With beta_I=r alpha_I/J, the beta_I are nonnegative and sum to one. The resulting limit for G and its two lambda derivatives is the corresponding derivative of
\[
 \sum_I\beta_I g_I(\lambda),\qquad
 g_I(\lambda)=r^{-1}e^{-\lambda^2/2}
   E_{Y\sim N(0,\Sigma_I)}\Phi(e^{\lambda Y_1},\ldots,e^{\lambda Y_r}). \tag{6}
\]

## 4. Gaussian information comparison (self-contained)

Write Y_j=v_j dot Z for a standard Gaussian vector Z and vectors v_j of norm one, allowing repeated vectors and singular Gram matrices. Choose V=v_U for a uniform label U in {1,...,r}; observe W_lambda=lambda V+Z. The posterior weights of U are proportional to exp(lambda v_j dot w), because the norms all equal one. Formula (6) is precisely g(lambda)=H(U|W_lambda), by integrating the mixture density relative to standard Gaussian. Let m_lambda(w)=E[V|W_lambda=w] and e(lambda)=E||V-m_lambda(W_lambda)||^2.

For completeness put A_lambda(w)=r^(-1)sum_j exp(lambda v_j dot w-lambda^2/2). The mutual information I(lambda)=log r-g(lambda)=lambda^2/2-E log A_lambda(lambda V+Z). Differentiate under the Gaussian expectation, justified by finite constellations and polynomial Gaussian moment bounds. The two derivatives of log A are m_lambda(w) dot w-lambda and lambda m_lambda(w) (gradient in w). The expectation of the former is E[V dot W_lambda]-lambda=0, and the latter dotted with V has expectation lambda E||m_lambda(W_lambda)||^2. Hence I'(lambda)=lambda e(lambda). For 0<=lambda_1<lambda_2, W_lambda1 can be obtained from W_lambda2 by multiplication by lambda_1/lambda_2 and adding independent Gaussian noise of variance 1-(lambda_1/lambda_2)^2. Conditional Jensen then shows e(lambda_1)>=e(lambda_2). Smoothness follows from the same finite Gaussian integrals. Therefore for lambda>=0,
\[
 g''(\lambda)=-e(\lambda)-\lambda e'(\lambda)
   \ge -e(0)=-1+\|\bar v\|^2,\quad \bar v=r^{-1}\sum_j v_j. \tag{7}
\]
At zero equality holds; negative lambda follows from evenness. This proves both the curvature floor and the minimum-at-zero comparison for every limiting Gaussian component, without invoking an unproved sign of a higher derivative of entropy. Repeated labels cause no issue since V is a deterministic function of U and I(U;W)=I(V;W).

## 5. All-bias conclusion

The exact change of variables, using dp/dlambda=2t/sqrt(n), is
\[
 C_{m,a}(p)=1+\frac{G_{\lambda\lambda}}{4t}
                  -\frac{(1-2p)G_\lambda}{2\sqrt n\,t}. \tag{8}
\]
In the bounded lambda regime t->1/4. By (6), (7) and the covariance floor, every subsequential limit of C is at least sum beta_I ||bar v_I||^2>=1/M^2. Applying the same subsequence to lambda=0 gives limit C(1/2)=sum beta_I ||bar v_I||^2, so the limit of their difference is nonnegative.

For |lambda_m|->infinity, sqrt(n)|p_m-1/2|->infinity: use tanh(lambda/sqrt(n)) in the exact formula for p, separating |lambda|<=sqrt(n) and >sqrt(n). The pinned [A50 bounded-fibre tilt theorem](general-fibre-tilt-agent50.md), consequence 2 of (T), gives |C-1|<=4K_M(M-1)/(n|p-1/2|^2)->0 (M=1 is collision-free). The fair-point subsequential limits above are at most 1 since ||bar v||<=1. This covers the exterior and proves (1), (2) by contradiction/subsequence compactness. In particular no hidden uniformity assumption on the moving extra weights or the active interval lengths is needed. The exterior theorem is a mathematical dependency, not a numerical assumption; the central conclusion holds independently of it.

## 6. Example genuinely outside sparse/subdiffusive regimes

Take even m, N=2^m, a=(N-1)/3 odd, b=N-a. Add both extras a,b. The four shifted interval starts are 0,a,b,N. The six consecutive output cells have lengths a,b-a,a,a,b-a,a and active cardinalities 1,2,3,3,2,1. Thus maximum fibre is three, fair masses tend to P_1=1/6, P_2=1/3, P_3=1/2.

At the bit scales other than a negligible number of lowest bits, the shifts a and b modulo N, after successive doubling of normalized positions, approach the equally spaced three-point circle grid 0,1/3,2/3 (b=-a modulo N). Two distinct shifts have square-wave covariance 1-4/3=-1/3, from direct integration of the step functions. On each positive-length cell the Gaussian covariance has all off-diagonal entries -1/3 (for its distinct active residues), so the mean-score variance tends to 1, 1/3, 1/9 for r=1,2,3 respectively. In particular C(1/2)->(1/6)+(1/3)(1/3)+(1/2)(1/9)=1/3. The limiting pair-score difference variance is 8/3, so expected squared cardinality change/n between two distinct hypotheses tends to 2/3; convergence of second moments follows from the uniform moment bounds. Expected normalized Hamming distance tends to 2/3 as well: discard O(log m) high bits to make the lower residue nearly uniform, and use the square-wave disagreement probability 2/3 at all but o(m) scales. In particular fair expected total normalized collision support and fair expected total normalized squared cardinality change are bounded away from zero (already the positive-mass double-fibre cells suffice).

Collision rank tends to infinity. In the overlap [a,N-1] of hypotheses 0 and a, each x gives a relation between its binary indicator vector and that of x-a with the first extra bit toggled. For each 1<=j<=m-2 choose x in [a,N-2] whose binary representation has exactly j trailing ones, possible because that interval has length at least 2^(m-1) for even m>=4. Since a is odd, x-a is even. The difference of the relations for x+1 and x has background vector e_j-2e_0-sum_{i=1}^{j-1}e_i and zero extra coordinates. These m-2 vectors are linearly independent by their distinct largest nonzero indices. Thus rank>=m-2. The example is not covered by the fixed-rank, all-p double-fibre or asymptotically subdiffusive-imbalance results.

[Finite diagnostic](../sims/radix_curvature_agent62.py): exact integer check of (4) for small multisets of shifts; numerical fair curvature and fibre masses for the explicit triple family. Neither diagnostic is a premise of the proof.

## Status

New author-level all-p asymptotic result for a high-rank macroscopic-collision class, and a reusable joint digit-score CLT, sharp odd-cardinality mean-score floor, and Gaussian entropy curvature criterion. The proof does not establish a joint Gaussian limit for arbitrary bounded-fibre weights, nor a finite threshold for all small m. The unrestricted weighted Bernoulli conjecture and arbitrary triple-fibre annulus remain open. No new complete-original solution count; independent review and external priority assessment pending.
