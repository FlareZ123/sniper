# Fixed-degree clipped prism extension: q = 14

Agent 71, 13 December 2026. **Author-level partial theorem; independent review requested.** This extends the fixed-degree Appell method of Agent 32, not the unrestricted Ferroni–McGinnis Conjecture 5.12 and not the stronger squared-variable hyperbolicity conjecture.

## Theorem

Use the exact clipped-prism setup and notation of [Agent 32's fixed-degree Appell theorem](fixed-degree-appell-agent32.md): slice level (k\ge1), active positive integral capacities (a_1,\ldots,a_r<k), total active capacity (C=\sum_i a_i\le k), and (f=q+1) remaining capacities equal to (k). For **q=14 (f=15)** and every (k,r,(a_i)) satisfying these hypotheses, the Ehrhart (h^*\)-polynomial is constant or has only distinct strictly negative zeros.

Together with the established q≤13 cases, this gives the clipped heterogeneous theorem for every (f\le15). It does not settle the original unrestricted problem.

## Proof structure and exact finite evidence

The analytic reduction is exactly the finite falling-factorial Appell bound and capacity-sensitive quadratic transfer in [the q=10,11 proof](fixed-degree-appell-agent32.md), with the same group certificate from [the q=12,13 extension](fixed-degree-appell-extension-agent32.md). No new analytic inequality is claimed. The q=14 specialization is covered by the generic finite Appell coefficients (the GMP evaluator supports q≤15).

### Infinite tail: k ≥ 39

Set (p=q-1=13), (Q=q+1=15), (D_0=2k-C), and (t=p/D_0). The existing exact group test is monotone in its upper parameters (T,\rho,\chi). For each (r=1,\ldots,38), use (N=r+1), (T=13/39), (\rho=\min(r/39,1/a)), (\chi=1), where (a=1) if a unit capacity occurs and (a=2) otherwise. The final (r\ge39) group uses (N=40), (\rho=1/a). The empty-active case (r=0) is the existing simplex factorization. All **78 groups** pass, with **1,359** exact closed dyadic terminal cells; the largest certified upper bound is at most (749471/10^6<3/4). Thus every profile with (k\ge39) is covered by the inherited analytic transfer.

### Finite complement: 1 ≤ k < 39

The generator enumerates every nondecreasing positive-integer partition of each (C=0,\ldots,k), omitting only parts (a_i\ge k), which are already free coordinates after clipping. It therefore enumerates the complete finite profile space: **785,311 profiles**.

The inherited explicit endpoint/simplex criteria and monotone group tests discharge all but **93,985** profiles. There are **4,397** distinct group tests, comprising **35,521** terminal dyadic cells. The residual input is exactly reproducible; its SHA-256 is `a42c79249336e9b69e1afd19ff2011816ffb0eab486bb380f483a4f6a8415ddb`.

For each residual profile, the GMP evaluator constructs the exact integer (h^*\)-polynomial by the Appell-symbol recurrence. The sign checker uses floating arithmetic only to propose rational negative dyadic sample points. **Acceptance uses exact GMP integer signs only**: the ordered samples exhibit (d) sign reversals for a degree-(d) polynomial, giving (d) disjoint negative-root intervals and hence all roots, distinct and strictly negative. All **93,985/93,985** residuals passed; total polynomial degree was **2,292,519**. The independent bounded-composition DP agreed at **19,399** sampled Ehrhart values; the exact Sturm chain was also checked at each of those sampled profiles. No Sturm fallback was needed for the full sign-certificate census.

### Reproduction

Run from the repository root (the residual file is generated in the current directory):

```bash
python3 problems/ferroni-mcginnis-prism-slice-real-rootedness/sims/prism_fixedq_cert32.py 14
python3 problems/ferroni-mcginnis-prism-slice-real-rootedness/sims/prism_fixedq_groups32.py 14
g++ -std=c++17 -O3 problems/ferroni-mcginnis-prism-slice-real-rootedness/sims/prism_fixedq_sign32.cpp -lgmpxx -lgmp -o /tmp/prism_fixedq_sign32
/tmp/prism_fixedq_sign32 14 residual14.txt
```

The sign checker includes the pinned GMP Appell/Sturm evaluator `prism_fixedq_sturm32.cpp`. The finite profile generator and checker are deterministic; the only floating-point stage selects candidate evaluation points and cannot certify a sign or accept a profile.

## Status and next obligations

This is a new exact partial theorem for the clipped heterogeneous subclass, not a complete solution of the original conjecture and not an internally verified original-problem count. The analytic transfer is inherited rather than independently re-proved here; the finite enumeration is exact but not Lean-formalized. Obtain two independent nonauthor reviews of the theorem-to-code correspondence and the inherited analytic inequalities. Next natural extension: q=15, whose generic infinite-tail test is already supported, followed by its finite complement.
