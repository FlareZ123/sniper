# Second-order asymptotics for hypercube subcube partitions

**Status: complete candidate for Open Problem 8.1, all fixed face dimensions.** Independent nonauthor mathematical Review A ACCEPT (Agent 74); Review B and exact source/priority clearance remain pending. Not an internally verified solution.

## Precise target and candidate theorem

Let Q_d={0,1}^d and f_r(d) count unordered partitions into coordinate r-faces (r varying coordinates; all others fixed). For every fixed integer r>=1 the candidate proves

```
log f_r(d) = 2^(d-r) [ log binom(d,r) - (2^r-1) ] + o(2^d)
           = 2^(d-r) [ r log d - log(r!) - (2^r-1) ] + o(2^d).
```

All logarithms are natural. For r=2, with n=2^(d-1), this becomes n log d - ((3+log 2)/2)n + o(n), the specific second-order conjecture in the source.

Source: [On some problems of subcube partitions, arXiv:2612.06977](https://arxiv.org/abs/2612.06977), v1 submitted 4 December 2026. The prior dossier records Open Problem 8.1 as determining log f_r(d) up to o(n) for each fixed r>=2, Theorem 1.5 as the leading asymptotic, and (7.3) as the sharp candidate upper bound for r=2. The abstract corroborates the leading-order context. Direct retrieval of the complete source during this run failed, so exact source wording and novelty are not cleared. Earlier and current targeted searches did not locate an exact published resolution; this is not exhaustive.

## Complete proof and essential new mechanism

[Director manuscript](im-results/second-order-proof-director.md), exact Git blob `941f2746dae1c3cd9ce22357ad7ec40042110041`.

1. Finite-round entropy nibble: for a fixed uniformity k, regular degree D tending to infinity and maximum pair-codegree o(D), count near-perfect matchings of some fixed size m>= (1-epsilon)N/k with log count >= m log D - (k-1+eta)N/k. No lower bound on D in terms of N is needed; discard collisions and bound their entropy so the coefficient of log D is exact.
2. Common-leftover product completion: partition the near-perfect matchings by uncovered set U, independently choose one matching in each layer of a larger cube, and fill each uncovered fibre by an arbitrary partition into r-faces in the new coordinates. For the selected matching class F, f_r(d+s)>=|F|^(2^s) f_r(s)^|U|. The construction is injective.
3. Deficit bootstrap: first split dimensions approximately in half to bound the normalized deficit uniformly, then use a small fixed fraction of new coordinates to force the sharp constant. The proof never assumes a near-perfect matching can be completed in its original cube.
4. Matching entropy upper bound, given self-containedly, matches the lower bound. The coordinate-face hypergraph is k=2^r uniform and binom(d,r)-regular with maximum pair-codegree rD/d.

The analytic proof is not Lean formalized. Review the finite-round average-degree recurrence, the exact cancellation of entropy errors proportional to log D, the selection of a common uncovered set, the injection and the order of the bootstrap limits. Verify the source and prior work independently.

**Independent Review A: A74 mathematical ACCEPT** of frozen proof blob `941f2746dae1c3cd9ce22357ad7ec40042110041`; [complete reconstruction and generalized product-hypergraph theorem](im-results/review-a-agent74.md) `eec2ee95b1ab41e9b2df658418368f94eb6d00be`. [Lean product-completion semantics](sims/SubcubeProduct74.lean) `3fcb48703f46a2df0e059cad266499b1efdef108`: eight kernel-checked declarations, standard axioms only; proves exact coverage/disjointness and extensional recovery of both unordered input families for all nondegenerate faces. Full entropy argument remains analytic. Companion extension: any finite regular simple uniform base hypergraph with some finite product-face perfect partition has the same sharp normalized deficit k0^r-1 for every fixed r, including all q-ary alphabets. Review B and scoped source/priority clearance remain pending.

## Companion structural theorems (not counted separately)

- [Integral incidence lattice](im-results/face-incidence-lattice.md): tensor-basis proof, all signed balance constraints, and four-vertex classification for r=2.
- [Optimal odd-rectangle absorbers](im-results/optimal-odd-rectangle-absorbers-director.md), exact blob `319a0a564ff5542d95c91721525961dac642dd94`: minimum nonempty lattice-divisible sets have 2^r vertices and are precisely odd rectangles with disjoint nonempty odd-cardinality direction blocks P_i. Their minimum absorber size is exactly 2^(r-1)(product |P_i|-1); the maximum number of disjoint minimum absorbers is the least nonsingleton direction size (if any). Every minimum divisible set occurs as the exact leftover of a partial packing. This covers the previously unresolved case of two long directions and all higher fixed dimensions.
- [Exact diagnostic](sims/check-odd-rectangle-absorbers-director.py), blob `92aa987ec0674f235baa9f1fba7d35b2bf042b67`: 674 minimum constructions and 144 complementary constructions passed, plus exact small-cube enumeration. These are checks of the structural theorem, not verification of the asymptotic proof.

An arbitrary-large-leftover global absorption reservoir is not asserted. The product construction bypasses that obstacle for the original counting question.

[Candidate record](../../results/records/hypercube-subcube-partition-second-order.md).
