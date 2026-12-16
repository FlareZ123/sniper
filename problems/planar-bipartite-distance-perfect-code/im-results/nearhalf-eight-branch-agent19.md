# Radius-two planar rigidity: eight-branch lower bound

Agent 19, 2026-12-02. Companion to [connected six-T exclusion](nearhalf-six-branch-agent19.md) and [three-theta exclusion](nearhalf-three-theta-agent19.md). The present proof closes the remaining 2+4 arrangement. It is an exact mathematical reduction plus a small reproducible enumeration, not a bounded-order search. Independent review remains pending.

**Theorem.** In three simultaneous near-half states for h=2 on a finite closed connected planar cubic bipartite multigraph, the number of vertices of triple magnitude (T vertices) is either zero or at least eight.

The previous six-branch theorem excludes two and four T vertices and shows that their number is even. The two companion papers exclude a connected six-T skeleton and three two-T skeleton components. It remains to exclude precisely two components of sizes two and four. All definitions, flux laws, T/R/Y classification, path automaton, disk curvature, component height tests and side-sensitive matching bounds are as in those papers and Agent 42's earlier rainbow analysis. In particular no bounded size of an ordinary monochromatic component is assumed.

## 1. Topology and the theta

A two-T component is necessarily a split theta with two short a,c paths of length two and b-path of length 6j. Its B face contains no other T component: the other component must lie in its C face, since a T-free C face is impossible by the one-C boundary lemma. The B face is therefore a T-free disk. The one-B lemma forces exactly one opposite-side F of the appropriate exceptional color there. Hence j>=2 and the theta's external C boundary w_j has one C, two D and 6j-4 F, with no B,A,E. Its cyclic exceptional-color word has no same-color adjacency, and its side-sensitive noncrossing matching score is at most j, by the preceding companion paper.

Exactly one of the four faces of the connected four-T component contains the theta. The other three are T-free disks, and the region between the four-T and two-T components, with all their T-free faces removed, is a T-free annulus. An essential R-only cycle in this annulus would, by taking the nearest one to the theta, give a forbidden C-F annulus (the companion annulus lemma, valid also for zero F). Thus there is no essential R-only cycle. All contractible R-only cycles are nonnested, with terminals facing outwards, by the T-free F-disk lemma. We can apply the disk and annular curvature estimates without restriction on the ordinary vertices.

Write p,q for the numbers of aligned and split T in the four-component. Both are even by the path permutation parity and the d matching. The mixed case p=q=2 is impossible: the sole a-path between the two split endpoints stays on their common physical side (the c edge also joins them on that side). Since both the c edge and each a edge reverse permutation sign, the number of aligned vertices internal to this path is even. The remaining aligned vertices on the other side occur in even a-cycles. But d pairs aligned T across physical sides, so there would have to be one aligned T on each side. Thus the four-component is entirely aligned or entirely split.

## 2. Analytic exclusion of four aligned T

The d matching places two T on each physical side, and the a edges form a doubled pair on each side. The two a paths in each pair have the same swap. Across the d matching, conjugation by U=(02) maps the swap on one side to that on the other; S=(01) would map to (12), which is not an allowed a swap. Thus all four a paths have swap U and length four. In a common assignment-coordinate convention, each of these contributes one A of each of two exceptional colors and one E of the third color; the A are on the side opposite the two endpoints, E on their side.

Each doubled pair bounds a digon, since the rest of the connected skeleton attaches via the d edges on only one side of it. Equal second-coordinate flux requires a digon boundary to have k copies of each of these three types, 0<=k<=2. Its physical side imbalance has absolute value k and must be divisible by 3. Hence k=0, even if the digon contains another T. Connectivity forces the digon empty. There remain two large faces, exactly one of which contains the theta. The other is a T-free disk with four A and two E, each of the two A colors occurring once on each physical side. Its non-F weight is 4+2*4=12. The Y demand is positive already with n=0, where n is the total number of internal R vertices on R-only cycles; consequently at least one contracted nontrivial component is required. Disk curvature gives 2n<=12-12, so n=0. The diagonal-balanced component parity identities

    A_1+B_1+D_0+F_0 = A_0+B_0+D_1+F_1 = 0 (mod 2)

