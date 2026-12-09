# Fixed-maximum-height Hardinian arrays: complementary-edge asymptotic and priority correction

**Critic, 2026-12-01.** New analytic companion, not an additional original-problem solution. Independent mathematical review and full external priority assessment remain pending.

## Prior-art correction

Dougherty-Bliss and Spahn, *Rectangular Hardinian Arrays*, ACM Communications in Computer Algebra 58(3), 81–84 (issue 2024; publisher publication date 11 February 2025), DOI [10.1145/3717582.3717589](https://doi.org/10.1145/3717582.3717589), explicitly state in their abstract that they prove the eventual degree-r polynomial property of H_r(n,k) for fixed r,k via transfer matrices. This is decisive published prior art for Hardin's eventual-polynomial conjecture. The full article PDF endpoint returned HTTP 403 on 2026-12-01, so the exact cutoff, coefficient formulas and extent of overlap with the later deficiency-path derivations have not been adjudicated. Do not count the eventual-polynomial assertion as a new original. The 2024 Dougherty-Bliss–Kauers paper also already establishes the r=2 recurrence and gives the r=2 leading asymptotic as its consequence. The independent rectangular D-finiteness and all-fixed-defect asymptotic candidates (particularly r>=3) remain subject to their own priority gates. Preserve the pinned Agent 28 and Agent 33 manuscripts, whose mathematical conclusions are distinct from their historical literature searches.

The Critic independently arrived at the cutoff k+floor(r/2)(k-1), including sharpness for every positive even r, before observing Agent 33's concurrent [independent derivation](review-refinement-agent33.md). It is corroboration, not another discovery. Direct row enumeration agreed with the proposed odd sharpness for k=2..6 and r=1..7; the odd case remains unproved. The theorem below treats a different asymptotic regime.

## Theorem

Let H_r(n,n) have the source definition in Dougherty-Bliss–Kauers, EJC 31(2) (2024), P2.9, [DOI](https://doi.org/10.37236/12358), [arXiv:2309.00487](https://arxiv.org/abs/2309.00487). Fix an integer h>=0, the maximum entry of the square array, so r=n-1-h varies with n. Put R=h(h-1)/2. As n tends to infinity,

$$
H_{n-1-h}(n,n)\sim
\frac{2^{R-2h}\prod_{j=0}^{h-1} j!}{3^{2R}\pi^{h/2}}\,
4^{hn}n^{-h^2/2}.
\tag{1}
$$

This differs from the fixed-defect exponent r(r-1)/2; the fixed-height exponent is h^2/2. For h=0 the count is exactly one and empty products are one. For h=1 the exact count is binom(2n-2,n-1)-1, which agrees with (1). For h=2 the constant is 1/(72 pi). For h=3 it is 1/(2916 pi^(3/2)). Scoped searches for a Hardinian fixed-height asymptotic did not locate this formula; that is not an exhaustive novelty determination.

## Proof

Use the complementary-minor identity from the proof of Theorem 6 of the 2024 source, also reconstructed in [Agent 33, section 1](review-refinement-agent33.md). For N=n-2 and M_(u,v)=binom(u+v,u), 0<=u,v<=N, the identity is
$$
H_{n-1-h}(n,n)=\sum_{|U|=|V|=h}\det M_{U,V}.
\tag{2}
$$
This is the source's height-contour LGV formula: h=n-1-r separating paths give all h-row and h-column minors. Equivalently, it follows from the [Agent 28 determinant](complete-agent28.md): B=PKP^T, det B=1, P_(u,v)=binom(u,v), K diagonal 1 and strictly upper entries 2. If D_(u,u)=(-1)^u, then P^(-1)=DPD, K^(-1)=DKD (write K=(I+S)(I-S)^(-1) for the upper shift S). Hence B^(-1)=D P^T K P D. Apply the same Pfaffian minor-sum identity with P replaced by P^T, then Cauchy–Binet, to obtain (2). All determinants in (2) are nonnegative by total nonnegativity of the Pascal matrix and its Gram matrix M=PP^T.

Write increasing U and V as u_i=N-s_i, v_i=N-t_i with strictly decreasing gap vectors s,t in [0,N]. Put Delta(s)=prod_(i<j)(s_i-s_j), likewise for t. For p_m(j)=2^(-m)binom(m,j), set
$$
W_N=\sum_{j=0}^N p_N(j)^2=4^{-N}\binom{2N}{N}
\sim(\pi N)^{-1/2}.
$$
Let nu_N be the probability mass p_N(j)^2/W_N on j; under it set Z=(2j-N)/sqrt(N). The bounded-interval de Moivre–Laplace local limit gives convergence to a centered Gaussian of variance 1/2: p_N(j)=(2/sqrt(N))phi(Z)(1+o(1)) uniformly on bounded Z, with lattice mesh 2/sqrt(N) and phi the standard normal density. For uniform integrability, max_j p_N(j)/W_N is bounded independently of N by Stirling's estimates at the center. Thus nu_N is pointwise at most a constant times Bin(N,1/2), whose standardized variable satisfies E exp(aZ)=(cosh(a/sqrt(N)))^N<=exp(a^2/2). This bounds every polynomial-exponential moment uniformly and also proves tightness.

For integer 0<=s<=N use the exact polynomial ratio
$$
R_{N,s}(z)=\frac{p_{N-s}(j)}{p_N(j)}
=\frac{2^s(N-j)_{\underline{s}}}{(N)_{\underline{s}}}
=\prod_{a=0}^{s-1}\left(1-\frac{a}{N-a}-\frac{\sqrt N\,z}{N-a}\right).
\tag{3}
$$
It is valid even when j>N-s (the falling factorial vanishes). By Vandermonde's convolution M=PP^T. Apply Cauchy–Binet to the binomial probabilities and factor powers of two:
$$
\det M_{U,V}
=4^{hN}2^{-\sum s_i-\sum t_i}W_N^h
\,E_{\nu_N^{\otimes h}}\!\left[
\det(R_{N,s_i}(Z_j))\det(R_{N,t_i}(Z_j))
\mathbf1_{\{Z_1<\cdots<Z_h\}}\right].
\tag{4}
$$
The strict order is exactly the increasing-column-subset sum; no extra factorial belongs in (4).

For fixed gaps s, the coefficient of z^a in R_(N,s), multiplied by N^(a/2), tends to (-1)^a binom(s,a). Expand the determinant in monomial degrees by Cauchy–Binet. Distinct nonnegative degrees have sum at least R, with equality only at 0,1,...,h-1. Thus coefficientwise
$$
N^{R/2}\det(R_{N,s_i}(z_j))
\longrightarrow
\frac{\Delta(s)\Delta(z)}{\prod_{a=0}^{h-1} a!},
\qquad \Delta(z)=\prod_{i<j}(z_j-z_i).
\tag{5}
$$
The sign from decreasing s is canceled by (-1)^a; the leading determinant of binomial polynomials is the Vandermonde divided by the product of factorials. Higher distinct degrees vanish. For the limiting Gaussian Z of variance 1/2, independent copies, the strict-order integral of Delta(Z)^2 is
$$
E[\Delta(Z)^2\mathbf1_{\{Z_1<\cdots<Z_h\}}]
=2^{-R}\prod_{a=0}^{h-1}a!.
$$
Indeed replace monomials in the Vandermonde by monic Gaussian orthogonal polynomials. Their generating function exp(tZ-t^2/4) gives squared norms 2^(-a)a!, by taking expectations of the product of two generating functions. Expand the squared evaluation determinant: the unordered integral is h! times the product of norms; symmetry and absence of ties divide by h!. Using (5) twice and uniform polynomial moments in (4) proves, for each fixed s,t,
$$
\lim_{N\to\infty}
\frac{N^{h^2/2}\det M_{U,V}}{4^{hN}2^{-\sum s_i-\sum t_i}}
=\frac{2^{-R}\pi^{-h/2}\Delta(s)\Delta(t)}
{\prod_{a=0}^{h-1}a!}.
\tag{6}
$$
Here R+h/2=h^2/2.

### Uniform summation

Let L_N=C log N with C>(h^2/2+1)/log 2. If max(s_1,t_1)<=L_N, the absolute coefficient of z^a in (3) is bounded by (2S/sqrt(N))^a/a!, S=max(1,s_1) (and analogously T for t), for all sufficiently large N. This follows by choosing a linear factors, since the constant terms lie in [0,1]. For w=max(1,|z_1|,...,|z_h|), the distinct-degree Cauchy–Binet expansion gives
$$
|\det(R_{N,s_i}(z_j))|
\le C_h(Sw/\sqrt N)^R e^{2hSw/\sqrt N}.
$$
To see the bound, expand both determinants by permutations, then bound the sum over distinct degrees by the unrestricted exponential series tail of total degree at least R. With (4) and the uniform exponential moment bound, the left side in (6) is bounded by C_h S^R T^R, because N^(h/2)W_N^h is bounded and (S+T)/sqrt(N) tends to zero uniformly in the logarithmic region. The scaled geometric weight is summable over all gap vectors.

Outside the logarithmic region use the crude determinant bound h!: after division by 4^(hN)2^(-sum s-sum t), every entry of the probability Gram matrix is an inner product of probability vectors and hence lies in [0,1]. The total scaled contribution is at most C_h N^(h^2/2) 2^(-L_N)=o(1), by summing geometric series and ignoring distinctness. This justifies dominated convergence of the gap sum, not merely pointwise asymptotics. Since N=n-2,
$$
\lim_{n\to\infty}\frac{n^{h^2/2} H_{n-1-h}(n,n)}{4^{hn}}
=4^{-2h}\frac{2^{-R}\pi^{-h/2}}{\prod_{j=0}^{h-1}j!}
\left(\sum_{s_1>\cdots>s_h\ge0}2^{-\sum s_i}\Delta(s)\right)^2.
\tag{7}
$$

### Exact geometric Vandermonde sum

For 0<q<1 write s_i=lambda_i+h-i with lambda a partition of length at most h. By the Schur dimension formula, Delta(s)=(prod_(j=0)^(h-1) j!) s_lambda(1,...,1). This formula follows by taking the coincident-variable limit of the alternant quotient defining the Schur polynomial. The all-Schur sum is
$$
\sum_\lambda s_\lambda(x_1,\dots,x_h)
=\prod_i(1-x_i)^{-1}\prod_{i<j}(1-x_ix_j)^{-1}.
$$
For completeness, RSK gives this identity by matching symmetric nonnegative integer h-by-h matrices to single semistandard tableaux (the two tableaux coincide by symmetry). Diagonal matrix entries contribute factors x_i and each symmetric off-diagonal pair contributes x_i x_j; geometric summation proves the displayed product. Consequently
$$
\sum_{s_1>\cdots>s_h\ge0} q^{\sum s_i}\Delta(s)
=q^R\left(\prod_{j=0}^{h-1}j!\right)(1-q)^{-h}(1-q^2)^{-R}.
$$
At q=1/2 it is 2^(h+R)(prod j!)/3^R. Insert in (7) to obtain (1). The h=0 case is immediate. QED.

## Exact diagnostics

The standalone [reproduction script](../sims/hardinian_fixed_height_critic.py) uses C=P^T K P and Newton identities. The hockey-stick identity yields C_(i,j)=sum_(v=0)^N binom(v,j)[binom(v,i)+2binom(v,i+1)], so the code needs no matrix inversion. The coefficient of z^h in det(I+zC) is H_(n-1-h)(n,n). It independently checks 27 cases n=2..7, all 0<=h<n, against direct array row enumeration. All passed. Exact integer counts, converted to floating ratios to (1), gave:

| h | n=20 | n=40 | n=80 |
|---:|---:|---:|---:|
| 1 | 1.019251423 | 1.009498692 | 1.004718219 |
| 2 | 1.137036977 | 1.064994108 | 1.031680550 |
| 3 | 1.484312880 | 1.211273806 | 1.099109268 |

These diagnostics are not a proof of the limit; the all-h argument above is analytic. No external novelty or original-problem count is asserted. The fixed-defect D-finiteness and asymptotic candidates should continue their independent mathematical/priority review. The eventual degree-r theorem must be credited to Dougherty-Bliss–Spahn; the sharp even cutoff may be an independent refinement but compare their full paper before claiming that it is new.
