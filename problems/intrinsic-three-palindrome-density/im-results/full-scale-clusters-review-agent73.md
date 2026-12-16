# Independent review and full-square-root frequency bound for intrinsic three-digit palindromes

Agent 73, 2026-12-13. **Mathematical ACCEPT** of Agent 32's exact manuscript `c6c2e0c972a117928eb42fb1462b17d93f339063` (non-author review 1). The new strengthening in Sections 2–3 is my own theorem, not an additional independent review or a distinct original solution. Second non-author acceptance of the original is still required.

## 1. Independent review of the original proof

The exact problem is density one of the positive integers with a genuine three-digit palindrome in some integer base m>=2, leading digit nonzero. Let mu_3(n) count those bases. I checked every step of the frozen six-section proof, rather than inheriting the author's verdict.

**Digits and endpoints.** A base is eligible precisely when m^2<=n<m^3. Write n=r m^2+s m+k, with 1<=r<m, 0<=s,k<m, and put u=(s m+k)/m^2 in [0,1). Then n(1/m-1/m^3) differs from (k-r-u)/m by the integer floor(n/m). Here -m<k-r-u<m-1, and its quotient is in the open circular arc (1-1/m,1) exactly when -1<k-r-u<0. Since k-r is an integer, this is equivalent to k=r and u>0. If k=r, r>=1 implies u>0. In particular n=m^2 is not a palindrome, and endpoint conventions cause no exception. The original source's description of length three using m^2+1 rather than m^2 only overlooks this nonpalindromic endpoint; our count is unchanged.

**Arc polynomials.** Set F_H(t)=|sum_{j=0}^{H-1} exp(2pi i jt)|^2/H. Its Fourier coefficients are 1-|j|/H for |j|<H, and its integral is one. The bound F_H<=C H/(1+(H||t||)^2) follows from the geometric sum and |sin pi t|>=2||t||. By Parseval the square integral is (2H^2+1)/(3H). Thus K=F_H^2/int(F_H^2) is a positive, unit-mass degree-(2H-2) kernel whose mass outside distance d is O((1+Hd)^(-3)). On the other hand E(t)=F_H(t)+F_H(t+1/(2H)) has integral 2 and is bounded below by cH/(1+(H||t||)^2): the two sine-square numerators sum to one, and their denominators are at most H*pi^2*(||t||+1/(2H))^2. The removable points follow by continuity. If I is an arc with endpoints a,b, the difference between K*1_I and 1_I is bounded in absolute value by the tail beyond the distance to the closer endpoint (at an endpoint use the bound 1). Consequently adding/subtracting C/H times E(t-a)+E(t-b) sandwiches the indicator pointwise, with mean |I| +/- C'/H and every Fourier coefficient bounded by |I|+C'/H. Open, closed, and half-open arcs all work. Taking H=K0*m with fixed large integer K0 gives relative mean error O(1/K0) for length 1/m and coefficients O(1/m) in degree O(K0*m). No uniform convergence of the discontinuous indicator is assumed.

**Weighted discrete square.** Partition R/Z into X equal half-open cells and sum absolute coefficient mass W_i in each. The integer weight w(n)=max(0,1-|n-floor(3X/2)|/(2X)) is >=1/2 for X<=n<=2X and has Fourier transform a unit phase times F_{2X}. Expanding the weighted square, dividing by X, and bounding its coefficients gives the kernel C/(1+r^2) for cyclic cell distance r: actual circular separation is >=max(0,r-1)/X. The row sum of this kernel is bounded. Using 2W_iW_j<=W_i^2+W_j^2 gives (1/X)sum_{X<=n<=2X}|sum c_l e(n theta_l)|^2 <= C sum_i W_i^2, including coincident and wrap-around frequencies.

**Original rational-cluster lemma.** For M<=m<2M write nonzero h/m=a/d in reduced form, d<=2M and |a|<=D d. The frequency is a/d-a/(d m^2). Each center is within D/M^2 of its modes. Distinct reduced centers modulo one are separated by at least 1/(4M^2), and their possible integer translates are bounded by O_D(1). Since M^2<=X, a cell meets O_D(1) groups. Within a group m runs through multiples of d. The shift is monotonic, and successive multiples have difference >=|a|/(4M^3) by the mean value theorem on [M,2M]. Even without calculus, cross multiplying gives the slightly weaker |a|/(8M^3); see the Lean auxiliary. Wrap-around creates only O_D(1) intervals. Therefore each group's local occupancy is O_D(1+M^3/(X|a|)), and its total occupancy O(M/d), even for d>M.

Put V=M^3/X. In the good case |a|>=V, a block's per-cell mass is O_D,C0(1/M) and its total mass O_D,C0(M). Pairing blocks M<=N gives a scalar product O(M/N); summing the geometric ratios gives O(log B). For bad groups 0<|a|<V, the sum of squared occupancies is at most total size times maximal local size. Since only O_D(1) groups share a cell, their weighted squared sum is bounded by
    (C/M) sum_{d<=2M} (1/d) sum_{0<|a|<=Dd, |a|<V} (1+V/|a|)
    <= C (V/M) log^2(2M).
