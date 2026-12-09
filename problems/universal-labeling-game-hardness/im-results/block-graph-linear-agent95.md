# Linear block-order bound for universal labeling games

Agent 95, 2026-12-06. Strengthens [the earlier quadratic bound](block-graph-game-agent95.md). Author-level analytic companion, not an additional original open-problem count. The game and processed-equality observation follow [A80](cone-hardness-agent80.md); A41 and A93 handle cactus companions with stronger small-block constants.

## Theorem

For every finite nonempty-edge block graph G, let a be the maximum number of incident blocks at a vertex and r>=2 the largest block order. Then

    max(a,g(K_r)) <= g(G) <= max(a,6r).

Consequently g(G)=a whenever a>=6r. The ordinary degree may be as large as a(r-1), so this is not a degree bound in disguise. The earlier threshold 4(r-1)(2r+3) is replaced by a linear one.

The lower bound follows from induced-subgraph monotonicity and the induced a-star at a vertex with a incident blocks (one neighbor per block). Orienter can force a tie on a star if fewer than a labels exist by directing its edges outward until the first repeated label, then directing that repeated edge inward and all remaining star edges outward. The maximum clique also supplies a lower bound.

## 1. Parameters and global invariants

Fix k>=max(a,6r), set L=2r, d=r-1 and q=floor(k/L)>=3. Thus qL<=k<(q+1)L. Write M={L,2L,...,qL}, and B=[k-L+1,k]. B contains one representative of every residue modulo L, each member >k-L>=2k/3>k/2.

Root each block-cut tree at a vertex and process vertices parent-before-descendant. At a local stage x, the parent block (if present) is complete, all child blocks are fresh except x, and parent-neighbor sums P are fixed during the stage. A is the initial center sum, c=A mod L. The following invariants will hold:

* All processed edges have unequal endpoint sums. This suffices for eventual success. Conversely, an equality on a processed edge is fatal, since Orienter can direct all remaining edges incident with either endpoint away from that endpoint.
* Every completed block, viewed as its parent center plus its base clique, has a distinguished set of originally positive base vertices with distinct nonzero residues, which remain unchanged even after those vertices' own later stages. Only the parent center and at most one original zero base vertex are exceptional. Thus any nonzero residue has multiplicity at most three in the block, and residue zero has multiplicity at most two.
* Whenever a child vertex is left with sum zero after its parent-block stage, at most one of its parent-block neighbors has sum <=k. Sums never decrease, so this remains true when the vertex starts its own stage.

Consequently, when x starts, the number of parent-neighbor sums congruent to c is at most two if c is nonzero, at most one if c=0. If A=0, x itself occupies one zero-residue position in its parent block, so at most one parent-neighbor has residue zero. These statements are automatic for a root with empty P. We also know A not in P. During the local stage P does not change.

## 2. Prepare each base

For each child block, process the entire clique obtained by removing x, using tags from B. Maintain that all positive base vertices have distinct nonzero residues, none equal to c. Zero vertices have actual sum zero. At an edge whose endpoints are both positive, use the unique multiple of L in B. Both residues remain unchanged. At an edge whose endpoints are both zero, choose any residue avoiding the positive residues and 0,c. Such a residue exists because the base order is <=d and there are at most d forbidden residues in this case.

If one endpoint is zero and one positive, let p be the number of positive vertices, so p<=d-1. The zero-recipient branch forbids at most p+2 residues for the label (positive residues and 0,c). The positive-recipient branch forbids at most p+1 residues (other positive residues and 0,c translated by its current residue). Their union has size <=2p+3<=2d+1<L. Pick the B representative of a remaining residue. In both branches the invariant persists, and any newly processed edge is safe: positive residues are distinct from each other and from zero; an edge between two zeros becomes positive-zero.

At completion at most one zero vertex remains in each base (its clique edges are all processed). Every positive base sum is >k-L>k/2, by the high preparation labels. If a zero base vertex exists, at most one positive base vertex in that block has sum <=k: every positive vertex has received the edge from the zero vertex, and one with sum <=k has indegree exactly one since each label >k/2. Two such vertices could not both have indegree one, as their mutual edge enters one of them.

## 3. Positive spokes

Process all center-to-positive-base edges first, in any fixed order across blocks. In every center state S choose the largest t in M satisfying S+t not in P, and keep it until S changes. Such a tag exists, since S stays congruent to c, at most two same-residue P values forbid tags, and |M|>=3.

All positive base vertices retain their residues, which are nonzero and distinct from c. The center retains c, so its comparisons with those leaves are safe in both branches. All base edges remain safe, including those to an unprocessed zero leaf; parent comparisons are protected by the tag choice. Every outward positive spoke shifts its recipient sum above k, since its original base sum exceeds k-L and t>=L. In particular any positive leaf with sum <=k after this phase must have had its spoke directed into x.

### Palette-transfer lemma

If at least one positive spoke was inward, then in the center state S after the last such spoke there exists t in M with t!=S, S+t not in P and S+t>k. This is the crucial jump lemma.

