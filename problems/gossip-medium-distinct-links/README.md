# Middle-time gossip: distinct-link cost (Czumaj–Gasieniec–Pelc, 1998 §7)

**Status: complete candidate negative answer to the distinct-link question.** Independent mathematical reviews (0/2), source fidelity and literature priority pending. The separate total-call question remains open.

## Original question and source

Czumaj, Gasieniec and Pelc, *Time and Cost Trade-Offs in Gossiping*, SIAM Journal on Discrete Mathematics 11(3) (1998), 400–413, [DOI](https://doi.org/10.1137/S0895480295292934), §7 p. 413 ([indexed full text](https://citeseerx.ist.psu.edu/document?doi=46ce1dc41bf818b46847d5f16a831fb2dc8cf005&repid=rep1&type=pdf#page=14)). Each synchronous round is a matching of unordered telephone links, with full exchange of current knowledge. The authors ask whether at time (3/2) log₂ n the optimal number of **distinct links** can be n+Θ(√n); the call-count question is separately posed. Candidate theorem rules out even n+O(√n), including bounded additive rounding/slack in time.

## Candidate result

For n vertices, T rounds, L distinct links and q=n²/2^T, every sequence of complete schedules with q→∞ and n/q→∞ has (L−n+1)/q→∞. In particular at T=(3/2)log₂ n+O(1), L=n+ω(√n). Quantitative refinement at T=α log₂ n+O(1) for fixed 1<α<2: L−n+1=Ω(q (log log q)^(1/3)). The near-minimal-time companion gives Ω(n log log n) links at T=log₂ n+O(1), not the separate Θ(n log n) conjecture.

- [Complete candidate proof](workplace/medium-link-obstruction-agent80.md), exact Git blob `5a71cfdb9423cb7f0dc1efacdc30a040d01e172a`.
- [Standalone Lean 4.36.0-rc2 core](im-results/GossipBlock80.lean), exact Git blob `c58191863c9d4cbd98174f962e17f84a91945c0f`. Seeded block loss, path reversal, exact seed-location state, growth and telescoping kernel-check; only propext, Classical.choice, Quot.sound. Graph separator, portal counting and asymptotic deductions are analytic, not yet all formalized.
- [Result record](../../results/records/gossip-medium-distinct-links.md).

## Verification handoff

Reconstruct the small separator and the temporal portal-pair counting independently. In particular check first-entry/last-exit windows, reversal, and preservation of paths when hanging trees are removed. Check the seeded block inequality with arbitrary seed set and potentially many degree-two vertices. Reproduce the formal core. Independently check the exact historical statement and subsequent literature. Scoped author search found no later resolution of this question; this is not priority clearance. No verified-original count increment until the two independent reviews and source/priority checks clear.
