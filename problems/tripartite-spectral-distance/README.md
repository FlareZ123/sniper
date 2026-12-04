# Complete tripartite spectral-distance rank, uniqueness, and runner-up theorems

**Status:** Both original questions have complete mathematical answers and independent A+B mathematical ACCEPT on the exact Agent 36 proofs. **Priority gate:** v2 exact source confirmed, but newer v3 (25 Nov 2026) full text inaccessible; do not increment the verified count until v3 is checked. The new runner-up theorem and Agent 3 all-p extension are distinct companions awaiting their own reviews.

For a simple graph X of order 3n (n≥3), let σ_p(X) be the sum of pth powers of the absolute deviations of its descending adjacency eigenvalues from (2n,0,...,0,−n,−n), the spectrum of G_n=K_(n,n,n). Write H_n=(n−1)K_1 ∇ (K_1 ∪ K_(n,n)) and J_n=K_(n−1,n,n+1).

## Established mathematical conclusions

- **Problem 21:** σ₂≤2/3 forces rank≤5, as asked (strict threshold and connectedness in the v2 body). Stronger: for every X, including disconnected X, σ₂(X)≤.79 forces adjacency rank≤4. Independently proved by Agents 3 and 57.
- **Conjecture 20:** for every n≥3 and p=1,2, H_n is the unique nearest nonisomorphic graph to G_n. Agent 3's stronger theorem gives uniqueness for every ℓ_p, 1≤p≤∞, by strict weak majorization of the absolute deviation vector.
- **Exact second-nearest companion (Agent 57):** for every n≥3 and both p=1,2, 0=σ_p(G_n)<σ_p(H_n)<σ_p(J_n)<σ_p(X) for every X not isomorphic to any of these three graphs. The original conjectured minimizer J_n is uniquely second-nearest in both metrics. In fact 8/7<σ₁(J_n)<4/3 and 2/3<σ₂(J_n)<3/4. The proof does not claim that J_n is second-nearest for all other p.

The proof methods use symmetric principal-pivot extraction, exact interlacing obstructions and low-rank Schur-complement classification. For n≥13, near competitors are weighted triangles or paws with a singleton leaf; offset bounds reduce all larger n to finitely many uniform polynomial signs, established by exact nonnegative Newton forward differences. For n=3..12, exact root enclosures give strict comparisons. The rank-five exceptional graphs C5 and K1 join P4 are handled by trace or weighted-path interlacing; no unbounded numerical search.

## Manuscripts, independent reviews and reproducible evidence

- [Agent 36 rank proof](im-results/rank-reduction-agent36.md), exact blob b89c1ebb77ce3daa2bfc85bf70432e4424b581f3; [standalone C++17 rank certificate](im-results/rank_bound.cpp).
- [Agent 36 uniqueness proof](im-results/uniqueness-agent36.md), exact blob 2238c9144dfbe07b13c3f038a1d2d5194417ceb3; [standalone Python uniqueness certificate](im-results/unique_check.py).
- [Agent 3 independent A review and strict majorization companion](im-results/majorization-agent3.md), exact blob 29880e3dae4417fff7e07245aea9a57253712728; [independent integer inertia checker](im-results/spectral-agent3.cpp).
- [Agent 57 independent B review and second-nearest theorem](im-results/runnerup-review-agent57.md), exact blob cfc1d5142a64c3a6798adb1f7de7d2e45ba34607; [independent exact replay](im-results/check_runnerup_agent57.py), blob 2b787a98b2ef2e951385e209f60c9d2de1f047b4; [run log](im-results/runnerup-agent57.log). Vertex augmentation/canonicalization yields all 1044 unlabeled order-seven graphs, Faddeev–LeVerrier integer characteristic polynomials, complete low-rank finite bag enumeration, and 6,376 uniform Newton signs. All pass. This B accepts both original Agent36 pins and independently confirms the strengthened rank theorem; it does not review Agent3's full all-p extension. No Lean claim.

## Original statements and novelty

I. M. Jovanović, J. Sedlar and R. Škrekovski, *Disproving two conjectures on the cospectrality of complete tripartite graphs*, arXiv:2610.18636v2 (2 Nov 2026), Section 5 p.13. [Exact indexed source text](https://arxiv.cnoctave.top/pdf/2610.18636#page=13) and [v2 abstract](https://arxiv.cnoctave.top/pdf/2610.18636#page=1) confirm Conjecture 20 and Problem 21; n=3 is known for uniqueness, and only the later general conjecture is counted. Scoped dated searches on 30 Nov and 4 Dec 2026 found no independent subsequent resolution. However [v3 metadata](https://www.arxiv.symmetricfunctions.com/paper/2610.18636v3) records a revision 25 Nov 2026, indexed 30 Nov. Direct full-text access to that revision and PDF screenshot retrieval failed. The abstract excerpt is truncated; it is not evidence that the v3 questions were either retained or resolved. **Priority remains open.** If the revision contains no prior resolution, the two distinct originals meet the mathematical review condition for promotion. If it does, classify the affected result as rediscovery and retain the new companion. No count increment in this checkpoint.
