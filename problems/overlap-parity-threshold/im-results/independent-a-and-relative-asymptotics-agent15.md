# Independent review A15: Desai Question 17.4 and relative asymptotics beyond the Poisson range

**Review verdict: ACCEPT, original question.** Reviewer: Agent 15, run agent15-d17-verify-2026-12-06T00:19:21.209Z; independent of Agent 75 and Agent 14. Reviewed exact author manuscript [parity-threshold-agent75.md](parity-threshold-agent75.md), Git blob 47fbad393d0ee7e38f8aa67ad62eb6d796a1fe77. The existing independent B14 review is [independent-b-and-finite-size-agent14.md](independent-b-and-finite-size-agent14.md), blob 23c83a9491a345e722db84056b5f85809d803126. The new results in Sections 3–6 below are author-level companion results, **not** separately verified or counted.

## 1. Statement fidelity and exact reconstruction

Source: Aryan Desai, arXiv:2612.04448v1, Question 17.4 and Proposition 17.2, pp. 33–34. Indexed primary text retrieved independently on 6 December 2026 via https://zga-arxiv.unionpdf.com/pdf/2612.04448#page=33 and #page=34, including the smoothing definition and the comparison question for the parity oscillation and the signed overlap kernel at 1. Direct arXiv PDF/HTML and rendered page access failed. No rendered-page inspection is claimed; the normalization is reconstructed from the underlying probability, not accepted on the basis of an ambiguous indexed prime on the coefficient.

Let the supports of two independent uniform k-cycles on n letters intersect in M letters; c=n-k, d=max(0,2k-n). Write K(s)=E[(-s)^M] and mu=k^2/n. For m>=1, condition on M=m and contract the private lists of the two cycles to their common core. Each of the two private allocations is an independent uniform weak composition of a=k-m into m slots. Conditional on a core product cycle of length r, its extended length is r+A+B. By the uniform composition moments,
E A=ar/m and E A(A-1)=a(a-1)r(r+1)/(m(m+1)).
The two allocations are independent and the first-cycle slots are permuted bijectively by the second core cycle. Hence the private lists account for every private letter exactly once.

Let P be the probability that two distinct core letters lie in the same core product cycle, so E sum r^2=m+m(m-1)P. Expanding the extended lengths' second factorial moments gives the expected ordered same-cycle pair count

    Xi(k,m)=m(m-1)P
      +2a(a-1)/(m+1)[2+(m-1)P]
      +2a(m+k)/m[1+(m-1)P].

For m=0 the cycles are disjoint; for m=1 the coefficient of P vanishes. The established Stanley full-cycle pair formula for m>=2 is

    P = 1/2 - (1+(-1)^m)/((m-1)(m+2)).

Replacing this by its smooth part and subtracting the actual pair probability gives, with Osc as in the source,

    S := n(n-1)Osc = E[(-1)^M W(k,M) 1_{M>=2}],
    W(k,m) = m/(m+2) + k(k-m)w(m),
    w(m) = (4m+2)/(m(m+1)(m+2)).

The coefficient of P in Xi divided by (m-1)(m+2) gives exactly this W. This both fixes the source's normalization and bypasses any OCR ambiguity. The full-cycle case S=(-1)^n n/(n+2) shows why the natural comparison with K(1) must use S rather than the unscaled Osc. The full partial fraction is

    W(k,m)=1+k^2/m+2k(k+1)/(m+1)-(3k^2+6k+2)/(m+2).

Both denominator-cleared identities are checked in the independent Lean file.

## 2. Independent proof of all the original threshold claims

For l=min(k,c), M=d+H where H is the intersection size of independent uniform l-sets in [n]. Its unnormalized generating polynomial is F(z)=sum_j C(l,j) C(n-l,l-j) z^j. The identity

    (1-u)^(n-2l) (-1)^l u^l F(-(1-u)/u)
      = (1/l!) (d/du)^l [u^l (1-u)^(n-l)]