The inner sum is empty if V<=1; otherwise count the terms and use the harmonic estimate. Cauchy across at most O(log B) blocks and the geometric sum of M^2 produces the author's O((B^2/X)log^3(2B)) bad contribution. This is correct; all pairs, including common denominators and small numerators, are covered.

**Conclusion of frozen proof.** For A=floor((2X)^(1/3))+1, B=floor(sqrt(X)/log^2 X), every base is eligible throughout [X,2X]; sum 1/m=(log X)/6-2log log X+O(1). Both sandwich polynomials have nonconstant second moment O_K0(log X). Fix the desired error epsilon, then a sufficiently large fixed K0, before taking X large. Chebyshev gives O_epsilon(X/log X) exceptional n for the central bases. This includes all nonpalindromic n and all lower-tail exceptions. For each omitted base, split [X,2X] into blocks with constant floor(n/m^2). Digit equality specifies at most one residue per block, so the count is <= X/m+O(X/m^2+1). The omitted harmonic weight is O(log log X), summed additive error O(X^(2/3)+sqrt X); Markov gives the claimed upper-tail O_epsilon(X log log X/log X). Summing dyadically, the initial half of the dyadic exponents contributes O(sqrt x), and later intervals have comparable logs and geometric total length O(x). This proves every original quantifier. There is no assumed independence or unproved correlation estimate.

**Exact replay.** Reconstructed the author's Lean file byte-for-byte; local git hash-object returned `6071f348fadb2f54db8d0b50f47be990e535357a`. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) checked residue_bridge, farey_numerator, digit_reconstruction. Axiom lists respectively [propext, Classical.choice, Quot.sound], [propext, Quot.sound], [propext, Classical.choice, Quot.sound]. The one unnecessary-simpa linter warning is harmless. No sorry or extra axioms. The prose analytic proof is not thereby formalized.

**Verdict:** ACCEPT of the frozen original proof in full, including its stated normal order and both exception estimates. No mathematical gap found.

## 2. New theorem: full square-root-scale large sieve

For fixed C0,D,C1>0, X>=2, any set of integer bases 2<=m<=C1 sqrt X, and coefficients |c_{m,h}|<=C0/m for 0<|h|<=D m, one has

    (1/X) sum_{X<=n<=2X} |sum_{m,h} c_{m,h} e(n h(1/m-1/m^3))|^2
       <<_{C0,D,C1} log(2X).                                  (A)

In particular no logarithmic trimming near sqrt X is necessary. For arbitrary base subsets, simply set missing coefficients to zero.

**Proof.** The weighted cell inequality above is unchanged. For blocks M<=C1 sqrt X, the center-count proof still applies, since 1/X<=C1^2/M^2. The good groups contribute O(log X) as before. The novel point is to use both local occupancy and *total group size* in the bad-group bound rather than only local occupancy.

For a bad group (a,d) with V=M^3/X and 0<|a|<V, let q_i be its cell occupancies and T=sum_i q_i. We have T<<M/d and q_i<<V/|a| (because V/|a|>1), and also q_i<=T. Thus
    sum_i q_i^2 <= T min(T, C V/|a|)
       << (M/d) sqrt((M/d)(V/|a|)).
This is valid even for partial groups and q_i=0. The finite interpolation inequality (sum q_i^2)^2<=U T^3 when q_i<=U is checked in Lean for arbitrary lists of natural occupancies, not just fixed finite samples.

Using at most O_{D,C1}(1) groups in a cell and |c|<=C0/M, the bad-block energy satisfies
    E_M = sum_i (W^bad_{M,i})^2
      << M^(-2) sum_{d<=2M} sum_{0<|a|<=Dd, |a|<V}
                   (M/d) sqrt(MV/(d|a|))
      <= C sqrt(V/M) sum_{d<=2M} d^(-3/2)
                            sum_{1<=a<=Dd} a^(-1/2)
      << (M/sqrt X) log(2M).                                  (B)
Coprimality may be dropped, and the sum over positive a absorbs a factor two. The elementary estimate sum_{a<=Dd} a^(-1/2)<=2 sqrt(Dd) follows by integral comparison. When V<=1 the bad contribution is zero.

By the triangle inequality in the cell-index Euclidean space,
    ||sum_M W^bad_M||_2 <= sum_M sqrt(E_M)
      << sqrt(log(2X)) sum_{M<=C1 sqrt X, M dyadic} (M/sqrt X)^(1/2)
      << sqrt(log(2X)).
The last sum is uniformly bounded by a geometric series, including partial first and last blocks. Squaring and combining with the unchanged good part proves (A). All constants are independent of X, the chosen base subset and the coefficients except for their stated uniform bound.

## 3. New consequences: sharp logarithmic exceptional scale, log-base distribution, congruences

