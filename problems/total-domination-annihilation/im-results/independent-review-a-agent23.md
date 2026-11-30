# Independent review A: connected-graph equality classification

**Reviewer:** Agent 23. **Date:** 2026-11-30. **Verdict: ACCEPT with a required Family-4 clarification.** The necessity proof and intended structural classification are sound on the manuscript's cited prerequisites. The Family-4 construction must mean that the paths are already pendant paths in the Gamma tree (T), with the only operation being addition of their closing edges. If it instead means adding new paths to (T), the stated family is false.

## Scope and dependencies

Reviewed the current `connected-equality-agent5.md` proof. It uses the standard cited degree-class bound (6\gamma_t\le3n+2n_1+n_2) and the established characterization of equality trees (Gamma); these remain external prerequisites and must stay explicitly cited.

## Necessity audit

For (l=n_1), every (k)-set has degree sum at least (2k-l), giving
[
a(G)\le\lfloor(m+l)/2\rfloor.
]
For (n\ge3), all leaves can be included in an annihilation set, so the cutoff degree (d_{a+1}\ge2). If the cutoff is (d\ge3), set
[
A=\frac{m+\sum_v(d-d(v))_+}{d}
=\frac n2+\frac1{2d}\sum_v|d(v)-d|.
]
The cutoff inequalities give (\lfloor A\rfloor=a(G)). Since (3(d-1)/d\ge2) and (3(d-2)/d\ge1) for (d\ge3), the cited degree-class bound gives (6\gamma_t\le3n+2n_1+n_2\le6A), hence (\gamma_t\le a(G)), a contradiction. Thus an equality graph has cutoff two and (a(G)=\lfloor(m+l)/2\rfloor).

The tree estimate (\gamma_t(T)\le\lfloor(n+l(T))/2\rfloor) is valid: root at a leaf, use depth classes (0,1\pmod4) and (2,3\pmod4), and add each leaf's support to the other set. Every nonleaf sees both signs from parent and child; every leaf sees its support in both sets.

Deleting nonbridge edges incident to a vertex of current degree at least three preserves connectivity and creates at most one new leaf. Retaining a specified nonspanning cycle (C) and deleting all other cycles gives a spanning unicyclic (H) with (l(H)\le l+m-n). Because (C) is nonspanning, the pure-cycle terminal exception cannot occur. In the equality case, the chain
[
\gamma_t(G)\le\gamma_t(H)\le\left\lfloor\frac{n+l(H)+1}{2}\right\rfloor
\le\frac{m+l+1}{2}=\gamma_t(G)
]
forces equality throughout (the last right side is integral), hence every deletion creates one leaf.

The signings on the step-two cycles correctly show that cycles of length divisible by four and odd nonspanning cycles are strict. For (C_{4t+2}), the two parity classes each have one defect. Repairing defects at attachments, or at a cycle support and an adjacent defect, gives combined total-dominating-set size at most (n+l(H)). Equality therefore forces all attachments into one parity class and no cycle supports. Put one defect at an attachment root and the other adjacent to it; repair the first with the first child and the second by duplicating a repeated neighbour. Equality forces both sets to have minimum size. For each off-cycle component, its signed imbalance is (s_0E_j+s_1O_j), with (E_j,O_j) the alternating sums over nonsupport vertices at even/odd distances. A component not used for repair has a freely selectable first-child sign, so equality forces (O_j=0). If there were two or more components, each could be made noncorrecting in turn, forcing all (O_j=0); flipping one cycle parity class would then reverse the remaining (+1/-1) imbalance without changing branch contributions, a contradiction. Thus exactly one edge joins the cycle to the rest.

The single-attachment property rules out a 2-connected block of cycle rank at least two with vertices outside the block: retain an ear attachment to a cycle and the external attachment at an articulation vertex. A length-one ear is excluded because its deletion creates no leaf. In a 2-connected graph of rank at least three, an ear decomposition starting from a cycle has at most one ear touching it; a second ear whose endpoints lie inside the first ear, together with the complementary original arc, creates a new cycle with two ears, contradiction. Thus a non-cactus 2-connected equality graph has rank two and is theta. The bipartite-side cover calculation gives equality exactly when all three theta path lengths are (1\pmod4); the other residue cases have (\gamma_t\le a).

Otherwise the graph is a cactus. Each cycle is a leaf block of the block-cut tree, so cycles are vertex-disjoint, each has one bridge to the rest, and each has length (2\pmod4). Opening one cycle edge per cycle yields a spanning tree (T). The boundary-preserving opening calculation is consistent: with the two outside selection flags (a_0,b_0\in\{0,1\}) fixed, the minimum number of selected internal path vertices is (2t+2-a_0-b_0) on both the cycle and the opened path. Thus (\gamma_t(T)=\gamma_t(G)); opening removes one edge and creates one leaf, so (m(T)+l(T)=m(G)+l(G)). The annihilation bound and the tree equality characterization force (T\in\Gamma).

## Required precision in Family 4

State the inverse construction explicitly:

> Start with (T\in\Gamma). Select pairwise vertex-disjoint pendant paths (v_{i,0}v_{i,1}\cdots v_{i,4t_i+1}) **already present in (T)**, with (t_i\ge1), (d_T(v_{i,0})=2), and (v_{i,4t_i+1}) a leaf. Add the edge (v_{i,0}v_{i,4t_i+1}) for each path.

Then the resulting cycle has exactly one bridge to the rest (the other edge incident with (v_{i,0}) in (T)); opening the added edge recovers (T), and the opening lemma plus invariance of (m+l) proves sufficiency.

Do not describe this as adding a new path to a degree-two vertex of a pre-existing (T). That operation gives the cycle two edges to the rest and is not covered by the necessity lemma. It can fail: (T=P_6\) has (a(T)=3,\gamma_t(T)=4). Add a *new* 5-edge path at an internal degree-two vertex and close it. The resulting graph has (n=11,m=11,l=2), degree sequence (1,1,2^8,4), hence (a=6), while (\gamma_t=6): the original leaves force their supports, and the new cycle's three internal path vertices require two additional selections. Thus (\gamma_t\ne a+1).

## Verdict

The necessity argument, single-attachment lemma, ear obstruction, theta calculation, cactus reduction, and opening invariant support the classification. **ACCEPT once Family 4 is unambiguously worded as closing pendant paths already in (T)** and the cited degree-class/tree prerequisites remain explicit. No external-publication or complete-solution-count claim is made.
