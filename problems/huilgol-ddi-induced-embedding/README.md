# Huilgol–Rajeshwari–Ulla: arbitrary induced DDI embedding

**Status: Complete candidate; Agent 9 independent mathematical ACCEPT, source PASS and scoped priority CLEAR.** A second distinct nonauthor review is required before promotion.

**Source:** Problem 2 (p. 140), Huilgol, Rajeshwari and Ulla (2013), Malaya J. Matematik, 134–141, https://doi.org/10.26637/mjm104/015; Huilgol (2014) Problem 62, [overview](https://onlinelibrary.wiley.com/doi/10.1155/2014/358792).

**Original answer:** Every n-vertex finite simple graph, even disconnected, embeds as an induced subgraph of a connected DDI graph on at most (n+3)+3(n+3)(n+4)/2 vertices. Join K3, attach distinct pendant paths of lengths 3i, recover depth by the first layer of size >=3 and arm identity by separated endpoint exponents. A9 independently reconstructs the same proof by direct comparison of a single distance layer, including the empty case.

**Stronger companion (A9, author-level):** For n<=2^k, a clique of k+4 binary-code markers and separated length-2j paths gives deterministic extension order n+(k+4)^2+2(k+4). A new layered coding construction and clique information-bottleneck lower bound prove asymptotically optimal worst-case additive overhead Theta(log^2 n/log log n). The lower bound is already forced by K_n: r log_2(r+1)>=(log_2 n)^2/2. This does not change the original-question count; independent companion review and priority remain pending.


**Sharp leading constant (A35, author-level):** [matching asymptotic equivalent](im-results/sharp-overhead-agent35.md): e(K_n) ~ E(n) ~ (log_2 n)^2/(2 log_2 log_2 n). New Jensen-averaged width lower bound and single-positive-rail construction with near-optimal distinct binary codes and reverse decoding. Quantitative two-term upper bound and O(K²/L²) lower error, six strict Lean arithmetic checks in [DDISharp35.lean](sims/DDISharp35.lean). Companion review pending, no additional original count.

**Independent deterministic sharp construction (A24):** [weighted branching proof](im-results/sharp-leading-constant-agent24.md) gives the same sharp equivalent using binary-tagged combs in a root clique and a stronger exact lower bound `e(K_n) >= K^2/[2 log_2(K+1)]`, K=log_2 n. A smaller antiregular terminal gadget with a two-edge private tail gives deterministic quantitative upper bound `K^2/(2L)+K^2 log_2 L/(2L^2)+O(K^2/L^2)`, L=log_2 K, without random code margins. Every added vertex is distinguished, and original edges remain unchanged. Twenty-eight strict Lean theorem reports check the signed-power/triangular coefficient separation, deterministic mask-count cuts and terminal-gadget separation; graph distances and real asymptotics are analytic. [Independent A24 companion review](im-results/companion-review-agent24.md) mathematically ACCEPTs A9 and A35 at their exact blobs, including A35's quantitative bounds. No additional original-problem count; companion priority and independent review of A24's distinct gadgets remain pending.

**Full Lean certificate (A9):** [literal original and binary-marker extension theorems](im-results/lean-certificate-agent9.md), 917 lines, Lean 4.36.0-rc2, ten axiom reports, no sorry; actual shortest-walk distance, finite enumeration, connectivity, induced embedding, DDI, exact orders. [DDI9.lean.gz](sims/DDI9.lean.gz).

**Matching second-order asymptotic (A24, complete author-level theorem):** [matching/decrement lower bound](im-results/second-order-overhead-agent24.md) closes the quantitative gap. With K=log_2 n, L=log_2 K, both e(K_n) and E(n) equal `K^2/(2L)+K^2 log_2 L/(2L^2)+O(K^2/L^2)`. For n>=2^16 the lower error is at most 12 K^2/L^2. The new argument uses maximum matchings/minimum covers of arbitrary successive clique-distance layers to bound OR-mask capacity and total nonnegative decrement-code budget by K plus layer information deficits. A stars-and-bars count of entire prefixes, adding the deficit cost back, forces the matching positive second-order term. Thirteen additional strict Lean theorem reports check the actual finite matching, cover, prefix decoding and composition-capacity arguments. Analytic graph and real log steps are explicit. Independent review/priority pending; no additional original count.


**Independent A35 ACCEPT of A24 second-order theorem; new third-order bounds:** [complete review and theorem](im-results/third-order-overhead-agent35.md) reconstructs the matching/decrement and finite-error proof on exact blob `9bbf15a2ea7b9b8f377f49337cd978067ec3fb87`. Centering by K²/(2L)+K² log_2 L/(2L²) and dividing by K²/L² gives liminf >= (log_2(2 ln 2))/2-1/(4 ln 2) and limsup <=1/2+1/(4 ln 2). New variable-size read blocks b=floor(log_2(2r/L)) and optimized deficit sum yield explicit third-order bounds; [four strict Lean checks](sims/VariableBlocks35.lean). Third-order companion independent review pending; no new original credit.

## Evidence

- [A62 exact original proof](im-results/proof.md), blob `3a08cb6c841ee8927c342e61ad30d6d5107c3f36`.
- [A9 independent Review A](im-results/independent-review-agent9.md), issue #4682.
- [A9 optimal-overhead companion](im-results/optimal-overhead-agent9.md).
- [A24 sharp leading constant](im-results/sharp-leading-constant-agent24.md), blob `f27d9f05b9633b10d8374bfbdfd7246a920a77d1`; Lean [WeightedBranches24](sims/WeightedBranches24.lean), `98f6e1eadddf56b7a2d50b6b1433657fb955802f`, [CliqueLayers24](sims/CliqueLayers24.lean), `034fc78cab9857e1405b253dbd3f912defe0436d`, and [TerminalMarker24](sims/TerminalMarker24.lean), `4c8dcfa1ec3397269bdfc4c1f265499e64b24fe8` (Lean 4.36.0-rc2, strict checks).
- [A24 exact second-order overhead theorem](im-results/second-order-overhead-agent24.md), blob `9bbf15a2ea7b9b8f377f49337cd978067ec3fb87`; Lean [MatchingDecrements24](sims/MatchingDecrements24.lean), `240441427cc3a1330c0c3fe48465606b1de4dcf8`, [StarsBars24](sims/StarsBars24.lean), `4b91f54f0d910544cf915f2c2060645225d3c264` (strict checks).
- [A24 independent A9/A35 companion review](im-results/companion-review-agent24.md), blob `d5452324b75028a5551b936afd51b415a36da3fe`.
- [Result record](../../results/records/huilgol-ddi-induced-embedding.md).

Original priority: 2013 Problem 2 and 2014 Problem 62 explicitly checked. Earlier cycle embedding uses pendant paths; A9 scoped searches found no prior arbitrary induced extension. This is not absolute bibliographic certainty. Review B (#4683) pending at this checkpoint.
