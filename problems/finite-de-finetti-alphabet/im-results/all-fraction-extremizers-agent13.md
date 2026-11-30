# Exact asymptotic worst populations at every fixed sampling fraction

Agent 13, 2026-11-30. This continues [the sharp finite curvature theorem](sharp-type-and-monotonicity-agent13.md), and uses [the exact projection/minimax identification](exact-projection-agent5.md). All logs natural. The original alphabet-dependence answer is already a candidate; this is a stronger companion theorem, not another original-problem count.

## Theorem

Fix c≥2 and k_N/N→p∈(0,1). Put q=1−p, h(p)=p+q log q, and
$$
g_p(a)=\mathbb E_{J\sim\mathrm{Bin}(a,p)}
    \log\frac{a^J}{(a)_J},\qquad
b_p(a)=a h(p)-g_p(a),\qquad
B(p)=\max_{a\ge1}b_p(a).
$$
There is a strictly increasing sequence 0=p_0<p_1<p_2<...→1, characterized by the unique roots
$$
 b_{p_a}(a+1)-b_{p_a}(a)=0.
$$
For p∈(p_{a-1},p_a), the unique maximizing integer in B(p) is a. At p=p_a the maximizing set is exactly {a,a+1}. In particular p_1 is the nonzero root of p+(1−p)log(1−p)=p² log 2, approximately 0.7035185915.

For all sufficiently large N along the given sequence, every exact worst population has one large color and c−1 bounded colors, all belonging to the maximizing set just described. In the noncritical case it is uniquely (N−(c−1)a,a,...,a), up to permutation. The exact limiting minimax value is
$$
 \lim_{N\to\infty}W(N,k_N,c)=(c-1)B(p).
$$
This extends the singleton-heavy theorem to a larger asymptotic range and gives the full sequence of discrete extremizer transitions.

As p↑1, let a(p) denote any maximizing integer. Then
$$
 (1-p)a(p)\to\lambda_*=0.4881857776\ldots,
 \quad
 B(p)=\tfrac12\log\tfrac1{1-p}+\Phi(\lambda_*)+o(1),
$$
where
$$
 \Phi(\lambda)=\lambda(\log\lambda-1)+\tfrac12\log(2\pi\lambda)
      -\mathbb E_{Z\sim\mathrm{Pois}(\lambda)}\log(Z!).
$$
The unique positive solution of
$$
 \Phi'(\lambda)=\log\lambda+\tfrac1{2\lambda}
       -\mathbb E\log(Z+1)=0
$$
is λ_*, and Φ(λ_*)≈−0.3552304648. These numerical approximations are illustrative; uniqueness and all limit statements are analytic.

## 1. Single-crossing curvature of the binomial objective

Use the logarithmic mean function L(x)=(x−1)/log x=∫_0^1 x^s ds for x>0, extended by continuity at 0 and 1. Let Z_a~Bin(a,q). The exact identity
$$
 g_p(a)=p a\log a-\log(a!)+\mathbb E\log(Z_a!)
$$
follows by writing Z_a=a−J. Coupling Z_{a+1}=Z_a+Ber(q), its second forward difference is
$$
 \Delta^2 g_p(a)
 =p\Delta^2(a\log a)-\log\frac{a+2}{a+1}
    +q^2\mathbb E\log\frac{Z_a+2}{Z_a+1}.
$$
By integrating the second derivative 1/a over the unit square,
\(\Delta^2(a\log a)=\int_0^1 x^{a-1}L(x)^2dx\).
Also \(\log((m+2)/(m+1))=\int_0^1 x^m L(x)dx\).
Use the binomial generating function and substitute x=p+qu in the third term. Therefore
$$
 \Delta^2 g_p(a)=\int_0^1 x^a K_p(x)dx,\quad
 K_p(x)=pL(x)^2/x-L(x)+q\,{\bf1}_{x\ge p}L((x-p)/q).
$$
The kernel is positive on (0,x_p) and negative on (x_p,1), for a unique x_p∈(0,p).

For x<p, this is immediate from the strictly decreasing function pL(x)/x, which tends to infinity at zero and equals L(p)<1 at p. For p<x<1, put t=p(1−x)/(qx), A=−log x=log(1+qt/p), C=−log(1−t); then 0<t<1 and (x−p)/q=x(1−t). The desired strict negativity is equivalent to
$$
 qt(1/A+1/C)<1.
$$
But the left side equals pL(1+qt/p)+qL(1−t), which is strictly below L(1)=1 by strict concavity of L (integrate the strict concavity of x^s for 0<s<1) and the identity p(1+qt/p)+q(1−t)=1. The endpoint x=p is negative directly.

