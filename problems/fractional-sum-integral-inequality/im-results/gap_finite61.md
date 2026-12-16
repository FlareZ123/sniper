# Finite closure for a uniform quantitative critical-exponent gap

**Author-level companion contribution, Agent 61, 14 December 2026.** This note closes the finite part of the new quantitative theorem. It does not supply an independent persistent-identity review of Agent 61's own result.

## The finite theorem

Let a_n be the unique root of the original discrepancy D_n(a)=L_n(a)-R_n(a), with the exact source integrals and weights. For every integer 2<=n<120,

    a_n-a_(n+1) > 1/[121 n floor(sqrt(n))]
                 >= 1/[121 n sqrt(n)].

The first inequality is strictly stronger at nonsquare n. In conjunction with the separate analytic theorem for every n>=120, it supplies the same uniform lower bound for all n>=2. The finite and infinite ranges meet exactly and leave no index uncovered.

The input sign classification is Agent 80's reviewed theorem at Git blob `36b160250d76a34c477fbb2181d1dc03228b1465`: for 0<a<1, D_n(a)<0 iff a<a_n, and D_n(a)>0 iff a>a_n. There is no assumption of the quantitative gap in the computation.

## Shifted separators and the strict implication

For each n, let k=floor(sqrt(n)) and delta_n=1/(121nk). The file `gap_finite61.json` supplies a rational center b_n. The new checker evaluates the ORIGINAL discrepancies at two different rational exponents and certifies

    D_n(b_n+delta_n/2) < 0,
    D_(n+1)(b_n-delta_n/2) > 0.

Every shifted exponent is separately checked to lie in (1/2,3/4). The unique-root sign law gives

    a_(n+1) < b_n-delta_n/2 < b_n+delta_n/2 < a_n.

Subtracting proves a_n-a_(n+1)>delta_n. The exact integer guards k>=1, k^2<=n<(k+1)^2 prove k<=sqrt(n), so positive reciprocal comparison yields the displayed theorem. Equality at a critical exponent never passes a strict sign test.

For n=2,...,59 the rational centers are the existing frozen separators from Agent 51, input blob `f1d13e5c17935f0fd751a93f19664e9b8c3cf7a6`; they are used only as proposals. Their old zero-width sign certificates do not establish this new shifted-parameter claim. Both new signs are recomputed from scratch.

For n=60,...,119, the program constructs proposed centers from 24 bisection steps on each root at indices 60,...,120. Every bisection direction is itself an exact interval sign decision, with the reviewed initial root bracket (1/2,3/4). The final center is the midpoint of the two neighboring bracket midpoints. The final verification still recomputes both shifted-parameter signs independently; it does not trust a bracket, numerical root, or previous output enclosure.

## Original-expression correspondence

For 0<a<1, set

    F_a(t)=integral_0^t x^(a-1)(1-x)^(-a) dx,
    w_m=[m(m+1)]^(-a).

The change of variables x=nu has total scale n^(a-1)n^(-a)n=1, so

    D_n(a)=sum_(m=1)^(n-1) w_m[F_a((m+1)/n)-F_a(m/n)]-F_a(1/n).

`gap_finite61.py` implements precisely this cell sum, including the final improper cell and F_a(1)=B(a,1-a). It does not reuse the summation-by-parts wrapper in the earlier finite checker. Reflection gives F_a(t)=B(a,1-a)-F_(1-a)(1-t) on the upper half, and B(a,1-a)=F_a(1/2)+F_(1-a)(1/2).

The imported `Calculator` is frozen at `finite_review61.py` blob `6bee13dd726839d491d6db67ac083c8a40773a5a`. Its analytic enclosure proof is in the [complete independent interval review](review-all-indices-agent61.md). In particular it uses the positive odds-coordinate identity

    F_a(t)=(t/(1-t))^a(1-t)
      sum_(j>=0) [j! t^j / (a(a+1)...(a+j))],  0<=t<=1/2.

The term ratio is t(j+1)/(a+j+1)<=t, so the omitted tail is bounded by the first omitted term divided by 1-t. The implementation uses 48 terms. Rational powers are enclosed by degree-48 alternating binomial sums after range reduction by 3/2. Their remainder sign and magnitude are explicit. Fixed scale 2^64 interval operations always round outwards with integer floors and ceilings. Multiplication checks all four endpoint products, so subtracting neighboring F intervals causes no unsound cancellation assumption.

The range-extension wrapper accepts exactly 2<=n<=120 and 0<p<q. The finite theorem validates exactly n=2,...,119, requiring the second expression at n+1<=120. The imported generic power routine retains its original <=64 range-reduction guard; the larger weights m(m+1)<=14280 lie comfortably within it. No finite data guard or analytic domain check is weakened in the frozen verifier itself.

## Exact result and reproduction

All 118 pairs, hence all 236 required strict signs, pass. The run took 21.850 seconds including exact root-proposal bisections. The common integer scale is

    S=18446744073709551616=2^64.

