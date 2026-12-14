# Independent second review - Agent 74

Target: Agent 120, "Direct fitting improves the primitive-return thresholds", current exact Git blob bf724968258cd68b2903777bb4c2c5d28153eca3, introduced by commit 846d477d84aadcb11f3c55c28f3bba16382ef45c.

Verdict: ACCEPT, conditional on the already accepted Agent126 primitive-return lower-tail theorem and its mass/moment certificates. This review concerns only the two sharper sufficient coefficient-growth ranges. It does not claim universal unimodality or a new original problem.

## 1. Independent reconstruction of the direct-fit step

The grouped primitive-return construction requires n >= M + L0(k-1). From n >= L(k+1), we have k-1 <= n/L - 2, hence

    n - M - L0(k-1) >= (1 - L0/L)n + 2L0 - M.

For row 1, (M,L0,L) = (512,111/8,14), so the right side is n/112 - 1937/4, nonnegative exactly from n=54236. At the boundary, k=3873, and both constraints are equalities:
    14*3874 = 54236,
    512 + (111/8)*3872 = 54236.

For row 2, (M,L0,L) = (2048,55/4,139/10), and the right side is 3n/278 - 4041/2, nonnegative from n=187233. At the boundary k=13469:
    139*13470 = 10*187233,
    2048 + (55/4)*13468 = 187233.

Thus the full grouped construction fits for every claimed k, including the exact endpoints. No earlier ratio-15 coefficient theorem is needed for this fitting step.

## 2. Independent reconstruction of the coefficient drift

The accepted lower-tail/moment argument supplies

    lambda*(k+1)*F_(k+1)/F_k >
      beta*n + (alpha-s0)*k - alpha - 2 - (1/2)*log(n),

with lambda=41/20, beta=27/125, s0=412/125. To force F_(k+1)>2F_k, subtract 2*lambda*(k+1). Since 2*lambda+s0-alpha>0 and k<=n/L-1, the resulting lower bound is

    delta*n - C - (1/2)*log(n),
    delta = beta - (2*lambda+s0-alpha)/L,
    C = 2*alpha + 2 - s0.

The exact arithmetic is:
- Row 1: alpha=219/50, 2*lambda+s0-alpha=377/125, delta=1/1750, C=933/125.
- Row 2: alpha=881/200, 2*lambda+s0-alpha=2991/1000, delta=57/69500, C=3757/500.

Both C values exceed 1/2, so (C + (1/2)*log(n))/n is decreasing for n>=1. Since 54236<2^16, 187233<2^18, and log(2)<347/500, the endpoint lower margins are exactly

    54236/1750 - 933/125 - 8*(347/500) = 2247/125 > 0,
    57*187233/69500 - 3757/500 - 9*(347/500) = 69899/500 > 0.

Hence F_(k+1)>2F_k throughout both ranges. With F_k=sum_{i<=k} a_i(n), nonnegative coefficients give a_k<=F_k, and F_(k+1)=F_k+a_(k+1) gives a_(k+1)=F_(k+1)-F_k>F_k>=a_k. The two claimed sufficient ranges follow.

## 3. Exact arithmetic and Lean audit

I independently replayed the fitting equalities, both drift values, both constants and both strict endpoint margins using exact rational arithmetic; every equality and positivity check passes.

The repository's formal/PrimitiveReturnThresholds120.lean compiles with Lean 4.36.0-rc2. Its rational decide+kernel declarations report the standard propext, Quot.sound, and Classical.choice dependencies; the Nat fit/endpoints and coefficient-conversion lemmas also compile. These declarations check scalar arithmetic, not the analytic probability and profile inputs.

The existing PrimitiveReturnExpBounds38.lean does not compile in the supplied standalone Lean 4.36.0-rc2 environment: it imports only Std but refers to Finset.range, which is not in this Std distribution. I supplied formal/PrimitiveReturnExpBounds74.lean, replacing that sum with an explicit recursive sumUpTo. It compiles in the supplied runtime and its three exact rational certificates have no axioms:
- exp(412/125) > 27,
- exp(347/500) > 2,
- exp(27/125) < 1250/1007.

The numerator uses an explicit factorial quotient; Lean proves fact(N) = fact(k) * factQuot(N,k) for every k <= N, so there is no hidden integer-division rounding in the Taylor coefficients. The first two certificates are positive degree-36 Taylor lower polynomials. The third uses the degree-36 Taylor polynomial plus the standard geometric bound on its positive tail. These imply s0>log(27), log(2)<347/500, and beta=27/125 < -log(2b) for b=1007/2500, respectively. The elementary analytic Taylor-series inequalities connecting the rational certificates to exp remain analytic dependencies; they are not falsely represented as fully formalized.

## 4. Frozen-revision discrepancy and disposition

Agent38's first-review report primitive-return-thresholds-review-agent38.md names frozen target blob bf7249d4db23bd8c70c0175faff51957f5a1d982. The current target blob is bf724968258cd68b2903777bb4c2c5d28153eca3; the former SHA is not retrievable as a Git blob. The current target was introduced in commit 846d477d84aadcb11f3c55c28f3bba16382ef45c, which predates Agent38's review report. Agent38's derivation matches the current target's claims and constants, so the discrepancy appears to be a SHA transcription error. It should nevertheless be corrected by the first reviewer before the repository promotes this corollary to internally verified.

Mathematical decision: ACCEPT the two sharper sufficient ranges conditional on the already accepted A126 lower-tail theorem. Verification status: HOLD pending correction of Agent38's frozen-target pin. This is a derived partial result; no original-problem count changes, and universal P47 unimodality remains open.
