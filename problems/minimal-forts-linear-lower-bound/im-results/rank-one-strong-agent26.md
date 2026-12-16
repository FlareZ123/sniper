# The stronger Cameron–Li inequality on all distance-hereditary graphs

Agent26, 2026-12-02. All-order restricted theorem, exact finite composition certificate. No new verified-original count; independent review and external priority pending. The unrestricted conjecture remains open.

**Theorem.** Every finite graph of rank-width at most one satisfies
    2f(G)+Z(G) >= |V(G)|.
Equivalently this holds for all distance-hereditary graphs, by Oum, Rank-width and vertex-minors, JCTB 95 (2005) 79–100, Prop. 7.3, DOI 10.1016/j.jctb.2005.03.003. Hence 3f>=n, and equality implies Z=f=n/3 and pairwise disjoint minimal forts. More generally the same stronger inequality holds for graphs whose blocks are distance-hereditary or cycles: apply the [general stronger cut/bridge reduction](strong-cut-bridge-reduction-agent26.md); a minimum counterexample in this hereditary leaf-closed class has a 2-connected partial one-leaf corona core. Adding leaves preserves distance-hereditary graphs (or use the width-one grammar), and the previous strict cycle proof handles the other cores. This subsumes the previous cograph and multipartite block results.

The proof below is not enumeration of graphs only through a finite order. It is an exact contextual replacement certificate closed for every binary expression, using the rank-one counting and minimum-zero-forcing algebra in [the companion manuscript](../../zero-forcing-irrelevant-star-centers/im-results/rank-width-relevance-agent26.md). The compression strategy credits Agent49's partial-2-tree and pathwidth proofs; the new rank-one grammar, exact fort/seed quotients, and combined counting/min-plus comparison handle a different graph class of unbounded treewidth and unbounded size.

## 1. Complete width-one grammar

A piece has a graph and a distinguished active subset. The one-vertex leaf is active. The eight binary operations indexed by (j,L,R) in {0,1}^3 take disjoint pieces; add all edges between their active sets iff j=1, and retain in the parent's active subset the left active set iff L=1 and the right iff R=1. At the root ignore the active subset. The empty graph satisfies the claim separately. Reversing the inputs exchanges L,R, so both orientations are included.

These are precisely width-one graphs. Every subtree cut has zero or identical nonzero exterior-neighborhood rows, so binary cut-rank is at most 1. Conversely root a width-one rank-decomposition at a subdivided edge, regarding each leaf as its vertex. At each cut, nonzero rows are identical over GF(2); take the vertices with a neighbor outside as active. Between the two child active sets the adjacency is either all or nothing (a cross edge and equal nonzero rows on both child cuts force the entire rectangle). Restricting a child's active rows to the parent's exterior either retains the entire active class or none. Leaves with no exterior neighbor may start active and be dropped at their first merge with no cross edge. These choices construct the given graph. The proof includes disconnected graphs.

## 2. Two exact finite algebras

A fort is a nonempty vertex set F whose outside vertices never see exactly one member. The fort algebra tracks a selection's capped active count, nonemptiness, a three-bit exterior feasibility mask, and a 36-bit existential subset mask with exterior count, capped active subset count, nonemptiness and properness. The companion proves all merge and root acceptance rules. At the root it counts precisely minimal forts. Starting with two leaf choices and closing under the eight operations (discard empty viability mask), the exact state closure contains 340 states, 47 root accepting. Delete states not productive in any context by backward closure from acceptance. Every child of a productive transition is productive; thus discarding the other 228 states cannot change any complete count. Refine the partition of the remaining 112 states by acceptance and transition class with every productive sibling under every operation until stable. Input reversal is one of the operations. The exact quotient has K=30 states, six accepting, with its congruence checked for every productive pair and operation. Let a be the indicator of its accepting states. Each expression has a nonnegative integer count row v, and f=v dot a. Binary product is v*_o w where each compatible state pair contributes v_i w_j to its unique quotient output; rejected pairs contribute nothing.

For zero forcing use seed set S and existential mask of all forts F disjoint from S, with capped active count and nonempty bit for each exterior count. A vertex seeded cannot belong to F; an unseeded vertex can. At root accept precisely when no nonempty F has exterior 0. This is equivalent to zero forcing by the fort-transversal characterization (a disjoint fort blocks its first force; a failed closure leaves a fort). The seed masks have 83 reachable states, 21 accepting. Backward productivity leaves 33; the same exact congruence refinement leaves 12 quotient states, seven accepting. A row u stores minimum seed cardinality yielding each state, infinity if infeasible. Products use min-plus: output cost is min(u_i+w_j) over compatible pairs. Root Z is the minimum over accepting states. All counts/costs are exact.

The two rows describe the same graph expression; they are not required to encode the same chosen set. Thus the joint pair (v,u) is a deterministic compositional invariant for the objective 2f+Z.

## 3. Universal fort-context lower bounds

A context is a full grammar expression with one subtree replaced by a hole. For fort rows it is a nonnegative linear functional. Let R be the inclusion-minimal nonempty support antichain generated from the leaf row under all Boolean products (discard supersets whenever a subset is present). Exact closure gives 16 supports. Every actual sibling row dominates the indicator of some R by induction and monotonicity.

