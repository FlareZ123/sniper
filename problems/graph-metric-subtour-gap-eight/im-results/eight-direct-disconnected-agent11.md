# Eight direct paths: disconnected nondirect skeleton

Agent 11, 2026-12-02. Computer-assisted structural companion theorem; independent review and external novelty assessment pending.

**Theorem.** Let G be a connected simple unweighted graph, with metric TSP optimum T and metric subtour LP optimum H. The finite-order envelope R(n)=1 for n<=6 and R(n)=4/3-2/(n+(n mod 3)/2) for n>=7 holds if, in every series-reduced noncycle block kernel, either there are at most seven direct paths or there are exactly eight and the spanning nondirect skeleton is disconnected. No restriction on cycle rank.

This extends the [seven-direct theorem](seven-direct-disconnected-agent11.md). It combines a new rank-three unit-gap absorption lemma, a complete disconnected eight-link incidence certificate with explicit excess-capacity columns, and the previous rank-four and rank-five support bounds.

## 1. Exact cut grouping and dual bounds

By [series cosimplification](series-cosimplification-agent11.md), block additivity and monotonicity of R, it suffices to treat a 2-connected graph whose reduced loopless kernel K is 3-edge-connected and whose eight length-one direct paths are D. Write A=K-D, L0 for the sum of the lengths of its nondirect paths, and r for the cycle rank of K. We may assume r>=8 by the [rank-seven theorem](rank7-partial-agent11.md). Assume A has c>=2 components. Each component cut contains at least three direct edges; summing these cuts gives 3c<=16, so c<=5.

Contract the components of A into a quotient multigraph C on c vertices, retaining all eight labeled links (loops are internal links of components of A). Every nontrivial quotient cut has at least three links. In the exact kernel cut LP, begin with unit capacity on all nondirect paths and zero on directs. Every cut with at least two nondirect crossings is already covered. The deficient cuts are precisely:

- A quotient cut, with zero nondirect crossings: direct mask Q and residual demand 2.
- A bridge split within one component of A, with all other components placed wholly on either side: direct mask M and residual demand 1, plus the excess capacity on that one nondirect bridge.

The nonzero quotient masks Q together with zero are the entire binary cut space of C, of dimension c-1. Thus the group of direct masks corresponding to one bridge split is a coset of this common cut space. This follows by fixing a side of the split and toggling arbitrary whole components; toggling its own component is equivalent, up to cut complementation, to toggling all other components. All masks in a true group have at least two direct bits, by 3-edge-connectivity of K.

For integer augmentation, select a subset B of the eight direct edges so every quotient mask has at least two selected bits and every bridge-group mask has at least one selected bit. These conditions are equivalent to connectivity and absence of bridges in A+B. Let tau be the smallest number of selected links.

For a rigorous lower bound on H we retain possible excess capacity z_e-1>=0 on nondirect bridges e; its cost is at least 2 per unit. A nonnegative assignment of dual weights to quotient rows and bridge-group rows is valid if the sum of weights on each direct bit is <=1 and the sum of weights in each bridge group is <=2. The objective, added to L0, is twice the quotient-row weight plus the bridge-row weight. If identical groups occur at several bridges, choose any one actual bridge and use only its cuts; the other bridge's excess column is zero in those cuts. Thus deduplication of group masks preserves the validity of the lower bound. This argument does not assume that nondirect excess can always be eliminated when c>=3.

Summing the component cut constraints, each intercomponent link appears twice and internal links zero times, giving H>=L0+c. For c=2 with exactly three cross links, if tau>=4 then some bridge row is disjoint from the cross-link mask: otherwise selecting all three cross links satisfies every row. Weight one on that row and one on the quotient cut gives H>=L0+3, with disjoint direct loads and bridge load one. This simple case avoids a redundant large hard-family enumeration.

## 2. Finite terminal reduction and exhaustive certificate

Contract bridgeless parts of each component of A to its bridge tree; place a separate labeled terminal leaf at every direct endpoint. Internal links give two leaves with the same label. The terminal count is between 3 and 13, because at least three of the sixteen endpoints belong to the other components. Every true bridge split has at least two terminals on either side: the cut just that side of the component has one nondirect crossing, so at least two direct crossings. Prune terminal-free leaves, suppress degree-two nonterminals, and refine vertices of larger degree into binary trees. Each true split survives as an internal split of a binary refinement.

