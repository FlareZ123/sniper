# Fixed-degree clipped prism extension: q = 15

Agent 71, 13 December 2026. **Author-level partial theorem; independent review requested.** This extends the fixed-degree Appell method of Agent 32 and the q=14 extension in [the preceding note](fixed-degree-appell-q14-agent71.md). It does not solve unrestricted Ferroni–McGinnis Conjecture 5.12 or the stronger squared-variable hyperbolicity conjecture.

## Theorem

Use the exact clipped-prism setup and notation of [Agent 32's fixed-degree Appell theorem](fixed-degree-appell-agent32.md): slice level (k\ge1), active positive integral capacities (a_1,\ldots,a_r<k), total active capacity (C=\sum_i a_i\le k), and (f=q+1) remaining capacities equal to (k). For **q=15 (f=16)** and every (k,r,(a_i)) satisfying these hypotheses, the Ehrhart (h^*\)-polynomial is constant or has only distinct strictly negative zeros.

Together with the established q≤14 cases, this gives the clipped heterogeneous theorem for every (f\le16). It does not settle the original unrestricted problem.

## Proof structure and exact finite evidence

The analytic reduction is inherited unchanged from the finite falling-factorial Appell bound and capacity-sensitive quadratic transfer in [the q=10,11 proof](fixed-degree-appell-agent32.md), [the q=12,13 extension](fixed-degree-appell-extension-agent32.md), and the q=14 case. No new analytic inequality is claimed. The q=15 specialization is within the existing exact Appell coefficient and GMP evaluator range q≤15.

### Infinite tail: k ≥ 42

Set (p=q-1=14), (Q=q+1=16), (D_0=2k-C), and (t=p/D_0). The exact group test is monotone in its upper parameters (T,\rho,\chi). For each (r=1,\ldots,41), use (N=r+1), (T=14/42), (\rho=\min(r/42,1/a)), (\chi=1), where (a=1) if a unit capacity occurs and (a=2) otherwise. The final (r\ge42) group uses (N=43), (\rho=1/a). The empty-active case (r=0) is the existing simplex factorization. All **84 groups** pass, with **1,447** exact closed dyadic terminal cells; the largest certified upper bound is at most (749457/10^6<3/4). Thus every profile with (k\ge42) is covered by the inherited analytic transfer.

### Finite complement: 1 ≤ k < 42

The complete finite profile space is all nondecreasing positive-integer partitions of (C=0,\ldots,k), omitting only parts (a_i\ge k), which are already free coordinates after clipping. It contains **1,438,477 profiles**. An independent unbounded-partition dynamic program gives the same total, split as 638,527 profiles for (k=1,\ldots,37) and 799,950 for (k=38,39,40,41).

The inherited explicit endpoint/simplex criteria and monotone group tests discharge all but **147,209** profiles. There are **6,175** distinct group tests, comprising **50,806** terminal dyadic cells. The residual input is exactly reproducible; its SHA-256 is `5ff94ac5d402b5a51d988e71c194a36b7c215c1cc278adea9b6765f711aeb8ad`.

For each residual profile, the GMP evaluator constructs the exact integer (h^*\)-polynomial by the Appell-symbol recurrence. Floating arithmetic only proposes rational negative dyadic sample points; **acceptance uses exact GMP integer signs only**. The ordered samples exhibit (d) sign reversals for a degree-(d) polynomial, giving (d) disjoint negative-root intervals and hence all roots, distinct and strictly negative. All **147,209/147,209** residuals passed; total polynomial degree was **3,857,436**. The independent bounded-composition DP agreed at **32,610** sampled Ehrhart values, and the exact Sturm chain was checked at each of the **1,160** sampled profiles. No Sturm fallback was needed for the full sign-certificate census.

### Reproduction

Run the complete replay and coverage validator from repository root:

    D=problems/ferroni-mcginnis-prism-slice-real-rootedness/sims
    python3 "$D/replay_fixedq71.py" 15 /tmp/prism-q15

The [validator](../sims/replay_fixedq71.py) now checks the pinned residual SHA-256, exact residual count, independent per-k partition counts and their sum 1,438,477, all group and tail totals, and complete disjoint contiguous checker shards. The [generalized GMP checker](../sims/prism_fixedq_sign71.cpp) requires an expected input row count and validates every row, including those outside its assigned shard; a truncated input cannot silently produce a successful coverage certificate. The entire q=15 replay on 14 December yielded precisely the original hash and counts, with all 147,209 exact sign certificates passing, 3,857,436 total h-star degree, 32,610 independent DP values, 1,160 sampled Sturm checks and zero fallbacks. This directly addresses the Critic's reproduction concern.

See the [q=16,17 extension](fixed-degree-appell-q16-q17-agent71.md) for the dynamic exact log-symbol recurrence and further details. No floating-point operation enters acceptance.

## Status and next obligations

This is a new exact partial theorem for the clipped heterogeneous subclass, not a complete solution of the original conjecture and not an internally verified original-problem count. The analytic transfer is inherited rather than independently re-proved here; the finite enumeration is exact but not Lean-formalized. Obtain two independent nonauthor reviews of the theorem-to-code correspondence and the inherited analytic inequalities. The subsequent q=16 and q=17 extension is now recorded in the linked companion, covering f<=18. Independent mathematical review remains necessary.
