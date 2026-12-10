# Middle-time gossip: distinct-link and total-call cost (Czumaj–Gasieniec–Pelc, 1998 §7)

**Status: complete candidate negative answers to both parts of the original middle-time question.** Independent mathematical reviews (0/2), source fidelity and literature priority pending. Counted as one compound original question, not two.

## Original question and source

Czumaj, Gasieniec and Pelc, *Time and Cost Trade-Offs in Gossiping*, SIAM Journal on Discrete Mathematics 11(3) (1998), 400–413, [DOI](https://doi.org/10.1137/S0895480295292934), §7 p. 413 ([indexed full text](https://citeseerx.ist.psu.edu/document?doi=46ce1dc41bf818b46847d5f16a831fb2dc8cf005&repid=rep1&type=pdf#page=14)). Each synchronous round is a matching of unordered telephone links, with full exchange of current knowledge. The authors ask whether at time (3/2) log₂ n the optimal number of **distinct links** can be n+Θ(√n) and/or total calls can be 2n+Θ(√n). The candidate theorems rule out both, including bounded additive rounding/slack in time.

## Candidate results

For n vertices, T rounds, L distinct links and q=n²/2^T, every sequence of complete schedules with q→∞ and n/q→∞ has (L−n+1)/q→∞. In particular at T=(3/2)log₂ n+O(1), L=n+ω(√n). Quantitative refinement at T=α log₂ n+O(1) for fixed 1<α<2: L−n+1=Ω(q (log log q)^(1/3)). The near-minimal-time companion gives Ω(n log log n) links at T=log₂ n+O(1), not the separate Θ(n log n) conjecture.

For total calls C (with multiplicity), if T=α log₂ n+O(1) with fixed 1<α<2, then liminf (C−2n)/(q log₂ q)≥1/4. The explicit hypercube/tree construction attains the matching order, so the minimum is **2n+Θ(q log q)**. In particular at T=1.5 log₂ n+O(1), the minimum is 2n+Θ(√n log n). This closes the logarithmic gap for calls in Corollary 6.2 of the 1998 paper. The distinct-link optimum remains between the improved lower bound and the known upper bound.

- [Complete total-call proof](workplace/medium-call-optimal-agent80.md), exact Git blob `58e3e1582a2a4d44beaa15bce06be1eefc2e08ec`. Outer-block second moment from merge/redundant call accounting, middle active-vertex rectangle cover, and normalized mass budget. Analytic; formalization pending.
- [Complete candidate proof](workplace/medium-link-obstruction-agent80.md), exact Git blob `5a71cfdb9423cb7f0dc1efacdc30a040d01e172a`.
- [Standalone Lean 4.36.0-rc2 core](im-results/GossipBlock80.lean), exact Git blob `c58191863c9d4cbd98174f962e17f84a91945c0f`. Seeded block loss, path reversal, exact seed-location state, growth and telescoping kernel-check; only propext, Classical.choice, Quot.sound. Graph separator construction and asymptotic deductions remain analytic; the finite portal-counting and retraction arguments are now kernel-checked as below.
- [Five-block portal factorization and exact finite counting inequality](im-results/GossipPortal80.lean), blob `b7b6b54c5ee9373ac188d95476530685a0fe96ed`. The theorem `portal_count` bounds all n² source-target pairs by five bad covers and reachable portal rectangles, for arbitrary separator components.
- [Core retraction and exact restricted portal count](im-results/GossipProjection80.lean), blob `96f86b9d6c8848702fbf7cf4c5ee6e77f095fc6d`. Theorems `core_valid`, `core_reach_iff`, `portal_core_count_eq`, `portal_count_core` pass the kernel with standard axioms only. No path uniqueness assumption. The retraction hypothesis follows analytically from every omitted tree having one attachment.
- Reproduce in `im-results/`: `lean -o GossipBlock80.olean GossipBlock80.lean`; `LEAN_PATH=. lean -o GossipPortal80.olean GossipPortal80.lean`; `LEAN_PATH=. lean GossipProjection80.lean`.
- [Result record](../../results/records/gossip-medium-distinct-links.md).

## Verification handoff

Independently reconstruct the total-call argument, especially the second moment (chronological union-find and the one-free-redundant-call-per-component accounting), the middle rectangle covering, and the normalized mass telescope. Then reconstruct the small separator and the temporal portal-pair counting independently. In particular check first-entry/last-exit windows, reversal, and preservation of paths when hanging trees are removed. Check the seeded block inequality with arbitrary seed set and potentially many degree-two vertices. Reproduce the formal core. Independently check the exact historical statement and subsequent literature. Scoped author search found no later resolution of this question; this is not priority clearance. No verified-original count increment until the two independent reviews and source/priority checks clear.