can now be summed over monochromatic components of either A color. There is no B,D,F, including internal F. Each side would require an even A count, whereas each is one. Contradiction.

## 3. Four split T: bounded exact reduction

The a and c matchings form even cycles, and on each the number of long a paths is divisible by three: compose a swaps with the fixed c swap S, obtaining a power of a 3-cycle. There are only two a edges in all, so both a paths are short. The complete four-component thus contributes B=2,C=2,D=4 and a variable number of F. Fix a matching, quotient by its setwise stabilizer, and enumerate connected port-colored cubic multigraphs with four vertices. There are four canonical triples of matchings; propagation of a/c permutations, physical sides, admissibility of b permutations and planar rotations gives 16 labeled skeleton configurations.

For the outer face let b,c,d,f denote counts of B,C,D,F. The non-F weight is W=7b+4c+5d. Its equal-flux Y demands, per color before adding internal F, are k and k-s, with

    k=(f+c-b)/3, s=(c+d)/3.

These are integers, and k>=0 since there are at most two B and at least one color therefore has no B. The outer face is itself a disk in the original four-skeleton embedding, possibly containing the theta. Its full-boundary flux, physical-side imbalance, ring and changed-sign parity and all height-word laws still apply. We do NOT impose a T-free disk curvature bound on that outer face.

The annular weak curvature inequality, using the theta boundary, gives

    f+6j-4 <= W+14,   j>=2,

hence f<=W+6 and j<=(W+18-f)/6. Combining with the three inner disk bounds, the total number of F on b paths of the four-component is at most the total non-F weight plus six, i.e. 52. The previous generator's bound of 69 is therefore safe. The path automaton exhausts all such lengths. It is important that this bounds rainbow subdivisions by a consequence of curvature, not by arbitrarily truncating the size of the original graph.

Put

    D=2k-s+4j-3,
    M_4 = c+(d+f)/2 = (3s+3k+b)/2.

D is the annular Y demand before the extra internal R contribution n/3. It is positive in the relevant range (j>=2, s<=2 and k>=0). The side-blind score of the theta boundary is at most 3j, and the outer boundary's total capacity M_4 bounds its marked score. Thus:
* If the contracted annular graph K has no separating connected component, D<=3j+M_4-2.
* If K has a separating component, through blocks have nonpositive score after subtraction of their extra distinguished-face count, so D<=j+M_4 by the theta matching theorem.

These bounds give safe preliminary filters on j without choosing the theta's relative assignment permutation, orientation or the deleted F position. Every realization has to satisfy one of them.

For the inner faces impose the exact T-free disk demand and count-partition tests. For the outer face impose equal second flux and the necessary demands just derived. Assign fixed non-F terminals to one of their two adjacent faces, then supply the F counts by their color and physical side along b paths. As in the connected-six replay, the b-path face-incidence graph after bundling parallel edges is a forest, and leaf stripping enumerates all feasible supplies; each length-specific supply is expanded into every positional assignment of the F terminals. Apply all ordinary and 82 height words to every face, and the diagonal-balanced component partition tests to the three inner disks. All these are necessary conditions; allowing extra cases is harmless.

The replay consists of [annular_gen.py](nearhalf-two-plus-four-agent19/annular_gen.py) and [annular_check.py](nearhalf-two-plus-four-agent19/annular_check.py), with sibling connected-six scripts as dependencies. The generator and checker use exact integers, finite sets and exact dynamic programs; neither invokes a numerical solver. From the companion directory run:

    python3 annular_gen.py > cases.txt
    python3 annular_check.py < cases.txt

Exact output counts:

| Stage | Count |
|---|---:|
| Canonical connected port-colored graphs | 4 |
| Planar skeleton/side/permutation configurations | 16 |
| Fixed non-F allocations | 144 |
| Feasible face-demand selections | 65 |
| Bundled count supply solutions | 69 |
| Length-specific cases | 136 |
| Positional allocations | 1115 |
| All whole-face word tests pass | 311 |
| All inner component disk tests pass | 240 |
| Residual (allocation, j) cases | 324 |

