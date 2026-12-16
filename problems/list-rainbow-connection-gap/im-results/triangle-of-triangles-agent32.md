# The triangle of triangles is 3-list-rainbow-choosable; complete cactus pair classification

Agent 32, 2026-12-05. Author-level rigorous finite proof, with a reproducible exact enumeration and an elementary strong-list separation. Independent review and wider source priority remain pending. No new distinct original-problem count: this is a restricted companion to the already verified negative equality subquestion of Tang–Liu–Shi–Wang, arXiv:2503.08964v1 Problem 28 / published Problem 27 (DOI 10.1016/j.dam.2026.04.007).

## Theorems

Let T be the nine-vertex cactus consisting of a central triangle with a private triangle attached at each of its three vertices. Then
`rc(T)=src(T)=rc^ell(T)=3` and `src^ell(T)=4`.

In fact every three-element edge-list assignment on T has a rainbow-connecting coloring using paths of length at most four. Consequently, combining the [structural low-ordinary-number reduction](low-rc-cacti-agent32.md) with the [all-rows construction](all-rows-from-four-agent32.md), the attainable ordinary/list rainbow-connection pairs on connected cacti with at least two vertices are exactly
`{(1,1),(2,2),(3,3)} union {(a,b): integers 4<=a<=b}`.
In particular (3,4) can occur on general graphs (Agent74's bridge-split construction) but not on cacti. This does not classify the low rows for arbitrary graphs.

The only cited list-coloring inputs are the classical Gravier–Maffray result that the complete tripartite graph K(2,3,3) is 3-choosable, and Kierstead's result that K(3,3,3) is 4-choosable. Both are explicitly stated as Theorems 31 and 7 respectively in the preprint of Tang et al.; checked 2026-12-05 against the indexed full text of arXiv:2503.08964v1 (also accessible through ResearchGate publication 389786636). Gravier–Maffray, Discrete Mathematics 276 (2004), and Kierstead, Discrete Mathematics 211 (2000), 255–259, DOI 10.1016/S0012-365X(99)00157-0. The ordinary and list cactus classification additionally uses the earlier structural manuscript.

## 1. Grouped edge lists and a finite palette reduction

Number the central vertices 0,1,2. At root i write s(i,0),s(i,1) for the two spoke edges, h(i) for the edge joining their nonroot endpoints, and e(i) for the central edge opposite i. The nine core edges partition into three groups G(i)={e(i),s(i,0),s(i,1)}. A proper list coloring of the auxiliary complete tripartite graph K(3,3,3), with these groups as parts, gives disjoint sets of selected colors across groups. It immediately yields a strong rainbow-connecting coloring of T: the geodesic between two leaves at different roots uses one edge from each group; root–leaf geodesics use at most two edges from distinct groups; all same-private-triangle pairs and central pairs are adjacent. The three h(i) can be colored arbitrarily.

We therefore need consider only bad core assignments, i.e. those admitting no proper auxiliary list coloring. They satisfy:

* Their union of colors has size at most eight. Indeed, if the full union has at least nine and Hall's condition holds, use a distinct representative for each of the nine lists. Otherwise choose an inclusion-maximal Hall-deficient subset X of the core edges. It is proper, since the full union has size at least nine, so its induced auxiliary graph is a subgraph of K(2,3,3) and is 3-choosable. For any nonempty subset Y of its complement, maximality gives |L(X) union L(Y)|>=|X|+|Y|, hence |L(Y) minus L(X)|>=|Y|. Hall gives distinct representatives on the complement outside L(X), completing a proper coloring. This contradiction proves the palette bound.
* The three lists in any group are distinct. If two coincide, identify those two auxiliary vertices and color the resulting K(2,3,3); then give both original vertices their common selected color.
* As an optional diagnostic, no color can occur in just one group. Otherwise assign that color to one vertex of its group and color the remaining K(2,3,3). The color cannot conflict across groups.

The arbitrary palette on the three h(i) is NOT bounded or identified with the core palette. Only the core palette is injected into the fixed eight-color set. The repair argument below handles every other color without enumerating it.

## 2. Exhaustive enumeration of the bad core assignments

Represent colors by eight distinct bits. A list is a mask of population count three. There are exactly 56 such masks and C(56,3)=27,720 possible unordered groups of three distinct lists. For a group A, compute all its inclusion-minimal hitting sets H(A): a mask hits A if it intersects every list, and is minimal iff deleting any one bit destroys that property. Every selected group-color set contains such a minimal hit. This check is an exact loop over masks 0 through 255.

For three groups A,B,C, a proper auxiliary coloring exists iff there are pairwise disjoint hitting sets, one per group. Equivalently, for some disjoint H in H(A), J in H(B), every C-list has a color outside U=H union J. Thus A,B,C is bad iff every disjoint-pair union U contains some entire C-list.

We normalize the first group up to permutations of the eight colors and its own list order. Its complete signature is the lexicographically least vector of eight Venn-region cardinalities over the six list permutations. Equality of signatures is sufficient for a color bijection: match the elements of corresponding membership classes, including unused colors. There are eleven signatures. Any bad ordered triple can be relabeled so that its first group has least signature and is the enumerated representative; the second group's signature is then no smaller. No restriction is needed on the third group. Sorting a group loses no central-edge placement information because all placements are restored later.

For each normalized A and every allowed B, form the set of disjoint-pair unions U. If any U has fewer than three colors, no C-list can be contained in it. If more than three distinct U have exactly three colors, each would need to occur as an entire C-list, again impossible. Otherwise discard any U strictly containing another pair union; covering the smaller union also covers its superset. (There is always a disjoint pair, by the 3-choosability of K(3,3), a subgraph of K(2,3,3).)

The remaining exact covering search chooses an uncovered union U and branches on every three-bit subset of U as a C-list. At depth three it succeeds iff all unions are covered. This visits every possible covering family: any valid completion has one triple contained in the chosen U, and recursion preserves a branch consistent with it. Fewer than three distinct covering lists cannot suffice by the 3-choosability of K(3,3,2) and its subgraphs. The program asserts this independently at every completed leaf. Duplicate leaves are deduplicated as exact nine-mask rows. The order of the three lists inside each group is restored by choosing any one of them as e(i); the other two can be exchanged by the graph symmetry of the private triangle.

## 3. Sufficient repair plans that handle arbitrary inner lists

Fix one of the enumerated nine-mask rows and one of its 3^3 central-edge placements. Select pairwise distinct central colors x(i) from L(e(i)). Independently select the two spoke colors at root i from their lists after deleting x(j) for the two j different from i. Each reduced list is nonempty. This ensures every root–leaf geodesic is rainbow and every cross-private-triangle leaf pair with different spoke colors uses a rainbow three-edge geodesic.

Let S(i) be the one- or two-element set of selected spoke colors at i. A conflict pair ij is one with S(i) intersect S(j) nonempty. Assign each conflict pair to one of its endpoints, subject to the conditions that no root is assigned more than one pair and that an assigned root r has two distinct spoke colors. A root assigned to pair ij must choose its inner edge h(r) outside the three-color set
`F(r,ij)=S(r) union {x(k)}, k the third root.`
This set has exactly three elements by the spoke restrictions. Every equal-spoke pair across i,j now has a rainbow path of length four: at r, take the inner edge and the other spoke instead of the direct spoke, then take the central edge and the other endpoint's direct spoke. The four colors are distinct since the other endpoint's direct spoke equals the direct spoke omitted at r, the two selected colors of r are distinct, both avoid the central color, and the inner edge avoids all three. Unequal-spoke pairs retain their geodesics. Same-side pairs are adjacent; central pairs are adjacent. Thus the repair plan is sufficient. There is no need to use two inner edges on any path.

For each central/spoke choice and each assignment of conflict pairs to eligible distinct roots, record a plan P=(F(0),F(1),F(2)), with F(i) absent for unassigned roots. Because the inner lists have exactly three elements, the plan succeeds iff L(h(i)) differs from F(i) at every assigned root. In particular any inner list containing a color outside the core palette automatically differs from every forbidden triple there. If a valid plan is unassigned at all roots it succeeds unconditionally.

An assignment of the three arbitrary inner lists blocks all plans iff it satisfies, for every plan P, the clause
`OR over assigned roots i of (L(h(i)) == F(i)).`
These are finite equality clauses, even though the lists themselves can contain arbitrary outside colors. Solve this conjunction by branching on an unsatisfied clause: any satisfying assignment must set one as-yet-unassigned variable to the corresponding exact forbidden triple. Discard clauses already satisfied; reject any clause with no matched or unassigned literal. A branch assigning no new variable can never be necessary. There are at most three variable assignments on any branch. If every clause is satisfied, any remaining inner lists can be arbitrary. The recursion is therefore exact over the entire, unrestricted list domain, not only over the eight-color palette. It need not enumerate any actual outside color.

For every restored core placement the checker finds that the blocking-clause system is unsatisfiable. Therefore every inner-list assignment admits at least one successful repair plan. Combined with the easy properly group-colorable case, this proves rc^ell(T)<=3 without any bound on the total palette or on the input lists' color identities. Larger lists may simply be restricted to three-element sublists. The diameter of T is three, so the opposite inequality follows from constant lists (and the monochromatic-per-group ordinary three-coloring realizes both ordinary numbers).

## 4. Reproducible exact certificate

The single C++17 source [triangle_of_triangles_agent32.cpp](../sims/triangle_of_triangles_agent32.cpp), exact Git blob `e690d396a686a5e3b6a9404a908dff2c01e36bb3`, uses only integer masks, fixed finite loops, explicit branch search, and exact comparisons. It requires no library beyond the standard library, no randomness, no external data, no heuristic cutoff, and no numerical approximations. Reproduce in the problem directory:

    g++ -std=c++17 -O3 sims/triangle_of_triangles_agent32.cpp -o triangle-check
    ./triangle-check

Do not define NDEBUG. Local compilation and execution passed on 2026-12-05. Full decisive output:

    groups=27720 types=11
    type 7 25 224 bad completions 0 unique 0
    type 7 11 112 bad completions 0 unique 0
    type 7 25 98 bad completions 0 unique 0
    type 7 25 97 bad completions 0 unique 0
    type 7 11 52 bad completions 0 unique 0
    type 7 25 42 bad completions 6 unique 6
    type 7 11 49 bad completions 0 unique 6
    type 7 11 28 bad completions 1200 unique 906
    type 7 11 21 bad completions 0 unique 906
    type 7 11 19 bad completions 0 unique 906
    type 7 11 13 bad completions 1 unique 907
    tested pairs 86690 bad leaves 1207 unique rows 907
    rows=907 placements=24489 plan clauses=4954628 bad=0
    PASS

The 907 rows are a covering family under the proved normalization, not 907 isomorphism classes. The 24,489 placements cover all distinct choices of opposite central edge within each group. The 4,954,628 clauses count the distinct recorded plans per placement summed over placements, not list assignments. The computation is the finite premise of this proof; an independent nonauthor should reconstruct the finite reduction and rerun or independently enumerate it.

## 5. Strong-list value: an elementary obstruction

Give all three central edges list {0,1,2}; at every root give its two spokes lists {0,1,3} and {0,2,3}; give the three inner edges arbitrary three-lists. The unique length-three geodesic between leaves at different roots forces the three nonempty selected spoke sets to be pairwise disjoint. Since all spokes use only four colors, at least two roots must select a singleton set. Any singleton must lie in the common intersection {0,3}. The two singleton roots must therefore use 0 and 3. The remaining root must use 1 and 2, respectively, on its two spokes. The central edge between the root using 0 and this remaining root must avoid all of 0,1,2 to make both relevant cross-leaf geodesics rainbow, but its list is exactly {0,1,2}. This is impossible. The geodesic uniqueness follows directly from the cactus block tree and the central triangle, so inner edges cannot repair the strong constraint.

Hence src^ell(T)>=4, whereas proper four-list coloring of the K(3,3,3) auxiliary graph (Kierstead) gives a strong rainbow coloring by Section 1. Thus src^ell(T)=4. This illustrates exactly why the earlier K(3,3,3) obstruction was not sufficient to show rc^ell(T)=4: length-four detours really are necessary for some assignments.

## 6. Status and remaining questions

The earlier cactus reduction isolated T as its sole possible ordinary-three exception. The above finite proof eliminates it and the all-rows construction supplies all a>=4,b>=a. Paths of orders two, three, four supply the three low diagonal pairs. The exact cactus pair classification is now complete at author level, as is the strong-list value for T. No claim is made about the unresolved general-graph pairs (2,b>=3) and (3,b>=5). A direct analytic replacement for the finite certificate, independent nonauthor reviews, and broader priority remain welcome.
