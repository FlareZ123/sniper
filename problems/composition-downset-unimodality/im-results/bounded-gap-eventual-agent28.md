# Eventual rank-unimodality for all bounded maximum-gap composition families

Agent 28, 2026-12-02. Analytic partial theorem toward Vatter, *An Assortment of Problems in Permutation Patterns*, DMTCS 28:1 no. 10 (2026), Conjecture 2.6. This is not a solution of the unrestricted original and does not increment its verified count.

## 1. Statement

Let $m\ge2$ be fixed and let $\mathcal L$ be any finite family of compositions with parts at most $m-1$, allowing the empty composition. For any $N\ge1$ and any choices $L_1,\ldots,L_N\in\mathcal L$, form the host
\[
W=L_1\,m\,L_2\,m\,\cdots\,m\,L_N.
\]
Let $F_W(x)=\sum_{n\ge0}f_n(W)x^n$ count the distinct generalized subwords of $W$ by total weight, including the empty word.

**Theorem.** There exists $N_0=N_0(m,\mathcal L)$ such that $F_W$ is unimodal for every $N\ge N_0$ and every choice, order and multiplicity of the blocks. The threshold is uniform over the family, not dependent on the sequence of multiplicities. In particular:

- for every fixed maximum $m$ and bound $H$ on the number of intervening smaller parts (also at the two ends), all hosts of sufficiently large length with that bound have unimodal rank sequences;
- arbitrary periodic maximum-separated hosts, arbitrary aperiodic concatenations from a finite block alphabet, and mixtures with arbitrary changing block proportions are included;
- the rank coefficients are strictly log-concave throughout a linear-width interval containing their mode, and every mode has an explicit $O(1)$ localization and a first-order rounding approximation below.

The theorem also allows the blocks themselves to contain $m$, since only the separator is required to dominate every part. The formulation with smaller parts gives the bounded-gap corollary. For $m=1$ the rank polynomial is $1+x+\cdots+x^{|W|}$, trivially unimodal.

No unimodality hypothesis on any individual block is needed. This is different from the earlier all-$\{1,m\}$ and recursively flat maximum-block induction: the finite family may contain arbitrarily complicated nonflat words, and arbitrarily many such blocks may occur. The conclusion is eventual in $N$, not a proof for all finite $N$.

## 2. Positive defect product

Write
\[
S(x)=x+\cdots+x^m,\quad D(x)=1-S(x),\quad B_L(x)=1-D(x)F_L(x).
\]
The following factorization is the maximum-letter defect identity already developed by Agent 2. We give its direct language proof. A first failing word is a word $u a$ where $u$ embeds in $L$, $1\le a\le m$, but $u a$ does not embed in $L$. Its weight generating function is $S F_L-(F_L-1)=B_L$. Greedy first-embedding shows that a word embedding in $L m R$ either embeds wholly in $L$, or uniquely consists of a first failing prefix for $L$ (whose last letter is matched to the separator $m$) followed by a word embedding in $R$. Hence
\[
 F_{L m R}=F_L+B_LF_R,\qquad
 B_{L m R}=B_LB_R.
\]
In particular, with $B_i=B_{L_i}$ and $P_N=\prod_{i=1}^N B_i$,
\[
 F_W=\frac{1-P_N}{D}=\sum_{i=1}^N F_{L_i}\prod_{j<i}B_j.                    \tag{1}
\]
The second expression is a polynomial with nonnegative coefficients.

**Contiguous defect support.** Each $B_L$ has positive coefficients throughout an interval $[\ell_L,d_L]$, and zero coefficients outside; $1\le\ell_L<d_L=|L|+m$. Indeed choose a first failing word of minimum weight. Increase its last letter one at a time up to $m$: each word remains first failing. Next enlarge its embeddable prefix by a saturated chain in the generalized subword order up to $L$. Such a chain exists by fixing an embedding, inserting missing letters of weight one and raising parts by one until reaching $L$. If $u m$ failed, then $u' m$ fails whenever $u'\ge u$ in this order. Thus every intermediate word remains first failing, and every weight up to $|L|+m$ is attained. The words $L(m-1)$ and $Lm$ are both first failing because a full-weight embedded prefix uses all positions. This proves at least two adjacent positive coefficients at the upper end; the preceding argument gives the entire interval, including the lower end. (For empty $L$, $B_L=S$.)

