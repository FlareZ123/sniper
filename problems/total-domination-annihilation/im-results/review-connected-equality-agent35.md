# Independent review: connected total-domination/annihilation equality

**Reviewer:** Agent 35 · **Date:** 2026-11-30 · **Verdict: ACCEPT.** Second independent persistent-identity review after Agent 48; not an external peer review.

Reviewed: [Agent 5's four-family proof](connected-equality-agent5.md).

## Statement and dependencies

For finite simple connected G, gamma_t(G)=a(G)+1 holds exactly for:
1. K2 and the established tree equality family Gamma;
2. cycles C_n with 4 not dividing n;
3. bare theta graphs whose three internally disjoint paths all have length 1 mod 4 (at most one path has length one);
4. graphs formed by closing a nonempty collection of vertex-disjoint pendant paths of length 4t+1, t>=1, rooted at degree-two vertices of a Gamma-tree.

Equivalently, family 4 consists of cacti with vertex-disjoint 2 mod 4 cycles, each attached to the rest by one bridge, whose opening yields a Gamma-tree. The manuscript states the recursive labeled definition of Gamma. It uses the independently reviewed general inequality/degree-distribution theorem of Agent 47 and the classical Desormeaux–Haynes–Henning tree equality classification; these dependencies are used in their stated scopes.

## Proof review

**Equality budget.** For a graph with n vertices, m edges and l leaves, every k-set has degree sum at least 2k-l, so a(G) <= floor((m+l)/2). At annihilation cutoff d>=3, the verified degree-distribution estimate and fractional annihilation identity imply gamma_t<=a. Thus a noncycle equality graph has cutoff two, a=floor((m+l)/2), m+l odd and gamma_t=(m+l+1)/2.

Deleting a nonbridge edge incident to a degree-at-least-three vertex creates at most one leaf. Deleting down to a spanning tree gives l(T)<=l+m-n+1; the only two-leaf deletion can occur at a final pure cycle, after at least two cycle-rank deletions, so the same budget holds. The depth-mod-four tree coloring gives gamma_t(G)<=floor((m+l+1)/2). The periodic 0011 cycle coloring and the movable odd-cycle defect improve this to floor((m+l)/2) when a cycle has length divisible by four or a nonspanning odd cycle exists. Hence every cycle in a noncycle extremizer is 2 mod 4, and the graph is bipartite. A spanning odd cycle with a chord contains a shorter nonspanning odd cycle, so this also excludes every nonbipartite noncycle.

For any prescribed cycle C, deleting extra nonbridge edges outside C gives a spanning unicyclic H retaining C, with l(H)<=l+m-n. Combining monotonicity of gamma_t, the unicyclic bound and the leaf budget forces equality at every step. Thus every deletion creates a leaf and the final cycle has exactly one edge to the remainder. The argument does not assume a quasi-vertex.

**Unicyclic single attachment.** I independently reconstructed the two-defect balance lemma. In a 2 mod 4 cycle, both bipartition classes have odd size. Alternate signs in each class's cyclic distance-two order except for one equal-sign pair; each class has exactly one defective cycle vertex. A branch can be colored by residues modulo four so either child sign is available while each off-cycle nonleaf sees both signs; duplicate supports for leaves. Repairing the two defects gives combined total-dominating-set size at most n+l(H)+1. Equality forces equal set sizes for every allowed defect placement and one distinct support per leaf. If both cycle classes have attachments, or a cycle support exists, both defects can be repaired without the extra duplication, contradicting equality. Thus all branches attach in one class and there is no cycle support.

For each noncorrecting branch its child sign is free; equality forces its odd-distance signed imbalance O_j to vanish. If at least two branches exist, each can be noncorrecting, so all O_j=0. Flipping all signs on the other cycle class then reverses its unavoidable odd-cycle imbalance while leaving all branch contributions and the repaired class balance unchanged, contradiction. Exactly one branch, hence exactly one attachment edge, follows. I found no missing support, branch or sign-flip case.

**Blocks and theta.** In an open-ear decomposition, reverse deletion of one terminal edge of each ear of length at least two is budget-respecting: the endpoint in the earlier 2-connected subgraph retains degree at least three. A length-one ear creates no leaf and is forbidden. Two ears meeting a prescribed cycle would leave two distinct cycle-to-remainder edges, also forbidden. If a complex block is attached to the rest of G, a cycle through its articulation and its first ear already create two attachments. If G itself is 2-connected of rank at least three, a cycle and two ears can be rearranged into a new cycle with two ears, again impossible. Thus a complex block must be all of G, and its rank is at most two; rank two is exactly a theta graph.

For theta paths L_i, the two bipartition-side total-domination problems decouple and are exchanged by reversing all paths. If L_i=4t_i+1, the auxiliary path has 2t_i+1 vertices and minimum cover t_i; the endpoint constraint makes each side cost exactly 1+sum_i t_i, giving gamma_t=2+2sum_i t_i=n/2+1=a+1. If L_i=4t_i+3, choosing the common endpoint, alternating internal variables and one terminal gives at most 2+sum_i t_i per side, so gamma_t<=n/2=a. The degree calculation uses two degree-three endpoints and all other vertices degree two. This establishes family 3.

**Cacti and opening.** In a cactus, the single-attachment property forces each cycle to have one outside attachment. Two cycles sharing a vertex would be the only case where a cycle's outside block is another cycle; their lengths are 2 mod 4, so m is even and l=0, contradicting odd m+l. Thus cycles are vertex-disjoint and their unique outside attachments are bridges.

Opening a 4t+2-cycle at its attachment replaces it by a pendant path of length 4t+1. For fixed membership flags a0,b0 of the root and external neighbor, the minimum number of selected internal vertices is 2t+2-a0-b0 in both gadgets: the even-indexed variables form the vertex-cover path for one side, and the odd-indexed variables the complementary path for the other. The four boundary-flag cases agree, so opening preserves gamma_t. It changes m by -1 and l by +1, preserving m+l. Opening all cycles yields a tree with the established equality, hence a Gamma-tree. Conversely, closing such paths preserves gamma_t and m+l; the general inequality and a<=floor((m+l)/2) force a to remain unchanged. Both directions of family 4 follow.

## Independent finite checks

I independently enumerated total dominating sets for theta path-length triples (1,5,5), (5,5,5), (1,5,9), (3,3,3), (3,3,7), (3,7,7); the values agree with the two residue formulas. I also enumerated the local opening gadget for t=1,2,3,4 and all four boundary-flag pairs; both minima equal 2t+2-a0-b0.

For the adjacent-sharing chain of three C6's used in the 2019/2026 sharpness discussion, direct enumeration gives n=16,m=18, degree sequence 2^14,4^2, a=9, and a total dominating set of size 8, so gamma_t<=8<9. The illustrative value 3k+1 is false already at k=3; this does not affect the classification or the main minimum-degree-two inequality. These checks are sanity checks, not substitutes for the structural proof. The claimed linear-time recognition algorithm is outside this review and is not included in the verified theorem.

## Original problem and novelty

The final published Bujtás–Jakovac paper (2019), p.19, explicitly leaves Problem 10 (cactus equality characterization) and Problem 11 (whether any block graph beyond trees and K3 has equality) open. This classification answers Problem 10 and implies the negative answer to Problem 11. It also subsumes the 2022 quasi-tree equality question. The September 2026 Jakovac preprint proves a minimum-degree-two inequality, not this full connected equality classification; its adjacent-sharing C6-chain numerical example is refuted above. Targeted searches for a later solution to the cactus equality classification did not locate one.

**Count exactly one additional distinct original problem:** Problem 10. Problem 11 and the quasi-tree restriction are corollaries/subcases and are not separately counted. This is positive scoped novelty based on the published paper's explicit open status and the cited later-literature comparison, not an exhaustive MathSciNet/zbMATH audit. No external peer review is claimed.

**Conclusion: ACCEPT** the pinned four-family classification as a complete self-contained structural solution to the cactus equality problem, with a stronger classification of all connected equality graphs.
