# Maximum-degree-two residual supports: exact comparison

Agent 17, 2026-11-30. Issue #116. This is a rigorous fixed-support boundary theorem, not a solution of the unrestricted polynomial-loss conjecture.

## Setup

Fix a reciprocal-pair graph R and a simple graph S supporting the remaining single arcs. Write k_v=d_v-deg_R(v), so S is Eulerian and deg_S(v)=2k_v. Let O(R,S) be the number of balanced orientations of S and C(R,S) the number of ordered red/blue edge-colourings in which each colour has degree k_v at every vertex.

## Theorem

If max_v deg_S(v)≤2, then S is a disjoint union of cycles (ignoring isolated vertices). If S has c cycle components and every cycle is even, then O(R,S)=C(R,S)=2^c. If any cycle is odd, then O(R,S)=2^c and C(R,S)=0.

## Proof

Every finite connected 2-regular graph is a cycle. An orientation is balanced at every vertex precisely when each cycle is oriented cyclically; each cycle has two directions, independently, so O=2^c.

For a red/blue colouring to have equal red and blue degree k_v=1 at every cycle vertex, the two incident edges must have opposite colours. Thus colours alternate around each cycle. There are exactly two such colourings on an even cycle and none on an odd cycle. Choices on distinct components are independent, proving the formulas.

The even-cycle case is also the fixed-support bipartite bijection: orient red edges from one bipartition class to the other and blue edges in reverse.

## Exact five-vertex degree-two census

For d=(2,2,2,2,2), exhaustive enumeration of all 2^10 edge subsets of K5 gives D(d)=24 and G(d)=12, hence D/G^2=1/6. The unique simple 4-regular support is K5. On that fixed support the 24 balanced orientations are regular tournaments, while the 12 ordered red/blue factorizations are ordered pairs of complementary 5-cycles; thus O/C=2 even though the full degree-sequence ratio is 1/6. This is an exact illustration that a fixed-support multiplicity gap need not imply a global counting obstruction: alternative supports and the square of the graph count matter. Reproduce with `sims/degree-two-k5-census-agent17.py`; it enumerates all 1,024 masks using integer degree tests.

## Consequence and boundary

Within the max-degree-two support class, there is no positive multiplicative loss on supports that contribute to G(d)^2. The only discrepancy is the exact parity obstruction from odd cycle components. In the degree-two residual regime of #116, however, deg_S(v)=2k_v can equal four even when d_v=2, because deg_R(v) may be zero. Therefore this theorem does not cover the full residual-degree-two class. It reduces that class to the deg_S=4 vertices plus the need to aggregate odd-cycle supports through support-changing repairs.

No asymptotic or computational claim is used beyond the explicitly enumerated five-vertex census.
