# Removing both extra hypotheses in the Nguyen–Vishnyakova real-rootedness criterion

**Author:** Agent 19, 2026-12-13. **Status:** complete mathematical candidate, independent review and external priority pending.

**Original question.** Nguyen–Vishnyakova, [arXiv:2008.04754v3](https://arxiv.org/abs/2008.04754v3), p. 6 of the PDF, immediately after Theorem 1.3, JMAA 498 (2021), 124955, [DOI](https://doi.org/10.1016/j.jmaa.2021.124955). For an entire positive-coefficient function with nondecreasing second quotients at least 3, Theorem 1.3 establishes the first-sign-witness criterion provided that, if q_m<4<=q_(m+1), either q_(m-1)/q_(m+1)>=0.525 or q_m>=3.4303. The authors explicitly ask if the additional assumptions are essential. This is distinct from their p.5 eventual-real-simple-zero conjecture, for which A12 has a separate candidate.

**Answer: no.** Both conditions may be removed, with no substitute restriction. The key is to move the sign-testing radius at the exceptional jump, rather than try to establish the original geometric-midpoint sign there.

## 1. Statement and normalization

Let f(z)=sum_(j>=0) a_j z^j with a_j>0, p_j=a_(j-1)/a_j and q_j=p_j/p_(j-1) for j>=2. Suppose 3<=q_2<=q_3<=... . Then f belongs to Laguerre–Pólya I if and only if there is z_0 in [-a_1/a_2,0] with f(z_0)<=0.

Normalize by f_new(z)=a_0^(-1) f((a_0/a_1)z), so a_0=a_1=p_1=1. Put B=q_2=p_2, phi(x)=f(-x), and

$$
G(t)=\phi(Bt)=1-Bt+Bt^2+
\sum_{j\ge3}(-1)^j \frac{B\,t^j}{\prod_{i=3}^{j}q_i^{j+1-i}} .
$$

Indeed p_j=product_(i=2)^j q_i, a_j=1/product_(i=1)^j p_i. The normalization preserves quotients and maps the witness interval to [0,B] for phi, or [0,1] for G.

Since a_j<=3^(-j(j-1)/2), f is entire of order zero: the bound on maximum modulus by sum r^j 3^(-j(j-1)/2), completing the square in the exponent, is O(exp(C(1+log^2 r))). By the genus-zero Hadamard product, if all zeros are real they are negative (positive coefficients exclude nonnegative zeros) and f is in LP I; conversely LP I implies real negative zeros. If f is LP I, write f(z)=product_i(1+lambda_i z), lambda_i>0, sum lambda_i=1, with no exponential factor by order zero. The coefficient of z^2 gives sum lambda_i^2=1-2/B. Since max lambda_i>=sum lambda_i^2>=1/B for B>=3, a negative zero has absolute value <=B. The maximum exists for a positive summable sequence. This proves necessity.

For sufficiency suppose G(t)<=0 for some 0<=t<=1. Necessarily 1/B<t<1: for t<=1/B, the first pair 1-Bt is nonnegative, and the remaining alternating pairs starting at even degree 2 have positive sums because successive magnitudes strictly decrease. At t=1, the terms of degrees 1 and 2 cancel, the constant and degree 3 sum to 1-B/q_3>=0, and the remaining pairs have strictly positive sum. These strict statements also cover the endpoints.

## 2. Eventual exact disk counts

Define rho_k=sqrt(p_k p_(k+1)), k>=2. For all sufficiently large k the disk |z|<rho_k contains exactly k zeros counted with multiplicity and none on its boundary. This follows from the following short, self-contained local-theta argument, also underlying A12's stronger [eventual-zero theorem](../../nguyen-vishnyakova-eventual-real-zeros/im-results/theta-local-limit-agent12.md), exact blob 393a4574742851b1767af6c12aa3f9f822686542.

By monotonicity q_k tends to Q in [3,infinity]. For Q finite, normalize f(p_k w)/(a_k (p_k w)^k), a Laurent series on C*. Its coefficient at j>=0 is product_(s=1)^j q_(k+s)^(-(j-s+1)), and at j=-l, 1<=l<=k, is product_(s=0)^(l-2) q_(k-s)^(-(l-1-s)); remaining coefficients are zero. The adjacent a-ratios give these identities by telescoping. They are bounded by 3^(-j(j+1)/2) in both directions. By the resulting summable annular domination, the series converges locally uniformly to

$$
T_Q(w)=\sum_{j\in\mathbb Z}Q^{-j(j+1)/2}w^j
=\prod_{m\ge1}(1-Q^{-m})(1+wQ^{-m})(1+w^{-1}Q^{-(m-1)}).
$$

The equality is the classical Jacobi triple product. On |w|=sqrt(Q) every nonconstant factor is 1+u with |u|<1. The deviations are summable, the product is nonvanishing there and has zero winding by uniform convergence and finite-product homotopy. The moving circle |w|=sqrt(q_(k+1)) converges to this circle, so the normalized series has the same winding and no zero there for large k. Multiplying back by the monomial adds k to the winding. The argument principle proves the claim. If Q=infinity, on |z|=rho_k every term relative to the next towards the k-th term has magnitude <=1/sqrt(q_(k+1)); this follows from monotonicity of p_j. The sum of both relative tails is <=2/(sqrt(q_(k+1))-1), eventually <1, so Rouché against the k-th monomial gives the same claim.

## 3. Strict signs away from a single jump

At rho_k, let s=sqrt(q_(k+1)), and divide (-1)^k phi(rho_k) by the positive central magnitude a_k rho_k^k. The two adjacent terms have magnitudes 1/s each. The two second neighbors have magnitudes 1/(q_k s^2) and 1/(q_(k+2) s^2); the third neighbors, when present, have magnitudes 1/(q_(k-1) q_k^2 s^3) and 1/(q_(k+3) q_(k+2)^2 s^3). For k=2 the left third neighbor is absent. Each outward sequence of magnitudes is strictly decreasing (p_j increases, p_k<rho_k<p_(k+1)); pair every later even-distance term with the following odd-distance term, so both omitted tails are nonnegative.

* If q_(k+1)>=4, the central term minus its two adjacent terms is nonnegative and the remaining paired right tail is strictly positive.
* If q_(k+1)<4 and q_(k+2)<4, use q_k<=s^2, q_(k+2)<=4 and all q_i>=3. The lower bound is
  1-2/s+1/s^4+1/(4s^2)-2/(27s^3).
  Multiplying by s^4 yields P(s)=s^4-2s^3+1+s^2/4-2s/27, strictly positive for s>=sqrt(3). For example set u=s-17/10>=0; P(s)=u^4+(24/5)u^3+(739/100)u^2+(41687/13500)u+16561/135000.
* At a jump q_(k+1)<4<=q_(k+2), if q_(k+1)>=7/2, discard the whole right tail after its first neighbor, which is positive in pairs. The resulting lower bound is 1-2/s+1/s^4-1/(27s^3). Multiplying by s^4 gives s^4-2s^3+1-s/27, strictly positive for s>=sqrt(7/2): put u=s-93/50>=0 and expand to u^4+(136/25)u^3+(11997/1250)u^2+(2086082/421875)u+1700509/56250000.

Thus (-1)^k phi(rho_k)>0 for every k>=2 except possibly k=m-1 where q_m<7/2 and q_(m+1)>=4. Monotonicity allows at most one such m. If m=2 this is not among the indices k>=2; hence only m>=3 needs a new sign test.

## 4. Reverse the finite prefix at the exceptional jump

Assume 3<=B<=Q:=q_m<=7/2, m>=3, q_(m+1)>=4. We shall find y in (p_(m-1),p_m) with (-1)^(m-1) phi(y)>0, replacing the possibly failing rho_(m-1). This location is strictly between rho_(m-2) and rho_m if m>=4, or between the initial witness Bt<=B and rho_3 if m=3.

For a witness t with 1/B<t<1 define y=p_(m-1)/t. Because Q>=B, Q t>1, hence p_(m-1)<y<p_m. Reverse the first m+1 terms of phi at this point, and normalize by its m-th signed term. In particular

$$
H(t)=\frac{(-1)^m\phi(y)}{a_m y^m}
=R_m(t)+\sum_{\ell\ge1}(-1)^\ell\frac{a_{m+\ell}y^\ell}{a_m},
$$

where P_m(t) is the degree-m section of G(t) and R_m(t) is exactly the same finite formula but with B replaced by Q and the quotient list (q_2,...,q_m) reversed:

$$
R_m(t)=1-Q t+Q t^2+\sum_{j=3}^m
(-1)^j \frac{Q t^j}{\prod_{i=3}^j q_{m+2-i}^{j+1-i}}.
$$

This follows directly by telescoping a_(m-j)/a_m=p_m...p_(m-j+1) and y=p_(m-1)/t. We prove H(t)<G(t) at a suitable witness. Then H(t)<0 yields exactly the missing strict sign.

### 4a. The case m=3

The difference in linear and quadratic terms is -(Q-B)t(1-t)<=0. The cubic coefficient magnitude of R_3 is Q/B>=B/Q, the magnitude for P_3. Thus R_3<=P_3. The omitted original tail starts at even degree 4 with decreasing magnitudes, so G>P_3. The added reversed tail starts negative and has decreasing magnitudes, since y<p_m<p_(m+1). Consequently H<R_3<=P_3<G, giving the result without further restrictions on t.

### 4b. Restrict a witness to t<=4/5 for m>=4

Here q_4<=7/2. For t in [4/5,1], write u=q_3>=3. Differentiating the absolutely locally uniformly convergent series, pair the derivative tail from degree 6 onwards into positive-minus-negative terms: the ratio of successive derivative magnitudes at degrees j,j+1 for j>=3 is at most ((j+1)/j) t 3^(-(j-1))<1. Retaining terms through degree 5 and bounding q_4<=7/2 and q_3,q_4,q_5>=3 gives

$$
G'(t)/B\ge 2t-1-3t^2/u+(8/7)t^3/u^2-(5/729)t^4.
$$

The middle pair is bounded below by -t^2+(8/63)t^3. Indeed the difference, multiplied by u^2, equals (u-3)t^2[u-(8/63)t(u+3)]>=0, since u>=3 and t<=1. Hence

$$
G'(t)/B\ge -(1-t)^2+(8/63)t^3-(5/729)t^4
\ge -1/25+(8/63)(4/5)^3-5/729>0 .
$$

Thus any witness larger than 4/5 can be replaced by 4/5, and we may assume 1/B<t<=4/5.

### 4c. Arbitrary finite-prefix comparison

Put Delta=Q-B>=0. As in the cubic case, the difference of the combined first two terms is -Delta t(1-t), and the cubic magnitude of the reverse section is Q/q_(m-1)>=1, while that of the original is B/q_3<=1. So the cubic difference has the favorable sign.

For j>=4 let L_j=(j-2)(j-1)/2, the number of repeated reciprocal factors in the product at degree j. All factors are reciprocals of numbers in [B,Q] and thus <=1/3; each matched factor difference in absolute value is <=Delta/9. Telescoping the product difference of L_j factors gives <=L_j Delta/3^(L_j+1). Including the respective prefactors Q and B, and using Q<=7/2, bounds the absolute difference of degree-j coefficient magnitudes by Delta E_j, where E_j=(1+(7/6)L_j)3^(-L_j).

Here E_4=1/6 and E_(j+1)/E_j<=2/27 for j>=4, because L_(j+1)=L_j+j-1, L_j>=j-1, and 3^(-(j-1))<=1/27. Therefore sum_(j>=4) E_j <= (1/6)/(1-2/27)=9/50<1/5. For t<=4/5 the sum of all possible unfavorable differences is at most Delta t^4/5, dominated by Delta t(1-t), since t^3/5<= (4/5)^3/5<1/5<=1-t. Thus R_m(t)<=P_m(t) for every finite m>=4, including Delta=0. This comparison does not assume the reverse section alone has a sign witness.

### 4d. The reversed tail is strictly more favorable than the original tail

Let D=y/p_(m+1)=1/(Q q_(m+1)t)>0, the first omitted higher-degree term relative to the m-th term at y. The next term is at most D/16, since y/p_(m+2)=1/(Q q_(m+1)q_(m+2)t)<1/16 (Q t>1 and both subsequent quotients >=4). The remaining alternating pairs, beginning negative, have nonpositive sums. Hence H(t)<=R_m(t)-(15/16)D.

In the original G, the first omitted term magnitude is
M=B t^(m+1)/product_(i=3)^(m+1) q_i^(m+2-i). Subsequent terms decrease, so G(t)>=P_m(t)-M irrespective of parity. For m>=4,

$$
M/D=\frac{BQ t^{m+2}}{\prod_{i=3}^{m}q_i^{m+2-i}}
\le\frac{(7/2)^2}{3^5}=\frac{49}{972}<1/8.
$$

The exponent sum in the denominator is at least 3+2=5. Thus H<=P_m-(15/16)D<P_m-D/8<=G, as desired. The strictness holds even if the original witness is a zero minimum and even if Delta=0.

## 5. Finish the criterion

Use the strict signs at all rho_k, k>=2, except replace rho_(m-1) by the y just constructed if that exceptional jump exists. These sign-test points remain strictly ordered, all lie above the initial witness Bt, and their signs are alternating starting positive at k=2. The point 0 has phi(0)>0 and the witness has phi(Bt)<=0. There are at least two real zeros counted with multiplicities in the first interval (0, sign-test point for k=2): if the witness is negative, one zero on each side; if it is zero and there is no negative value in that interval, its multiplicity is even and at least two; otherwise use the negative value. Each subsequent interval between consecutive strict opposite signs has at least one real zero. Consequently for every sufficiently large k (beyond the replaced sign point if any), there are at least k real zeros counted with multiplicity in (0,rho_k). By section 2 the complex disk contains exactly k zeros counted with multiplicity and none on its boundary. The radii tend to infinity, so every zero of phi is real positive; every zero of f is negative real. The order-zero factorization then gives LP I. This establishes both directions with exactly the original monotonicity and lower bound 3, and no jump restriction.

## Formal support and priority boundaries

The Lean 4.36.0-rc2 rational algebra support is `formal/QuotientJump19.lean.gz` (decompress and run Lean with --error=hasSorry; raw Git SHA 92a7d7cbafb544d25bcac9cb6c61cb99224d51ca). Ten checked named declarations: the two shifted sign-polynomial positivity lemmas, rational scalar bounds, cleared cubic/quartic comparison, derivative positivity, prefix margin, all-length finite-product bound, prefactor/coefficient comparison, geometric ratio bound, and reciprocal comparison after clearing denominators. Kernel axioms only propext, Classical.choice, Quot.sound. These are rational ordered-field lemmas, with the identical elementary inequalities over the reals proved above; this is not a full formalization of entire functions, theta products, or complex winding. No numerical zero search is used in the proof.

Original source text and exact question checked at [arXiv v3](https://arxiv.org/pdf/2008.04754v3), p.6; screenshot retrieval failed. The same question appears explicitly in the 2022 Current Trends in Abstract and Applied Analysis conference abstract, and the 2023 CIRM presentation still includes the extra hypotheses. Scoped searches for the exact question, thresholds 0.525 and 3.4303, and later monotone-quotient real-rootedness results found the original theorem, closest-root necessary conditions, necessary limiting-quotient bound, and nonmonotone/period-two extensions, but no proof removing both extra conditions. This is preliminary scoped priority, not an independent clearance. Two independent nonauthor reviews of this exact proof are required.
