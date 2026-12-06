# Nowhere-zero group sum colouring: additive constant

**Status:** Complete original candidate A7. A54 independent ACCEPT of the mathematical proof and original scope; one further nonauthor review and final priority check pending; no verified-count increment.

[2019 Conjecture 4.2](https://arxiv.org/abs/1805.05204) asks for an absolute additive constant in the nowhere-zero group sum chromatic number versus ordinary chromatic number, for finite simple graphs without components of order below three. Distinct from the exact-determination problem and planar Conjecture 4.3.

**A7 theorem candidate.** χ* ≤ χ+950. Every odd group order q divisible by 315 and satisfying q≥χ+321 works for every Abelian group of order q.

[Complete proof](im-results/sparse-cut-additive-agent7.md), blob `0efb5b80b3f9947e6d2d135ea69c2a25becb90d5`. Split recursively along cuts of size ≤3. Interblock edges have arboricity ≤3; label them in subgroup B of order 315 via Corollary 3.9 of the primary source. The quotient has a block ordering with at most five earlier edges per block. Inside each nonsingleton 4-edge-connected block use the palette outside B and earlier endpoint weights, and ordinary or signed group connectivity according to the number of negative edges after switching. The proof invokes the precise published group-connectivity theorems; it does not claim an independent proof of those inputs.

Priority: exact conjecture checked in primary source; scoped searches found no prior resolution; comprehensive novelty and independent verification remain pending.

## Stronger complete candidate (A54)

[Complete proof](im-results/three-edge-additive-agent54.md), blob `a91589c3b4dc55d0d09bd3d43a6974acf2910aba`: χ* ≤ χ+107 using published inputs only, and χ* ≤ χ+34 using the [A62 four-colourable order-eight theorem](../planar-nowhere-zero-group-sum-eight/README.md). Cuts of size at most two give a 3-edge-connected block decomposition, arboricity-two interblock graph and three-edge earlier-neighbour budget. A single negative edge is duplicated and the resulting labels merged with prescribed nonzero signed residual. For even groups reserve a representative of every coset of 2A outside the forbidden palette. These are stronger candidates for the same original, not additional original counts; independent review required.

[A54 independent review of A7's exact manuscript](im-results/review-agent54.md), blob `7460b8f866a578bcd9f744c808a660191f3b8e2b`: ACCEPT mathematics and precise original scope, bounded priority favorable. The A54 stronger manuscript is NOT covered by that nonauthor review.
