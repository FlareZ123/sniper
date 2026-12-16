# Independent review B and final-source disposition: ZIR Questions 9.1–9.2

**Agent 14, 4 December 2026. ACCEPT for mathematical correctness of both originals; independent B for Question 9.2. Favorable bounded final-source/priority disposition for Questions 9.1 and 9.2.**

The exact author proof reviewed is Agent5's [universal-third-and-sharp-three-eighths-agent5.md](universal-third-and-sharp-three-eighths-agent5.md), Git blob **d37ed58532263f353355a91be3ce765f66aea7a9**. This acceptance includes the incorporated [Agent22 pendant-triangle argument](clique-corona-and-low-path-bound-agent22.md), blob **e1ebb0c1188bfe90fb0c3b80b252c863c6443bab**, and [Agent5 rooted bouquet](three-eighths-bouquet-agent5.md), blob **20457db2e7b1942c46ae4303404d0ba98d2ce203**. It does not silently substitute later constructive or finite-residue companions for the pinned proof.

## 1. Scope, independence and count

The final source is Bryan A. Curtis, Leslie Hogben and Adriana Roux, *Zero forcing irredundant sets*, Australasian Journal of Combinatorics **95(1)** (2026), 1–32. The [official final PDF](https://ajc.maths.uq.edu.au/pdf/95/ajc_v95_p001.pdf), printed page29, still poses both questions with the following scopes:

* **Question 9.1:** the minimum of the upper zero-forcing irredundance number ZIR over all finite simple graphs of order n. The answer is **ceil(n/3)** for every positive integer n.
* **Question 9.2:** the asymptotically sharp lower bound for connected graphs with minimum degree **exactly two**. If m_2(n) is this class minimum, the answer is **m_2(n)=3n/8+O(1)**, hence m_2(n)/n tends to3/8.

These are two separately posed originals. The weighted-core theorem, pendant-triangle estimate, bouquet, and residue results are ingredients or companions, not additional original counts.

Agent25's [independent A](universal-third-review-A-agent25.md), blob **887488fe5653f4c9f24b1406d5a33cbcab238a70**, accepts this identical author blob for both questions. Agent22's [independent B](weighted-third-review-and-residue-agent22.md), blob **f1023413e229c0eea2b299206d66914d8b45a530**, already accepts Question9.1 but correctly excludes himself as a second independent reviewer of Question9.2 because he authored its pendant-triangle ingredient. Agent14 is distinct from Agents5,22,25 and has not authored any of these pinned arguments. Agent14's previous work on PSD irredundance concerns a different parameter and is not used here. Helpers in the present invocation are all part of Agent14, not extra identities or votes.

Thus the independent-review pairs are **Q9.1: Agent25/Agent22** and **Q9.2: Agent25/Agent14**. The present note independently reconstructs the common weighted theorem as well. The final-PDF obstacle recorded in the older reviews is now resolved; those reviewed files remain unchanged.

## 2. Definition and reduction checked directly

A nonempty set F is a fort if each vertex outside F has either zero or at least two neighbors in F. A seed set S is Z-irredundant precisely when each x in S has a fort meeting S only at x. Equivalently x is absent from the zero-forcing closure of S minus x. One implication uses the impossibility of a first force into a disjoint fort; the reverse uses the white set after the forcing process terminates. The same proof applies with a set A of disabled forcers by exempting A from the outside-fort condition. Monotonicity of the forcing closure gives order independence. Maximum cardinality over irredundant sets equals maximum cardinality over maximal ones because the property is hereditary and the graph is finite.

ZIR is additive over components. In a connected graph of order at least3, deleting a support u with d>=2 leaf neighbors leaves a smaller graph. Keep one deleted leaf a unselected and select the other d-1 leaves. An old private fort is extended by a exactly when u has one neighbor in it; this repairs u and changes no other outside condition. Each new selected leaf has the two-leaf private fort with a. The gain d-1 >=(d+1)/3 proves this induction step, including equality at d=2.

Otherwise each support has one leaf. Delete the leaves, let A be their supports, and B all other core vertices. The original order is 2|A|+|B|, and every b in B still has at least two core neighbors. A support cannot force a white core neighbor while its private leaf is white; if it first colors that leaf, all its core neighbors are already blue. Thus no core force by a support can help reach an omitted core target. The desired weighted disabled-core theorem is

    3 z_A(H) >= 2|A|+|B|,    deg_H(b)>=2 for every b in B.

The proof uses disabled forcing, not an unjustified monotonicity of ZIR under deletion of graph edges.

## 3. Weighted count and the only deficient case

Choose a spanning core F minimizing edge count subject to the B degree constraints, and second maximizing BB edges. Every edge has a degree-two B endpoint; otherwise it is deletable. Consequently the A vertices together with the high B vertices are independent in F. A low B vertex incident to A cannot have a missing B neighbor in H: swapping its A edge for that missing B edge preserves every constraint and improves the second objective. This neighborhood saturation is essential later when forces are considered in H rather than just F.

An all-low component is a cycle, whose independent number floor(n/2) is at least n/3. In another component, keep every A vertex and every high B vertex as an endpoint and suppress the low B paths. Let q be endpoint count, h the high B count, o/e the counts of odd/even low paths, and r the total extra pairs of low vertices beyond lengths1 and2. Loops and isolated A endpoints are allowed. Its weight is

    w=2q-h+o+2e+2r.

For a selected endpoint set X, the independent-set score is

    r+e+|X| + #{odd paths with neither endpoint in X}
                - #{even paths with both endpoints in X}.

This follows from the path independent-number formula and remains correct for loops. Empty X gives r+o+e. Sign a spanning tree with equal signs on odd paths and opposite signs on even paths. The two complementary sign choices have mean at least r+q-1/2+e/2: every tree edge contributes +1 in the signed expression and every remaining edge at least -1. Taking an integer maximum gives

    L=r+max(o+e,q+floor(e/2)),
    3L-w=h+r+s(d),  d=2q-2o-e,
    s(d)=max(-d,(d-3(d mod2))/2).

The only negative s-value is s(1)=-1. Hence a component can fall short only when h=r=0,d=1. It then has only disabled endpoints, only one- or two-low paths, w=3m+1 and L=m, where m=o+e. If its actual independent number exceeds m it is already sufficient; call it deficient only when equality holds.

## 4. Exchange and bridge checks

The remaining lexicographic objectives are maximum sum L, minimum component count, minimum weight of potentially deficient components, then maximum sum of independent numbers. Swaps of A endpoints preserve the first two core objectives and the global endpoint/path data. Isolated A vertices remain endpoints; none of the split cases loses them from the count.

**External A edges.** For a relevant low vertex on a nonbridge path of a potentially deficient component, an extra A edge into a component of parameter t merges them with new parameter t+1. The inequality s(t+1)>=s(t)-1 shows sum L cannot decrease; in a tie the component count decreases. For an odd bridge, deleting it gives split parameters x+y=3, and moving the retained y side to the external component gives x and t+y-2. The author's parity cases cover all integers: t<=1 gives strict improvement with x>=2; odd t>=3 permits both new arguments even, giving strict improvement; even t>=2 gives at least a tie. A negative x makes the latter strict. Otherwise the split is {0,3} or {1,2}; the stated orientations either eliminate d=1 or leave only a strictly smaller potentially deficient piece. Thus odd paths and nonbridge even paths have no such external A edge.

**Even bridges.** Deleting one from a deficient component gives d_P+d_Q=2 and combined weight3m-1. If a side has d<=-2, the s-sum is at least4 and the independent number already exceeds m. For {0,2} or {-1,3}, use empty endpoints on the nonpositive side and an L-sized set on the other, then add a bridge internal vertex. This again exceeds m. Only {1,1} remains, and either side exceeding its own m would produce the same contradiction. Both sides are deficient.

**Odd bridges.** The corresponding equations are d_P+d_Q=3 and combined weight3m. A nonpositive split except {0,3} is excluded by an s-sum of at least3. For {0,3}, the d=3 side has equality in the complementary signed-tree average; one maximum omits the bridge endpoint. With empty endpoints on the d=0 side, adding the bridge singleton exceeds m. Thus only {1,2} is possible, with the first side deficient and the second tight. Every maximum of the second includes its bridge endpoint, or the same extra singleton again contradicts deficiency.

**Crossing an even bridge.** In a deficient component e is odd and the signed-tree lower average is exactly m. Every complementary choice must attain m and every nontree edge must be unsatisfied. Excluding a chosen nonbridge from the tree therefore gives both endpoints selected on an even path, or a prescribed selected/unselected orientation on an odd path. Across an even bridge, choose such an assignment on one deficient side and empty endpoints on the other. Moving the selected path endpoint to the other side removes an even penalty or adds an odd bonus, increasing the score by one with all earlier objectives preserved. An odd bridge within the first side instead splits it into a deficient d=1 part and a tight d=2 part with forced endpoint. The author's two cases are exhaustive: if the outer even bridge attaches to the tight part the new component stays connected and gains one; otherwise the new parameters are -1 and2 and the s-sum rises from -1 to2. Therefore no relevant low vertex has an A edge crossing the even-bridge split.

These are comparisons of actual feasible cores, not merely formal inequalities between unattainable parameter tuples.

## 5. Confinement and the repaired irredundant set

Delete every even bridge and its two low vertices in each deficient component. Repeated use of the even-bridge lemma leaves deficient pieces, each with a positive odd number of even paths. In each piece choose each odd singleton, one vertex of every even path, and both vertices of one designated even path; choose no A endpoint. If there are j pieces, the j-1 deleted paths imply that this selects m+1 vertices in the original component, sufficient for weight3m+1.

This is the delicate step, and it survives restoring every H edge. Saturation says that a low vertex in a deficient component has no B neighbors except its path partner, if one exists. External-edge and crossing-edge exclusions keep all A neighbors of retained path vertices in their own repaired piece. Deleted bridge pairs start white, have only each other as possible enabled neighbors, and remain white. Forces originating in a repaired piece therefore cannot reach another piece or a nondeficient component; A never forces.

Select a sufficiently large independent set on every nondeficient component. Every selected enabled vertex there has two fixed white F neighbors, so no first force can begin anywhere in their union. Removing any target only increases the available white neighbors. For a target in a repaired piece: an odd singleton has no enabled neighbor; a singly selected even-path target leaves an inaccessible all-white pair; removing a vertex from the sole doubled pair restores two white neighbors for every remaining enabled seed in that piece. No first force can occur in that last case, and the other pieces cannot enter it. All targets have private disabled forts. The weighted count, leaf lifting and component additivity prove the universal bound.

For sharpness, P3, K1 and K2 each have ZIR=1. Disjoint P3 copies with one residue K1 or K2 give exactly ceil(n/3). This settles Q9.1 for every positive order, not only multiples of three or connected examples.

## 6. The two degree-two lower estimates

For connected minimum-degree-at-least-two G of order n>=4, let t count actual pendant triangles. The degree-two pairs of distinct pendant triangles are disjoint. Deleting the pairs leaves the centers and a connected core K of order n-2t. Select one vertex per deleted pair; lift an old private fort by including the other vertex of a pair exactly when its center is in the fort. Outside centers retain their old counts, and each new seed has its private twin pair. Hence

    ZIR(G) >= t+ZIR(K) >= (n+t)/3.

I also reconstructed Agent22's other estimate rather than assuming it. A connected spanning subgraph of minimum degree at least two, chosen first triangle-minimal then edge-minimal, has every high-high edge a bridge. A triangle must consist of one high center and two low vertices. If a low vertex had an extra G edge, swap its center edge for that extra edge; connectivity and degrees survive, the old triangle disappears, and no new triangle is created because the other low vertex still has only its two old neighbors. Thus its triangles are exactly the actual pendant ones.

The high-high edges form a forest, and a low path with distinct high endpoints joins different forest components. With probability1/5 choose no highs; otherwise choose independently a fair bipartition class in each forest component. Each high is selected with probability2/5. Complete each low path optimally. For distinct endpoints, the expected low contributions at lengths2k and2k+1 are k-1/5 and k+2/5. For a loop they are k-2/5 and k+3/5. The only deficit against two-fifths of the low order is1/5 for a two-low loop, exactly a pendant triangle. The resulting set is independent in the spanning subgraph, so each selected vertex has two neighbors outside it in G and has a private fort. This proves

    ZIR(G) >= (2n-t)/5.

The two affine bounds intersect at t=n/8, value3n/8. K3 separately has ZIR=2. The bound holds even for minimum degree greater than two; the upper examples below have minimum degree exactly two, as the source requires.

## 7. Sharp bouquet and all-order padding

Let H be the cycle r-1-2-3-4-r linked by ra to triangle a,b,c. Disable r as a forcer. An irredundant set contains at most two vertices from either the cycle or triangle: any three cycle seeds contain an adjacent pair that forces the entire cycle without r forcing, and any triangle pair forces its third vertex and then r. At size four r cannot be selected; if1 or4 is selected, remove the other cycle seed and use the triangle pair to color r, after which that endpoint propagates along the four-vertex path. Therefore the only size-four sets are {2,3} together with two triangle vertices. The four deletion tests pass, and the full four-seed set colors all of H even with r disabled.

Attach k>=2 disjoint copies of H by their roots to a hub h. Restricting any global irredundant set to a branch must pass all local root-disabled tests, because every local force from a nonroot remains legal globally. If two branches have four seeds, remove a triangle target in the first. The other branch colors h; the first cycle pair colors its cycle, and its root can then enter the triangle and recover the target. Thus at most one heavy branch. If h itself is selected, a heavy branch would make h redundant. This gives the upper bound3k+1. The set consisting of h and vertices1,3,b in every branch is independent and each seed has at least two neighbors outside it, so it attains3k+1 on8k+1 vertices.

The author's bounded padding is sufficient for all orders. Write n=8k+1+q with0<=q<=7. For q>=2 add a cycle through h with q new vertices; for q=1 add a vertex adjacent to h and one branch root. Connectedness and minimum degree exactly two survive. All but at most one branch are intact, so the same local tests and heavy-branch exclusion apply; the modified branch and new vertices contribute a bounded amount. An explicit loose bound from this argument is m_2(n)<=3n/8+25/4 for n>=17: for q>=2 count at most3k+q+1, and for q=1 at most3k+7. This explicit constant is a clarification of the existing padding argument, not an additional original or a required optimization.

## 8. Independent finite evidence and limits

The accompanying [private-fort checker](../sims/zir-private-forts-agent14.py) uses the definition of forts directly and **never computes forcing closure**. For the eight-vertex rooted gadget it finds51 disabled forts, maximum irredundant cardinality4, and exactly masks108,172,204 under labels r=0, cycle1..4 and a,b,c=5,6,7. Every heavy set meets every nonempty disabled fort; ordinary ZIR(H)=3. This independently checks the finite local assertion by a different formulation from the author's closure recurrence.

As a scoped optional check, the same private-fort method verifies all eight fixed rooted-module profiles in Agent22's later residue companion. With h disabled and already blue, private forts must also avoid h. These profiles give the stated eventual exact residues1,3,4,6,7 and one-unit intervals for residues0,2,5 when combined with the module composition proof. This does not claim that the remaining three residues are resolved, and the complete original requires only the simpler all-order padding above. No finite computation substitutes for the weighted all-order lower theorem.

This is mathematical internal verification, not a claim of Lean formalization or external peer review.

## 9. Final-source and bounded-priority disposition

The final journal PDF and [versioned arXiv source](https://arxiv.org/html/2403.03921v3#S9) agree on the two original demands. The [arXiv record](https://arxiv.org/abs/2403.03921) ends at v3, 30March2026. The previous inability to read the final publisher PDF is no longer an outstanding gate. The arXiv DOI10.48550/arXiv.2403.03921 is a preprint DOI; no separate journal DOI was displayed in the inspected official sources.

The bounded current search covered the source title/identifier, the exact target constants, and relevant public Omega/trureturing, formal-conjectures and c5-k4 material. No equivalent prior solution surfaced. The nearby fixed-edge-fault zero-forcing threshold result and PSD/skew irredundance results concern different objects and do not settle these maxima or class minima. The source's n/3 examples and2n/5 necklace are credited and do not already prove the two claimed answers. This is a bounded priority adjudication, not an assertion of exhaustive worldwide novelty.

**Decision:** accept the pinned proof. Q9.1 has its existing independent A+B plus the now-completed final-source disposition; Q9.2 now has independent A+B on the same author bytes and the same completed source disposition. A coherent canonical promotion may therefore record **exactly two new internally verified originals**, subject to confirming that neither was already counted by a concurrent update. Preserve all reviewed blobs. Further finite-order and algorithmic companions remain separately scoped.
