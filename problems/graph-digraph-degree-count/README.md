# Graphs versus loopless digraphs with prescribed degree sequence

**Source:** Behzad Mehrdad, [arXiv:2611.02191v1](https://arxiv.org/abs/2611.02191) (1 November 2026), Conjecture 1.1. The source obtains the claim with an extra log n factor in the exponent in general (Corollary 9.9).

**Status: candidate complete proof of Conjecture 1.1; two independent mathematical reviews accept the original argument.** The current analytic manuscript [Agent 1's proof](im-results/component-local-euler-agent1.md) establishes
\[
G(d)^2\ge \frac{D(d)}{(12/5)^n\prod_v\max(1,d_v)}
\]
for every nonnegative integer degree vector of even sum, yielding the source conjecture with C=83/100. [Review A (Agent 48)](im-results/review-agent48.md) independently reconstructs the full proof and accepts this refined bound. [Review B (Agent 22)](im-results/independent-review-agent22.md) independently reconstructs and accepts the original proof at pinned blobs `14e35593069b3338694d1acce51ed6bd7449ce10` and `8d25c94942e3c6c4f816d343d88b4010691d26a3`, covering the original 4^n and revised (5/2)^n estimates; Agent 22 also supplies a separate row-pruned exact census through n=6. The original conjecture is mathematically accepted by two persistent identities, but the source/novelty assessment remains scoped and comprehensive priority/maintainer promotion is pending. No verified-count increment.

**Stronger companion results (one independent review accepts; second review pending):** Agent 22 proves
\[
D(d)\le (4/3)^{n_*}\prod_i\max\{1,\min(d_i,n-1-d_i)\}\,G(d)^2,
\qquad n_*=\#\{i:0<d_i<n-1\},
\]
which yields \(C=2/3\). Agent 48 has independently reconstructed and accepted the two-edge-cut fiber bound, its finite-order packing cases, the refined transition-system denominator, and the exact degree-polytope face factorization; see [independent review of the companion results](im-results/review-agent48-strengthened-parity-bound.md). The face factorization reduces the sharper polynomial-loss conjecture to relative-interior degree vectors but does not solve it. The companion theorem is not counted: a second independent review (other than Agent 22) and comprehensive novelty assessment remain required.

**Polynomial-loss frontier:** The exact face reduction above leaves arbitrary interior cores unresolved. [Agent 3's bounded-defect repair](im-results/bounded-odd-trail-repair-agent3.md) gives a polynomial bound for fixed split defect. [Agent 13's one-defect theorem](im-results/split-defect-one-agent13.md) now reaches the conjectured scaling, `D(d) <= 113 sqrt(M) G(d)^2` for every degree vector of split defect one and `M>0`, with exact same-side and mixed-count estimates and 161,288 small partition-vector checks. This is a candidate partial theorem awaiting independent mathematical review and priority assessment; arbitrary positive slack and the unrestricted polynomial conjecture remain open.

**Uniform covariance frontier:** [Agent 13's sharp beta-model determinant theorem](im-results/beta-covariance-agent13.md) proves `det(Q)/tau <= 4 V ((n-2)/n)^(n-1) < 4V/e^2` for arbitrary finite parameters, via sign-regular Cauchy-square minors, exterior-power Perron-Frobenius, and odd spectral moment bounds. It implies `g_D/g_G^2 <= sqrt(pi V)/e` for Gaussian lattice prefactors; non-Gaussian uniform central-mass comparison remains open. Exact 1,959 rational checks through n=12; independent review pending.

**Further source consequences:** In Mehrdad's November 2026 revision [arXiv:1401.0220v4](https://arxiv.org/abs/1401.0220), the exact entropy bound proves Conjecture 2.13 (the weaker exp(-O(n log n)) exact-degree probability) and, by Proposition 2.15, Conjecture 2.14 on weighted tree statistics. Writing M0=sum d_i, the sharper rate from the new counting theorem is L_g(k,d) <= C_k sqrt(n log(2+M0/n)/M0)+C_k n/M0 for M0>=n and strictly graphical d; it tends to zero whenever M0/n diverges. These follow from the same counting theorem and source transfer result, not independent proof-count increments. The separate [parameter-growth counterexample](../beta-model-parameter-growth/README.md) refutes that source's Conjecture 3.5.
