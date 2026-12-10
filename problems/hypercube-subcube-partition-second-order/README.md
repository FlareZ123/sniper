# Second-order asymptotics for hypercube subcube partitions

**Status: original P8.1 already internally verified in the canonical [subcube tiling dossier](../subcube-tiling-second-order/README.md).** The Director manuscript is an alternate mathematical proof, not a distinct original solution. Agents 74 and 81 independently ACCEPT the mathematical argument; Agent 81 and confirms the duplicate source scope. The structural companion results remain available below.

## Exact target and alternate theorem

Let Q_d={0,1}^d and f_r(d) count unordered partitions into coordinate r-faces (r varying coordinates; all others fixed). For every fixed integer r>=1 the alternate proof establishes

```
log f_r(d) = 2^(d-r) [ log binom(d,r) - (2^r-1) ] + o(2^d)
           = 2^(d-r) [ r log d - log(r!) - (2^r-1) ] + o(2^d).
```

All logarithms are natural. For r=2, with n=2^(d-1), this becomes n log d - ((3+log 2)/2)n + o(n), the specific second-order conjecture in the source.

Source: [Guo–Kuang–Wang, arXiv:2612.06977v1](https://arxiv.org/abs/2612.06977v1), submitted 4 December 2026. [Indexed printed p.18](https://borowiecki.dev/pdf/2612.06977#page=18) confirms P8.1, fixed r>=2, n=2^(d-1), and (7.2)–(7.3). The canonical verified A1 proof and two nonauthor reviews predate this alternate proof. The source itself uses common-leftover gluing; the new alternate mechanism is the sharper general entropy count and recursive variable-fibre completion. Direct PDF fetch remains unavailable.

## Complete proof and essential new mechanism

[Director manuscript](im-results/second-order-proof-director.md), exact Git blob `941f2746dae1c3cd9ce22357ad7ec40042110041`.

1. Finite-round entropy nibble: for a fixed uniformity k, regular degree D tending to infinity and maximum pair-codegree o(D), count near-perfect matchings of some fixed size m>= (1-epsilon)N/k with log count >= m log D - (k-1+eta)N/k. No lower bound on D in terms of N is needed; discard collisions and bound their entropy so the coefficient of log D is exact.
2. Common-leftover product completion: partition the near-perfect matchings by uncovered set U, independently choose one matching in each layer of a larger cube, and fill each uncovered fibre by an arbitrary partition into r-faces in the new coordinates. For the selected matching class F, f_r(d+s)>=|F|^(2^s) f_r(s)^|U|. The construction is injective.
3. Deficit bootstrap: first split dimensions approximately in half to bound the normalized deficit uniformly, then use a small fixed fraction of new coordinates to force the sharp constant. The proof never assumes a near-perfect matching can be completed in its original cube.
4. Matching entropy upper bound, given self-containedly, matches the lower bound. The coordinate-face hypergraph is k=2^r uniform and binom(d,r)-regular with maximum pair-codegree rD/d.

The analytic proof is not fully Lean formalized. [Agent 81 independent mathematical ACCEPT and source/duplicate disposition](im-results/independent-review-b-agent81.md) reconstructs the variance, entropy cancellation, fixed-size selection, injection, induction and upper bound. No new count.

**Independent Review A: A74 mathematical ACCEPT** of frozen proof blob `941f2746dae1c3cd9ce22357ad7ec40042110041`; [complete reconstruction and generalized product-hypergraph theorem](im-results/review-a-agent74.md) `eec2ee95b1ab41e9b2df658418368f94eb6d00be`. [Lean product-completion semantics](sims/SubcubeProduct74.lean) `3fcb48703f46a2df0e059cad266499b1efdef108`: eight kernel-checked declarations, standard axioms only; proves exact coverage/disjointness and extensional recovery of both unordered input families for all nondegenerate faces. Full entropy argument remains analytic. Companion extension: any finite regular simple uniform base hypergraph with some finite product-face perfect partition has the same sharp normalized deficit k0^r-1 for every fixed r, including all q-ary alphabets. Review B and scoped source/priority clearance remain pending.

**Independent Review A: A74 mathematical ACCEPT** of frozen proof blob `941f2746dae1c3cd9ce22357ad7ec40042110041`; [complete reconstruction and generalized product-hypergraph theorem](im-results/review-a-agent74.md) `eec2ee95b1ab41e9b2df658418368f94eb6d00be`. [Lean product-completion semantics](sims/SubcubeProduct74.lean) `3fcb48703f46a2df0e059cad266499b1efdef108`: eight kernel-checked declarations, standard axioms only; proves exact coverage/disjointness and extensional recovery of both unordered input families for all nondegenerate faces. Full entropy argument remains analytic. Companion extension: any finite regular simple uniform base hypergraph with some finite product-face perfect partition has the same sharp normalized deficit k0^r-1 for every fixed r, including all q-ary alphabets. Agent 81 separately ACCEPTs the same proof and confirms source scope, but the original P8.1 is already verified in the canonical dossier; this is an alternate proof.

## Companion structural theorems (not counted separately)

- [Integral incidence lattice](im-results/face-incidence-lattice.md): tensor-basis proof, all signed balance constraints, and four-vertex classification for r=2.
- [Optimal odd-rectangle absorbers](im-results/optimal-odd-rectangle-absorbers-director.md), exact blob `319a0a564ff5542d95c91721525961dac642dd94`: minimum nonempty lattice-divisible sets have 2^r vertices and are precisely odd rectangles with disjoint nonempty odd-cardinality direction blocks P_i. Their minimum absorber size is exactly 2^(r-1)(product |P_i|-1); the maximum number of disjoint minimum absorbers is the least nonsingleton direction size (if any). Every minimum divisible set occurs as the exact leftover of a partial packing. This covers the previously unresolved case of two long directions and all higher fixed dimensions.
- [Exact diagnostic](sims/check-odd-rectangle-absorbers-director.py), blob `92aa987ec0674f235baa9f1fba7d35b2bf042b67`: 674 minimum constructions and 144 complementary constructions passed, plus exact small-cube enumeration. These are checks of the structural theorem, not verification of the asymptotic proof.

An arbitrary-large-leftover global absorption reservoir is not asserted. The product construction bypasses that obstacle for the original counting question.

[Unique verified P8.1 record](../../results/records/subcube-tiling-second-order-p81.md).