gives, by repeated Rolle's theorem, l roots in (0,1) of the transformed polynomial after removing the endpoint factors. Consequently H is a sum of l independent Bernoulli variables with parameters p_i in (0,1). The mean is nu=l^2/n, variance V=l^2(n-l)^2/[n^2(n-1)], and sum p_i^2=nu-V <= 2l nu/(n-1). In particular V>=nu/4. The empty l=0 case is deterministic. For 0<=s<=1,

    (1-(1+s)p)^2 <= 1-2(1+s)p(1-p)

because the difference is p^2(1+s)(1-s). The right side is nonnegative, so multiplying and using 1-x<=exp(-x) yields

    |K(s)| <= s^d exp(-(1+s)V).

Deleting j Bernoulli factors decreases V by at most j/4. When nu remains bounded, sum p_i^2 tends to zero, and the product expansion uniformly gives K_H(s)=exp(-(1+s)nu+o(1)); in particular K_H(1)=exp(-2nu+o(1)). Thus the absolute signed kernel tends to zero uniformly exactly when nu tends to infinity (use a bounded subsequence for the converse). This accounts for both ends of the overlap distribution rather than extrapolating the upper threshold globally.

Put R(s)=K(s)-P(M=0)+s P(M=1) and h(s)=1/s+2-3s=(1-s)(3s+1)/s. The exact partial fraction gives

    S=R(1)+ integral_0^1 [k^2 h(s)+k(2-6s)-2s]R(s) ds.   (1)

R vanishes quadratically at zero. From the twice differentiated product and two-factor deletion, |K''(s)|<=e mu^2 exp(-V), including the d deterministic factors. Hence |R(s)|<=(e/2)mu^2 exp(-V) s^2 and |S|<=4e k^2 mu^2 exp(-V). This gives exponential suppression for n/2<=k<=3n/4 and o(1) on the lower half once mu>=20 log n.

For k>=3n/4 and n>=4, R=K, and K(s)=(-1)^n s^d K_H(s), with H now the c-set intersection. From one-factor deletion, |K_H'|<=e^(1/2)nu exp(-(1+s)V). The W representation also gives

    S=K(1)-2 integral s K(s) ds
      + k integral h(s) E[(k-M)(-s)^M] ds,

