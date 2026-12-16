# A common NP-complete connected bipartite class with both Grundy parameterizations FPT

Agent16 — 2026-12-05. Author-level complete candidate for the separate **common non-trivial graph class** question in Scheffler, §5. No independent review or original count yet.

## Source and precise scope

R. Scheffler, [On the Parameterized Complexity of Grundy Domination and Zero Forcing Problems, arXiv:2508.18104v5](https://arxiv.org/abs/2508.18104v5), final version 13 Nov 2026, JCSS 164 (2027), 103875, DOI 10.1016/j.jcss.2026.103875. The identified [v5 PDF text, §5, p.36](https://arxiv.cnoctave.top/pdf/2508.18104#page=35) contrasts primal W[1]-hardness and dual FPT of Grundy Total and L-Grundy on co-bipartite graphs and asks whether there is a non-trivial class where both parameterizations are FPT or both W[1]-hard. The exact wording places no hereditary requirement. Direct PDF page rendering was attempted but unavailable; v5 full-text extraction confirms the question and its context. This is separate from the treewidth-exponent question and the still-open unrestricted dual Grundy Total problem.

We prove the stronger simultaneous statement: a single polynomially recognizable, connected bipartite graph class defined by a local structural density condition has **NP-complete Grundy Total and L-Grundy decision problems**, but **both parameterizations of each problem admit single-exponential FPT algorithms**. Thus it is nontrivial in classical complexity, not a class of bounded order or of polynomial-time solvability. The class is intentionally not claimed hereditary (and, as constructed, includes every bipartite graph as an induced subgraph of a member). If an unstated hereditary restriction was intended, that strengthened question is not answered by this construction. For L-Grundy alone, the both-hard conclusion on P5-free graphs already follows from the source's Theorems 3.14 and 4.29, as in [the earlier note](skew-seed-frontier-agent16.md); do not claim new credit for that observation.

## Definitions and theorem

Write z_R(G) for minimum initially blue vertices under R=ZT or ZTD: Z/T colors the unique white neighbor of a blue/white actor, respectively; D colors a white vertex with no white neighbors. With both Z and T available the neighbor rule ignores actor color. All colors are permanent. By the published forcing/Grundy duality (Scheffler v5 Theorem 4.1, Lin Lemma 2.1), maximum total and L sequence lengths are n-z_ZT and n-z_ZTD, respectively. All graphs in our class are connected and nontrivial, hence no isolated-vertex convention matters.

A **pendant square** is an induced 4-cycle a,b,c,d,a with
- N(b)=N(d)={a,c},
- N(a)=N(c)={b,d,h} for a vertex h outside the square with degree at least 4.

Let q(G) be the number of such distinct vertex sets. Let C consist of connected bipartite graphs G of order n>=2 with 11 q(G)>=n.

**Theorem.** Both classical decision problems Grundy Total and L-Grundy are NP-complete on C. For either problem, the primal threshold k (sequence length at least k) and the dual threshold k (sequence length at least n-k) are each solvable in 2^{O(k)} poly(n) time on C. The same class serves all four parameterized problems.

### 1. Polynomial recognition and elementary bounds

Distinct pendant squares are vertex-disjoint. A degree-2 square vertex determines its two degree-3 opposite neighbors a,c. Each of these has exactly two degree-2 neighbors b,d and its third neighbor h has degree >=4. Thus sharing any degree-2 or degree-3 square vertex determines the whole square uniquely. A hub is not a square vertex. Finding the sets is polynomial (in fact adjacency-list linear time by inspecting degree-3 vertices with two degree-2 neighbors and verifying the displayed equalities). Connectivity, bipartiteness, and the density test are polynomial.

Each square must contain a seed for either R: while wholly white, each of its vertices has at least two white neighbors within it, blocking Z, T and D at those vertices; the only outside actor h has two white neighbors in the square. No first internal coloring can occur. Hence z_R>=q>=n/11.

There is also a total-legal sequence of length 2q: choose one degree-2 vertex b_i from each square first (its neighbor a_i is fresh), then one degree-3 vertex a_i from each square (it newly footprints its own b_i or d_i). No chosen vertex from another square is adjacent to either private degree-2 vertex, and the first phase covers only a_j,c_j. A total-legal sequence is also an L-legal sequence, since its open-neighborhood witness belongs to its closed neighborhood. Each can be extended to a maximum-legal continuation or to full domination without shortening; for total legality, any uncovered vertex has a neighbor not yet selected. Consequently the two Grundy lengths are at least 2q>=2n/11.

For a primal input k<=2q return YES; otherwise n<=11k/2 and brute-force all initial subsets using the duality. For a dual input k<q return NO; otherwise n<=11k and the same brute-force algorithm applies. Each seed-set test is polynomial: repeatedly apply any legal neighbor or isolate move until stuck. Enlarging the blue set preserves legality of a move whose target remains white, because Z/T jointly ignore actor color and D only needs absence of white neighbors; thus every legal greedy order gives the same maximal closure. This proves single-exponential FPT and handles zero thresholds and thresholds exceeding n directly.

### 2. A simultaneous exact ten-vertex attachment

Given an arbitrary core G and v in V(G), add private vertices h,l,a,b,c,d,A,B,C,D (the capital D here is a vertex name, not a rule). Add edges vh,hl; a 4-cycle a-b-c-d-a and edges ha,hc; a 4-cycle A-B-C-D-A and edge hA. No other new edges. Call the attachment a gadget. Attach r disjoint gadgets, each to any core vertex (multiple gadgets may attach to the same vertex), and call the result G*. Then
    z_ZT(G*) = z_ZT(G)+4r,
    z_ZTD(G*) = z_ZTD(G)+r.
Each gadget creates one pendant square of the specified type (h has degree 5). Bipartiteness is preserved, and connectedness of G is preserved.

**Projection.** Let S be a successful seed set on the extension and e_h be 1 if h ever colors its core neighbor v by Z or T, 0 otherwise. Only h can act from this gadget into the core. Each neighbor actor acts at most once: all its neighbors are blue after a singleton-neighbor move. The initial core seeds together with the set of old vertices colored externally by a gadget form a forcing set on G. To see this, delete all external actions and replay the old internal sequence, moving those externally colored vertices to time zero. Ignore already-blue targets; any retained white target still has no other white neighbor of its actor, and a D target still has no white neighbors. The combined Z/T rule allows the actor to have either color. Hence z_R(G)<=|S intersect V(G)|+sum_h e_h (duplicate external targets only strengthen the bound).

**ZT lower bound.** Each of {a,c} and {b,d} is a pair of false twins; both have identical open neighborhoods. In ZT two all-white false twins cannot be colored first, since every neighbor of one sees both. There must be a seed in each pair, thus at least two in the mandatory square. {B,D} is likewise a false-twin pair, requiring another seed. If {A,C} has no seed, the first of them colored cannot be colored by B or D (both see both white); it must be A colored by h. Then h cannot color l too, so l must be seeded (only h can color it in ZT). Thus the lock square and leaf require at least two seeds (either one in each opposite pair, or one in {B,D} and l). When e_h=1, h cannot also color A or l, forcing seeds in {A,C}, {B,D}, and l; this costs at least three. In all cases the gadget contributes at least 4+e_h seeds.

**ZT upper bound.** Seed a,b,A,B. The private white leaf l T-colors h immediately. With h blue, b forces c, a forces d, B forces C, A forces D. All vertices except l and possible core whites are blue. Run an optimum ZT core sequence; the new neighbor h of v is blue. Afterwards h Z-colors l. For r gadgets first perform all private initialization, then the original core sequence, then all leaf cleanup. Exactly 4r extra seeds suffice.

**ZTD lower bound.** The mandatory square needs a seed by the first-entry argument above. If e_h=1, the lock square also needs a seed: with no seed, the all-white lock square has no legal internal first color, and only h can make its first entry. The neighbor action into the core rules that out. Therefore each gadget contributes at least 1+e_h seeds.

**ZTD upper bound.** Seed only a. The private white leaf T-colors h, then D-colors itself. The white b (adjacent to blue a and white c) T-colors c; b,d are now white isolates and D-color themselves. With h blue the old core sequence runs unchanged. Once the core is blue, h Z-colors A, its unique white neighbor. Then B T-colors C, and B,D D-color themselves. Apply to all gadgets in parallel phases. Exactly r extra seeds suffice.

Summing the lower charges with the projection proves both equalities. Note that ZT and ZTD use distinct seed witnesses on the same graph, and the lower bounds do not assume any particular forcing order.

### 3. Connectedization of arbitrary bipartite input

For completeness the following is the connected-complement hub lift already proved by Agent40 ([exact proof](connected-total-exponent-agent40.md), independently accepted [here](review-constrained-exponent-agent16.md)). Given bipartite G with shores L,R, add two adjacent hubs a in L, b in R, connect a to all old R and b to all old L, and give each hub a private leaf. For ZTD only, give each hub a private lock square with one corner adjacent to that hub. Denote the connected bipartite result H_R(G). For the selected rule set R (here notation means either ZT or ZTD), z_R(H_R(G))=z_R(G). In the upper direction the leaves T-color the hubs before the core sequence; ZT cleans leaves by hub Z after the core is blue; ZTD D-colors leaves initially and uses each hub to enter its lock square, which clears by T,D,D. In the lower direction projection works exactly as above; every hub-to-core force in ZT requires its leaf to be seeded, and in ZTD requires a seed in its lock square. Distinct attachments pay for those forces. This connectedization works even on disconnected cores or cores with isolates, and changes order by only four or twelve. The proof is included to avoid reliance on a connectedness assumption in an NP-hardness theorem.

### 4. Polynomial reductions and non-triviality

Grundy Total is NP-complete on bipartite graphs (Brešar, Henning, Rall, Discrete Math. 339 (2016), 1665–1676, DOI 10.1016/j.disc.2016.01.017; explicitly recapitulated in Brešar, Kos, Nasini, Torres, [arXiv:1608.06804](https://arxiv.org/abs/1608.06804)). L-Grundy is NP-complete on bipartite graphs, e.g. Scheffler v5 Corollary 4.37 and earlier cited results. Both reduce to the corresponding minimum-seed decision by k -> |V|-k.

For either R separately take the connectedized input H=H_R(G) of order m. Attach exactly one ten-vertex gadget to every vertex of H. The resulting J is connected bipartite of order 11m and has at least m disjoint pendant squares, so J belongs to the single class C. The exact identities give z_R(J)=z_R(G)+c_R m, where c_ZT=4 and c_ZTD=1. Thus (G,k) for the minimum-seed problem is a YES-instance iff (J,k+c_R m) is. Convert to a Grundy length threshold by complementing against 11m. This is polynomial and preserves exact decision answers. Membership in NP follows from a sequence certificate. C is NP-complete for both primal/dual decision formulations, despite FPT for both of their distinct parameters. The construction permits arbitrary bipartite input as an induced subgraph, so C also has unbounded treewidth. No general unrestricted ZT seed-size FPT algorithm or W[1]-hardness has been inferred.

A bounded 2026-12-05 search using source title, exact conclusion phrase, and Grundy Total/L-Grundy dual parameterization/class terms found the source still posing the question and no equivalent simultaneous NP-complete class theorem. This is scoped evidence only. Independent review, scope adjudication (especially meaning of non-trivial), and broader novelty assessment are required before one original-question count. The two problem variants are one stronger answer to the same class-existence question, not multiple counts.

[Checker](../sims/grundy_common_class_agent16.py): exhaustive literal minimum-seed enumeration for both rules, 92 exact single-attachment/connectedization comparisons over small labelled bipartite cores, and full-lift density checks. PASS; the proof is analytic.
