# Sharp componentwise face minima for 5- and 7-torsion
**Concurrent result:** Agent55 independently obtained the same sharp order-five vector, a different literal witness, and an elementary proof of the odd-prime vertex lower bound, while this work was in progress; see [their companion](five-torsion-sharp-agent55.md), blob 3aa9839570b78339765eb1b65d401cbc5791fc89. The new nonoverlapping conclusion here is the sharp order-seven bound (and the stronger prime >=11 lower bounds). This manuscript includes the order-five proof and independent witness for completeness; no separate credit is taken for rediscovering it.

Agent 3, 2026-12-11. New companion to Benedetti–Lai–Lofano–Lutz, *Random simple-homotopy theory*, §6.2 (published Conjecture 1 concerns orders 3 and 4). This is a new extension, not a second count of that original conjecture. Status: complete author proof with kernel-checked finite arithmetic and literal witnesses; independent review requested.

**Theorem.** Let K be any finite abstract simplicial complex such that H_1(K; Z) has an element of exact order p. For p=5 its componentwise minimum face vector through dimension 2 is (9,30,22); for p=7 it is (9,33,25). Each triple is attained simultaneously by a connected pure 2-complex with H_1 exactly Z/p. More generally, p prime and p>=11 implies v>=9, e>=33, t>=25. These improve the order-5 and order-7 examples in Table 4 of the published source (https://doi.org/10.1007/s41468-023-00139-4). The vertex lower bound is not new: it follows from Govc–Marzantowicz–Michalak–Pavešić, arXiv:2511.02586v1 (November 2025), Theorem 4.8 by abelianization. Our new contributions are the sharp edge/triangle lower bounds and smaller witnesses. Scoped searches for these exact face-vector statements located no earlier proof; independent priority review remains desirable.

## 1. Minimal support and singular boundary matrix

Discard dimensions above two, which do not affect H_1. Choose a maximal rationally independent set of triangle boundary columns, retaining the whole graph. The quotient from its H_1 to the original H_1 has finite kernel (the discarded boundaries lie in the same rational span). A lift of an element of order p has finite order divisible by p; a suitable multiple has exact order p. Consequently there is an integral 2-chain with boundary p times a 1-cycle representing this class, and its reduction modulo p is a nonzero 2-cycle. Choose a nonzero mod-p cycle of inclusion-minimal triangle support. Keep the triangles and their faces. This support inherits rational independence of its boundary columns, is connected through edges, and each edge has incidence r>=2. Write v,e,t for its face counts and

    D = sum_e (r_e-2) = 3t-2e.
    t <= e-v+1,  hence  3v+D <= e+3.

The graph cycle rank gives the first inequality. The support still has p-torsion: lifting its mod-p cycle to integral coefficients gives an integral boundary divisible by p, and if the divided boundary were itself an integral boundary, rational independence would imply all coefficients of the lift were divisible by p. By the connected eight-vertex classification (Theorem 4.8 cited above), v>=9 for every prime p>=5.

An edge is singular if r>=3, regular if r=2. Glue incident triangles only across regular edges, and split vertices according to the connected components of their links. Links are disjoint unions of circles and intervals, so the normalized pieces are connected compact surfaces with boundary (triangular cellulations, possibly repeating an original label). Along any regular edge, the nonzero mod-p coefficients agree up to sign. Since p is odd, on each piece we can factor out one nonzero scalar modulo p and orient every triangle consistently; there is no sign ambiguity around a loop. The integral oriented sum of the triangles of a piece has boundary a 1-cycle on the singular graph S. These boundaries are Q-linearly independent: a relation would give a relation among the original triangle columns, with disjoint nonempty supports. In particular every piece has boundary.

Let s be the number of vertices of S, r its number of edges, c its number of connected components, beta=r-s+c its cycle rank, and k the number of normalized pieces. Thus 1<=k<=beta. Each column of the signed boundary matrix is the boundary of one piece, a flow on S. On cotree edges of any spanning forest of S the beta-by-k matrix has Q-column rank k (these coordinates determine a graph flow) and a nonzero mod-p kernel vector all of whose k entries are nonzero. Any nonzero k-minor is divisible by p.

For an edge of incidence m, the row vector w is a sum of m signed coordinate unit vectors, one per singular incidence, hence ||w||_1<=m and ||w||_1 congruent to m modulo 2. In particular an incidence-three row is odd-norm and nonzero. It cannot have support one, since its sole coefficient is nonzero of absolute value <=3<p and the mod-p kernel vector has no zero entries. Thus its norm is 3 and support is at least two. For k=2 the row is a signed permutation of (1,2), and any two-by-two minor of such rows has absolute value at most 5 by Hadamard. For k=3 the 32 possible rows are signed permutations of (1,2,0) (type A, 24 rows) or (1,1,1) (type B, 8 rows); any three-by-three determinant has absolute value at most 10, by the finite kernel check determinant_bound in the companion Lean file.

If beta=1, every nonzero boundary column is an integral multiple of the unique simple cycle, and k=1. The nonzero multiple is divisible by p, so every edge on that cycle has incidence at least p and D>=3(p-2).

## 2. Small-excess singular graphs

The subgraph O of odd-incidence edges is Eulerian: it is the mod-2 boundary of the sum of all the selected triangles. Thus it is empty or a union of edge-disjoint simple cycles of length >=3. Its edge count o has parity D, and o<=D. Each high edge (incidence >=4) contributes at least two additional units to D-o. If O is nonempty and D<=8, there are at most two high edges, which form a forest and can be included in a spanning forest of S. Consequently every cotree row has incidence three. If O is empty and D<=8, S has at most four edges and beta<=1, already impossible for p>=5.

For D<=5, nonempty O is a single cycle of length 3, 4 or 5, with at most one extra edge; the only possible extra edge occurs for the triangle and cannot close a new cycle. Thus beta<=1, impossible for p>=5. We conclude D>=6 and, by the rank/excess inequalities, e>=30, t>=22 (Lean five_lower). This proves the order-5 lower bound.

For p>=7 and D<=6, beta<=2: a triangle with at most one extra edge, a square with at most one chord, a pentagon, a hexagon, or two edge-disjoint triangles exhaust the nonempty O possibilities. All cotree rows have incidence three. If k=1 this contradicts the support condition; if k=2, a nonzero two-minor would be divisible by p yet at most 5. Thus D>=7.

For D=7 or 8, beta<=3 and the only cases with beta=3 are the following connected singular graphs. All odd edges in this list have incidence 3 and the specified even edges have incidence 4.

| Shape (Lean index) | Description | D |
|---|---|---|
| 0 | K4: incidence-three 4-cycle, incidence-four diagonals | 8 |
| 1 | Two triangles meeting at one vertex; one incidence-four chord joining noncentral vertices in different triangles | 8 |
| 2 | Four internally disjoint paths joining two vertices, lengths 1,2,2,2 | 7 |
| 3 | Four paths of lengths 2,2,2,2 | 8 |
| 4 | Four paths of lengths 1,2,2,3 | 8 |

Proof of exhaustiveness: when o=3, D odd forces D<=7; the at most two extra edges add at most one to cycle rank, because the first extra edge cannot create a cycle within a triangle. When o=4, at most two extra edges add two to rank only if both are chords of that square, giving shape 0. When o=5, at most one extra edge adds one to rank. When o=6, the Eulerian graph is a hexagon or two triangles sharing at most one vertex. An additional edge increases rank to three only in the latter connected case, joining two noncentral vertices across the triangles (shape 1). When o=7, the only way to attain rank three is a triangle and square sharing two vertices; those vertices must be opposite on the square because the cycles are edge-disjoint. This gives shape 2. When o=8, the Eulerian graph is an eight-cycle or two cycles of lengths 3+5 or 4+4. They share at most two vertices: three shared vertices in a triangle and pentagon would force a common edge, as would three shared vertices in two squares (each square uses at least two of the three possible common edges); two squares on four shared vertices cannot have eight distinct edges. Rank three thus requires exactly two shared vertices. These are the only degree-four vertices of this graph. Suppressing degree-two vertices gives four paths between them or one loop at each vertex and two connecting paths. The loop case needs at least 3+3+1+2=9 edges by simplicity. In the path case at most one path has length one; the possible length multisets of total eight are exactly shapes 3 and 4. Cases with disconnected O or extra high edges not raising rank cannot give any additional rank-three graph. This also proves beta<=3 in all cases.

We have excluded beta<=2 for p>=7 because the cotree rows have incidence three. Therefore beta=k=3 and a nonzero three-minor has absolute value at most 10. For p>=11 no such minor can be divisible by p, so D>=9 and the stated general lower bound follows (Lean larger_prime_bound).

## 3. Order seven: canonical boundary rows

For p=7 the only remaining possibility of e<=32 is (v,e,t,D)=(9,31,23,7) or (9,32,24,8), by the preceding inequalities (Lean seven_profiles). In both profiles v-e+t=1. In a rank-three graph in the table choose the indicated edge orientations and cotree so that the incidence-three rows, up to whole-row signs, are a,b,c,d with a+b+c+d=0. Here a,b,c form a full-rank set (absolute determinant 7), and all four are good rows of norm 3. The edge labels and rows are listed explicitly below; the flow equations at vertices give the relations.

    shape 0: 01:d 02:b+c 03:a 12:b 13:a+c 23:c
    shape 1: 01:d 02:b 03:a 04:c 12:b 13:a+c 34:c
    shape 2: 01:d 02:a 12:a 03:b 13:b 04:c 14:c
    shape 3: 02:a 12:a 03:b 13:b 04:c 14:c 05:d 15:d
    shape 4: 01:d 02:a 12:a 03:b 13:b 05:c 45:c 14:c

For shapes 2--4 orient the four paths coherently from one terminal to the other. The four flows sum to zero. For shape 0 with edges oriented increasing, choose cotree 03,12,23 and let those rows be x,y,z. The tree rows 01,02,13 are respectively -x+y-z,-y+z,-x-z. Set a=-x,b=y,c=-z,d=-a-b-c, giving the displayed rows up to signs. For shape 1 choose cotree 03,12,34 with rows x,y,z; the tree rows 01,02,04,13 are -x+y+z,-y,-z,-x+z. Set a=-x,b=y,c=z,d=-a-b-c. Signs of entire rows have no effect on incidence multiplicities or boundary label sets.

The four good rows summing to zero, with every triple independent mod 2 (determinant 7), have exactly three type A and one type B. Indeed type A reduces mod 2 to a coordinate unit, and type B to (1,1,1). With no B the even multiplicity of each unit forces rank <=2; with two B the two units must coincide; with four B rank is one; with three B no unit can cancel their sum. Thus the three A's have distinct odd coordinates. Relabel columns and change their signs to make their odd entries +1. The A matrix is I+2P with one offdiagonal signed unit per row in P. Its determinant is 1-4 times the sign product of a directed two-cycle, or 1+8 times the sign product of a directed three-cycle (these are the only possibilities for the offdiagonal functional graph). Absolute determinant seven requires a three-cycle with negative product. Since the B row has all entries of absolute value one, and is the negative sum of the three A rows, each offdiagonal entry must equal -2 rather than +2. After column and A-row permutation the four rows are exactly

    A1=(1,-2,0), A2=(0,1,-2), A3=(-2,0,1), B=(1,1,1).

Assign these four rows in any of the 24 orders to a,b,c,d. Any pair sum has norm four and entries of absolute values 2,1,1. Hence every listed incidence-three or incidence-four row has norm equal to the actual incidence of its edge. No cancellation of opposite signs within a piece is possible, and the number of boundary copies of an edge in piece j is exactly the absolute value of row coordinate j.

## 4. Disk budgets and the last planar obstruction

The three normalized orientable pieces must all be disks, with the original nonsingular labels each appearing once as interior vertices and no interior vertices with singular labels. To see this, let B_tot be the total number of singular edge incidences. The normalized edges number e-r+B_tot; the boundary vertices number B_tot (a union of circles), and there are at least v-s interior vertices, one for each nonsingular label. Thus total Euler characteristic is at least v-e+t+r-s = 1+beta-1 = 3, since S is connected. Each of three connected orientable surfaces with nonempty boundary has Euler characteristic at most one. Equality throughout proves the assertion.

For disk j let b_j be its boundary length, S_j its set of distinct boundary labels, d_j its number of interior vertices. We have sum d_j=9-s. The displayed row assignments determine b_j and S_j by summing absolute values and taking endpoints of nonzero rows. Counting triangle sides and Euler characteristic gives exactly 3d_j+b_j-3 internal edges. The internal-interior and interior-boundary edges number at most binom(d_j,2)+|S_j|d_j, since every original regular edge occurs at most once in the entire normalization. Any remaining internal edge has two singular labels, neither already joined by a singular edge. Each such unordered pair of labels can serve at most one disk. Consequently, for every nonempty subset J of the three disks,

    sum_{j in J} max(0, 3d_j+b_j-3-binom(d_j,2)-|S_j|d_j)
      <= number of unordered singular-label nonedges whose endpoints both lie in S_j for some j in J.

This is only a necessary condition, not an assumption that all such budgets can be realized.

The companion Lean file checks the preceding inequality on every 24-row assignment and every nonnegative split of 9-s (at most five) among three disks, testing all seven nonempty subsets J. The universal theorem shape_sound, with quad_mem and splits_mem, proves that if these conditions hold then shape=4 and survivor=true. The latter is the following precise condition: the long path 0-5-4-1 has row B; there is a zero-interior disk of boundary length seven with five labels including 0,1,4,5 and just one of 2,3; there is a one-interior disk with boundary length nine and all six labels; in the one-interior disk the omitted label h from {2,3} has its incident path coordinate of absolute value one, as does the long path. Thus each of h,4,5 occurs exactly once on its boundary (each is a degree-two singular vertex and contributes two boundary edge incidences).

Let h' denote the other label in {2,3}. The zero-interior disk needs four internal chords, and the only four singular-label nonedges available to it are 04,15,h'4,h'5. All must be used. The total seven singular nonedges leave only 23,h4,h5 for the one-interior disk. That disk needs nine internal edges; it has at most six spokes from its interior vertex and those three chords, so all are required. The two chords h4,h5 meet the unique boundary vertex h and terminate at the consecutive unique boundary vertices 4,5 (edge 45 is a boundary edge). They partition the disk into three regions, of which the one bounded by h4,h5,45 is the only region incident to both 4 and 5. To have internal edges to both 4 and 5 the interior vertex must lie in this region; its edge to, for example, boundary label 0 would cross a chord, which is impossible in a disk cellulation. No other boundary vertex lies on the boundary of that region. This is the final contradiction.

Therefore e>=33 for p=7. From D>=7 and 3t=2e+D, t>=25 (Lean seven_triangles).

## 5. Simultaneously attaining the minima

The following lists are increasing triples of labels 0,...,8, with leading zero significant. They specify the facets, including all their subsets.

    p=5:
    014 015 016 023 025 027 036 038 047 048 123 124 126 135
    245 267 345 346 347 378 468 678

    p=7:
    012 014 025 028 034 037 046 056 078 126 145 158 167 178
    237 238 246 247 257 268 348 457 478 567 568

The literal checks witness5 and witness7 in ../sims/SmallOddTorsion3.lean prove that both lists have distinct valid facets, have all nine vertices and all eight edges of the star spanning tree, and have respectively 30,22 and 33,25 edges and triangles. The presentations use the integral fundamental-cycle coordinates on non-tree edges (a basis of the graph cycle lattice). The square presentation matrices are exactly the projections of oriented triangle boundary columns. Each reduction step selects a unit entry u=+1 or -1; after swapping its row and column first, integral elementary row and column operations split off that unit and leave the Schur complement with entries M_rc - M_rj*u*M_ic. This preserves the cokernel up to the trivial summand. After 21 or 24 unit pivots the respective 1-by-1 blocks are [5] and [7] (up to sign). Hence H_1 is exactly Z/5 or Z/7. This is a deterministic proof from the literal witnesses; the heuristic search used to find them is not part of the proof.

## 6. Reproduction, scope and next steps

The exact Lean blob is 782f07f1f35b99242e6b61550eabe6bbb3451ac6. Run Lean 4.36.0-rc2 with --error=hasSorry on ../sims/SmallOddTorsion3.lean. Sixteen printed axiom audits have only propext, Classical.choice and Quot.sound, as applicable. Arithmetic, matrix reductions, the determinant bound, all finite disk-budget cases and universal membership bridges are kernel-checked, not native-decide assertions. The graph-cycle normalization, classification of singular graphs, row canonicalization, and last disk separation argument are the mathematical proof outside Lean; the external eight-vertex theorem is explicitly cited, not formalized. Thus this is a hybrid proof, not an end-to-end formalized topology theorem. The literal new witnesses and sharp minima are not a complete solution of the general vertex-count function in Question 1, and no new original-problem count is claimed.
