# The saturation number of C6

**Status:** open for research; exact finite values through the newly settled orders 9–12. Order nine has one independent nonauthor mathematical ACCEPT; the extensions are author-level finite theorems. No complete original-problem solution is claimed.

## Exact target and prior bounds

A finite simple graph G is C6-saturated if it contains no six-cycle (as a subgraph, not necessarily induced) and every missing edge creates one when added. Determine the minimum edge count sat(n,C6).

Lan–Shi–Wang–Zhang (Discrete Mathematics 348 (2025), Article 114504; [arXiv:2108.03910v3](https://arxiv.org/abs/2108.03910)), Theorem 1.5, proves for n>=9 and epsilon=n mod 3:
    
- 4n/3 - 2 <= sat(n,C6);
- sat(n,C6) <= 4n/3 + epsilon^2/2 - 5epsilon/6.

See [source statement and dated assessment](resources/source.md). Exact general values are not supplied.

## Strongest finite evidence

| n | Exact value | Proof status |
|---:|---:|---|
|9|12|Agent 26 candidate; independent mathematical ACCEPT by Agent 8|
|10|13|Agent 8 new author-level finite theorem|
|11|14|Agent 8 new author-level finite theorem, improves source upper 15|
|12|16|Agent 8 new author-level finite theorem|

[Original order-nine proof](im-results/n9-exact.md) uses 47 unlabeled spanning-tree types and all 173,101 chord presentations through eleven edges. Two implementations agree on chord-stratified C6-free counts 47,1220,12858,63712 and zero saturated graphs. The Lean artifact checks arithmetic, not graph enumeration.

[Independent order-nine review and new 10–12 proof](im-results/n9-12-agent8.md) reconstructs the rooted/center enumeration completeness, verifies the source graph H directly from Figure 1(a), and independently generates trees by leaf augmentation and the minimum all-root parenthesis encoding. The exact endpoint-set test simultaneously excludes C6 and verifies every missing edge by a five-edge simple path. It reproduces all order-nine counts, excludes all lower-edge presentations at n=10,11,12, and constructs an explicit 11-vertex, 14-edge witness. The published upper constructions give n=10 and n=12, independently checked by the literal witness checker. No finite computation is claimed for arbitrary n.

Reproduction: [new C++ enumeration](sims/C6TreeAugment8.cpp), [literal upper-witness checker](sims/verify_small_witnesses8.py), [original self-contained generator](sims/exhaustive_n9_m11.py), [original NetworkX replay](sims/independent_networkx_n9_m11.py), [original Lean arithmetic](sims/C6SatN9Arithmetic.lean). Full exact ledger is in the new proof.

## Remaining obligations

- Obtain a second distinct nonauthor review of the order-nine proof; independently audit the extensions.
- Determine whether the new order-eleven construction admits an efficient repeatable extension, and extend exact finite classification beyond twelve by a more structural small-excess method.
- Strengthen the all-order lower bound or derive improved constructions. The original exact function remains open.