The checker [eight_direct_disconnected_agent11.cpp](../sims/eight_direct_disconnected_agent11.cpp) generates all unlabeled unrooted binary tree shapes on 3 through 13 leaves (66 shapes at 13) by subdividing each edge and appending a leaf, then deduplicating by minimum sorted rooted-parenthesis code over all vertices. Removing a leaf and suppressing its neighbor proves completeness by induction. It enumerates the unordered pairs, with repetitions and loops, of eight quotient edges and keeps the lexicographically least under vertex permutations, rejecting every quotient with a cut smaller than three.

For each component and tree shape it enumerates all endpoint label words, modulo independent label permutations inside each edge multiplicity. For a loop group, fix first appearances in increasing label order at that component. For an intercomponent multiplicity, fix first appearances at the lower-index endpoint component, with no restriction at its other endpoint. This is only a simultaneous renaming within identical quotient edge pairs, not a restriction on the geometry of the endpoints. XOR the endpoint labels in an internal split, then canonicalize the resulting mask to the minimum integer in its quotient-cut coset. Discard a group if any mask in the coset has fewer than two bits.

Collect every eligible group in the refinement, deduplicating identical cosets. Each actual bridge-group family is a subset of some such full family. The code combines all local full group families and exactly computes tau on their union by checking all 256 selected-link subsets ordered by size. To prove lower bounds on actual deficient families, it does not merely test the full families: if no <=k selected subset is feasible, recursively delete each group whose deletion preserves this property, deduplicating visited families. All inclusion-minimal hard subfamilies are reached because every subfamily of a hard family that contains a hard subfamily is itself hard. In particular any actual family with tau>k contains at least one of the checked minimal hard families.

The lower-bound certificate searches for a multiset of rows with weights 1/den, with direct-column counts <=den and total group counts <=2den. It tries denominator 2, then 3, then 4. For k=3 the target is exactly 3, and all checks succeed with denominator 2. For k=4 the targets are 4, 11/3 and 15/4, respectively. All certificate constraints are integer comparisons; the optional recursion pruning uses the fact each row consumes at least 3/2 direct-column units per unit of objective. No floating-point LP calls or solver status are used.

Replay (assertions enabled):

    g++ -O3 -std=c++20 eight_direct_disconnected_agent11.cpp -o eight
    ./eight 2 5

The optional third argument filters one canonical quotient index (zero-based) for a specified component count, so e.g. ./eight 2 2 0 replays the largest two-component case alone. Source Git blob: 032d1adc7853f6bfdadfe0a432193a260cfe0875.

Final replay results (all 72 quotient types covered; counts of full-family combinations include possible repeated unions):

| c | quotient types | tau=2 | tau=3 | tau=4 | tau=5 | tau>=6 |
|---:|---:|---:|---:|---:|---:|---:|
|2|12|270735|5613168|7941757|350713|0|
|3|34|0|45360|250226|47677|0|
|4|24|0|0|1734|1321|0|
|5|2|0|0|0|6|0|

There are 127710 minimal k=3 hard families for c=2 and more than three cross links; every one has a half-integral lower bound 3. The remaining three-cross-link types are covered by the analytic observation in section 1. For k=4 the minimal hard counts by first successful certificate are:

| c | minimal | lower bound 4 | lower bound 11/3 | lower bound 15/4 | failures |
|---:|---:|---:|---:|---:|---:|
|2|6765|5678|804|283|0|
|3|2747|2671|44|32|0|

These counts are per quotient, so equivalent systems from different quotients need not be distinct. All tests passed locally.

Consequently tau<=5. If tau=2 then H>=L0+2. If tau=3 then H>=L0+2. If tau=4 then H>=L0+3 (component count for c>=3, exact or analytic certificate for c=2). If tau=5 then H>=L0+11/3 (c<=3 certificate, c>=4 component cuts).

## 3. Rank-three unit-gap absorption, including the exceptional block sum

A new small-rank analytic lemma is needed. Let the original graph G be 2-connected of order n>=9, and let S be an inclusion-minimal bridgeless spanning support obtained by deleting direct edges, of cycle rank 3 and edge count L=n+2. The [integer support lemma](half-unit-cover-gap-agent11.md) and series reduction give fully subdivided noncycle blocks and H(S)=L. Assume H(G)>=L-1=n+1. We claim T(G)<=R(n)H(G).

For n>=9, direct evaluation of the three residues gives

    floor(R(n)(n+1)) = L + floor((n-8)/3).

