# Connected Wormald conjecture and bounded-length variant

**Status:** active; full connected conjecture unresolved. Original unrestricted formulation externally disproved.

For every finite simple connected cubic graph on a multiple of four vertices, can the edge set be partitioned into two isomorphic spanning linear forests? Wormald, Problem 13, Ars Combinatoria 23(A) (1987), pp. 332–334. Kronenberg, Letzter, Pokrovskiy and Yepremyan, [arXiv:2210.11458](https://arxiv.org/abs/2210.11458), prove the connected assertion for sufficiently large orders and pose a uniform component-length question in Problem 9.3. Schreib, [arXiv:2610.00086](https://arxiv.org/abs/2610.00086), disproves the disconnected version and leaves the connected case unresolved. Sources checked 2026-11-30.

## Strongest current result

[Arbitrarily large subdivided cubic kernels](results/four-edge-long-kernel-theorem.md): noncycle bridge blocks can have arbitrary bridgeless cubic kernels, provided each chain between branch vertices and any parent port has at least eight attached child pieces of order 1 mod4. A path-interface certificate and local charge cancellation give the same sixteen-family induction and direct top-level closure. This covers unbounded-treewidth graphs. The theorem now permits arbitrary bare subgraphs whose components are trees, simple cycles, or cycles with arbitrary pendant bare leaves (excluding a four-cycle with one leaf). The hairy-cycle certificate covers all cycle lengths and permits zero or signed ±w/B charges while prescribing one incidence, with no additional correction cost. Odd pure cycles and even-order trees have exact flexible charges C=-w-d1 (two-vertex trees B=-w-d2); even cycles and odd-order trees have zero charge. The new 76-family finite-state tree certificate also supplies a swappable leaf in even-order trees, covering spanning-tree cases. The same one-correction closure handles every residue and parent profile. Independent review and novelty pending.

[Unrestricted cycle-block extension](results/four-edge-unrestricted-cycles.md): the theorem now allows arbitrary-length simple cycles in addition to all bridge-deletion components of order at most seven. The 4,134-state transducer and 11,777-node exact antichain search prove closure for every input length; the same gluing induction and terminal closing argument apply. Independent review and novelty remain pending.

[Four-edge small-block theorem](results/four-edge-small-block-theorem.md): every finite simple connected cubic graph of order divisible by four whose components after bridge deletion have at most seven vertices admits isomorphic spanning linear forests with every path of at most four edges. There is no bound on graph order or bridge-tree shape. The sixteen-family certificate checks 53 rooted block types and 9,703,133 finite cases, and the gluing induction proves all tree shapes. The computation and manuscript await independent review and novelty assessment.

This strictly subsumes the [mixed bridge-tree theorem](results/mixed-bridge-tree-theorem.md), which used only single-vertex forks and subdivided K4, K3,3 or prism terminal blocks with path lengths at most five; its abstract seven-class induction is Lean-kernel checked. The [K4-only theorem](im-results/k4-only-proof.md) is the initial special case.

## Remaining work

Extend the profile-family closure to large noncycle blocks without the long-chain condition and larger terminal blocks and graphs with large bridgeless components; compare earlier special-class results and formalize graph correspondence. Problem 9.3's connected restriction and Problem 9.4 (four-edge paths without isomorphism for sufficiently large connected cubic graphs) remain unresolved in full.