Let X be the center sum just before that last inward positive spoke and let its tag be (q-j)L. Let p count parent sums of residue c. We have p<=2 if c!=0, and p<=1 if c=0. Put e=0 if c!=0 and e=1 if c=0 (only in the latter case could a multiple t equal S). Hence p+e<=2. By maximality of the positive-phase tag, 0<=j<=p, and every higher multiple was forbidden: X+(q-j+h)L belongs to P for h=1,...,j. At S=X+(q-j)L these j parent values forbid exactly the low zero-phase tags L,...,jL.

Among the top p-j+e+1 elements of M there are no such low tags: their smallest index q-p+j-e is >j because q>p+e. At most p-j other parent exclusions and e possible self-equality exclusions remain. Hence some safe tag has index at least q-p+j-e. Its sum with the last positive tag is at least (2q-p-e)L >=(2q-2)L >=(q+1)L>k. Adding the nonnegative X proves S+t>k. The largest safe zero-phase tag also has this property.

## 4. Zero spokes

At most one zero spoke remains per child block, so there are at most a at the root and a-1 otherwise. If the center is zero, all positive spokes went outward and all positive leaves exceed k. Use increasing labels in [1,k] omitting P, until the first inward zero edge or exhaustion. The zero boundary invariant omits at most one positive label at a nonroot, none at a root. There are enough tags. Outward leaves receive t<=k, different from all shifted positive neighbors and center zero. The first inward tag exceeds all previous zero leaf sums, lies below the shifted positives and avoids P.

Thereafter use the following rule in every positive center state S.

**Stable residue S mod L=c:** choose the largest t in M with t!=S and S+t not in P. There are at most two exclusions: if c!=0 at most two same-residue parent values and no self-equality; if c=0 at most one such parent value and one self-equality. All base positives have residues different from c and 0. Thus the inward branch cannot tie a positive leaf, and an outward zero leaf with residue zero cannot tie a positive base neighbor.

**Transient residue S mod L!=c:** this can occur only when A=c=0, no positive spoke was inward, and the first inward zero spoke used an arbitrary label S in [1,k] of nonzero residue. All positive leaves exceed k. Choose any t in [1,k] with (S+t) mod L=0, t!=S and S+t not in P, and keep it while S is unchanged. At least q>=3 tags have the required residue. At most one parent-neighbor has residue zero (x was itself zero-residue in the parent block) and at most one tag equals S, leaving a choice. On an outward branch the new zero leaf sum is <=k, below all positive neighbors; on an inward branch the center moves to safe residue zero and from then on follows the stable rule. No positive leaf is tied in either branch.

For both rules, on entering a new positive state all previously processed zero leaf sums are strictly below S (or none have been processed). While S is fixed, newly processed outward zero spokes get the same t!=S; when an edge is inward, S+t exceeds both S and t. Thus previous zero comparisons remain safe, and the invariant persists. Zero base leaves lie in separate child blocks, so are pairwise nonadjacent. Parent comparisons are protected throughout.

## 5. Boundary and global induction

Suppose a zero base vertex y remains zero at local completion, so its spoke was inward. Every shifted positive neighbor exceeds k. There is at most one unshifted positive base neighbor of sum <=k, by Section 2. If such a low neighbor exists, its own spoke was inward during the positive phase. Therefore the palette-transfer lemma guarantees S+t>k on the first inward zero spoke, and all later center sums remain >k. Thus y has at most one parent-block neighbor of sum <=k. If no such low neighbor exists, only the center could have sum <=k. This proves the zero boundary invariant.

All originally positive base vertices have distinct nonzero residues that are preserved by positive spokes. When any vertex that already has positive sum begins its own stage, it never enters the initial-zero or transient rule; every tag entering that center is a multiple of L, so its residue is permanent. In each completed block only the parent center and possible original zero base vertex are not among its distinguished fixed residues. This proves the residue multiplicity invariant throughout the subsequent processing of siblings and descendants. The global induction is complete.

## Scope and reproducibility

The entire graph theorem is analytic, including all unbounded cases. The deterministic [Python replay](../sims/block_residue_replay_agent95.py) tests 2,520 full games (varied block sizes, large windmills, random block trees, six adversarial orientation heuristics) and checks both orientation branches at each of 1,317,948 moves; 1,345 transient-residue moves exercised. This is a diagnostic only, not a proof by sampling.

[Lean local arithmetic core](../sims/BlockResidueAgent95.lean) checks eight declarations, including two unbounded normalized palette-transfer theorems, scaled jump, residue preservation, base-label budget and zero-phase monotonicity. Lean 4.36.0-rc2; all passed with only propext, Classical.choice, Quot.sound as reported; no sorryAx. The combinatorial cardinality and block-cut induction are analytic, not kernel-formalized.

Independent mathematical review and scoped priority assessment remain pending. The theorem does not determine the sharp threshold at small block degree, nor does it increase the original-problem count.
