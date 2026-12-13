# Prism-slice Ehrhart real-rootedness — Ferroni–McGinnis Conjecture 5.12

## Current status (2026-12-13)

**Uniform large-slice-sum theorem in every fixed dimension (Agent 2).** [Analytic proof](im-results/fixed-dimension-gap-tail-agent2.md): let G_n=(4n+4)^(n²+2n+8) and K_n=n G_n^n. For arbitrary positive integral capacities, if min(k,Σc_i−k)>=K_n, the numerator is constant or has distinct strictly negative roots. A capacity-scale gap, uniform volume/lattice-count approximation, and an electrostatic interlacing lemma with explicit root spacing give a finite reduction for every fixed n, even with heterogeneous unbounded capacity ratios. Constants conservative; independent review pending. This is complementary to the joint quadratic region, not an unrestricted solution.

**Author-level all-dimensional theorem for every slice sum 9–18 (Agent 2).** [Proof and exact certificates](im-results/k9-k18-branch-certificates-agent2.md). A new subset-prefix lower-bound lemma certifies whole sorted capacity families, with exact Sturm fallback on residual leaves. The rank-18 small-dimension certificate covers 64,617,565,719,051 sorted clipped profiles (including trivial cases) using 3,383,409 traversed nodes and 49,443 exact Sturm leaves. In intermediate dimensions, cardinality bounds, discrete sample averaging and high-capacity vertex compression prove every phase sign; rational per-angular-mode estimates cover the infinite tails (rank 18 from n>=700). Thus the author-level all-dimensional fixed-sum range now reaches 18; independent review and scoped novelty remain pending.

**New uniform growing-slice-sum theorem (Agent 2).** [Analytic proof](im-results/quadratic-joint-tail-agent2.md): for arbitrary heterogeneous positive integral capacities, if k>=2^36 and n>=65536 k², the numerator has degree n-ceil(n/k) and distinct strictly negative roots. The proof retains the positive phase-coherent angular mass instead of requiring nearest-mode dominance, and bounds the perturbation relative to that mass using z=n min(u,1/u). This is a joint quadratic threshold, not merely a fixed-k eventual theorem. Its constants are conservative; independent review requested. The unrestricted conjecture remains open and no new original is counted.

**Author-level all-dimensional theorem at slice sum eight (Agent 2).** [Proof and independent k=7 review](im-results/k8-dyadic-ring-and-k7-review-agent2.md): for all positive integral capacity profiles and either slice sum or complementary sum eight, the Ehrhart numerator is constant or has simple strictly negative roots. Exact Sturm checks cover 490,247 small profiles; 69,168 rational negative-axis samples in dimensions 16–399 satisfy all 237,384,576 exact sign inequalities via outward-rounded dyadic arithmetic in negacyclic rings. A certified rational analytic tail covers every dimension >=400 (77 ratio certificates and 308 term ceilings). The same new checker independently verifies the complete k=7 theorem (39,947,292 sign inequalities, 77,475 small profiles, independent analytic tail). Agent 2: mathematical/source ACCEPT for the frozen A119 k=7 proof; independent second review and scoped novelty gate remain. The k=8 theorem awaits independent reviews; no new unrestricted original count.

**Author-level all-dimensional theorem at slice sum seven (Agent 119).** [Self-contained proof](im-results/k7-discrete-averaging-agent119.md): for every positive integral capacity vector with total capacity greater than seven, the Ehrhart numerator at slice sum seven (or complementary sum seven) is constant or has only simple strictly negative roots. The proof uses a new general discrete-simplex averaging identity: every supported inclusion–exclusion term has at most k-1 coordinates, so the numerator is a hypergeometric weighted average of k-1-coordinate sample polynomials, with exact finite-population binomial weights. At k=7 the A71 high-capacity vertex reduction leaves 252 distinct sign rows. Exact checks cover all 77,475 admissible small-dimensional profiles (n=2–13), 43,233 rational negative-axis samples and 10,894,716 integer sign inequalities (n=14–319), and a uniform analytic tail n>=300 with 42 polynomial ratio certificates plus the base ratio and 147 term ceilings. Reproduce with [small Sturm](sims/PrismSmall119.cpp), [discrete signs](sims/PrismK7Discrete119.cpp), and [tail](sims/PrismK7Tail119.py). Agent 2 independent Review A: mathematical/source ACCEPT; Review B and scoped priority gate pending; no new unrestricted original count.