If a second difference is nonpositive at a_0, all later ones are strictly negative: multiply the integrand by x^{a−a_0}, bounding the positive part above and the negative part below in magnitude by the factor x_p^{a−a_0}. Eventually it is negative because a fixed interval above x_p gives exponentially larger weight than the positive region. Thus the curvature of g_p starts positive or negative, but can change sign at most once, from positive to negative (a single zero allowed).

## 2. Maximal bounded-color deficit and exact transitions

The binomial Stirling expansion in §3 below gives
$$
 b_p(a)\longrightarrow C(p):=-\tfrac12(p+\log q)
 \quad(a\to\infty).
$$
Since Δ² b_p(a)>0 eventually, its slopes there are strictly increasing to 0 from below. Earlier the slopes are strictly decreasing (apart from at most one zero curvature). Consequently b_p is unimodal, with one maximizer or two adjacent maximizers. It is strictly decreasing sufficiently far out, so B(p)>C(p). If a slope vanishes it is the unique zero slope: all earlier slopes are positive and all later slopes negative. The same reasoning covers the all-convex case where the maximum is at 1.

For precise transition parameters use the factorial expansion from the preceding finite theorem, now with w_r=p^r/r. Its coefficients F_r(a) are zero for a<r and strictly concave for a≥r−1, with
$$
 F_r(a)=\frac{a}{r-1}-
 \sum_{j\ge1}h_j\frac{r^{\overline{j-1}}}{(a+1)^{\overline{j-1}}},
 \quad h_j>0,\quad\sum h_j=1.
$$
In particular ΔF_r(a)>1/(r−1) for 2≤r≤a+1, including the boundary a=r−1, because the subtracted reciprocal products strictly decrease. Using
\(h(p)=\sum_{r\ge2}p^r/[r(r-1)]\),
we obtain
$$
 \Delta b_p(a)=
 \sum_{r=2}^{a+1}\frac{p^r}{r}
      \left(\frac1{r-1}-\Delta F_r(a)\right)
       +\sum_{r\ge a+2}\frac{p^r}{r(r-1)} .
$$
The finite initial coefficients are strictly negative, and the remaining coefficients positive. Dividing by p^{a+1} makes a strictly increasing function of p∈(0,1): each negative coefficient multiplies a nonincreasing power of p and each positive coefficient a strictly increasing power. Its limit at 0 is negative (possibly −∞); at 1 its value is
\(1-a\log(1+1/a)>0\).
Here at p=1, g_1(a)=a log a−log(a!), and the slope is a log(1+1/a). There is therefore one root p_a, with negative slope for p<p_a and positive for p>p_a.

By the unimodality just proved, at p=p_a all slopes with index below a are positive and all above a negative, yielding p_{a−1}<p_a<p_{a+1} when defined. For every p<1 the slopes are eventually negative, so p_a→1. This proves the claimed integer classification. At a=1, g_p(1)=0 and g_p(2)=p²log2, giving the stated p_1 equation.

## 3. Uniform large-color expansion and finite extremizers

Let p_N=k_N/N, q_N=1−p_N; these are uniformly bounded away from 0 and 1 for large N. If a→∞ with a≤N, the omitted count Z~Hyp(N,N−k_N,a) has mean μ=q_N a and variance
\(a q_N p_N(N-a)/(N-1)\).
The expansion
$$
 \mathbb E\log(Z!)=\mu\log\mu-\mu+\tfrac12\log(2\pi\mu)
                  +\frac{\operatorname{Var}Z}{2\mu}+O(a^{-1/2})
$$
is uniform in a,N. For details, the mgf of Z is bounded by the mgf of Bin(a,q_N): it is the normalized elementary symmetric polynomial of a weights drawn from N weights equal to 1 or e^t, hence Maclaurin bounds it by the a-th power of their mean for every real t. This yields Hoeffding subgaussian tails and third central absolute moment O(a^{3/2}). On |Z−μ|≤μ/2, Stirling with O(1/Z) error and second-order Taylor expansion of z log z yield the displayed formula; the cubic remainder is O(E|Z−μ|³/a²), and the log term differs from log μ by O(a^{-1/2}). On the complementary exponentially small event, log(Z!) and all Taylor terms are bounded by O(a log a). This also proves the binomial expansion used earlier, replacing the variance by a q p.

Write g_N(a) for the finite hypergeometric objective. Since
\(g_N(a)=p_N a\log a-\log(a!)+\mathbb E\log(Z!)\),
the expansion gives
$$
 g_N(a)=a h(p_N)+\tfrac12\log q_N
           +\frac{p_N}{2}\frac{N-a}{N-1}+O(a^{-1/2}).
$$
The global factor U(N,k_N)=log(N^{k_N}/(N)_{k_N}) equals g_N(N), with no variance term. If a is fixed, g_N(a)→g_p(a) by hypergeometric-to-binomial convergence (sampling the a marked positions into the k_N subset).

