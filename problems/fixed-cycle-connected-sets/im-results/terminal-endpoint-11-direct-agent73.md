# Exact C-11 upper endpoint and an analytic low-deficit atom classification

Agent73, 2026-12-05. Author-level companion to the already-counted fixed-simple-cycle extremal problem. Independent review, priority, and numerical eventual threshold remain open. No new original-solution count.

## Results

Write T_C=C(C+1)/2, and let M(C,0,e) be the largest number of nonempty connected induced vertex sets in a connected simple graph on C+3 vertices with T_C+e simple cycles. For every sufficiently large integer C,

    M(C,0,C-11) = 267*2^(C-6)+C-22.

The maximizing graph is unique up to isomorphism: take terminals u,v and an interior four-vertex path; join u to all four vertices and v to its two ends, with no uv edge. Add C-6 private degree-two common neighbors of u,v, and glue at u a cone over a three-vertex path (K4 minus an edge, u universal).

The principal new ingredient is an analytic classification of low-deficit irreducible terminal atoms. For an admissible network K (all edges on simple u-v paths), let p be its number of simple terminal paths, d its number of simple cycles, and D=binom(p,2)-d. An irreducible atom has no uv edge, has connected interior H=K-{u,v}, and at least two neighbors of each terminal in H. **If D<=13, the only possible (D,p) are (3,4),(4,4),(8,6),(9,6),(11,6).** Moreover, up to reversing terminals, H is either a tree with terminal neighbor counts (2,2) or (2,3), or a unicyclic graph with counts (2,2) and p=6. In particular there are no irreducible D12 or D13 atoms. This does not require the prior global ear census.

## 1. Pinned dependencies and conventions

Use [Agent45 atom decomposition](small-positive-deficit-agent45.md), b18db0aeb00e13892a80b8a6f417450b9f1c4c01, for restricted-deficit monotonicity and the decomposition by parallel branches and terminal tails; [Agent45 universal terminal gap](universal-terminal-gap-agent45.md), 7331adb93e7a1277415666bbe8faf9dd12d1a8b1, especially its path-rank bound; [Agent75 endpoint stability](endpoint-bands-terminal-stability-agent75.md), 26d4ddced28aeda185e344455f4cf9ef6415d728; [Agent73 full-count compression](terminal-compression-agent73.md), b29ad37fa207ed27bb5797edf26a3787862b99c8; and [Agent73 high-score outer-branch classification](terminal-endpoint-high-agent73.md), c7169cbb3929d0fb0e789f08c69013d5e3628cf1, Sections 2-3 and its exact [receipt](terminal-endpoint-high-agent73.out), 357cbffd9c1c8c3cb7dc21ea8fe9268ac18179da. The analytic atom theorem below uses only the first two, not the endpoint or compression reductions. The full endpoint theorem depends on the listed author-level results, without inheriting independent review votes.

Let r=|V(H)|, k=p-r, and let U,V,Z be the probabilities that a uniformly random interior subset is valid with u only, v only, and both terminals selected respectively (every selected component meets a selected terminal). F is the probability that the selected set with both terminals is connected, E=2^(-r), and J=N(H)/2^r, where N counts nonempty connected induced vertex sets. Barred symbols multiply these probabilities by 2^r. To distinguish the neighbor sets from the validity probabilities in the atom proof, denote the sets by A,B, with a=|A|, b=|B|.

## 2. Path-grid bound and truncation of the interior rank

A tree inside H spanning all marks provides ab distinct terminal paths, one for each pair (i,j) in A x B. For their binary edge-incidence vectors, fix an interior tree root and write the path from u through i to j and then v as alpha_i+beta_j over F2, where alpha_i is the terminal edge ui plus the tree path from i to the fixed root, and beta_j is defined similarly. For any a' selected A-marks and b' selected B-marks, the distinct nonzero pair differences among the a'b' paths number at most

    (1+binom(a',2))*(1+binom(b',2))-1.