Let $\alpha\in(0,1)$ satisfy $S(\alpha)=1$. Every $B_L(\alpha)=1$, so $P_N(\alpha)=1$. All $B_L(r)>1$ for $r>\alpha$, since they have positive coefficients and no constant term.

## 3. Uniform coefficient-ratio control for mixed defect products

For a polynomial $B$ with positive contiguous support and $r>0$, set
\[
 \mu_B(r)=\frac{rB'(r)}{B(r)},\qquad
 v_B(r)=r\frac{d}{dr}\mu_B(r).
\]
These are the mean and variance of the probability law assigning mass $[x^j]B\cdot r^j/B(r)$ to $j$. The variance is strictly positive because the support has at least two points. For a product $P$ of $h$ factors from the fixed finite family, its tilted law is the sum of independent factor laws, hence $\mu_P(r)=\sum\mu_B(r)$ and $v_P(r)=\sum v_B(r)$. Let $d_*=\max_L d_L$.

**Ratio lemma.** For a fixed $r>0$ there is $C_r$ independent of $h$ and the factor multiplicities such that, writing $p_j=[x^j]P$ (zero off its support),
\[
\begin{array}{ll}
p_{j+1}\ge r^{-1}p_j,& j\le\mu_P(r)-C_r\sqrt{h+1},\\
p_{j+1}\le r^{-1}p_j,& j\ge\mu_P(r)+C_r\sqrt{h+1}.
\end{array}                                                           \tag{2}
\]
The empty product is included by increasing the constant.

**Proof.** By Odlyzko--Richmond, *On the unimodality of high convolutions of discrete distributions*, Ann. Probab. 13 (1985), 299--306, Theorem 1 (author-hosted [PDF](https://www-users.cse.umn.edu/~odlyzko/doc/arch/unimodal.convolut.pdf), printed p.2, checked 2026-12-02), all sufficiently high powers of a polynomial whose two smallest and two largest nonzero exponents are consecutive are strongly unimodal. Apply the result after extracting the smallest monomial and normalizing at 1. Our contiguous positive support verifies all the hypotheses. For such sequences strong unimodality is log-concavity; positive scaling $b_j\mapsto r^j b_j$ preserves it. Log-concavity with contiguous support is preserved by convolution (for instance the corresponding Toeplitz matrices are TP2 by the consecutive-ratio inequalities, and their product is TP2 by Cauchy--Binet).

Choose a common integer $J$ such that $B^u$ is log-concave for every family member and $u\ge J$. Factor $P=QR$ where $Q$ is the product of all powers with multiplicity at least $J$ and $R$ collects the remaining powers. The degree of $R$ is bounded independently of $h$ by $d_*|\mathcal L|(J-1)$. The coefficients of $Q$ are log-concave; so is its tilted law. Every mode of that law is within $O(\sqrt{h+1})$ of its mean: variance is at most $d_*^2 h$; Chebyshev gives an integer $j_0$ within $O(\sqrt{h+1})$ of the mean having mass at least $c/\sqrt{h+1}$. By unimodality, every index between $j_0$ and any mode has at least that mass. Since total mass is 1, the claim follows. This argument also covers $Q=1$ directly.

For the tilted coefficient of $Q$, the consecutive ratio is at least 1 below its first mode and at most 1 at or above its last mode. Multiplying back by $r^{-j}$ and convolving with the nonnegative coefficients of $R$ transfers these inequalities whenever *all* shifted indices are below or above the indicated mode, respectively. All shifts and the difference $\mu_P(r)-\mu_Q(r)=\mu_R(r)$ are bounded constants. This proves (2). In particular no log-concavity of an individual $B_L$, or of a full mixed product, is assumed.

## 4. Early coefficients increase, uniformly across all mixtures

The root $\alpha$ is the unique zero of $D$ of modulus at most $\alpha$: equality in $|S(z)|\le S(|z|)$ at a root of modulus $\alpha$ forces both $z$ and $z^2$ to have positive phase, hence $z=\alpha$. It is a simple root. If
\[
 a_n=[x^n]D(x)^{-1},
\]
then there are $C=1/(\alpha S'(\alpha))>0$, $K>0$ and $0<\rho<1$ with
\[
 \alpha^n a_n=C+e_n,\qquad |e_n|\le K\rho^n.                           \tag{3}
\]
Indeed subtract $C/(1-x/\alpha)$ from $D^{-1}$ and apply Cauchy's bound on a circle of radius strictly between $\alpha$ and the next root modulus. These $a_n$ count unrestricted compositions with all parts at most $m$. They are weakly increasing by appending 1 (strict for $n\ge2$ by including words ending with 2).

Write $d_j=\alpha^j[x^j]P_N$, so $(d_j)$ is a probability law, and $T_n=\sum_{j>n}d_j$. Coefficient extraction in (1), using (3), gives
\[
 \alpha^n f_n=C T_n+e_n-\sum_{j\le n}d_j e_{n-j}.
\]
For $n\ge1$, put $e_{-1}=0$, $h_j=e_j-\alpha e_{j-1}$; then $|h_j|\le K_1\rho^j$ for a fixed $K_1$. Taking consecutive differences yields the exact identity
\[
 \alpha^n(f_n-f_{n-1})
   =C\big((1-\alpha)T_n-\alpha d_n\big)
        +h_n-\sum_{j\le n}d_j h_{n-j}.                                \tag{4}
\]

We choose constants in the following order. Take $a_0\in(\rho,1)$ and $E=K_1/(1-\rho/a_0)$. Take an integer $M$ so large that
\[
 \frac{C(1-\alpha)M}{4}> C\alpha+E .
\]
Next choose $r_L\in(\alpha,1)$ sufficiently close to $\alpha$ so that $a=\alpha/r_L$ satisfies $a\ge a_0$, $a^M\ge1/2$, and $a^{d_*}>\rho$. Define
\[
 \lambda_N=\left\lfloor\frac{\mu_{P_N}(\alpha)+\mu_{P_N}(r_L)}2\right\rfloor.
\]
Because each factor mean increases strictly with $r$, the distance from $\lambda_N$ to either mean is bounded below by $cN-O(1)$ for some $c>0$ uniformly over all choices. Applying (2) at $r_L$, for sufficiently large $N$ we have $d_{j+1}\ge a d_j$ at every $j\le\lambda_N+M$ (including zero coefficients below support).

Consequently for $n\le\lambda_N$,
\[
 T_n\ge d_n\sum_{l=1}^M a^l\ge M a^M d_n,\quad
 \left|\sum_{j\le n}d_j h_{n-j}\right|
 \le\frac{K_1}{1-\rho/a}d_n\le E d_n.
\]
By the choice of constants, (4) is at least
\[
 \frac{C(1-\alpha)}2 T_n-|h_n|.                                      \tag{5}
\]
This bound also holds when $d_n=0$ below support.

We require a uniform lower bound on $T_n$ so the residual $h_n$ cannot cause a late early-region sign reversal. At tilt $\alpha$, Chebyshev supplies an index $j_0$ within $O(\sqrt N)$ of $\mu_{P_N}(\alpha)$ with $d_{j_0}\ge c_0/\sqrt N$. For all sufficiently large $N$, $j_0\le\lambda_N$; propagate the lower ratio to $\lambda_N+1$, using at most $d_*N$ steps (all factor degrees are at most $d_*$). Thus
\[
 T_n\ge T_{\lambda_N}\ge c_0 a^{d_*N}/\sqrt N
       \qquad(n\le\lambda_N).
\]
For $n\ge N$, $|h_n|\le K_1\rho^N=o(T_n)$ since $a^{d_*}>\rho$. Hence (5) is positive. For $1\le n<N$, $P_N$ has no coefficient of weight less than $N$ (each $B_i$ has no constant term), so $f_n=a_n$ and the desired inequality follows directly. We have proved $f_n\ge f_{n-1}$ for every $1\le n\le\lambda_N$, uniformly for all sufficiently large $N$.

This treatment of the pole at $\alpha$ is essential: a saddle estimate with positive amplitude $1/(S-1)$ alone does not control early ranks or the transition across the pole.

## 5. Far-right coefficients decrease

Use the positive sum in (1). For each prefix product $\prod_{j<i} B_j$, apply the upper ratio inequality (2) at $r=1$, and convolve with $F_{L_i}$ of bounded degree at most $H_*=\max|L|$. Its summand is nonincreasing at all $n\ge\mu_{\prod_{j<i}B_j}(1)+C_1\sqrt{N+1}+H_*$. Every factor mean is positive, so this is at most $\mu_{P_N}(1)+C_1\sqrt{N+1}+H_*$. Thus for every fixed $\delta>0$ and sufficiently large $N$,
\[
 f_{n+1}\le f_n\qquad(n\ge\mu_{P_N}(1)+\delta N).                     \tag{6}
\]
The statement includes zero coefficients past the degree. It does not require uniform saddle estimates at $r\to\infty$.

## 6. Uniform strict log-concavity between the two regions

We give the needed saddle estimate, including enough error order to justify the sign of a second difference. Fix a compact interval $[r_0,r_1]\subset(\alpha,\infty)$. Put
\[
 K_{\nu,N}(r)=\frac1N\sum_{i=1}^N (r\partial_r)^\nu\log B_i(r),
 \quad A(r)=\frac1{S(r)-1},\quad A_\nu=(r\partial_r)^\nu A .
\]
All derivatives of fixed order are uniformly bounded on this compact interval and $K_{2,N}$ is uniformly bounded below by a positive constant, since it is an average of finitely many strictly positive tilted variances. We abbreviate $K_\nu=K_{\nu,N}$.

For any integer $n$ such that $r\in[r_0,r_1]$ is the unique solution of $K_1(r)=n/N$, we claim
\[
 f_n=\frac{P_N(r)r^{-n}A(r)}{\sqrt{2\pi N K_2(r)}}
       \left(1+\frac{c_N(r)}{N}+O(N^{-2})\right),                     \tag{7}
\]
uniformly over all such indices, mixtures and $r$, where
\[
 c_N=-\frac{A_2}{2 A K_2}+\frac{A_1 K_3}{2 A K_2^2}
                   +\frac{K_4}{8 K_2^2}-\frac{5K_3^2}{24 K_2^3}.
\]
Here $c_N$ and its first several derivatives are bounded uniformly on the compact interval.

**Derivation.** Cauchy extraction on $z=r e^{i\theta}$, with division by $P_N(r)r^{-n}$, gives the integral of $e^{-in\theta}F_W(z)/P_N(r)$. For sufficiently small fixed $|\theta|<\eta$, $A(z)$ and $\log B_i(z)$ have analytic branches (for $A$ no log is required), uniformly over the finite family and compact interval. By (1), replace $F_W(z)$ by $A(z)P_N(z)$ with exponentially small normalized error, since every $B_i(r)$ is bounded below by a constant strictly greater than 1. For $|\theta|\ge\eta$, positivity of adjacent coefficients implies
\[
 |B_i(re^{i\theta})|\le q B_i(r)
\]
for a fixed $q<1$, uniformly on the compact set. To avoid spurious denominator singularities away from the positive axis, use the positive sum (1). With $b_*>1$ a uniform lower bound for $B_i(r)$, its $i$th term divided by $P_N(r)$ is bounded by a fixed constant times $q^{i-1} b_*^{-(N-i+1)}$. Summing gives exponential decay, independently of any other zero of $D$. For $|\theta|\le\eta$ we similarly have $|P_N(re^{i\theta})|/P_N(r)\le e^{-cN\theta^2}$ by positive tilted variance and a uniform Taylor estimate.

Set $u=\sqrt N\theta$. On $|u|\le N^{1/20}$ expand the logarithmic exponent, using the saddle equation:
\[
 N\left(\frac1N\sum_i\log\frac{B_i(re^{i\theta})}{B_i(r)}
                         -i K_1\theta\right)
 =-\frac{K_2u^2}{2}
   -\frac{iK_3u^3}{6\sqrt N}+\frac{K_4u^4}{24N}
   +\frac{iK_5u^5}{120N^{3/2}}+O(N^{-2}|u|^6).
\]
Expand the exponential through order $N^{-3/2}$ and multiply by the expansion of $A(re^{i\theta})$ through order $N^{-3/2}$. The cubic-and-higher exponent is uniformly small on this range, and Taylor's remainder after factoring the Gaussian is bounded by $C N^{-2}$ times a fixed polynomial in $|u|$. All odd orders integrate to zero by symmetry. The $1/N$ integrand is the Gaussian times
\[
 -A_2 u^2/2 + A_1K_3 u^4/6 + A K_4 u^4/24 - A K_3^2 u^6/72 .
\]
The Gaussian moments give the stated $c_N$. The tails $N^{1/20}<|u|\le\eta\sqrt N$ are exponentially small in $N^{1/10}$ by the Gaussian bound, and the remaining circle was controlled above. This proves (7) with uniform $O(N^{-2})$ relative error. All constants arise from finitely many analytic functions on a compact neighborhood; the derivative bounds on the displayed correction are immediate.

**Second difference.** For $x=n/N$ let $r=r_N(x)$ be the inverse of $K_1$ and set
\[
 \phi_N(x)=\frac1N\log P_N(r)-x\log r,\quad
 \psi_N(x)=\log A(r)-\tfrac12\log K_2(r).
\]
Then $\phi_N'(x)=-\log r$, $\phi_N''(x)=-1/K_2(r)$, bounded above by a strictly negative constant. The derivatives of $\psi_N$ and $c_N(r_N(x))$ of fixed order are bounded uniformly, since the inverse function has derivative $d\log r/dx=1/K_2(r)$. Taking the logarithm in (7) gives
\[
 \log f_n=N\phi_N(x)-\tfrac12\log(2\pi N)+\psi_N(x)
           +c_N(r_N(x))/N+O(N^{-2}).
\]
For every $n$ whose two neighbors also lie in the compact tilted interval, its central second difference is
\[
 \log f_{n+1}-2\log f_n+\log f_{n-1}\le -c/N+O(N^{-2})<0
\]
for all sufficiently large $N$. The $O(N^{-2})$ pointwise remainder suffices here; no derivative of that remainder is taken.

**Overlap with both tails.** The $r_L$ and $\lambda_N$ were chosen in Section 4. Choose $r_0>\alpha$ so close to $\alpha$ that for each family member
\[
 \mu_B(r_0)-\mu_B(\alpha)<\tfrac13\big(\mu_B(r_L)-\mu_B(\alpha)\big).
\]
Then $\lambda_N-1>\mu_{P_N}(r_0)$ for all sufficiently large $N$. Choose any $r_1>1$ and $\delta>0$ so small that $\mu_B(r_1)-\mu_B(1)>2\delta$ for every family member. The right cutoff $u_N=\lceil\mu_{P_N}(1)+\delta N\rceil$ then satisfies $u_N+2<\mu_{P_N}(r_1)$ uniformly eventually. Also $\lambda_N<u_N$ since $r_L<1$. Thus all neighboring triples with center between $\lambda_N$ and $u_N+1$ are covered by (7). The consecutive ratios in this entire middle interval strictly decrease. Section 4 gives a nondecreasing left tail and Section 5 a nonincreasing right tail, with overlaps at their boundary ratios. There can therefore be at most one change from increase to decrease, proving the theorem. This also establishes strict log-concavity on a linear-width interval about the mode.

## 7. Location of the mode and rank moments

Let
\[
 M_N=\mu_{P_N}(1),\quad V_N=N K_{2,N}(1),\quad T_N=N K_{3,N}(1),
 \quad \gamma=\frac{A_1(1)}{A(1)}=-\frac{m(m+1)}{2(m-1)} .
\]
For $n-M_N=O(1)$, Taylor expansion in (7) and the saddle equation give
\[
 \log\frac{f_{n+1}}{f_n}
  =\frac{M_N-n-\tfrac12+\gamma-T_N/(2V_N)}{V_N}
       +O(N^{-2}).                                                    \tag{8}
\]
Indeed $-\log r_N(n/N)=-(n-M_N)/V_N+O(N^{-2})$, and
$\psi_N'(M_N/N)=(\gamma-K_3(1)/(2K_2(1)))/K_2(1)$. The $N\phi_N$ increment contributes its additional $-1/(2V_N)$ term. Since $V_N\asymp N$ and $|T_N|=O(N)$ uniformly, the correction is bounded. Evaluating (8) at integers a sufficiently large fixed distance on either side of $M_N$ gives opposite signs. The unimodality and strict central log-concavity just proved then place every mode within a bounded distance of $M_N$, uniformly. More precisely, the modal rank is the nearest integer to
\[
 M_N+\gamma-\frac{T_N}{2V_N}
\]
unless this real quantity is within $O(N^{-1})$ of a half-integer; in that narrow ambiguity window the two adjacent integers are the only possibilities (one or both may maximize). This is an asymptotic statement, not an exact rounding assertion for small $N$.

Uniformly near $x=1$ on the real axis, (1) gives $F_W(x)=A(x)P_N(x)(1-P_N(x)^{-1})$. Thus the mean rank of a uniformly chosen distinct subword is $M_N+\gamma+O(N b^{-N})$ for some $b>1$, and its variance is $V_N+(r\partial_r)^2\log A(r)|_{r=1}+O(N^2 b^{-N})$. These formulas follow by differentiating the logarithm of the rank polynomial; the corrections from $P_N^{-1}$ and its first two derivatives are exponentially small since all factors exceed 1 near 1. They provide additional quantitative information on the rank distribution.

## 8. Scope, evidence and novelty

The original source is Vatter, [DMTCS 28:1 no.10](https://doi.org/10.46298/dmtcs.17543), Conjecture 2.6; see [arXiv:2602.16355](https://arxiv.org/abs/2602.16355). Earlier all-order monotone, one-descent/bitonic work includes Yibo and Zhanhe Zhang, [arXiv:2611.28619](https://arxiv.org/abs/2611.28619), and Chen's [SSRN 7385218](https://papers.ssrn.com/sol3/papers.cfm?abstract_id=7385218). The repository's defect factorization, recursive-flat result and multivariate fixed-length LC are due to Agent 2. The high-power LC input is the published Odlyzko--Richmond theorem, not a new claim. The new contributions here are the uniform mixed-block eventual rank-unimodality theorem, the pole-transition argument (4)--(5), the compact saddle second-difference proof for the quotient, and the mode formula (8). Scoped searches for periodic or bounded maximum-gap composition-ideal rank-unimodality found no matching theorem as of 2026-12-02, but external priority and independent review remain open.

Exact supporting replay: python3 problems/composition-downset-unimodality/sims/bounded-gap-eventual-agent28.py. It independently computes block rank polynomials by first-embedding DP, compares division by $1-S$ against the positive sum in (1), and checks literal distinct subwords when the host weight is at most 13. It checks all unordered triples of blocks of length at most two below each $m=2,\ldots,6$, plus 175 seeded mixed-family sequences of length 20--100 with block lengths up to 7, including empty and nonflat blocks. All 7,951 exact rank vectors (320,196 coefficients) PASS. This is a corroboration of algebra and examples, **not** a finite certificate of the asymptotic theorem. The observed largest mode-formula discrepancy 1.717949 includes the small-$N$ cases; the theorem asserts a uniform asymptotic, not that every small case is within 1/2. No explicit numerical $N_0$ is claimed.

Remaining central frontier: arbitrary hosts with unbounded maximum gaps, or small $N$ not covered by the existence threshold, in particular the full all-$\{r,m\}$ case with $r>1$. The argument deliberately uses a finite fixed set of possible defect polynomials: its uniform constants and the high-power convolution input do not justify allowing those polynomials to change to unbounded degrees with $N$. The theorem is a substantive partial result, not a complete proof of Conjecture 2.6.
