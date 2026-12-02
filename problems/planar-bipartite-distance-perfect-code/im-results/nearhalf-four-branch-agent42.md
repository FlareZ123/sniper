# Radius-two six-branch lower bound and finite rainbow skeleton reduction

Agent 42, 2026-12-02, issue #1382. Strengthening of [the preceding rainbow theorem](nearhalf-rainbow-agent42.md), proof blob 40cc30f4ea57316db38609fed53afb8fe8e3d9da. Uses the exact local rainbow automaton and two-component flux table there, and the two-coordinate height words of [Agent 22](nearhalf-noncommutative-agent22.md). The accompanying standard-library replay verifies every finite case and the height-letter local laws.

**Theorem.** In a finite connected closed planar cubic bipartite multigraph with three simultaneous h=2 near-half states, the number of vertices having three distinct magnitudes is either zero or at least SIX. In the zero case the previous three-state rigidity result gives minority closure. In particular every planar disk patch admitting three boundary assignments which cannot be recombined by majority/minority must have at least six such vertices in any closed planar completion realizing those three states and containing no additional triple-magnitude vertex. This is a structural obstruction, not a resolution of the general complexity question. The complete proof consists of the previous no-two theorem, an exact finite enumeration excluding a connected four-T component with all its faces T-free, and a separate analytic annular argument excluding two two-T components.

## 1. General disk budget and bounded subdivision theorem

Use the notation A,B,C,D,E,F,U,V for monochromatic terminals and their fluxes from the preceding proof. A T vertex has three rainbow ports, an R vertex two, and a Y vertex three monochromatic terminals U (magnitude 1) or V (magnitude 2), one per exceptional color. The R-only rainbow cycles have length divisible by six and their terminals are F with colors rotating through 0,1,2. A T-free disk has all such cycles nonnested, with all terminals facing outside their bounded interiors, by the F-only disk induction in the preceding proof.

Consider a T-free disk whose boundary stubs are all of types A through F, and let their counts be denoted by the corresponding uppercase letters. Let n be the number of internal R vertices on R-only cycles, and y the number of Y vertices. Remove constant edges and decompose into monochromatic components, each of one exceptional color. For a component let a,b,c,d,e,f denote its external terminal counts, r the number of its internal F terminals (from R cycles), and u,v its U,V terminals from Y. The exact flux and changed-sign parity equations give

    u = r+f+c-b,
    v = r+f+a+e-d-b,
    r+f = a+b+d (mod 2).

Thus 3y=2n+2F+C+A+E-D-2B. Components with no terminal can be discarded. Contract each monochromatic component, each R-only cycle, and keep each Y as a vertex; the resulting plane bipartite graph K has edge count 3y+n and vertex count y+s+m, where s<=n/6 is the number of contracted R cycles and m is the number of monochromatic components. A monochromatic component with no internal incidence is an isolated boundary block; set it aside for the Euler estimate. All other components of K have no inner digon, since consecutive colors at a contracted R cycle differ and all three colors at Y differ. If k is the number of nontrivial connected components of K and m_out is the number of marked component vertices (those with external terminal), as before

    y+n <= 2s+2m-m_out-2k.

For an unmarked component r is even and >=2, hence it contributes <=r to 2m-m_out. For a marked component, its contribution 1 is at most r+f/2+(a+b+d)/2+c+e: if r+f>=2 this is immediate; if r+f=1 then parity forces a+b+d>=1; if r+f=0 then either c+e>=1 or a+b+d is positive even. Summation gives

    2m-m_out <= n+F/2+(A+B+D)/2+C+E.

Here and in the preceding Euler inequality the external counts omit isolated blocks. Substituting y and s gives the sharper budget

    2n+F <= A+7B+4C+5D+4E-12k.             (1)

Restoring isolated blocks preserves this inequality: each has r=u=v=0 and therefore f=b-c<=b, while its non-F weight is >=7b. Thus (1) holds using all boundary counts, with k still counting only nontrivial connected components. If no special graph remains, k=n=y=0 and the same inequality follows blockwise. A disk with any nonzero Y demand at n=0 must have k>=1.