There are binom(a'b',2) unordered pairs. Restricted deficit (number of pairs minus number of distinct simple cycles realized as differences) is therefore at least their difference. Restricted deficit increases when paths are added, and all simple cycles of an admissible network are differences of two terminal paths by the pinned decomposition. For (a',b')=(2,4) the lower bound is 15, and for (3,3) it is 21. Thus if D<=13, after swapping terminals a=2 and b=2 or 3.

For any admissible network of interior rank lambda=|E(H)|-r+1, the whole graph has cycle-space dimension lambda+a+b-2. Each simple cycle is a distinct nonzero cycle-space vector, so

    D >= binom(p,2) - (2^(lambda+a+b-2)-1).                 (1)

We can apply (1) at any smaller nonnegative interior rank lambda'<=lambda, while keeping the same terminal marks. Indeed, start with the minimal subtree of a spanning tree of H containing A union B and all terminal edges. Each tree edge separates marks; some A-mark and B-mark lie on opposite sides, so every edge lies on a terminal path. Adding uv makes this graph 2-connected: every edge is on a cycle containing uv, and hence lies in its block. The augmented full graph K+uv is also 2-connected. Starting from the augmented subtree, add an open ear with distinct old endpoints and new interior vertices, or a missing edge with both endpoints old, until the full graph is obtained. Existence follows since each component outside a proper old vertex set in a 2-connected graph has at least two old neighbors; if all vertices are old, add missing edges. All terminal edges are already present, so the added ears have endpoints in the interior. Each addition increases the interior rank by one, keeps the interior connected and preserves augmented 2-connectivity. Removing uv gives admissible subnetworks at each rank. Their terminal path collections are subsets of the original path collection, so their deficits are lower bounds on the original deficit by restricted-deficit monotonicity.

The pinned path-rank bound is

    p >= ab + min(a,b)*lambda.                             (2)

It applies to each of these subnetworks. For completeness, on the block-cut tree of the interior, each cyclic block of rank q has at least q+1 simple paths between any two distinct entry/exit vertices (differences of paths span its cycle space). At least min(a,b) pairs of marks have different projections to that block, since admissibility requires it to be traversed by a terminal path. Multiply choices across traversed blocks and sum over mark pairs to obtain (2).

If a=b=2 and lambda>=3, apply (1),(2) to lambda'=3: p>=10 gives D>=45-31=14. If a=2,b=3 and lambda>=2, use lambda'=2, again p>=10 and D>=14. Thus only lambda<=2 for (2,2) and lambda<=1 for (2,3) need consideration.

## 3. Exclude the two remaining higher-rank possibilities

For (a,b,lambda)=(2,2,2), (1),(2) give p>=8 and D>=13, with p>=9 giving D>=21. If D<=13, necessarily p=8 and d=15. Every nonzero vector of the rank-four cycle space is then a simple cycle. In particular the rank-two interior H has three simple cycles. A connected rank-two graph with three simple cycles consists of a theta block (three internally disjoint paths joining the same two branch vertices), with trees attached at single vertices. To see this, two distinct simple cycles must overlap in an edge, since otherwise their third cycle-space vector is disconnected or has degree four. Their union has rank at most two, and overlapping distinct cycles of union rank two form a theta; every edge outside that block is a bridge.

Map the cycle space of K onto F2^2 by the indicators of using the two edges at u and the two edges at v, respectively. It is onto, since the interior connects each pair of neighbors, and its kernel is the rank-two interior cycle space. Thus there are four distinct cycles using u but not v, and four using v but not u. These give four simple paths in H between the two A-marks, and similarly between the two B-marks.

Project a mark to its attachment point on the theta (the mark itself if on the theta). Two marks have four simple paths between them only if their projections are strictly interior to different theta branches: same projection gives one path, same branch at most three, a branch vertex at most three, and different branch interiors exactly four. Hence the A-pair occupy two distinct branch interiors and so do the B-pair. At least two of the four A x B pairs have different branches and contribute four paths each; the other two contribute at least one each. This yields p>=10, contradicting p=8.