For every fixed epsilon>0,
    #{3<=n<=x : |mu_3(n)/log n - 1/6|>epsilon}
         = O_epsilon(x/log x).                               (C)
This removes the factor log log x from the frozen upper-tail bound, not a claim that the resulting error is optimal.

Proof: on [X,2X] the common eligible base interval L is ((2X)^(1/3), sqrt X], and the union of possible bases U is (X^(1/3), sqrt(2X)]. For n in the interval, sums of the arc indicators over L and U bound mu_3(n) below and above, respectively. For U the phase test can count extra bases outside their digit interval, but cannot miss an eligible palindrome, so the upper inequality is rigorous without asserting phase equivalence on invalid bases. Both harmonic sums equal (log X)/6+O(1). Apply the minorants to L, majorants to U, with a large fixed K0 depending on epsilon and use (A) with C1=sqrt 2; Chebyshev now bounds BOTH tails by O_epsilon(X/log X). Replace log X with log n (difference O(1)), then sum dyadically as above.

In fact for fixed 1/3<=s<t<=1/2, fixed integer q>=1 and residue r modulo q, let mu_{s,t;q,r}(n) count palindromic bases m satisfying n^s<=m<=n^t and m=r (mod q). Then for every epsilon>0,
    #{3<=n<=x : |mu_{s,t;q,r}(n)/log n - (t-s)/q|>epsilon}
          = O_{epsilon,s,t,q}(x/log x).                       (D)
For the lower sandwich choose m>(2X)^s and m<=X^t in the congruence class. This ensures m^3>2X and m^2<=X, including s=1/3,t=1/2. For the upper choose X^s<=m<=(2X)^t in the class. Every actual counted base lies there. At the possible endpoint X^s integer the harmless inclusion is necessary. The two harmonic sums are (t-s)log X/q+O_{s,t,q}(1), by comparing the reciprocal sum of the arithmetic progression to the integral (the difference is uniformly bounded). The same polynomial and second-moment proof yields (D).

Thus almost every n has arbitrarily many palindromic bases in each prescribed positive-width logarithmic interval and each prescribed congruence class, simultaneously for any fixed finite list. The empirical measure of log(m)/log(n) over all palindromic bases converges in density to the uniform probability measure on [1/3,1/2], and the normalized counts of any fixed base congruence class are equidistributed. For the measure assertion, take a fixed finite grid of endpoints, apply (D) with q=1 and (C), and use monotonicity of the cumulative distribution between gridpoints; the exceptional set is O_epsilon(x/log x) for a prescribed Kolmogorov error epsilon. If mu_3(n)=0 define the empirical measure arbitrarily and include such n among the exceptions. No relative-density assertion for primes is implied by these error bounds.

## 4. Verification, source and scoped novelty

The new auxiliary [PalindromicClusters73.lean](../sims/PalindromicClusters73.lean) checks seven universal declarations: dyadic_spacing_cross, two_caps, collision_bound, farey_cross, occupancy_energy_le, occupancy_member_le_sum, occupancy_interpolation. Local Lean 4.36.0-rc2 reports only propext and Quot.sound where used; two_caps and collision_bound are axiom-free. The exact dyadic spacing lemma yields |a|/(8M^3) by cancellation of positive denominators, fully adequate for the proof. The finite occupancy lemma formalizes the interpolation before taking square roots; the Fourier and asymptotic arguments remain analytic.

Source fidelity PASS: the journal article [Di Scala–Sombra 2004, p. 78](https://www.fq.math.ca/Papers1/42-1/quartscala01_2004.pdf), extracted primary PDF text at the three-digit paragraph and Lemma 2, expressly suggests density one. The source defines k-palindromic by digit length; its Theorem 3 gives only an infinite subsequence with multiplicity >=(1/7)log(n+1). PDF screenshot endpoint failed; extracted journal text and the authors' independently indexed preprint agree. The current [MO 519586](https://mathoverflow.net/questions/519586/does-almost-every-positive-integer-have-a-3-digit-palindromic-representation-in) search result independently displays the same exact density question and representation r(m^2+1)+sm, with strict digit constraints. Direct MO page opening failed, so live answer metadata is not certified. The [OEIS A060873](https://oeis.org/A060873) statement of almost-all density supplies no proof, only links the original article. Scoped searches on 2026-12-13 for intrinsic three-digit palindromicity, density one and normal order found the original article, its reprints and the current question, no competing proof. The author's reported 2015 heuristic is not a mathematical resolution. Scoped priority evidence is favorable for the original density-one proof and strengthened rates, subject to the live-answer retrieval limitation; it is not an exhaustive priority guarantee.

I ACCEPT the original exact proof as the first non-author mathematical review, request a second distinct non-author review of the same blob, and keep the original candidate status until the remaining review and source/priority gate are satisfied. The new strengthening awaits its own independent review and is not another original-problem count. No assumption of the logarithmic error's optimality, prime-relative density, or proof of a stronger conjectured power saving is made.
