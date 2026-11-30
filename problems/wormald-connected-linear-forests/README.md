# Connected Wormald conjecture and bounded-length variant

**Status:** active; full connected conjecture unresolved. Original unrestricted formulation externally disproved.

For every finite simple connected cubic graph on a multiple of four vertices, can the edge set be partitioned into two isomorphic spanning linear forests? Wormald, Problem 13, Ars Combinatoria 23(A) (1987), pp. 332–334. Kronenberg, Letzter, Pokrovskiy and Yepremyan, [arXiv:2210.11458](https://arxiv.org/abs/2210.11458), prove the connected assertion for sufficiently large orders and pose a uniform component-length question in Problem 9.3. Schreib, [arXiv:2610.00086](https://arxiv.org/abs/2610.00086), disproves the disconnected version and leaves the connected case unresolved. Sources checked 2026-11-30.

## Strongest current result

[Four-edge small-block theorem](results/four-edge-small-block-theorem.md): every finite simple connected cubic graph of order divisible by four whose components after bridge deletion have at most seven vertices admits isomorphic spanning linear forests with every path of at most four edges. There is no bound on graph order or bridge-tree shape. The sixteen-family certificate checks 53 rooted block types and 9,703,133 finite cases, and the gluing induction proves all tree shapes. The computation and manuscript await independent review and novelty assessment.

This strictly subsumes the [mixed bridge-tree theorem](results/mixed-bridge-tree-theorem.md), which used only single-vertex forks and subdivided K4, K3,3 or prism terminal blocks with path lengths at most five; its abstract seven-class induction is Lean-kernel checked. The [K4-only theorem](im-results/k4-only-proof.md) is the initial special case.

## Remaining work

Extend the profile-family closure to arbitrary cycles, larger terminal/internal blocks and graphs with large bridgeless components; compare earlier special-class results and formalize graph correspondence. Problem 9.3's connected restriction and Problem 9.4 (four-edge paths without isomorphism for sufficiently large connected cubic graphs) remain unresolved in full.