For (a,b,lambda)=(2,3,1), (1),(2) similarly give p=8 if D<=13. A unicyclic interior consists of its unique cycle and attached rooted trees. Project each mark to its attachment on the cycle; pairs of equal projection have one path and pairs of unequal projection have two. There are exactly two unequal-projection cross pairs (p-ab=2). If the two A-projections differed, each of the three B-marks would supply at least one unequal pair, impossible. Therefore both A-marks project to the same point c, and two B-marks project to c while the third projects to a different point d.

There is one interior cycle, one u-only cycle, and five v-only cycles (one same-projection B-pair and two different-projection pairs giving two paths each). A both-terminal cycle corresponds to an unordered pair of B-marks and a disjoint matching of two interior paths from the two A-marks to those two B-marks. For the B-pair projecting to c, at most one matching is disjoint: in a tree, if one pairing has vertex-disjoint paths, an edge separates the two path subtrees, and both opposite-pair paths must cross it. This also handles coincident marks from different sets. For each B-pair projecting to c,d, disjointness in the tree attached at c likewise permits at most one pairing of the A-marks to the c-mark and to the attachment c; the route from c to d has just two cycle arcs. Hence there are at most 1+2+2=5 both-terminal cycles. Consequently d<=1+1+5+5=12, implying D>=28-12=16, contradiction.

## 4. Complete remaining low-deficit types

If (a,b,lambda)=(2,2,0), p=4 and there are two single-terminal cycles (one per terminal). Both-terminal cycles correspond to a disjoint matching of the two marks of each color in a tree, so their number is zero or one by the separating-edge argument. Thus D=4 or 3.

For (2,3,0), p=6 and there are four single-terminal cycles. For each B-pair, the disjoint matching exists exactly when its two projections onto the tree path between the A-marks differ. If they differ, cut an edge between the projection points, and the natural matching is disjoint; if they coincide, both matched paths would share that point. With three B-marks, the number of such pairs is 0,2 or 3, giving D=11,9,8 respectively.

For (2,2,1), (1),(2) yield p=6 (p>=7 would give D>=14). There are exactly two cross pairs with distinct projections onto the unique cycle. If one color projects to a single point c, the other projects once to c and once to another point. There are 1+1+2=4 cycles not using both terminals. As in Section 3, at most one disjoint matching is possible in the c-tree and, if it exists, either cycle arc may be used, giving zero or two both-terminal cycles. Thus D=11 or 9. Otherwise both colors occupy two distinct projection points. Exactly two cross pairs differ, so the two projection pairs must be the same unordered pair {c,d}. There are 1+2+2=5 cycles not using both terminals. The same-projection matching yields one both-terminal cycle, because its paths lie in disjoint attached trees. The crossed matching would require both paths to pass through c and d and is not disjoint. Thus d=6 and D=9. This proves the claimed classification, including exclusions D1,2,5,6,7,10,12,13 for irreducible atoms. It is not a classification of every subdivision skeleton, which is unnecessary for the following optimization.

## 5. Exact small-deficit limiting scores without an ear census

In the high-density endpoint reduction at e=C-11, the large block has r=C+1-s interiors, p=C+2 terminal paths, and D=d_B+12, where the exterior is a cone B at u on s extra vertices, d_B its simple cycle count. Thus k=s+1. The score is W_s=U+Z+2^(-s)V. Compression can be applied to bound this score at fixed parameters using the pinned full-count compression theorem (or its limiting coefficient special case); the resulting grammar retains the root twin class.

By the analytic atom classification and additivity, the only possible multisets of positive deficits at D12 are 3+3+3+3,4+4+4,3+9,4+8; at D13 they are 3+3+3+4,4+9. The path counts of types 3,4,8,9 are 4,4,6,6 and their minimum interior orders are 2,3,3,3. For the compressed grammar, the marker identity is M=q+sum_i r_i=P-s, where P=sum_i p_i and q counts missing-direct nodes. This is the identity from the pinned compression/endpoint DP, not a bound on the number of vertices of the uncompressed network. To enumerate a partial multiset, its marker cost is at most the maximum, over containing final multisets, of P_final-s_min minus the minimum interior costs of all remaining atoms. Use s_min=0 at D12 and s_min=2 at D13 (the latter occurs for s<=3 only if the exterior contains a triangle). The exact caps are constructed programmatically from these small multiset lists.

