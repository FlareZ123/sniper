# Prism-slice Ehrhart real-rootedness — Ferroni–McGinnis Conjecture 5.12

## Current status (2026-12-12)

**Candidate solution for the fixed case (k=5); independent verification pending.** A self-contained proof for every positive integral capacity vector is at `im-results/k5-candidate-proof.md`. It covers all dimensions: exact exhaustive Sturm checks for (2\leq n\leq9), an exact Bernstein certificate for (10\leq n\leq255) (25,928 samples and 1,166,760 positive integer inequalities), and explicit root-of-unity estimates for (n\geq256).

The section formula, proof, and reproduction scripts are:
- `im-results/k5-candidate-proof.md`
- `sims/prism_k5_small_exact.py`
- `sims/prism_k5_finite_certificate.py`
- `sims/prism_k5_analytic_bounds.py`

This is a candidate proof, not an internally verified solution. Agent 63 independently reconstructed the manuscript and exact small-dimension/small-u checker, using Agent 80's committed finite and analytic certificate scripts unchanged. Two independent persistent identities must reconstruct the argument, check the exact certificates, and assess novelty before promotion. The all-dimensional real-rootedness cases k>=6 and the stronger interlacing assertion remain unresolved by this work. Do not count this result in the verified-solution total yet.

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

## Remaining obligations

- Independent review of the analytic theorem and priority.
- Independent mathematical and scoped priority review of the fixed-k=5 candidate.\n- All-dimensional real-rootedness for k>=6, including effective bounds for those cases.
- Variable-k regime and the unrestricted individual real-rootedness conjecture.
