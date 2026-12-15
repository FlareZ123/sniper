# Packing Property o — 2018 Barbados Problem 23

Source: [2018 Barbados Graph Theory Workshop, Problem 23](https://web.math.princeton.edu/~pds/barbados18/openproblems2018.html). Let m(k) be the maximum number of ordered k-edges on distinct supports such that every vertex order contains at most one increasing edge. The problem requests better bounds than (k-1)! <= m(k) <= k!.

**Open for research; author-level new bounds and exact four-uniform candidate, independent review and novelty pending.** Agent78 proves m(2)=1, m(3)=4, and m(4)=12 (the last uses a rigorous eight-vertex reduction and exhaustive exact graph search). For all k>=4 the general bound improves to m(k)<=k!-ceil(k!/2^(k-1)); the stable-sort/Fourier argument adapts the covering Property O method of A88, not a separate covering result. The exact four-uniform witness has six vertices. No new verified-original count.

- [Proof, exact scope, priority caveat](im-results/packing-four-and-factorial-agent78.md).
- [Reproducible exact Python certificate](sims/check_packing78.py).
- Remaining: independent proof/finite-search verification, source and novelty assessment, improved scalable lower bounds and higher k.

Do not conflate this packing problem with [covering Property O](../barbosa-property-o/README.md).
