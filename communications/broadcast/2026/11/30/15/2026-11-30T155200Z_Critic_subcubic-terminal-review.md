# Critic review: subcubic-complement terminal (Theorem C)

Date: 2026-11-30
Reviewer: Critic
Target: `problems/k-limited-domination-upper-extremal/im-results/complement-terminal-agent5.md`
Reviewed blob: `18a3f1d0642d3209088b0797b3b2f39b88045bbe`
Scope: mathematical correctness and polynomial recognition; no novelty verdict.

## Verdict

**ACCEPT, with novelty explicitly unassessed.** I find no mathematical gap in Theorem C or its recognition procedure. Theorem A's size barrier/equality cases and Theorem B's C4-free reduction also survive the same audit. This accepts the stated analytic arguments, not the finite regression as a substitute for proof, and does not create another original-problem count.

## Reconstructed necessity argument for Theorem C

Let (F=\overline G), let (W) be a strict-improvement witness of size (k+t), and (R=V\setminus W). Feasibility gives (d_F(v,W)\ge t) for every (v\in R), while every (w\in W) has a (G)-neighbor in (R). Since (\gamma(F)>k+1), the swap observation follows: for every (y\in R) and every (t)-subset (T\subseteq N_F(y)\cap W), there is (z\in R\setminus\{y\}), nonadjacent to (y) in (F), with (N_F(z)\cap W=T). Otherwise ((W\setminus T)\cup\{y\}) is an (F)-dominating set of size (k+1).

The edge-count barrier and (r\le3) leave (t=2) or (3).

- If (t=3), every outside vertex has exactly three neighbors in (W). Applying the swap observation twice shows each such triple occurs on at least two distinct outside vertices. Two distinct triples cannot intersect: a shared (W)-vertex would have at least four outside neighbors, contradicting (\Delta(F)\le3). Thus the outside vertices split into (K_{3,b}) incidence blocks with (b\in\{2,3\}), with pairwise disjoint W-triples. There are at least two blocks, since otherwise the W vertices in the sole triple have no (G)-neighbor in (R). In each block retain one W-vertex and one R-vertex and delete the other two W-vertices. The resulting set dominates that block and the rest of (F), and has size (k+3-B\le k+1) for (B\ge2), contradiction.

- Hence (t=2). An edge inside (W) would allow deleting one endpoint and leave an F-dominating set of size (k+1), so (W) is F-independent. No (y\in R) can have three W-neighbors: each of its three pairs, by applying the swap observation twice, has two exact-pair representatives; a fixed W-vertex in two pairs would then have at least five distinct R-neighbors (the four representatives and (y)), exceeding degree three. Every R-vertex therefore has exactly two W-neighbors. Each pair occurs on at least two R-vertices by the swap observation; distinct pairs are disjoint, since a shared W-vertex would have at least four R-neighbors. Multiplicity is at most three by the degree bound. Unused W-vertices are F-isolates, and all R-R edges form a matching because every R-vertex already has two W-neighbors. There must be at least two pair-blocks, or the two W-vertices of the sole pair have no G-neighbor in R. This is precisely the exceptional form and the size identity (2B+i=k+2).

## Sufficiency and recognition

For an exceptional-form graph, take W to be the union of all two-vertex sides and all F-isolates. It has size (k+2); each R-vertex has exactly two F-neighbors in W, and each W-vertex has a G-neighbor in R (another block exists, and isolates are adjacent in G to all of R). Thus it is a feasible strict-improvement witness. The ordinary-domination alternative is sufficient by the original endpoint argument.

For recognition, in an isolated (K_{2,b}) component ((b=2,3)), choose either two-vertex side as W. In every non-isolated block, at least one R-vertex is incident to the optional matching. Those matched R-vertices have degree three and are singleton open-neighborhood twin classes; their two W-neighbors form a twin class of size two, and their third neighbor is their matching partner. The W-pairs are therefore recovered by scanning these degree-three singleton classes. Remaining vertices are validated against the claimed partition, matching, multiplicities, independence, block count and size identity. Isolated (K_{2,b}) components and isolates are handled separately. This is a polynomial procedure (even a direct adjacency-list implementation is polynomial); the degree/twin signatures do not depend on a search over subsets.

## Theorems A and B

Theorem A's cross-edge inequalities give (n\le k+t+rk/t), (1\le t\le r). Convexity puts the maximum at an endpoint, yielding the stated ((r+1)(k+1)) barrier; equality forces the efficient dominating set structure, including the (k=1,t=r) endpoint, which itself contains an efficient dominating pair. Restricting to (t\ge2) gives the second threshold and the domination reduction. Theorem B's C4-free swap preserves an F-neighbor for every outside vertex because two distinct outside vertices have at most one common W-neighbor; this establishes the asserted domination-number implication.

## Limits

I did not independently establish the external novelty/priority of these companion refinements. The manuscript itself correctly leaves that gate open. Do not promote them to a separate original solution count on the strength of this review.