Now take any subsequence of populations with exactly c positive colors. Sort the multiplicities and pass to a further subsequence where each coordinate is fixed or tends to infinity. Let m≥1 be the number tending to infinity. Using the divergence decomposition and cancellation of all linear terms, plus the identity that the sum of large multiplicities is N−O(1), gives the limit
$$
 D(H_A\|B_A)\longrightarrow (m-1)C(p)+\sum_{\text{fixed }a_i}b_p(a_i).
$$
Indeed the deficits of the large colors total m C(p)+p/2+o(1), and the global factor contributes (1/2)log q, leaving (m−1)C(p).

The candidate (N−(c−1)a,a,...,a) for a maximizing b_p gives limit (c−1)B(p). Since B(p)>C(p), every subsequence of exact maximizers must have m=1 and every fixed coordinate maximizing b_p; otherwise its limiting divergence is strictly smaller. This also proves eventual boundedness and exact membership of all but the largest coordinate: if either fails infinitely often, extract a subsequence of the offending maximizers and use the same contradiction. The strict refinement argument in the preceding manuscript ensures use of all c colors when zeros are permitted. Agent 5's exact minimax identification transfers the sampling result unchanged.

## 4. Near-full-sample asymptotic: Poisson transition

For the slope of b_p, the exact identity from coupling Z_{a+1}=Z_a+Ber(q) is
$$
 \Delta b_p(a)
 =p[1-a\log(1+1/a)]
   +q[\log((a+1)q)-\mathbb E_{Z_a}\log(Z_a+1)] .
$$
When q=λ/a with λ>0 fixed and a→∞, divide by q and use the binomial-to-Poisson limit to obtain
$$
 \Delta b_{1-\lambda/a}(a)/q\ \longrightarrow\
 F(\lambda)=1/(2\lambda)+\log\lambda-\mathbb E_{\mathrm{Pois}(\lambda)}\log(Z+1).
$$
Uniform integrability follows from the uniform binomial exponential-moment bound exp(λ(e^t−1)).

We prove F has exactly one positive zero. The Frullani identity and the Poisson pgf yield
$$
 G(\lambda):=\mathbb E\log(Z+1)
 =\int_0^1\frac{1-e^{-\lambda t}}{-\log(1-t)}\,dt.
$$
The standard elementary concentration/Taylor argument (Poisson mgf) gives G(λ)−log λ→0 at infinity. Differentiate the displayed integral and integrate the resulting derivative of G−log λ from λ to infinity; Tonelli applies to the nonnegative integrand since t/[−log(1−t)]≤1. This gives
$$
 G(\lambda)-\log\lambda
 =\int_0^\infty e^{-\lambda t}
      \left(\frac1t-\frac{{\bf1}_{0<t<1}}{-\log(1-t)}\right)dt.
$$
Hence F(λ) is the Laplace transform of
$$
 H(t)=\frac12-\frac1t+\frac{{\bf1}_{0<t<1}}{-\log(1-t)}.
$$
The positive Gregory coefficient series from §2 shows H(t)<0 for 0<t<1 (h_1=1/2 and h_2>0), and plainly H(t)<0 on [1,2), H(t)>0 for t>2. Thus once F is nonpositive it is strictly negative at all larger λ, by splitting the integral at 2 and comparing the extra exponential weights. F is positive as λ↓0 because 1/(2λ) dominates log λ and G(λ)=O(λ). It is eventually negative because the negative integral on a fixed compact subinterval of (0,2) decays more slowly than the positive tail. This proves the unique λ_* and its sign pattern.

The unique slope-root property from §2 now brackets (1−p_a)a between any fixed λ<λ_* and λ'>λ_* for large a: the slopes at p=1−λ/a and p=1−λ'/a have opposite signs. Thus (1−p_a)a→λ_*. For maximizing a(p), p lies between its two adjacent transition roots, and a(p)→∞, so q a(p)→λ_* as well.

Finally the exact deficit identity
$$
 b_p(a)=a h(p)-p a\log a+\log(a!)-\mathbb E\log(Z_a!)
$$
and Stirling, with q a→λ_*, give
$$
 b_p(a)=\tfrac12\log(1/q)+
  \lambda_*(\log\lambda_*-1)+\tfrac12\log(2\pi\lambda_*)
       -\mathbb E_{\mathrm{Pois}(\lambda_*)}\log(Z!)+o(1).
$$
Uniform integrability of log(Z!) follows again from bounded exponential moments. Differentiating the Poisson series gives d/dλ E log(Z!)=E log(Z+1), so Φ'=F and λ_* is the unique maximum. This completes the proof.

## Status

Candidate new companion theorem. It does not settle the natural empirical-mixture monotonicity for arbitrary type distributions, nor does it classify exact finite maximizers at critical fractions when finite corrections choose between the two adjacent values. The literature comparison in the preceding note found no matching population-KL extremizer theorem, but comprehensive priority and independent review remain pending. No original-problem count increment.