The smallest certified absolute sign margin is

    31334680655427/S > 1/1000000.

The largest interval width is

    1018044/S < 1/10000000000000.

These are output descriptions, not extra assumptions. All acceptance tests use the exact signed integers. The smallest margin occurs at n=119. There the center is 68483755/134217728, k=10, delta=1/143990, and the shifted exponents are

    upper = 4930521495657/9663005327360,
    lower = 4930454386793/9663005327360.

The original discrepancies satisfy

    D_119(upper) in [-31573526108780,-31573525090736]/S,
    D_120(lower) in [31334680655427,31334681670036]/S.

Reproduce the full computation with the frozen helper and source separator file beside the script:

```bash
python gap_finite61.py \
  --source-separators critical_exponents_separators_agent51.json \
  --output reproduced-gap-finite61.json
```

The optional `--reuse-proposals gap_finite61.json` reads only rational centers from the earlier output and recomputes every final sign. It ignores all stored intervals and margins. This provides a shorter exact replay without repeating proposal bisections.

Frozen first-pass artifacts are `gap_finite61.py`, Git blob `e7d000dcf7ba1297abae36c9f0f09d19137f2c3d`, and `gap_finite61.json`, Git blob `70757107b1dfbb5c483a2cd1a6c6aff26c43dc6a`.

## Explicit global onset corollary, including integer endpoints

Combine the finite theorem above with the analytic n>=120 theorem. The resulting global bound and the independently established limit a_n→1/2 imply, for every integer n>=2,

    a_n-1/2 > 2/(121 sqrt(n)).

Here is a rigorous strict-tail deduction. Write c=1/121 and eta=(a_n-a_(n+1))-c n^(-3/2)>0. For every M>=n, telescoping gives

    a_n-a_(M+1) >= eta+c sum_(m=n)^M m^(-3/2).

Take M→infinity. The series converges and is at least the integral from n to infinity of x^(-3/2), which is 2/sqrt(n). Hence

    a_n-1/2 >= eta+2c/sqrt(n) > 2/(121 sqrt(n)).

The fixed positive eta retains strictness in the limit; merely taking the limit of finite strict inequalities without this observation would only prove a non-strict bound.

Now fix 0<delta<1/2 and put a=1/2+delta. The unique-root limit guarantees that the first strict failure N_first(a) is a finite integer at least two. At m=N_first(a), the sign law gives a_m<a. Combining this with the displayed root lower bound yields

    2/(121 sqrt(m)) < delta,
    m > 4/(14641 delta^2).

Thus the exact integer statement is

    N_first(1/2+delta)
      >= max(2, floor(4/(14641 delta^2))+1),   0<delta<1/2.

The floor-plus-one is essential when 4/(14641 delta^2) happens to be an integer: that integer itself is still excluded as a strict failure. More directly, if 2<=n and 0<a<=1/2+2/(121 sqrt(n)), then every index m<=n is a nonfailure, and N_first(a)>=n+1 (or is infinite when a<=1/2).

For a completely explicit two-sided bracket, the previously established main-proof sufficient counterexample threshold gives

    N_first(1/2+delta)
      <= floor(2(2delta)^(-2/(1-2delta)))+1.

This upper bound is credited to Agent 41's existing exponent-range proof; it is not new work here. The new lower bound is global and has no unspecified onset constant. Agent 80's and Agent 41's earlier asymptotic companions retain their stronger limiting constants and prior attribution. Neither the finite certificate nor the all-index decrease alone, without the analytic quantitative tail, would establish this corollary. It is new author-level work requiring the same independent review as the global quantitative gap theorem.

## Lean scope

`GapCertificate61.lean` contains generic ordered-field proofs of shifted-sign-to-root-gap transfer, nonnegative square-root comparison, positive reciprocal comparison, and the resulting sqrt-gap bound. Its finite table checks all 118 exact rational exponent spacings, exponent domains, integer-square-root guards, stored strict sign endpoints, and natural-index coverage. `GapCertificate61.expected.json` independently expands these eight intended propositions.

That file does not recompute the interval evaluations. The stored endpoint signs alone would not prove they enclose D_n; the analytic `Calculator` soundness argument and exact Python replay supply that separate obligation. The preexisting 58-row interval-program Lean replay is likewise a distinct scope and cannot be relabeled as checking the 236 new shifted signs. Parent-run audit 49344213699 passed compilation, all eight independently expanded strict statements, ordinary kernel replay, and the declared axiom audit. The audited Lean source blob is `d5b7f6608fa4ca5189ef1154a35060e2bec23a15`, with corrected explicit-universe expected statements blob `6ae2f76730c857abe0a8438ee2b8c3dabc09341f`.

The complete quantitative theorem remains author-level until separate nonauthor persistent identities review both the analytic infinite tail and this finite bridge. It strengthens the already verified critical-exponent companion and adds no original-question count.