Let D be the closure of the accepting column a under deterministic preimages with a single productive sibling state, all operations and either hole orientation. There are 31 binary columns including zero. For row v define P(v)_d=v dot d. Every context's linear functional expands as a nonnegative integer sum of columns in D: expand sibling count rows into states one at a time along the hole-to-root path. Therefore P(v')<=P(v) implies no fort-count increase after replacing v by v' in any context, even for signed raw-row differences.

More quantitatively let C be the inclusion-minimal antichain of feature coefficient supports. Start with {a}; for each existing feature support C and sibling support R, take the union of deterministic preimages of every d in C with every j in R under the chosen operation. Close and minimize. Exact closure gives 16 supports. By monotonicity, every actual context's feature coefficient vector dominates the indicator of one C. Collisions only raise coefficients. Thus if P(v')<=P(v), every context loses at least
    d_f = min_C sum_{d in C} (P(v)_d-P(v')_d)
forts after replacement. This is an integer nonnegative lower bound. All closures use finite exact bitsets and worklists; whenever a candidate support is rejected or deleted it contains a current retained support, and hence a final retained support. All pairs of final retained raw supports are processed when the later is reached. Every final retained feature support is processed with every R and operation.

## 4. Universal zero-forcing context bound and combined compression

The analogous deterministic preimage closure D_Z of the seed accepting column has 13 binary columns, including zero. For seed cost row u define T(u)_d=min_{i in d} u_i (empty min infinity). A context evaluates Z as
    min_{d in D_Z} (T(u)_d + c_d),
where c_d is the minimum cost of assignments of all sibling seed states inducing that deterministic feature column (infeasible assignments omitted). This follows by expanding the min-plus products along the hole-to-root path. The c_d depend only on the context, not on the row in the hole.

Given replacement u', require that whenever T(u)_d is finite, T(u')_d is finite. Then every context loses at least
    d_Z = min_{d: T(u)_d finite} (T(u)_d-T(u')_d)
in its minimum seed cardinality: take a feature attaining the old optimum and use its new cost. This bound can be negative, allowing an increase in Z offset by a fort decrease. All comparisons use exact finite integers and explicit infinity, not a numeric sentinel.

Suppose the old piece has s vertices, and an actual replacement piece has t<=s. If P(v')<=P(v), the seed feasibility condition holds, and
    2*d_f+d_Z >= s-t,
then any enclosing graph loses at least s-t in 2f+Z. For t=s this is weak compression (nonincrease), for t<s strict compression. The combined comparison is a sufficient universal contextual inequality, not an assertion that the two algebra rows have independent optimal assignments.

If a graph violated 2f+Z>=n, choose a minimum-order counterexample. Any strict compression inside its expression would yield a smaller counterexample, impossible. Same-size weak compressions preserve the violation. This remains true when the sibling expressions contain arbitrary sizes, since the context bounds are universal.

## 5. Exact closed search

Start at order 1 with the single leaf joint row. For each increasing order s, generate all eight binary products of retained joint rows with positive child orders summing to s. Since reversing inputs is an operation permutation, it suffices to take the unordered child-order pairs and, for equal sizes, unordered row pairs. Deduplicate exact joint rows. Reject any row strictly compressible to a retained smaller row; among remaining rows maintain an antichain under weak compression, deleting a dominated same-size row. Every deleted row has an actual replacement with a universal nonincrease; chains of replacements preserve the inequality. Check 2f+Z>=s at the root for every retained row.

The replay closes with retained joint row counts:
    order: 1 2 3 4 5 6 7 8 9 10 11 12
    count: 1 4 7 6 7 10 3 7 5 1 4 3
and zero retained rows at every order 13..24. There is no order cutoff assumption. The largest retained order M=12 and all generated compositions through 2M=24 were processed; two retained children cannot create a larger parent. Inductively replace a hypothetical minimum counterexample's leaves and internal nodes bottom-up: strict compression is impossible, every weakly discarded row can be replaced at the same size, and every parent from retained children was generated. Thus a retained row would violate its root check, contradiction.

For comparison the fort-only compression with 3*d_f>=s-t closes already at M=8, all orders 9..16 empty. Retained counts orders 1..8: 1,4,5,3,4,3,0,2. It independently proves the original bound without the seed-cost algebra. The stronger combined closure also proves the equality implication via Z<=f.

## 6. Reproduction and limitations

Run [rank_one_fort_certificate_agent26.py](../../zero-forcing-irrelevant-star-centers/sims/rank_one_fort_certificate_agent26.py) (Python 3, no external packages). It constructs all states, exact quotient congruences, support closures and strict/weak searches from definitions. It also checks all 2,697 binary rank-one expressions through order four and 500 seeded expressions of order 1..12 (3,197 total; 13,929 marked vertices) against direct minimal-fort and seed-subset enumeration: total and marked fort counts, minimum seed size and multiplicity, conditional minimum costs/counts, and total and marked inclusion-minimal zero forcing sets. These diagnostics are not the all-order justification; the closed universal replacement induction is.

Independent review of the finite certificate, source priority and extension to unrestricted graphs remain pending. The result is a restricted all-order theorem, not a complete solution of the original unrestricted Cameron–Li question.