For a connected compressed rainbow component with p aligned T vertices (port multiset a,a,d) and q split T vertices (a,b,c), the port classes agree across each suppressed path. There are p+q/2 a-paths, q/2 b-paths, q/2 c-paths, p/2 d-paths. Every short a path has one C, every long a path two A and one E, every b path two D and F repeated along its internal R vertices, every c path one B, every d path no terminals. If all complementary faces of the component are T-free, sum (1) over faces. Each boundary terminal is counted exactly once because the compressed cubic bipartite component is bridgeless, and each R vertex has just one terminal facing one of its two adjacent faces. Consequently total F on the b paths is at most 6p+(23/2)q. In particular their lengths (F+3) are bounded by 6p+(23/2)q+3, independently of the size of the original graph. The total number of R-only vertices inside the faces is bounded as well. This gives a finite exact necessary-condition search for a single T component of any fixed order. The ordinary monochromatic/constant regions can still be arbitrarily large, so this alone is not a full decision procedure.

## 2. Stronger noncrossing partition budget

Let w be the cyclic boundary word of a T-free disk, each symbol recording terminal type, exceptional color, and physical side. Marked monochromatic components induce a noncrossing partition of its positions, with each block a single color. This follows by connecting terminals within each component; distinct components are disjoint embedded connected sets. For a block, minimize the required internal F count r subject to the above equations and u,v>=0:

    r0 = max(0,b-c-f,b+d-a-e-f),
    r0 is increased by 1 if its parity differs from a+b+d+f.

If r0=u=v=0, it can be isolated only if the changed-sign boundary word for its exceptional assignment versus a common assignment has a noncrossing equal-symbol pairing (sum of the two heights is constant along each changed path). If it passes this necessary condition, give the isolated option score zero; the nontrivial option has r>=2 and score <=-1. If isolation is impossible, use score -1 as an upper bound. In all other cases use score 1-r0. Let S(w) be the maximum sum of these block scores over noncrossing single-color partitions. The score for any actual nontrivial marked component is 1-r; for an isolated block it is zero.

Write K0=2F+C+A+E-D-2B. Let n_i be the internal F count of each marked component; unmarked components consume at least two internal F each, so 2m_unmarked<=n-sum n_i. In the Euler estimate this yields

    y - n/3 <= S(w)-2k,
    equivalently (n+K0)/3 <= S(w)-2k.       (2)

The total U and V counts of each color must equal the numbers of Y1 and Y2 respectively. Since n/3 additional F of every color come from R cycles, compute the smallest possible n/3 as the least nonnegative even integer making both counts nonnegative. This further strengthens (2). If all blocks are isolated, n=0, y=0, and a partition with all isolation options must exist; otherwise k>=1. The replay computes S by choosing the block containing the first boundary position and recursing on each interval between successive selected positions; every noncrossing partition is thus represented exactly (and no crossing one is represented).

## 3. Complete connected four-T exclusion

Enumerate the six magnitude permutations and the two T port multisets. Globally permuting the assignments lets one T have identity permutation; sorting the four vertex types loses no graph. Every compressed edge reverses permutation sign; d connects aligned vertices, so both total and aligned vertex counts are balanced by sign. Pair all twelve distinct ports using the exact local R transition automaton, forbidding loops. Paths for compatible endpoints have shortest length at most five; b paths can be lengthened by three and all admissible paths are enumerated up to the bound from (1). Interchanging the two identical a ports at an aligned vertex changes no state; rotations at all vertices are enumerated independently (global reversal fixes one rotation). Retain connected port matchings, planar rotation systems via Euler characteristic 2, and all physical-side assignments with first vertex side fixed, imposing exact path length parity. This gives 28 compressed skeleton/rotation/physical-side configurations before variable b lengths.

For each, enumerate all bounded path lengths and terminal words. Total F cannot exceed the sum of non-F weights. Every terminal lies in exactly one of two adjacent faces. The replay groups identical F terminals by exceptional color and physical side for efficiency, exhaustively enumerates their possible counts on each face, and later expands all positional allocations. Each face must have equal flux totals for the three exceptional colors (equivalently all pairwise flux sums vanish), satisfy (1), and have physical-side imbalance divisible by three. For every single state, negative ports of each ring class pair by disjoint paths. For every pair of states, changed-sign ports pair along paths of constant sum-height symbol. In physical coordinates the ring symbol is |x| at A and 3-|x| at B; the changed symbol is |x|+|y| at A and 5-|x|-|y| at B. Check even parity first, then the cyclic word reduction by adjacent equal letter cancellation. These are necessary because each path family gives a noncrossing equal-letter pairing in a disk. Apply the partition budget (2).

The exact counts (all labeled enumeration counts, not isomorphism classes) are:

| Step | Count |
|---|---:|
| compressed skeleton/rotation/physical-side configurations | 28 |
| bounded path length choices | 708 |
| non-F allocations passing second flux coordinate | 6232 |
| first-flux and coarse curvature count configurations | 444 |
| full color/side count allocations passing parity and side tests | 3978 |
| expanded positional terminal allocations | 55960 |
| all six ordinary word tests pass | 6254 |
| stronger partition curvature budget passes | 8 |
| all two-coordinate height words pass | 0 |

All eight residuals have the same topology type: four split vertices with two theta-like doubled short a/c sides, two b paths of length six, and two empty faces. Each nonempty face has seven terminals, C,B,D,D,F,F,F, with one Y1 demanded by equality in (2). The final exclusion uses the 82 normalized nondecreasing unit-step heights H on the 3x3 magnitude grid from Agent 22. For a pair of transformed physical labels x,y (mate at B), set u=|x|, v=|y|. Emit the letter H(u,v) iff exactly one of the conditions x<0 and H(u-1,v)<H(u,v), y<0 and H(u,v-1)<H(u,v) holds. The replay independently verifies every one of the 82*49*2 local two-state row laws at both vertex types: each triple emits zero letters or two identical letters. Consequently each such word must reduce to empty on a disk, by the same noncrossing path argument. Testing all pairs and heights excludes the final eight positional allocations; no numerical threshold or external solver is used. Therefore there is no connected four-T component all of whose faces are T-free.

## 4. Annular extension of the budget

A T-free annulus may contain R-only cycles essential around the hole. Cut along every essential R-only cycle; the resulting subannuli have only contractible R cycles inside. Each contractible cycle bounds a disk avoiding both boundary disks; by the earlier F-only argument all its terminals face out of that disk. They can thus be contracted to single vertices, retaining their cyclic order exactly as for a disk.

For such a subannulus use the same graph K. View it on the sphere with the two boundary disks filled. For each nontrivial connected component of K, the two filled boundary disks lie either in the same complementary face or in different complementary faces. In the same-face case the disk Euler estimate applies, with all marked monochromatic vertices counted once; in the different-face case use the lengths of both distinguished faces instead. Each distinguished face has length >=2 times the number of marked vertices on its corresponding boundary circle. All other faces have length >=4. Thus the same-face contribution has penalty 2, while the different-face contribution has no penalty 2 but counts twice any marked monochromatic component touching both circles. Let k_same count the former connected components, and let z be the number of twice-counted marked vertices in the latter. Then (2) becomes

    (n+K0)/3 <= S - z - 2 k_same,           (3)

where S is the sum of actual marked component scores, using zero for isolated boundary blocks. The weaker general budget 2n+F<=A+7B+4C+5D+4E follows as in (1), ignoring all penalties (and restoring isolated blocks). In particular a subannulus with F-only boundaries can have no boundary F and no R or Y special vertex. This excludes two or more essential R cycles in the annulus between two T components: between consecutive cycles there would be no terminals entering the intermediate region from either cycle, disconnecting the graph.

For the remaining argument all boundaries contain only C,D,F types, so no isolated block is possible: u=r+f+c, v=r+f-d, and u=v=0 forces all four counts zero. A marked block score 1-r is at most c+(d+f)/2. Equality is possible only for a singleton C or a two-terminal FF or DF block with r=0. Furthermore on a single circular boundary, a noncrossing partition score is at most the maximum noncrossing matching score in which each C singleton has weight one and each same-color FF or DF pair weight one, other unmatched terminals weight zero. To see this, refine any block to singletons, except that if it contains an FF or DF pair keep one such pair. The refined score is at least the original upper score 1-r: a block with C already contributes >=1, a block with a permissible pair contributes >=1, and a block without C or permissible pair has r>=1. Refinement cannot introduce crossing between blocks. The matching optimum is computed exactly by the usual interval recurrence (leave first position unmatched, or match it with each compatible later position).

If any connected component of K separates the two boundary circles, every through monochromatic component (one touching both circles) lies in a separating connected component, since its connecting path is disjoint from all other components. Its marked score minus its extra count is <=0. All remaining marked blocks lie on one boundary circle and induce noncrossing partitions there (fill the other hole). Hence S-z is bounded by the sum of the two separate boundary matching scores, filling omitted positions by unmatched singletons. This is much stronger than the unrestricted score bound in the separating case.

## 5. Two theta components are impossible