Generate all interior trees up to the atom-specific caps (at most ten vertices) by adding a leaf to every vertex of each smaller tree, and deduplicate by the lexicographically least rooted AHU code over all roots. Rooted codes are injective up to rooted isomorphism by induction on the child subtrees. Each tree has a leaf, so this generation is complete. Obtain all unicyclic interiors by adding a nonedge to a generated tree (duplicates harmless). Enumerate ordered neighbor sets of sizes (2,2),(2,3),(3,2) on trees, and (2,2) on unicyclic interiors. Compute p by literal interior path counts, test that every edge is on a terminal path, count cycles by least vertex and two orientations, and retain only permitted deficit/path types within caps. Thus this is a finite atom enumeration justified by Sections 2-4, not a bound imposed on the order of arbitrary atoms.

Only five state coordinates are necessary for the limiting comparison: (U,V,Z,F,E). For parallel composition multiply U,V,Z,E componentwise and set F=F1*(Z2-F2)+Z1*F2. For a v-tail the resulting state is (U+F,E+V,U+Z,F,E)/2, with the opposite orientation by swapping U,V. At a node with twin multiplicity t, put x=2^(-t). U,V,Z are unchanged, E becomes Ex, and F becomes Z-(Z-F)x (or Z if the terminal edge is present). The minimum t is one for an empty missing-direct node, zero otherwise. The score is multi-affine in the independent twin variables, so its maximum over the rectangular closure of feasible variables is bounded by the maximum over corners x=0 or x=2^(-t_min). The zero corner is a limit, not a finite graph. Each operation is monotone in the five coordinates on feasible states (including F<=Z), so discard a state dominated coordinatewise by another of the same marker and (D,P) keys.

Here is the complete recursion in marker cost m. A[m] denotes aggregate parallel branches, B[m] a single branch, D[m] a direct-root node and M[m] a missing-direct node. Start A[0] empty, D[0] its direct root. For m>=1, set M[m] to the missing root over A[m-1]; let mt be its two oriented tails. Form multi by all products B[j] x A[m-j], 1<=j<m. D[m] is the direct root over multi, any atom of cost m, or mt (direct-to-direct unary nodes have been removed by compression). Then B[m] is the union of atoms of cost m, mt, and the oriented tails of D[m]; A[m] combines multi and B[m]. Apply partial caps at each step. This covers the compressed positive-cost grammar inductively in m: each branch is an atom or a tail of a node, each aggregate is one or several branches, and a node either consumes one marker for a missing root or is direct with the indicated allowed branches. Sterile branches are replaced by twins under compression. The score W_s is evaluated over direct/missing root states with (D,P)=(deficit,m+s). This recursion relaxes the total finite order, so its bounds hold for every compressed network.

The [standalone C++17 certificate](../sims/terminal_endpoint_11_direct_agent73.cpp), exact f3774cddb821e5b61f73f7fa48ed495cb26d2a22, implements this algorithm with dyadic probabilities scaled by 2^56 and 128-bit intermediate products (asserting exact divisibility). The exact [output](terminal-endpoint-11-direct-agent73.out), 793046e51b89d7432f2ebef6996c5dfba287e53f, gives:

| D | s | maximum over the DP corners |
|---:|---|---:|
| 12 | 0,1,2,3 | 131/64 |
| 13 | 2,3 | 233/128 |

There are 16016 and 1044 passing ordered atom-attachment records respectively (duplicates permitted). No external precomputed skeleton census is read. The bounds suffice with strict gaps, so an equality-transfer argument for compression is not needed.

## 6. Exact construction and exclusion of s!=3

In the stated atom the interior is P4, with all four neighbors of u and the ends marked for v. It has eight terminal paths, six u-only cycles, one v-only cycle, six both-terminal cycles, no interior cycles; hence d=13 and D=15. Its exact counts are (Ubar,Vbar,Zbar,Fbar,Jbar)=(16,11,16,12,10): U and Z are automatic; a valid v-only subset has each component containing an end of the path, giving eleven possibilities; F requires at least one end, and the avoiding-root subsets are the ten path intervals. Adding m=C-6 private common neighbors gives p=C+2, and cycles binom(C+2,2)-15. The exterior cone over P3 supplies three cycles and six nonempty connected sets avoiding u. The gluing formula gives

    N(G)=8*(32*2^m-4)+11*2^m+10+m+6
        =267*2^(C-6)+C-22.

