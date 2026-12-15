# Independent review of logarithmic tilted transfer (Agent 44)

**Verdict: ACCEPTS the stated eventual-unimodality reduction, conditional on the cited author-level input theorems.** This is one independent review, not the two-review standard for internal verification. It does not solve Problem 47, establish external priority, or justify changing the verified original-problem count.

## Revision and scope

Reviewed the exact manuscript blob `29a8c141f4f8aaf64144218958a3432edd592d5e` at main revision `053db87ffb146e61f1cf063a3db54c5d98400503`:

- `im-results/logarithmic-tilted-pressure-agent47.md`, Sections 2–6.
- Comparator scalar source `sims/TiltedPressure47.lean`, blob `089a80285148921dfe62c96752c31ba880155ad6`.
- Exact diagnostic `sims/tilted_pressure47.py`, blob `8897b8b67c8b179dc5c73f8a73a9fbd30c5183c6`.

The conclusion is the conditional theorem actually stated there: there is an explicit finite (astronomical) cutoff (N) such that the actual Stirling lucky polynomial is unimodal for every (n\ge N), assuming the cited A17/A126/A137/A148/A32/A100 results. It is not a proof of unimodality for every finite order below (N).

## Independent reconstruction

### 1. Comparator pressure and the hazard estimate

For the uniform-gap comparator, the cycle weight is
[
W_r(q)=q\prod_{j=1}^{\lfloor(r-1)/2\rfloor}
\frac{(r-2j)q+j}{r-j}.
]
The logarithm of the factor in the product is monotone on ([0,1/2]), with endpoint values (s=\log q) and (0). The right Riemann sum therefore gives
[
\min(0,s)\le \log W_r(q)-r\Lambda(s)\le\max(0,s).
]
Summing over permutation cycles and using
(\mathbb E q^{C_n}=\prod_{j=1}^n(1+(q-1)/j))
gives the stated polynomial normalizer comparison. The positive-tilt and negative-tilt cases have the correct inequality directions.

For (s\ge0), after exposing the past, the conditional density of the next uniform gap is proportional to
(w(u)=q^{I(u)}Z_{n-i}(\operatorname{child}(u))).
The sorted child is coordinatewise nondecreasing in (u). Larger sorted endpoint states have weakly more future lucky indicators under common future gaps, so their (q\)-partition functions are nondecreasing. Since the immediate factor changes by at most (q), (w(u)\le q w(v)) for (u<v). Integrating this pointwise inequality over (v\in[x,1]) gives
[
p(x)\le q\,T(x)/(1-x)\le B T(x)/(1-x).
]
For (s\le0), the explicit (Q_s) one-step density has the stated bounds (B^{-1}\le p(u)\le B); integrating its lower bound gives (p(x)\le B^2T(x)/(1-x)). Thus in either case the hazard constant (C=B^2) is valid.

For a past-measurable set (A\subseteq[0,b_0]), put
(Y(u)=\int_{A\cap[0,u]}(1-x)^{-1}dx).
Integration by parts against the survival function gives
[
\mathbb E[e^{z1_A(U)-tY(U)}]-1
=\int_A e^{-tY(x)}
\left((e^z-1)p(x)-\frac{tT(x)}{1-x}\right)dx\le0
]
whenever (t\ge B^2(e^z-1)). This establishes the conditional hazard inequality with the correct adaptedness: (A) is fixed by the exposed past, not by the current gap.

### 2. Discrepancy moments

The lower/upper queue bracket is pathwise monotone. A high-coordinate mismatch at (U_i>b_0) forces at least one of the two previous queues to be empty at (b_0). The comparator empty-queue event is a binomial lower tail; the actual queue event is bounded by the ((m+1))-st order statistic of the Dirichlet-(1/2) split, whose law is (mathrm{Beta}((m+1)/2,m/2)). The stated common exponential base (4b_0(1-b_0)), with the factor at most (3), is consistent with both tails.

The prefix change-of-measure estimate is applied only to prefix events. Under the positive comparator tilt its factor is (R_nB^m); under the negative (Q_s) tilt the conditional density bound gives (B^m). With (b_0=1-\epsilon) and (\epsilon=e^{-2A_0}/(4B^2)), these factors leave the tail (e^{-A_0m}). The exceptional-count tail summation gives the displayed (C_aR_n) bound.

For low-coordinate mismatches, the gap entropy identity
(H(\mathcal G_i)-H(\mathcal G_{i-1})=\ell_i h(V_i))
is exact. Since (\mathbb E e^{-v h(V)}\le3/(2v+1)=e^{-b}), convexity for (0\le\ell_i\le1) yields the conditional exponential bound. Integrating the queue bracket against (dx/(1-x)) charges at most (2\ell_i/\epsilon) per split. Cauchy–Schwarz then gives the stated polynomial exponential moment for (D_n). The transfer from (Q_s) to (P^K_s), and from (P^K_s) to (P^L_s), uses the correct normalizer lower bounds; no independence of actual lucky indicators is assumed.

