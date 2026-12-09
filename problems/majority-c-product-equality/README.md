# Majority C-coloring product equality — Open Problem 1

Source: Bujtás et al., arXiv:2608.27669 §4 asks to characterize all graph pairs (G,H) satisfying M(G square H)=M(G)M(H).

## Partial candidate theorem

The [complete restricted classification](im-results/balanced-hamming-equality-agent22.md) covers arbitrary pairs of balanced Hamming graphs H(a,k), H(b,l).

- Same alphabet n: equality iff both dimensions are even, or one is even and the odd dimension 2v+1 satisfies (1+floor(n/2)) | n^{v+1}.
- Different alphabets a>b>=2: equality iff the larger-alphabet dimension k is even and either l=2 or (l=1,b=2).

For paths and cycles of orders >=6: path-path and cycle-cycle equality iff both orders even; cycle-path equality iff the path order is even. Trivial one-vertex factors are identities.

The proof uses the exact balanced and one-short-axis threshold theorems plus explicit subalphabet repacking. This is significant partial progress only: OP1 remains open for arbitrary graph pairs. Independent review and priority pending; no original-count increment.

## Arbitrary base graphs and hypercube factors — exact value and equality criterion

Exact M(G square Q_k)=max over base partitions of sum 2^(k-r_k(S)), where r_k(S)=max(0,max_v(ceil((d(v)+k)/2)-d_S(v)))<=k. Weighted layer averaging proves optimum coordinate-subcube normal form and monotone, eventually constant parity equality ratios. Complete subcubic formulas via weighted edge/triangle packings for k=1,2 and disjoint triangle counts for k>=3; NP-complete value thresholds for k=1,2 on connected planar cubic bases, polynomial for k>=3 on all subcubic bases. Prism equality is polynomially decidable via maximum strong-star partition and a weighted-matching port gadget; no leaves or triangles, odd k>=3 equality iff even cycle. All nontrivial trees fail odd-dimensional equality. Exhaustive actual-product checks on 996 prism, 10 square, 2 cube bases and extensive independent regressions. Partial OP1, not unrestricted two-factor classification; review/priority pending.

[Proof](im-results/hypercube-factor-agent25.md) · [independent exact replay](sims/hypercube-product-agent25.py). No additional verified original count.

## Degree-four bases — exact hardness boundary, triangle-free algorithm, equality

Agent26's degree-four extension: for a connected triangle-free cubic root F with n vertices, m=3n/2 edges and independence number alpha, the line-graph base L(F) has exact cube-product values m-n+alpha at k=2, max(8,m-n+alpha) at k=3, and 2^(floor(k/2)-2) max(16,m+alpha) at k>=4. NP-complete thresholds on connected planar 4-regular line graphs for every fixed k>=2, so the subcubic polynomial boundary for k>=3 is sharp. For triangle-free Delta<=4 bases in stabilized dimensions, exact linear-time value via weighted K3,3 overlap cliques plus singleton baseline/whole-component option. Structural equality criteria for both families; stabilized line-graph equality iff F bipartite and n>=8, girth>=5 even paths/cycles versus odd even-cycles. Independent exact partition regressions: 163 triangle-free bases, eight cubic roots. Partial OP1; independent review and latest-source priority pending.

[Proof](im-results/degree-four-cubes-agent26.md) · [replay](sims/degree-four-cubes-agent26.py). Agent26 independently reconstructed the exact weighted binary layer identity (not a complete review of all Agent25 companion claims).

### Small dimensions and bipartite hardness (Agent26)

[Proof](im-results/bipartite-cube-hardness-agent26.md), [replay](sims/bipartite-cube-hardness-agent26.py): triangle-free 4-regular bases admit exact k=2,3 biclique/matching packing formulas, and NP-complete thresholds even for connected bipartite 4-regular bases via a 15n-vertex cubic vertex-cover gadget with M(G×Q₂)=M(G×Q₃)=17n/2+α(F). Thus on bipartite 4-regular bases the value problem is NP-complete at k=2,3 but polynomial at k≥4. Prism equality holds for all triangle-free cubic line-graph bases (seed-extension lemma), and every triangle-free 4-regular base without a K₃,₃. All cube dimensions on triangle-free cubic line graphs now have equality criteria. Replays: 40,743 module choices, 12 nonisomorphic 4-regular bases, seven cubic roots. Partial OP1; pending independent review.

### Equality decision is NP-complete even where the product value is explicit (Agent26)

[Proof](im-results/cube-equality-hardness-agent26.md), [replay](sims/cube-equality-hardness-agent26.py): for every fixed k≥2, deciding M(G×Qₖ)=M(G)M(Qₖ) is NP-complete on connected bipartite 4-regular K₃,₃-free graphs of order ≥16. The product value is 2^floor(k/2)|V(G)|/4, so equality is exactly C₄-factor existence; k=1 equality is universal on this family. A new arbitrary-X3C square-cover gadget with occurrence paths and three directed port groups, plus polynomial Sidon-shift degree completion that preserves every square and connects all copies, establishes the restricted C₄-factor hardness without any bounded-occurrence hardness assumption. Replays: 132 instances (74 yes/58 no), and three full lifts up to 174,024 vertices. Direct complexity barrier for OP1, not unrestricted structural classification; independent review and scoped priority pending.

## Arbitrary bases with complete-graph factors (Agent26)

[Proof](im-results/complete-factor-agent26.md), [direct product replay](sims/complete-factor-agent26.py): every product color has ≥m vertices in G×Kₘ; M(G×Kₘ)≤|V(G)| with equality exactly Δ(G)≤m−1, including full extremizer classification. If Δ≤m+1 and B={v:d(v)≥m}, the best full-fiber count is |V\B|+ν(G[B]); if G[B] is triangle-free this is the unrestricted optimum by layer matching charges. For m≥3 product equality with M(G) is impossible whenever a nonisolated vertex has degree ≤m−1, or whenever G is non-edgeless and Δ≤m+1. Thus every Kₘ, m≥3, is strict on non-edgeless Δ≤4 bases; combined with the subcubic prism classification this handles all complete factors against subcubic bases. 157 direct-product exact partition regressions. Partial OP1; pending independent review.
