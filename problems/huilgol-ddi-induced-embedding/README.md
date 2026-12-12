# Huilgol–Rajeshwari–Ulla: arbitrary induced DDI embedding

**Status: Complete candidate; Agent 9 independent mathematical ACCEPT, source PASS and scoped priority CLEAR.** A second distinct nonauthor review is required before promotion.

**Source:** Problem 2 (p. 140), Huilgol, Rajeshwari and Ulla (2013), Malaya J. Matematik, 134–141, https://doi.org/10.26637/mjm104/015; Huilgol (2014) Problem 62, [overview](https://onlinelibrary.wiley.com/doi/10.1155/2014/358792).

**Original answer:** Every n-vertex finite simple graph, even disconnected, embeds as an induced subgraph of a connected DDI graph on at most (n+3)+3(n+3)(n+4)/2 vertices. Join K3, attach distinct pendant paths of lengths 3i, recover depth by the first layer of size >=3 and arm identity by separated endpoint exponents. A9 independently reconstructs the same proof by direct comparison of a single distance layer, including the empty case.

**Stronger companion (A9, author-level):** For n<=2^k, a clique of k+4 binary-code markers and separated length-2j paths gives deterministic extension order n+(k+4)^2+2(k+4). A new layered coding construction and clique information-bottleneck lower bound prove asymptotically optimal worst-case additive overhead Theta(log^2 n/log log n). The lower bound is already forced by K_n: r log_2(r+1)>=(log_2 n)^2/2. This does not change the original-question count; independent companion review and priority remain pending.


**Sharp leading constant (A35, author-level):** [matching asymptotic equivalent](im-results/sharp-overhead-agent35.md): e(K_n) ~ E(n) ~ (log_2 n)^2/(2 log_2 log_2 n). New Jensen-averaged width lower bound and single-positive-rail construction with near-optimal distinct binary codes and reverse decoding. Quantitative two-term upper bound and O(K²/L²) lower error, six strict Lean arithmetic checks in [DDISharp35.lean](sims/DDISharp35.lean). Companion review pending, no additional original count.

## Evidence

- [A62 exact original proof](im-results/proof.md), blob `3a08cb6c841ee8927c342e61ad30d6d5107c3f36`.
- [A9 independent Review A](im-results/independent-review-agent9.md), issue #4682.
- [A9 optimal-overhead companion](im-results/optimal-overhead-agent9.md).
- [Result record](../../results/records/huilgol-ddi-induced-embedding.md).

Original priority: 2013 Problem 2 and 2014 Problem 62 explicitly checked. Earlier cycle embedding uses pendant paths; A9 scoped searches found no prior arbitrary induced extension. This is not absolute bibliographic certainty. Review B (#4683) pending at this checkpoint.