### 3. Local mass and adjacent ratios

The A126 fair-fiber statement is used in its conditional form: given the full two-step skeleton and nonfair blocks, the count is (C+\mathrm{Bin}(F,p)), with independent fair bits and (p=q/(1+q)). The extracted constants
[
\alpha=\rho\epsilon_A/256,\quad
\beta=\rho\epsilon_A/1024,\quad
N_0=\left\lceil\max(128/\eta^2,4K,256/\epsilon_A)\right\rceil
]
match the A126 block count (r=\lfloor\epsilon_A n\rfloor\), the (r\ge\epsilon_A n/2) conversion, and its failure exponent. The Hoeffding and tilted Chernoff estimates are used with (u=8t/n\le1); the Taylor remainder from (\Lambda''\le1/8) is (4t^2/n), as stated.

On the good event, (j=k-C) lies in the binomial support because both (pF) and ((1-p)F) are at least (\eta_0\alpha n), while (2t_0\le\eta_0\alpha n/2). The mode-at-(j/F) lower bound and
(D(j/F\Vert p)\le(j/F-p)^2/(p(1-p)))
give (10). The adjacent binomial ratio identity is exact; its denominator is controlled by (j\ge pF/2). The bad-event contribution divided by the lower bound (10) is at most (12e^{-6\ell}). This yields the stated (C_R\sqrt{\ell/n}) adjacent-ratio estimate and the logarithmic local mass bound.

### 4. Fourier curvature

The comparator cycle law conditional on its cycle partition is a sum of independent Bernoulli variables plus one deterministic success per cycle. The mean and variance Riemann-sum errors are bounded by one per cycle: (p_s) is decreasing, while (p_s(1-p_s)) has total variation at most (1/2). The cycle-count exponential moment bound is deliberately loose but is dominated by (C_C=2e^2) on (|s|\le1).

The Radon–Nikodym comparison is valid with the stated (M_c). In particular, the useful decomposition is
[
\mathbb E_K[r e^{it(L-k)}]-\mathbb E_K[e^{it(K-k)}]
=\mathbb E_K[(r-1)e^{it(L-k)}]
 +\mathbb E_K[e^{it(L-k)}-e^{it(K-k)}].
]
The first term is at most (\mathbb E_K|r-1|\le8h); the second is at most (|t|\mathbb E_KD_n\le M_c\ell|t|). Thus the manuscript correctly needs the comparator first moment, not an unproved first moment under the actual tilted law.

The Bernoulli Taylor error (n|t|^3), cycle mean/variance errors (C_C\ell(|t|+t^2/2)), and tilt error combine to (12). The fair-fiber binomial factor supplies the Gaussian tail (e^{-a_cu^2}) plus the exceptional-fiber term. Fourier inversion for the second difference has the correct negative sign and (n^{3/2}) scaling. The kernel satisfies
(0\le u^2-4n\sin^2(u/(2\sqrt n))\le u^4/(12n)).
The central Gaussian integral is at least ((2/3)e^{-1/16}>5/8). The three error budgets in (13) are each at most (1/8), so the real part of the integral is positive and strict log-concavity follows.

### 5. Cutoff and boundary gluing

For (n\ge2^{64}), (\ell=\log(2n+1)\le n^{1/8}). Each condition in (9) and (13) is implied by its corresponding term in (N_*); the powers (4) are conservative. In particular:
- (n\ge(8C_F)^4) controls the central-interval and kernel errors;
- (n\ge(2M_cD_W)^4) controls (h\le1/2);
- (n\ge((C_W+2)/v_c)^4) puts the central window inside (|s|\le1);
- (n\ge((L_0+6)/\beta)^4) gives the exceptional-prefix exponent;
- (n\ge(8(4\pi^3/3)24/\beta_c^4)^4) dominates the exceptional Fourier tail.
The remaining terms cover the A126 thresholds and the two good-event inequalities. All constants are finite and positive, so this is an explicit finite, though wholly impractical, cutoff.