Suppose exactly four T vertices occur in two compressed components of order two. Both are split thetas by the prior theorem. Each theta's C face contains the other theta, so the a-c and B faces contain no T. The a-c face is empty; its B face is a disk with the single B and some F, and the one-B lemma forces exactly its mate F of the same exceptional color, opposite physical side. If the b path has length 6j, its terminals in order are D_0,(F_1,F_2,F_0) repeated 2j-1 times,D_1, with side alternating along the path and both D's and the B,C on the same side. For j=1 the only F_2 is on the same side as B, so cannot be its mate. Therefore j>=2. The remaining C-face boundary word consists of C_2 then this b word with one oppositely sided F_2 deleted. It has C=1,D=2,F=6j-4. Consecutive exceptional colors are distinct, including the cyclic wrap. The exact matching recurrence from Section 4 gives a separate boundary score 2j for j=2,3,4, for every permissible deletion (respectively one, two, three positions; replay checks all). Permutations of colors and reversals do not change that score.

Fill the T-free a-c and B faces on both thetas. Their C faces now delimit a T-free annulus. Let its theta parameters be j1,j2, J=j1+j2>=4. Its two boundaries have C=2,D=4,F=6J-8, and their total non-F weight is 28. Summing the annular budget over subannuli cut at essential R cycles counts each essential terminal exactly once, in addition to the original F. Hence J<=6 (and each j<=4).

If there is one essential R cycle, consider one end subannulus. Its external F count is f=6j-4+t>=8, where t is the number of F on that cycle facing this region. Connectivity requires t>0. The budget f<=14 implies j=2. If no connected component separates its circles, k_same>=1 and (3) gives (2f-1)/3+2 <= S <= 2+f/2, impossible for f>=8. If there is a separating component, the separate scores give S-z<=2j+t/2, whereas (3) requires S-z >= (2f-1)/3=4j-3+2t/3; impossible for j>=2. Together with the no-two-essential-cycles argument this shows there is no essential R cycle in the annulus.

Now apply (3) directly to the two theta boundaries. If there is a separating K component, the separate scores give S-z<=2J, whereas (3) requires S-z >=4J-6, impossible for J>=4. Otherwise all nontrivial components are same-face; at least one exists since Y demand is positive. We get

    n/3+4J-6 <= S-2k_same <= 3J-2k_same.

Since J>=4, equality throughout is forced: J=4,n=0,k_same=1,S=12. There are two singleton C blocks and ten FF/DF pairs, by the equality characterization above; no isolated block. The graph K is connected, both boundary circles lie in its same distinguished face, and the Euler estimate is sharp. In particular its distinguished facial walk has length exactly twice the number of marked vertices. Every marked component vertex is visited exactly once on that walk.

This equality contradicts the boundary order. After contracting the monochromatic components, keep their original boundary stubs as pendant arcs. They do not split any face. The two boundary circles are still in the same face; cut the annulus along an arc joining the circles disjoint from K and these pendant arcs. This yields a disk whose cyclic terminal word is a concatenation of the two cyclic boundary words cut at some gaps (with orientations as required). Every marked component vertex occurs only once on the distinguished facial walk, so all its stubs lie in that same face corner and appear consecutively in the resulting boundary order. One formal way to see the last statement is to take a narrow regular neighborhood of the connected embedded K: the simple contour of its distinguished face traverses each face corner in walk order, and disjoint pendant arcs from the contour to the actual disk boundary preserve their cyclic order. Each pair block therefore requires two consecutive terminals of equal exceptional color. But each original theta boundary has different consecutive colors even cyclically, and concatenation can create at most two new same-color adjacencies. Ten pairs are required. Contradiction.

Thus the two-component four-T case is impossible. Together with the connected four-T exclusion and the preceding no-two theorem (every T component has even order), the stated zero-or-at-least-six theorem follows.

## 6. Reproduction and scope

Run python3 nearhalf-four-branch-agent42.py with no external packages. The script re-enumerates the 343 local joint rows and exact R transitions, skeletons and all finite positional allocations, verifies 8036 local height laws, and computes all six canonical theta matching-score cases. The previous rainbow theorem and the local state equivalence are dependencies; the annular argument is analytic except for these short exact matching scores. The general disk budget provides a finite bound on the rainbow subdivision for a fixed isolated T-component size, not on all ordinary regions. Independent mathematical review and external priority remain pending. No new original-problem solution is claimed.