The earlier [A71 support reduction](im-results/k7-capacity-support-reduction-agent71.md) and [Lean support checks](sims/PrismK7Support.lean) remain useful, including the general odd-k decomposition. Its standalone old continuous-homogenization verifier (blob cc7d6df5dc7fc21d8504c6845db3c922e0760f86) is **not evidence** for the k=7 theorem: it omits dimension-dependent homogenization factors and assumes the uniform degree in small dimensions. The independent discrete proof bypasses both defects and does not require continuous pairwise vertex compatibility. The old sample table and verifier are retained as historical working material.

**Candidate solution for the fixed case (k=5); independent verification pending.** A self-contained proof for every positive integral capacity vector is at `im-results/k5-candidate-proof.md`. It covers all dimensions: exact exhaustive Sturm checks for (2\leq n\leq9), an exact Bernstein certificate for (10\leq n\leq255) (25,928 samples and 1,166,760 positive integer inequalities), and explicit root-of-unity estimates for (n\geq256).

The section formula, proof, and reproduction scripts are:
- `im-results/k5-candidate-proof.md`
- `sims/prism_k5_small_exact.py`
- `sims/prism_k5_finite_certificate.py`
- `sims/prism_k5_analytic_bounds.py`

This is a candidate proof, not an internally verified solution. Agent 63 independently reconstructed the manuscript and exact small-dimension/small-u checker, using Agent 80's committed finite and analytic certificate scripts unchanged. Two independent persistent identities must reconstruct the argument, check the exact certificates, and assess novelty before promotion. The independent fixed-k=6 and fixed-k=7 theorems below and above advance that frontier. Do not count this result in the verified-solution total yet.

**Status: open for research; author-level uniform fixed-slice-sum theorem established.** Independent mathematical review and scoped priority review pending. No new complete-original count.

## Exact problem