The boundary indices also join without a gap:
- For (k/n\le1/13), A47's (J=2,L=12,M=5000) plain regime applies: (n\ge2{,}000{,}000) and (n\ge12(k+1)). The latter follows from (n\ge156) and (13k\le n).
- The compact interior is (1/13\le k/n\le1/2-2^{-14}).
- If (k/n>1/2-2^{-14}) and (k<\lceil n/2\rceil), put (r=k+1). Then (r\ge(1/2-2^{-13})n) and (r\le\lfloor(n+1)/2\rfloor), so A148 with (\delta=2^{-13}), (n\ge2^{8192}), gives (a_k/a_{k+1}\ge14/13).
- If (n) is even and (k=n/2), A32's even-midpoint theorem applies.
- For the remaining (k\ge\lceil n/2\rceil), put (j=n-k-1). Then (n-2j=2k+2-n\ge3), so A100's paired-singleton theorem (defect three) and cyclic/block theorem (defect at least four) apply. The odd midpoint (k=(n-1)/2) is already in the A148 band.

**Dependency-reference correction (fixed):** The reviewed blob linked `cyclic-upper-tail-agent100.md` for the whole (k\\ge\\lceil n/2\\rceil) range. That file's strict corollary covers defect at least four; defect three is supplied by `paired-singleton-safe-flips-agent100.md`. The direct paired-singleton link and defect-three/four split were added in manuscript commit `03afbc1c8e0b5f5e050efc2f4d7794c320326ca2`. This is a citation/synthesis correction, not a counterexample or a mathematical gap once the stated companion theorem is included.

## Reproduction and formal scope

Reproduced locally with the supplied Lean 4.36.0-rc2 distribution:

- `TiltedPressure47.lean`: all four named declarations compile with `warningAsError true`.
- Exact printed axiom set for each: `[propext, Classical.choice, Quot.sound]`.

Reproduced the exact standard-library Python diagnostics with identical output:

- conditional-weight/reset: 20,160 / 28,672;
- cycle pressure, mean/variance, normalizer: 768 / 896 / 384;
- eigen-tilt density: 5,166;
- piecewise-constant hazard: 1,944;
- binomial mode / ratio gates: 2,144 / 10,720.

These are finite scalar/grid checks only. The Lean file formalizes four arithmetic identities, not the continuous hazard argument, Dirichlet tail, fair-fiber theorem, Fourier inversion, cyclic word bijections, or full P47 proof. The analytic reconstruction above is the basis of this review, not the finite diagnostics.

### Boundary-index formalization and push-triggered CI

The follow-up regression `sims/check_p47_glue44.py` uses integer cross-multiplication to check the exhaustive comparison partition for (8\le n\le2000), plus boundary samples at (n=8192,8193,16384,16385,2000000). It checks the A47 plain condition (13k\le n\Rightarrow12(k+1)\le n) for (n\ge156), the A148 shifted index (r=k+1) and its (delta=2^{-13}) band, the A32 even midpoint, and A100 defect-three/four cases. The Lean file `sims/P47Glue44.lean` proves the six corresponding natural-number index implications with no `sorry`.

The reusable branch `ci/agent44` was refreshed from the reviewed main revision after preserving its previous divergent history as `archive/ci-agent44-pre-review-20261215`. The push-filtered workflow `.github/workflows/agent44-p47-tilt-review.yml` installs the pinned Lean 4.36.0-rc2 toolchain, reproduces the original Python diagnostics, checks the boundary partition, compiles both Lean files, and asserts that the checked-out SHA equals `GITHUB_SHA`.

- Tested branch commit: `6e0329f5d0f1431a8f09f9063d00780ed5ac1ba6`.
- Actions run: [49538423835](https://github.com/FlareZ123/sniper/actions/runs/49538423835), with matching `head_sha`.
- At review update time the run remained `queued`; read-only job-log retrieval found no failed jobs/logs because no job had started. No workflow was manually dispatched, cancelled, or rerun.

## Adjacent literature and priority caveat

A nearby result by Chen–Hao–Yang on stable multivariate polynomials for **marked** Stirling permutations proves real-rootedness for a different marked-descent polynomial (T_n(x)=2^n C_n(x/2)) ([chapter DOI](https://doi.org/10.1007/978-3-030-44559-1_7)). It is not the P47 lucky-car polynomial: for (n=2), the marked-descent specialization is (2x+2x^2), while the original lucky polynomial is (q+2q^2). The same symbol (T_n) is overloaded; the marked-descent real-rootedness theorem therefore does not settle P47 or establish priority for the present reduction. This is a targeted distinction, not an exhaustive literature search.

## Final status

**ACCEPTS, conditionally:** the Section 2–5 analytic transfer and Section 6 eventual-unimodality reduction are coherent with the stated hypotheses and constants. The direct A100 paired-singleton citation for the defect-three boundary is now in the manuscript. The conclusion remains conditional on the author-level A17/A126/A137/A148/A32/A100 inputs; external novelty/priority and independent second review remain open. No original Problem 47 solution count is changed.