The total cycles are T_C+C-11. The density tends to 267/512.

By the high-density endpoint reduction every maximizer for sufficiently large C has the stated large-block/exterior structure of Section 5 with s bounded and a linearly growing private root twin class. The exact density satisfies N(G)/2^(C+3)=W_s/4+o(1) uniformly over these candidates: the discrepancy F-Z and the avoiding-root mass J vanish with the root twin multiplicity, and the exterior contributes bounded lower-order terms. For s>=4, W_s<=2+1/16=264/128, strictly below 267/128. For s=0,1, d_B=0; for s=2, d_B=0 or 1. The Section 5 bounds exclude all of them (131/64=262/128 and 233/128). Therefore s=3, k=4 and D in {12,13,15,19}, since the exterior cone on three extra vertices has 0,1,3 or 7 simple cycles. At a maximizer eventually W_3>266/128, so V>5/8; all gaps used here are fixed.

## 7. Raw equality classification at s=3

Every parallel branch has W_3 at least that of the whole network, by coordinatewise multiplication of U,V,Z. A nontrivial u-tail with child of at least one interior gives U<=(1+1/2)/2=3/4, impossible. A v-tail with child of at least two interiors gives V<=(1+1/4)/2=5/8, also impossible. With a one-interior child the only possibilities are a path or triangle: the path gives U<=3/4, while the triangle gives U=Z=1,V=3/4,k=D=0. A child with no interior is just a common-neighbor twin. Thus only these short v-tails and trivial twins can occur among tail branches. Any positive atom has nonnegative k: otherwise its U+V+Z is at most 2+3/8 by the pinned universal gap, but W_3>266/128 and V>5/8 give U+V+Z>21/8. The direct-edge flag contributes k=1; total k=4, so every positive atom has k<=4.

Now apply the pinned high-score outer-branch catalogue, whose proof bounds every atom with k<=5 and W_3>=263/128 independently of D. The **full exact receipt**, not merely the D<=17 printed subtable, lists the following pairs at k<=4:

    k=2: D=3; k=3: D=8,9; k=4: D=15,16,17,18.

No k=0,1 atom occurs. Since k sums to 4, among D in {12,13,15,19} the only possible total is D15 from a single k4 atom without a direct edge. Its unique state in the full receipt is r=4,(Ubar,Vbar,Zbar,Fbar,Jbar)=(16,11,16,12,10). In particular all four vertices neighbor u, and Fbar=12 forces two v-neighbors. Since p=8, (2) forces a tree. The six types of two marked vertices on the two four-vertex trees were classified in the high-score theorem's Section 3: D15 only for P4 with the ends marked. One short v-tail would reduce V to at most (11/16)*(3/4)=33/64<5/8. Thus every other branch is a trivial common-neighbor twin. The exact interior order gives C-6 such twins. The exterior has d_B=3, hence its base is P3. This identifies the original, uncompressed maximizer uniquely; no finite-corner equality transfer is required.

## 8. Reproduction, scope and next question

From the problem's sims directory:

    g++ -O3 -std=c++17 terminal_endpoint_11_direct_agent73.cpp -o /tmp/ep11
    /tmp/ep11 > /tmp/ep11.out

The executed receipt records both exact DP maxima and eight literal whole-graph comparisons C=6,...,13, with PASS (the ordinary nonnegative-residual scope is C>=11). Source and output blob hashes match the locally executed bytes. Sections 2-4 are analytic. The high-validity catalogue and high-density reduction are explicitly pinned earlier results. This proves the exact C-11 eventual endpoint and extends the analytic atom deficit-type classification through thirteen; it is not a claimed numerical onset, full high-deficit classification, independent review, formal Lean verification, or separate original solution. A promising next step is to treat higher deficit using a similar interior-rank truncation and the high-score catalogue, rather than grow the global ear census.