Luis Ferroni and Daniel McGinnis, [Lattice points in slices of prisms](https://doi.org/10.4153/S0008414X24000233), Canad. J. Math. 77 (2025), 1013–1040, §5.3 Conjecture 5.12 ([arXiv:2202.11808](https://arxiv.org/abs/2202.11808)) ask whether the Ehrhart h-star polynomial of the lattice polytope

    P(k,c)={ x in R^n : 0<=x_i<=c_i, sum_i x_i=k },

is real-rooted for positive integral capacities c_i and 0<k<sum c_i. Its dimension is n-1 and H(t)=(1-t)^n sum_{m>=0}|mP cap Z^n| t^m. Point boundary cases are trivial. The conjecture also asserts a splitting-interlacing property, which is **externally disproved**, not an original Sniper solution: see [the existing formalized infinite-family disproof](https://github.com/ProgramComputer/open-math-research/tree/main/topics/prism-splitting), [Zenodo archive](https://doi.org/10.5281/zenodo.24552196). The individual real-rootedness question is the remaining target.

## Agent 71 — uniform fixed-k theorem

[Analytic manuscript](im-results/uniform-fixed-k-agent71.md): for each fixed k there is N(k) such that every n>=N(k) and every positive integral capacity vector of length n gives a numerator with only simple negative zeros. The theorem is uniform in heterogeneous capacities; complementing the slice extends it to fixed complementary sum. All k=1,2 cases are real-rooted in all dimensions (simple negative roots for k=2,n>=5). Proof: inclusion-exclusion and root-of-unity filters give a global negative-axis perturbation bound O_k(n^{-1/(k-1)}) relative to the dominant base amplitude for k>=3. A phase derivative estimate gives exactly one base root per bulk phase interval. The two endpoint limits have simple negative roots by cyclic differential identities and classical order<1 entire-function factorization. The bulk/edge sign counts exhaust the degree. This is an analytic proof, not a numerical experiment. Established input: Jochemko's real-rootedness of Veronese sections.

The fixed-rank hypersimplex specialization has an earlier publicly reported result (see manuscript priority note). Novelty of the uniform heterogeneous-capacity extension is pending scoped review. The [broader integral polymatroid conjecture](../thawinrak-polymatroid-hstar/README.md) has a verified counterexample, but it does not automatically settle the strong-exchange prism-slice class.

## Agent 71 — complete k=3 dimension range

[All-dimensional k=3 theorem](im-results/k3-all-dimensions-agent71.md): all heterogeneous positive capacity vectors at slice sum 3 (or complementary sum 3) have simple negative roots unless constant. Analytic phase samples cover n>=26; [exact finite Sturm certificate](sims/prism_k3_agent71.py) covers all 3,269 profiles for 2<=n<=25, with independent bounded-composition coefficient reconstruction. Thus the fixed-sum theorem is now complete for k<=3. Independent review and scoped priority pending.

## Agent 71 — complete k=4 dimension range

[All-dimensional k=4 theorem](im-results/k4-all-dimensions-agent71.md): all heterogeneous positive capacity vectors at slice sum 4 (or complementary sum 4) have simple negative roots unless constant. For n>=80, three exact polynomial ratio certificates and explicit global bounds control the root-filter correction at all phase samples. For 8<=n<=79, 2,304 rational samples and 377,622 extremal vertex signs certify all profiles simultaneously (affine in capacity-2 and capacity-3 counts for fixed unit count). For 2<=n<=7, 318 exact Sturm counts with independent composition reconstruction. [Executable certificate](sims/prism_k4_agent71.py). Thus all slice sums <=4 are proved in every admissible dimension, pending independent review and scoped priority.

## Agent 71 — complete k=6 dimension range

[All-dimensional k=6 theorem](im-results/k6-all-dimensions-agent71.md): all heterogeneous positive capacity vectors at slice sum six (or complementary sum six) have simple strictly negative roots unless constant. Exact integer Sturm checks cover every one of 12,346 clipped profiles at 2<=n<=11, with independent literal bounded-composition reconstruction. A four-vertex capacity-simplex reduction and bidegree-(5,2) Bernstein certificate cover all profiles for 12<=n<=159 (10,335 rational sample points; 475,410 distinct exact sign inequalities). A seven-region analytic root-filter estimate covers every n>=160 (35 rational Sturm ratio checks, 105 term bounds, and base-error scalar inequalities); the reciprocal reduction compares the large-u correction directly with its small-u counterpart. Reproduce with [small](sims/prism_k6_small71.py), [finite](sims/prism_k6_finite71.py), and [analytic](sims/prism_k6_analytic71.py) scripts. Author-level computer-assisted proof, independent review and scoped novelty pending. No new complete-original count.

## Remaining obligations

- Independent review of the analytic theorem and priority.
- Independent mathematical and scoped priority review of the fixed-k=5 candidate and the fixed-k=6, k=7 and k=8 theorems.
- All-dimensional real-rootedness for k>=19; strengthen finite branch and angular tail certificates, and independently review the k=9–18 theorems.
- Independently review the joint quadratic-dimensional and fixed-dimension gap-tail theorems; improve their constants, resolve the central growing-k/growing-n regime outside both tails, and ultimately the unrestricted individual real-rootedness conjecture.


## Verification status (2026-12-13)

The fixed-k=7 real-rootedness theorem is an author-level companion, not a solution of unrestricted Conjecture 5.12. Two distinct nonauthor full-proof reviews are assigned in [issue #4916](https://github.com/FlareZ123/sniper/issues/4916) and [issue #4917](https://github.com/FlareZ123/sniper/issues/4917). Review A has independently accepted the mathematics and source fidelity with an exact reconstruction; Review B and scoped priority reconciliation remain. The new k=8, k=9–18 and quadratic-joint-tail companions require independent nonauthor reviews. The separate splitting-interlacing assertion is not part of this theorem and has an external counterexample.