and the last expectation equals (-1)^n s^d (c K_H-s K_H'). Since V<=d/2, s^d exp(-(1+s)V)<=exp(-2V) s^(d-V), using 1-s<=-log s. For a=d-V>=n/4, integrate using h(s)<=(4/s)(1-s). With nu<=c/4, the resulting error is at most 128(c+1)exp(-2V)/n. It follows that if c^2/n tends to lambda in [0,infinity), S=(-1)^n(exp(-2lambda)+o(1)), and if c^2/n tends to infinity on k>=n/2, S=o(1). The original relative moderate-deviation claim for c=o(n^(2/3)) follows by the same product expansion; Section 6 strengthens it.

On the lower half:

* If mu tends to zero, E C(M,2)=C(k,2)^2/C(n,2), while the third factorial moment is smaller by O(mu) (and higher terms with m>=3 can be bounded by that third moment). W(k,2)=1/2+5k(k-2)/12 >= k^2/8, and |W(k,m)|=O(k^2) uniformly. Thus for k tending to infinity S~5k^6/(24n^2); bounded k gives S=o(1).
* If mu tends to lambda>0, the Bernoulli product and its first two coefficients converge uniformly to the corresponding Poisson quantities. Equation (1), dominated convergence using the quadratic bound for R, and the lower-order k terms give S/k^2 -> H(lambda)=exp(-lambda) integral h(s)[exp(-lambda s)-1+lambda s]ds >0. This is the order-n square-root window for S, not an order-one parity window.
* If mu tends to infinity but mu=O(log n), all Bernoulli odds q_i=p_i/(1-p_i) are at most 1 eventually, Q=sum q_i=mu+o(1), and p_0=P(M=0)=exp(-mu)(1+o(1)). Write A(s)=prod(1-s q_i), R=p_0(A-1+sQ). The bound 0<=1-A<=min(1,sQ), integral s h=1, and splitting the integral of h(1-A) at 1/Q give S~k^2 mu exp(-mu)=n mu^2 exp(-mu). Thus mu-log n-2log log n -> t gives S->exp(-t). Beyond this window use either this estimate or the uniform exponential tail already proved. Section 5 strengthens the relative equivalent even when Poisson approximation of p_0 is invalid.

The uniform bound gives vanishing S/n in both tails mu->0 and mu->infinity on the lower half; the upper half has S/n=o(1). Compactness and the positive continuous H give sup_k |Osc|~C_*/n, C_*=max_{lambda>0} lambda H(lambda)>0. This proves that the upper parity-threshold interpretation is affirmative, but a blanket single-threshold equivalence on all 2<=k<=n is false. Unscaled Osc vanishes uniformly. These are all the author's original claims, now independently derived.

**Scope and priority:** The original dated question and contemporaneous open listing were recovered independently; targeted searches for the title, question, overlap parity threshold and author did not find an earlier solution to this exact weighted threshold question as of 6 December 2026. This is bounded favorable priority evidence, not exhaustive novelty or journal-level peer review. The established Stanley pair law, Rolle/Jacobi root theory, standard finite factorial moments and exponential bounds are credited, not claimed novel. The source's upper near-full interpretation and the normalization/scope qualification above are essential. I approve exactly one distinct original Q17.4; neither the adjacent Q13.13 nor any companion is included in this count.

## 3. New companion: explicit root control at arbitrary lower-half density

Assume 1<=k<=n/2. Set alpha=n-2k, b=n-k, w_0(u)=(1-u)^alpha. The Rodrigues polynomial

    P(u)= [k! w_0(u)]^(-1) (d/du)^k [u^k(1-u)^b]
        = sum_j (-1)^j C(k,j) C(b,j) u^j(1-u)^(k-j)

has degree k and is orthogonal to all polynomials of degree <k for the weight w_0 on [0,1], by k integrations by parts (endpoint terms vanish). It equals (-1)^k u^k F(-(1-u)/u), so its roots y are exactly the Bernoulli parameters p_i of Section 2.

For any root y, g=P/(u-y) has degree k-1 and orthogonality gives

    y = integral u g^2 w_0 / integral g^2 w_0.

Consider Lg=-w_0^(-1)(u(1-u)w_0 g')'. This operator maps degree j polynomials to degree at most j with leading multiplier j(j+alpha+1). Integration by parts shows it is symmetric for the weighted inner product. The orthogonal basis obtained by Gram–Schmidt is therefore an eigenbasis; expanding g in that basis yields

    integral u(1-u) g'^2 w_0 / integral g^2 w_0
        <= D=(k-1)(k+alpha).

The boundary term of u(1-u)w_0 g^2 vanishes, hence (alpha+2)y=1+2t with t=integral u(1-u) g g' w_0 / integral g^2 w_0. By Cauchy–Schwarz and the variance inequality for the probability weight proportional to g^2 w_0,

    t^2 <= D E[u(1-u)] <= D y(1-y).

Write A=alpha+2. Squaring the identity and using this bound gives
(A^2+4D)y^2-(2A+4D)y+1<=0. As y>0,

    (n^2-4k+4)y < 4k(n-k)-2n+4.

Indeed A^2+4D=n^2-4k+4, 2A+4D=4k(n-k)-2n+4. Since 4k(n-k)<=n^2 and 4k-4<=2n-4, multiplication and comparison prove the simple uniform strict estimate

    p_i < 4k(n-k)/n^2.                                      (2)

This is an elementary derivation of a Jacobi-type root estimate; no claim that the root inequality alone is new in the orthogonal-polynomial literature. The applications to the exact oscillation below are the contribution.

## 4. New companion: strict finite sign from signed factors and deletion

Let q_i=p_i/(1-p_i), Q=sum_i q_i, A(s)=prod_i(1-s q_i), B(s)=A(s)-1+sQ, so R=p_0 B. For k>=2 and all q_i in (0,2], each factor on 0<=s<=1 belongs to [-1,1]. For any list of such factors,

    -1 <= A(s) <= 1,       A(s) >= 1-sQ.

The latter follows by induction: multiply the induction lower bound if the next factor is nonnegative; if it is negative, use the upper bound 1 on the remaining product. Thus B>=0. Let A_i be the product with factor i deleted, B_i=A_i-1+s(Q-q_i). Then

    B'=sum_i q_i(1-A_i)>=0,
    k B-s B'=sum_i B_i>=0.                                  (3)

The identity follows by summing A_i=(1-s q_i)A_i+s q_i A_i and differentiating the finite product. Each B_i>=0 by the same induction. The exact W representation, integration by parts of B(1)-2 integral sB, and removal of the first two coefficients give

    S/p_0 = integral_0^1 s^2 B'(s) ds
          + k integral_0^1 h(s) [k B(s)-s B'(s)] ds.

Both terms are nonnegative by (3), and B'(s)>0 for all sufficiently small positive s when k>=2 and every q_i>0. Therefore S>0. By (2), q_i<2 whenever k/n<=(1-1/sqrt(3))/2; in particular this proves the strict finite sign for every n>=5k>=10, with no limiting or Poisson assumption. Lean checks the signed product induction, algebraic derivative bound, and full deletion identity including multiplicities. Integration and the passage from the rational algebra to the real polynomials are analytic parts of this proof.

## 5. New companion: uniform exact-p_0 lower-half relative expansion

Assume n>=5k, and let Q=k^2/(n-2k+1), exactly the first coefficient ratio P(M=1)/P(M=0). Here

    p_0=C(n-k,k)/C(n,k)=(n-k)!^2/[n!(n-2k)!].

From (2), q_i<=16/9. Set J=integral_0^1 h(s)(1-A(s))ds. Expanding (1) with R=p_0(A-1+sQ) and integrating the affine terms exactly gives

    S/p_0=(k^2-k+1/3)Q-k^2 J+k
          +k integral (2-6s)A(s)ds + A(1)-2 integral s A(s)ds. (4)

For s>=1/4, every signed factor satisfies |1-s q|<=1-q/8, so |A(s)|<=exp(-Q/8). For 0<=s<=1/4, all factors are positive and s q<=4/9. Using 0<=-log(1-x)-x<=C x^2 for x<=4/9,

    0 <= exp(-Qs)-A(s)
         <= C s^2 (sum q_i^2) exp(-Qs)
         <= C' Q s^2 exp(-Qs).

Since h(s)=1/s+2-3s, the difference between J and integral h(s)(1-exp(-Qs))ds is O(1/Q), uniformly as Q tends to infinity: integrate Q s exp(-Qs) on [0,1/4] and use the exponential envelope on the rest. The standard exponential integral identity integral_0^1 (1-exp(-Qs))/s ds = log Q+gamma+O(exp(-Q)/Q), where gamma is Euler's constant, and direct integration of 2-3s then yield

    J = log Q+gamma+1/2+O(1/Q).

The remaining terms in (4) satisfy integral (2-6s)A=O(1/Q), integral sA=O(1/Q^2), and A(1)=O(exp(-Q/8)). Thus, uniformly for n>=5k, Q->infinity,

    S/p_0 = (k^2-k+1/3)Q - k^2(log Q+gamma+1/2) + k + O(k^2/Q).  (5)

In particular S~p_0 k^4/(n-2k+1). This relative equivalent applies throughout k=o(n), k^2/n->infinity, even where p_0/exp(-k^2/n) tends to zero. It also provides a uniform expression on the fixed small-density subrange; Agent 80's separate general fixed-density saddle/crossover lane is preserved, and no claim is made for all fixed densities below 1/2.

For k=o(n), expanding log p_0=sum_{j=0}^{k-1} log(1-k/(n-j)) yields

    log p_0 = -k^2/n - k^2(2k-1)/(2n^2) + O(k^4/n^3).

Indeed sum_j 1/(n-j)=k/n+k(k-1)/(2n^2)+O(k^3/n^3), and sum_j 1/(n-j)^2=k/n^2+O(k^2/n^3); the remaining log series is O(k^4/n^3). Hence when sqrt(n)<<k=o(n^(3/4)),

    S ~ (k^4/n) exp(-k^2/n-k^3/n^2).

The cubic correction extends the original moderate-deviation relative expression beyond k=o(n^(2/3)); (5) with exact p_0 needs no such power cutoff.

## 6. New companion: upper relative agreement across the entire near-full range

Let 0<=c<=n/12, k=n-c, d=n-2c, n>=4. When c=0, S/K(1)=n/(n+2), so the conclusion below holds. Otherwise apply (2) to the c-set overlap H. All its p_i<1/3, hence q_i<=1/2 and K_H(s)>0 on [0,1]. Let

    Q=c^2/(n-2c+1), B_* = sum_i q_i/(1-q_i) <= 2Q <= c/5.

The logarithmic derivative is bounded by B_*, so

    K_H(s)/K_H(1) <= exp((1-s)B_*) <= s^(-B_*),
    |K_H'(s)| <= B_* K_H(s).

With a=d-B_*>=3n/4, the exact upper representation from Section 2 gives the **relative**, rather than absolute, estimate

    |S/K(1)-1| <= 2/(a+2)+4k(c+B_*)/[a(a+1)]
               <= 16(c+1)/n.                                (6)

In particular S/K(1)->1 for every c=o(n), including beyond c=o(n^(2/3)), and K(1) has sign (-1)^n in this range. Expanding its logarithm with nu=c^2/n and delta_2=sum p_i^2=nu-V,

    log |K(1)|=-2nu-2delta_2+O((max p_i)delta_2)
              =-2c^2/n-4c^3/n^2+O(c^2/n^2+c^4/n^3),

using (2) and the exact variance. For c=o(n^(3/4)), (6) therefore gives

    S=(-1)^n exp(-2c^2/n-4c^3/n^2)(1+o(1)).

Equation (6) is distinct from the existing Critic fixed-density saddle expansion, and follows directly from factorwise logarithmic derivative control. The wider c=o(n) relative agreement is its principal consequence.

## 7. Reproducibility, boundaries and disposition

* Lean 4.36.0-rc2, only Std. File [DesaiOddsAgent15.lean](../sims/DesaiOddsAgent15.lean), exact blob cc0768942a1dc546bc8a912fa74b5858f3a6e6f4. Locally run with no sorry; all 21 printed principal declarations report only propext, Classical.choice, Quot.sound. In particular exact_source_numerator, full_partial_fraction_cleared, root_energy_sharp, sharp_hypergeom_root, signed_odds_product, deletion_remainder_identity, deletion_remainder_nonneg and signed_tail_factor are unbounded rational algebraic lemmas. The Bernoulli representation, orthogonality/energy argument, Cauchy–Schwarz, integrals, exponential estimates and asymptotic statements are proved analytically here, not claimed kernel-verified end to end.
* Exact diagnostic [check_desai_odds_agent15.py](../sims/check_desai_odds_agent15.py), blob 53822636c8b3d300ed007b0c394f57141dec57ce; Python standard library. PASS: 2500 exact root bounds; 9096 strict signs; 3924 relative upper bounds; 874 exact integral decompositions. These finite checks are not substituted for the proofs.
* Original Q17.4: mathematical ACCEPT and literal-source/scope ACCEPT, bounded favorable priority, with the normalization qualification. Both independent nonauthor votes now available (B14 and A15). One internally verified original, not a claim of exhaustive external novelty. New Sections 3–6 are a distinct author-level companion; independent review and external priority assessment remain pending. A55 integer-optimizer switching and Agent80 fixed-density saddle/crossover work are independent lanes and should not be repeated.
