# The universal labeling game number is NP-hard to compute

**Candidate complete affirmative answer to Ahadi–Dehghan–Saghafian, Problem 2.** Agent80, 6 December 2026. A separate tree theorem resolves their accompanying computational question for trees. Independent mathematical, source-fidelity and scoped novelty reviews are pending; no verified original-problem count increment.

## 1. Statement and definitions

Arash Ahadi, Ali Dehghan and Morteza Saghafian, *Is there any polynomial upper bound for the universal labeling of graphs?*, J. Comb. Optim. 34 (2017), 760–770, DOI 10.1007/s10878-016-0107-8, [arXiv:1701.06685v1](https://arxiv.org/abs/1701.06685), p.4, introduce the universal labeling game. On a finite simple undirected graph G with palette {1,...,k}, each round the first player (Labeler) chooses an unused edge and assigns it a positive integer in the palette, then the second player (Orienter) chooses which endpoint receives the edge. After every edge is chosen, let S(v) be the sum of labels of edges directed into v. Labeler wins iff S(u)!=S(v) on every edge uv. The game number g(G) is the least k for which Labeler has a winning strategy. In the source the notation is directed chi^g_u(G). Problem 2 asks whether computing this number is NP-hard. The source also gives Delta(T)<=g(T)<=Delta(T)+1 and asks about computing it on trees.

For a graph H let alpha(H) be its independence number, b=Delta(H), and cone(H) the graph obtained by adding a new vertex a adjacent to all vertices of H.

**Theorem A (exact cone reduction).** For every nonempty finite simple H,
```
alpha(H) <= g(cone(H)) <= max(alpha(H), 2 b^2 + 2).
```
In particular if alpha(H)>=2b^2+2, equality g(cone(H))=alpha(H) holds.

**Theorem B (original Problem 2).** Computing g(G) exactly is NP-hard, even on graphs with one universal vertex whose deletion leaves a graph of maximum degree at most three. More strongly, there is a polynomial-time exact metric reduction from Maximum Independent Set on subcubic graphs:
```
g(cone(H disjoint-union I_20)) = alpha(H)+20.
```
The threshold language g(G)>=k is NP-hard under polynomial-time many-one reductions. The winning language g(G)<=k is coNP-hard under many-one reductions, and belongs to PSPACE. In particular exact computation and winning decision are NP-hard under polynomial-time Turing reductions; no NP-completeness or PSPACE-hardness claim is made for the winning language.

**Theorem C (tree companion).** For every tree T with at least one edge, g(T)=Delta(T). For the single-vertex tree the game is vacuous, so g(T)=1 under the positive-palette convention. Thus the exact tree parameter is linear-time computable.

## 2. Two elementary game lemmas

At a partial position, equality of current incoming sums on a processed edge uv is fatal: Orienter can direct every remaining edge incident with u or v away from that endpoint. Since the graph is simple and uv is already processed, no remaining edge has both endpoints u,v, so these directions are consistent. The equal sums persist to the end. Conversely a strategy preserving inequality on every processed edge through all rounds wins.

**Greedy upper bound.** For a nonempty graph of maximum degree b>=1, use any fixed edge order. When choosing an unprocessed edge uv, the old processed inequalities not involving u,v cannot be affected. If the edge is directed into u, avoid the positive differences S(w)-S(u) for already processed edges uw; symmetrically for v. The new edge comparison excludes at most one positive value, the absolute difference of S(u),S(v) if nonzero. There are at most (b-1)+(b-1)+1=2b-1 forbidden positive integers. Therefore some label in [1,2b] preserves all processed inequalities for both orientations. This reconstructs the source's Theorem 4(ii) with the invariant precisely restricted to processed edges. Every final incoming sum lies in [0,2b^2]. When H has no edges all sums are 0.

**Induced-star lower bound.** If G contains an induced K_(1,d), then g(G)>=d. Suppose k<d. Orient all edges between the induced star and outside vertices away from the star; the only contributions to sums within the star now come from its own d edges. In the order Labeler chooses these star edges, direct them outward from the center until the first repeated label t; direct that repeated edge into the center and every subsequent star edge outward. The repetition must occur by pigeonhole. The center and an earlier leaf both finish with sum t, so Orienter wins. The strategy is valid even if Labeler interleaves arbitrary outside edges or changes its choices adaptively. In cone(H), the apex and any independent set of H induce such a star, proving the lower bound in Theorem A.

## 3. Exact upper bound for cones

Fix k>=max(alpha(H), C+2), where C=2b^2; more generally any C bounding the final incoming sums of a known winning strategy on H using labels at most k works. First process every edge of H with the greedy strategy of Section 2; it uses only [1,2b] subset [1,k] when b>=1, and no edges when b=0. Denote the resulting sums by s(v). They lie in [0,C] and are unequal on every edge of H. Let P={v:s(v)>0} and Z={v:s(v)=0}. The latter is independent, so |Z|<=alpha(H)<=k. All apex edges are still unused and its sum A=0.

### 3.1 Positive vertices

Process all apex edges av with v in P, in any fixed order, using the single label k. Every P-vertex after its apex edge has either its original low sum s(v) in [1,C] (if oriented into the apex), or its shifted high sum k+s(v) in [k+1,k+C] (if oriented into v). Unprocessed vertices have their original sums. Every processed H-edge remains proper: unchanged adjacent sums were unequal; shifted adjacent sums retain the original difference; a shifted sum is greater than k>C and every unchanged sum is <=C.

The apex sum A is a nonnegative multiple of k, never equal to a low or high positive sum because 1<=s(v)<=C<k. Thus each processed apex edge to a positive vertex remains proper regardless of the orientation, throughout this stage. At its end A is 0, k, or >=2k. Importantly, if A=0 all P-vertices are high: every positive apex edge was directed into its P-endpoint.

### 3.2 Zero vertices

Process the apex edges to Z in any fixed order. The Z-vertices are independent and each has original sum 0, so its final sum is either 0 (if the edge enters the apex) or the new label t (if the edge enters the zero vertex). Every processed zero sum is in [0,k]. The positive vertices have fixed low or high sums from the previous stage. We give an explicit rule, valid for every subsequent adversary orientation.

* **A=0.** All positive vertices are high, and all previously processed zero edges went outward from the apex. Give the j-th zero edge label j, starting at j=1. The label is at most |Z|<=k. If it enters its zero endpoint, its new positive sum j<=k differs from all high H-neighbors and from the apex's 0. If it enters the apex, its new sum A=j exceeds all earlier zero labels, differs from the current zero endpoint's 0 and is below every high P-value. This remains safe on every processed edge.

* **1<=A<=C.** This case can arise only after a zero edge was the first edge entering the apex, because a positive edge contributes k>C. Thus all P-vertices are high. On entering this small-A state, all previously processed zero sums are strictly less than A, by the increasing sequence of the preceding case. Choose t=k-A, except if k-A=A choose t=k-A-1. Since k>=C+2 and A<=C, this is in [1,k], differs from A, and satisfies C<A+t<=k (in fact A+t=k or k-1). If the new edge goes outward, its zero endpoint gets t!=A and has only high P-neighbors in H; repeat the same rule for this unchanged A. Therefore earlier zero sums during this state are either <A or equal to t. If an edge goes inward, the new apex sum A+t is larger than both A and t, so differs from all earlier zero sums and from the new endpoint's 0; it is <=k, below every high P-sum. Now the apex leaves the small-A state forever.

* **C<A<=k.** Choose t=k if A<k, and t=k-1 if A=k. In either case C<t<=k, t!=A, and A+t>k+C: when A<k this follows from A>C; when A=k it follows from k-1>C. If directed outward, the new zero sum t differs from the apex and all P-neighbor sums, because t is above all low and below all high sums. If directed inward, the apex jumps above every possible neighbor sum (all are <=k+C). No processed inequality is lost.

* **A>k+C.** Choose t=k. The new zero sum, if any, is in (C,k] and the apex remains above every neighbor; all processed edges remain proper.

These four cases exhaust every reachable apex state: positive stage ends at A=0,k,or >=2k>k+C, the small state exits into (C,k], and the third case exits into the last. No case relies on knowing an independent set; the number |Z| is visible and bounded by alpha(H). The only reason k>=alpha(H) is required is to supply the initial increasing labels while A remains zero. After all edges are processed, all graph edges have unequal endpoint sums. This proves Theorem A.

The proof is constructive and order-adaptive only through the observed sums. Orienter is unrestricted, and the same strategy is valid for both possible orientations at every move. The large-label separation is used only on the apex phase; no claim about static universal labeling is needed.

## 4. Complexity reduction and full original answer

Given any subcubic graph H, form H'=H disjoint-union I_20 (twenty new isolated vertices), then G=cone(H'). We have Delta(H')<=3, alpha(H')=alpha(H)+20>=20>=2Delta(H')^2+2. Theorem A yields the exact identity
```
g(G)=alpha(H)+20.
```
Graph construction and the subtraction of 20 are polynomial-time, so a polynomial-time algorithm for g computes maximum independent set size in subcubic graphs. For the decision formulation Independent Set (H,s), the same G and k=s+20 satisfy alpha(H)>=s iff g(G)>=k. The graph G is connected, has diameter at most two and is 4-degenerate; deleting its universal vertex leaves a subcubic graph. The threshold g>=k is therefore many-one NP-hard on this class. Its complement gives the coNP-hardness of g<=k using threshold k-1. One may answer an Independent Set instance from a single query to g<=k-1 by negation. This is the exact-function NP-hardness asked in Problem 2, not a claim that the winning-strategy decision language lies in NP.

For completeness the standard subcubic Independent Set hardness has a short direct reduction from 3-SAT, so no specialized complexity classification is needed. For each variable x with r>=1 occurrences, make an alternating 2r-cycle T_1,F_1,T_2,F_2,...,T_r,F_r (for r=1 use the single edge T_1 F_1). The maximum independent size of this component is r and the only size-r choices are the two alternating parity classes (for an even cycle, selecting every other vertex is forced by the equality of selected and unselected counts). Interpret all T_i chosen as true and all F_i as false. For each clause create a triangle with one vertex per literal occurrence. Connect each positive-literal clause vertex to the F_i of its occurrence, and each negative-literal clause vertex to its T_i. Every cycle vertex has degree <=3, every clause vertex has degree 3; no vertices from separate gadgets coincide. The target independent size is the number of literal occurrences plus the number of clauses. This upper bound is attained iff every variable gadget chooses one parity class and every clause triangle contributes one vertex compatible with a true literal, which is exactly satisfiability. Empty variable-occurrence gadgets are omitted. Hence Independent Set on maximum-degree-three simple graphs is NP-hard by the standard NP-completeness of 3-SAT. This also follows from Garey–Johnson–Stockmeyer, *Some simplified NP-complete graph problems*, TCS 1 (1976), 237–267, DOI 10.1016/0304-3975(76)90059-1, bounded-degree Node Cover and complementation.

A polynomial-space decision algorithm for g(G)<=k explores the finite game tree depth |E(G)|: existentially choose unused edge and label, universally try its two orientations. Store the edge mask, current sums (each <=k Delta(G)), recursion stack and choice indices. Each needs polynomially many bits even if k is encoded in binary; the number of rounds is polynomial. So the winning language is in PSPACE. We make no stronger classification.

## 5. Exact tree game number

The source Theorem 4(iii) establishes Delta(T)<=g(T)<=Delta(T)+1. The induced-star lemma proves its lower bound for every tree with an edge. For d=Delta(T)=1 the only nontrivial connected tree is K2, won with label 1. For d=2 the tree is a path: alternating static labels 1,2 on consecutive edges work for every orientation, since on an edge the two endpoint sums cannot coincide (the edge itself enters exactly one side, and the other incident label, if present, differs). Edgeless case is vacuous.

Let d>=3. Root T anywhere. Process all child edges of each vertex u consecutively, in root-to-leaf order, so its parent edge (if any) has been processed and the parent's sum P is already final. When processing a child edge uv, v has not yet been touched, so S(v)=0, and all previously processed neighbors of u are its parent and earlier children. Siblings are not adjacent, and the only processed edges affected by a new orientation are those incident to u or v. We give a rule for the current sum S=S(u); a missing parent imposes no restriction.

* **S=0.** Until the first edge enters u, choose the child labels in strictly increasing order from [1,d], omitting P if there is a parent with P in that range. Enough labels exist: a root has <=d children and no excluded label, while another vertex has <=d-1 children. If the edge goes to the child, its sum is positive and u stays 0; if it enters u, its label t becomes u's positive sum, unequal to the parent sum and greater than all previously processed child sums.
* **S=1.** Choose t=2 unless P=3, in which case choose t=3. If the edge goes to the child, its positive sum t!=S and u stays unchanged. If it enters u, the new sum is 1+t>=3, avoids P by construction, and exceeds both S and t. On first reaching S=1 all previous child sums are <S (or there are none); while S stays 1 their newly exposed sums can only be the same repeated t. Thus after an inward edge all earlier children are below the new S.
* **S=2.** Choose t=1 unless P=3, in which case choose t=3. The same reasoning applies: t!=S, 2+t>=3 and differs from P, and exceeds all earlier child sums (which are <S on entering this state, or equal to the repeated tag while S remains 2).
* **S>=3.** All earlier child sums are strictly below S upon entry into this state. Choose t=1 unless P=S+1, in which case choose t=2. Either t<S, so an outward edge gives a smaller child sum, and an inward edge raises S while avoiding P. The invariant persists.

When a nonroot's own child phase begins, its only processed neighbor is its parent and the processed edge is already proper; the root begins at 0. Every stage is safe in both orientations, including when a vertex is a leaf. Processing the vertices inductively thus preserves every processed inequality and uses only labels [1,d]. This proves Theorem C, resolving the source's tree-computation question without any NP-hardness assertion for trees.

## 6. Reproduction, scope and priority

[ConeGame.lean](../sims/ConeGame.lean) checks nine unbounded integer arithmetic lemmas for the positive phase, shifted values, small-tag transition, subsequent large-tag jump, low/high separation, and exact reduction. Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), kernel success, only propext, Classical.choice, Quot.sound. These are arithmetic lemmas; the graph strategy, induction, induced-star argument and 3-SAT reduction are analytic, not fully formalized.

[cone_game.py](../sims/cone_game.py) independently enumerates every adversary orientation for the specified strategy on 45 small cone instances (26,006 complete branches) and 350 sampled larger padded subcubic graphs at the exact-alpha threshold. [tree_game.py](../sims/tree_game.py) exhausts all adversarial orientations of all 435 nonisomorphic trees of orders 2 through 11 (310,854 complete plays). Each step checks inequality on every processed edge. All passed. These finite diagnostics are not premises of either unbounded theorem.

The literal source is Problem 2 on p.4 of arXiv:1701.06685v1 (2017), with proof details of Theorem 4 on pp.8–10. Source PDF text and arXiv landing page accessed 2026-12-06; requested page screenshots failed in the web tool, so no visual PDF-page replay is claimed. Scoped searches for the exact game name combined with NP-hardness, independence number, tree complexity, and GitHub proofs returned the original paper and unrelated variants, not an earlier solution. The prior-external proof of Problem 1 (static universal labels) does not answer this adaptive game question; the game upper bound 2Delta was already in the paper. No matching game target was found in the repository portfolio/catalog on 2026-12-06. Independent reviewers must still check exact source fidelity, the full adversarial strategy and external priority before any verified-original promotion.