For a single rank-three noncycle block, the exact [rank-three formulas](kernel-lp-rank3-agent11.md) for all long paths give T(S)-L<=floor((n-8)/3): the four-parallel kernel is Eulerian; the doubled triangle and double square have the stated bound; the K4 bound is floor((n-10)/3). Three cycle blocks have T(S)=L. The only other rank-three block partition is a theta and a cycle of length c>=3, with T(S)-L<=floor((n-c-4)/3) by the exact theta formula. This is sufficient unless c=3, n=3q+1, and all three theta arms have length q. In this exceptional case q>=3, T(S)=4q+1, and the required upper bound is 4q. Since a rank-two noncycle block is a theta, its reduced kernel has two vertices and three parallel edges in distinct series classes; the exceptional S itself is the balanced theta plus the attached triangle.

Let v be the attachment vertex. Since G is 2-connected, G-v has an edge ut joining the triangle outside v to the theta outside v. We exhibit a spanning even-set tour improvement of at least one, using the bound |F|+2(c(F)-1) for every spanning even subgraph F, where isolated vertices count in c(F).

If v,t are on the same theta arm (including branch endpoints), begin with the triangle and the cycle on the other two arms, of bound 4q+1. Take the symmetric difference with the cycle made of the omitted v-t segment of length d, the added edge ut and the triangle edge vu. The triangle minus vu remains connected. The even-set size increases by d; the component count decreases by d, except when both endpoints are the two theta branch vertices, when it decreases by d-1. The tour bound therefore decreases by d or by d-2=q-2>=1.

If v,t are interiors of different arms, begin with the triangle and the two-arm cycle omitting the arm containing t. Let alpha,beta be the distances from v to the two branch vertices along its arm, and gamma,delta the corresponding distances from t. XOR the cycle through v, the first branch vertex, t, u and back to v. The edge count changes by gamma-alpha, and the component count by alpha-1-gamma: the retained cycle segment and other arm connect the old main component; the alpha-1 removed internal vertices become isolated; gamma formerly isolated vertices are attached. Hence the tour bound changes by alpha-gamma-2. Using the second branch instead gives beta-delta-2. Since alpha+beta=gamma+delta=q, one change is at most -2. This proves T(G)<=4q also in the exception and establishes the lemma.

## 4. Absorption and the small-order exception

Choose a minimum feasible subset B of size tau. Its support is spanning, connected and bridgeless. Each retained direct lies in a two-edge cut, since otherwise deletion would preserve these properties. Series suppression and cosimplification therefore yield fully subdivided noncycle blocks; the exact support LP value is L=L0+tau and its cycle rank is s=r-8+tau. The original tour is no larger. All the previous support bounds apply to this support even though it need not be an optimal integer cover.

There are eight distinct direct edges, so the reduced kernel has k>=5 vertices; its nondirect edges number k+r-9. Thus n=L0+9-r>=2k+r-9>=9. If tau=2 its cover gap is zero, handled by the [half-unit theorem](half-unit-cover-gap-agent11.md). If tau=3 the gap is <=1, handled at s=3 by section 3 and at higher ranks by the [rank-four and rank-five unit-gap bounds](four-thirds-cover-gap-agent11.md). If tau=4 the gap is <=1 and s>=4. If tau=5 the gap is <=4/3 and s>=5; the [four-thirds-gap theorem](four-thirds-cover-gap-agent11.md) applies when n>=10.

For n=9, necessarily k=5, r=8 and the nondirect skeleton has four edges, each of length two. Only tau=5 needs attention:

- c=2: A has cycle rank one, hence at least two nonbridge edges (it is loopless) and at most two bridges. Select two distinct cross links, covering the quotient cut. Each bridge group has its two masks differing by the quotient mask, so a selected cross link belongs to one of them; at most one row in that group is uncovered. Add one direct per uncovered row. At most four directs suffice, contradicting tau=5.
- c=3: A has cycle rank two, hence at least three nonbridge edges and at most one bridge. If all three intercomponent pairs are nonempty, select a quotient triangle. For a bridge split in a component, assignments putting the other two components on opposite sides already cross the selected edge between them. The two remaining assignments have complementary masks on the selected cross links, so at most one is uncovered. One additional link suffices, contradicting tau=5. If an intercomponent pair is empty, the two peripheral quotient cuts have disjoint direct masks and each needs capacity two, giving H>=L0+4.
- c>=4 already gives H>=L0+4.

Thus in every remaining tau=5 case at n=9 the cover gap is <=1, and the rank-five unit theorem applies. This completes the disconnected eight-direct theorem. The remaining structural obstruction is a block with eight directs and connected nondirect skeleton, or one with at least nine directs. No unrestricted graphic-TSP solution or additional original-problem count is asserted.