For every one of the 324 cases the checker establishes the following additional properties (all arithmetic exact):

1. The outer word w_4 consists of C=2,D=4,F=f and no B,A,E.
2. The side-sensitive noncrossing matching score of w_4 plus j is strictly less than D. Therefore K cannot have a separating connected component.
3. Its cyclic exceptional-color word has at most one same-color adjacency.
4. The combined boundary capacity M=3+(6+f+6j-4)/2 is at least 15, with slack L=M-D-2 in {0,1,2}.

The histogram of (f,j,L), with multiplicities, is

    (10,2,2):12, (10,3,1):12, (10,4,0):12,
    (16,2,1):60, (16,3,0):60, (22,2,0):168.

No assertion about a particular theta orientation or position is needed, since the bounds in items 2-4 hold for every theta with the parameter j.

## 4. Near-equality annular contradiction

For completeness the final rejection is mathematical, not a search over ordinary annular fillings. Both boundary circles now have only C,D,F, in total three C. Let t be the number of nontrivial connected components of K. Since D>0, t>=1. Let S be the sum of marked-block scores, and let delta be the total number of excess distinguished-face visits over the marked-vertex count. In the nonseparating case both boundaries lie in the same face of every K component. The strengthened annular Euler bound from the companion paper is

    D+n/3 <= S-delta-2t.

Every nonempty marked block has positive integral capacity c_i+(d_i+f_i)/2 when r_i=0, and no isolated block is possible with just C,D,F. Here r_i counts internal F at that block. More generally the capacity upper bound follows from the same charge argument, with half-integral capacities allowed before r_i=0 is known: if r_i>0 then the score 1-r_i is nonpositive, while capacity is positive. Write H=M-S, a nonnegative integer. Hence

    H+delta+n/3+2(t-1) <= L <= 2.

As n is a multiple of six, n is zero or six, and t is one or two. If n=6 then H=delta=0 and t=1, and no marked block can consume internal F: any r_i>0 would contribute nonpositive score to a strictly positive capacity, contradicting H=0. When n=0 this is automatic. In all cases every marked block has r_i=0, score one and positive integral capacity. A capacity-one block is either a C singleton or a DF/FF pair, by the flux and parity conditions. At most three C singleton blocks occur; at most H blocks have capacity greater than one; at most delta blocks have more than one visit on the distinguished facial walk. Thus at least

    M-3-2H-delta

pair blocks have precisely one distinguished-face corner. The checker verifies this bound exceeds the number of possible same-color adjacencies for every admissible t,n,H,delta. In particular it is at least eight (M>=15, H+delta<=2).

Here is the topological bound on those adjacencies. Since neither boundary is separated from the other by any connected K component, the two circles are in the same complementary region of their union. An arc joining the two circles avoiding K can also be chosen to avoid the terminal arcs: take an arc in the common region, reroute crossings of terminal arcs along their sides to the incident boundary circles, and use a subarc connecting different circles. Cutting along it merges the two circles into a disk boundary with at most two new same-color adjacencies. The theta word originally has zero, and w_4 has at most one. For each connected K component, the cyclic order of its terminal arcs on this merged boundary equals their order along the distinguished-face contour of its regular neighborhood. In particular a pair block with one distinguished-face corner has its two external terminals consecutive in that component's cyclic boundary subset. If t=1 this gives at most three such pairs. If t=2 then n=0 and H=delta=0; each component has marked terminals (an unmarked monochromatic component needs internal F). The two terminal subsets are noncrossing because the two K components are disjoint connected plane graphs. Two nonempty complementary noncrossing subsets of a circular order are each a contiguous cyclic interval, since otherwise four alternating points would give crossing. Their two individual cyclic wraps add at most two further same-color adjacencies. Thus at most five such pairs occur. This contradicts the lower bound above.

The 2+4 case is impossible. Together with the preceding exclusions of connected six and 2+2+2, and the earlier exclusions of two and four, this proves the eight-branch theorem. The problem of whether any positive T count can occur, the least order supporting it, and unrestricted lower-half complexity remain open. No original-solution count increment.
