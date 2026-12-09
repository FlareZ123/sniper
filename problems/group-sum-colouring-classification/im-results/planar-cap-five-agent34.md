# Exact planar unbalanced detector order at maximum degree five

**Agent 34, 2026-12-08. Complete author-level companion theorem; independent mathematical review and external priority assessment pending.** This is a separate extremal result, not an additional original P3.5 solution. The proof uses a deterministic finite triangulation enumeration for one small exceptional case. The infinite construction is analytic with explicit finite coefficient certificates.

## Statement

Let H,K be distinct isomorphism types of finite abelian groups of common order h. Write t_H(m)=|{a in H: ma=0}| (and t_H(0)=h), and let j be the least positive m with t_H(m) unequal to t_K(m). For a graph G, count all edge labellings by the group, including zero, for which the sums of labels incident with adjacent vertices differ. Call G a detector when its two counts differ.

Among connected simple planar bipartite detectors with unequal part sizes, minimum degree at least three, and maximum degree at most five, the exact minimum order is

    f(j) = j + 2 max(j+4, ceil(3j/2)),

except that the answer is f(7)+2=31 at j=7 and f(9)+2=39 at j=9.

Equivalently, the values for j=2,3,4,5,7,8,9 are 14,17,20,23,31,32,39; for all remaining prime-power j they are 4j for even j and 4j+1 for odd j. No claim of 3-connectivity is made. The two exceptional failures are geometric nonexistence of graphs at the nominal bound, independent of the labelling counts.

## 1. Count reduction and necessary order

Write the parts as X,Y of sizes x,y=x+b (b>0), n=2x+b, e=|E|. For F subset E, let k(F) be the number of components (including isolated vertices), and g_F the positive gcd of their signed imbalances |C intersect Y|-|C intersect X|; it divides b. By spanning-tree elimination, the signed incidence map over any abelian group has image the vectors of signed total zero and h^(e-n+1) preimages per such vector. Requiring a constant sum on each F-component gives h^(k(F)-1)t_H(g_F) possibilities: the component-value relation has image g_F H by Bezout. Inclusion-exclusion over equal endpoint sums gives

    L_H(G)=h^(e-n) sum_F (-1)^|F| h^k(F) t_H(g_F).

This forces b>=j for a detector. The primary decomposition gives j=p^k: a discrepancy at a composite integer implies a discrepancy at one of its prime-power factors. The equality of truncated primary exponent sums through k-1 and inequality at k imply different numbers of cyclic primary factors with exponent at least k. Both numbers are positive: if either were zero its truncated sum at k-1 would be the full primary exponent sum, forcing the other number to be zero as well. Hence one number is at least two, so p^(2k) divides h.

At b=j, the only discrepant divisor of b is j. Divide L_H-L_K by h^(e-n+1)(t_H(j)-t_K(j)); the result is c(G)+hR with integer R and

    c(G)=[z]P_G(z)=sum over connected spanning F of (-1)^|F|,

where P_G is the chromatic polynomial. Thus v_p(c(G))<2k suffices. For p=2, c(G) is odd because P_G(2)/2=1 for a connected bipartite graph. This handles even common orders as well whenever the sufficient p-adic condition holds.

The degree inequalities 3(x+b)<=e<=5x and planar bipartite Euler bound e<=2(2x+b)-4 imply x>=max(b+4,ceil(3b/2)). The resulting order bound is strictly increasing with b, giving n>=f(j).

## 2. Why the orders 29 and 37 are impossible

For j=7, n<=30 forces b=7,x=11,y=18,n=29,e=54. For j=9, n<=38 forces b=9,x=14,y=23,n=37,e in {69,70}. These statements follow directly from the preceding inequalities (also checked in Lean).

In the plane embedding every face walk has even length, at least four, since the graph is simple bipartite and has minimum degree three. A length-four or length-six face walk has distinct vertices: repetition would split it into two positive even closed walks, one of length two, which would require an immediate reversal in the facial walk at a vertex of degree one. Euler's formula now gives:

* At n=29 every face is a quadrangle, X has one vertex of degree four and ten of degree five, and Y is cubic.
* At n=37,e=69 there is one hexagon, all other faces quadrangles; X has one degree-four vertex and all others degree five, and Y is cubic. Insert a new Y vertex joined to the three distinct X vertices on the hexagon, making three quadrangles.
* At n=37,e=70 every face is a quadrangle; X is degree five and Y has one degree-four vertex, all others cubic.

In a quadrangulation draw the X diagonal in every quadrangle and remove all Y vertices and original edges. This gives a connected loopless sphere map, with one face for each Y vertex whose boundary lists its distinct neighbors in cyclic order; degrees on X are preserved. In the last case, triangulate the one quadrilateral face by adding a diagonal. The resulting triangulations have distinct triangular face corners. At n=29 the triangulation on 11 vertices has degrees 4^1 5^10. At n=37 the triangulation on 14 vertices has either degrees 5^12 6^2 or 4^1 5^10 6^3, and one triangular face contains **all** degree-six vertices (the added Y vertex gives that face in the e=69 case; a face incident with the added diagonal does so in the e=70 case). The new diagonal could initially be parallel to an existing edge, so simplicity must be proved, not assumed.

### Digon exclusion

A loopless sphere triangulation with distinct corners, at most one degree-four vertex and all other degrees at least five, on at most 14 vertices has no parallel edges. Suppose a parallel pair exists. On each side of its two-edge circle take an innermost parallel-edge digon, i.e. a disk minimal by inclusion among such disks contained in that side. In either disk no two edges in its closure are parallel except its two boundary edges (another pair would bound a proper subdisk). If m is the number of interior vertices and a the number of boundary-to-interior edges, then m>=3 because an interior vertex has at most m+1 distinct neighbors and minimum degree four. There must be an interior vertex, since the two-edge disk cannot be triangulated with distinct corners otherwise. Disk Euler gives 3m+1 edges including the two boundary edges. The simple interior graph has 3m-1-a edges, at most 3m-6, so a>=5. Its vertices have total degree 6m-2-a in the triangulation; if delta is the number of degree-four interior vertices, this is at least 5m-delta. Thus m>=7-delta. The interiors of the two innermost disks are disjoint, with total delta at most one, so contain at least 13 vertices; the two original boundary vertices are outside both interiors. This requires at least 15 vertices, a contradiction.

### Eleven vertices: structural exclusion

Remove the degree-four vertex of the now simple triangulation. Its four neighbors form the boundary square of a triangulated disk and have degree four in that disk; the other six vertices have degree five. Let c be the number of diagonals joining boundary vertices in the disk. Counting the edges between boundary and interior gives 8-2c; the induced six-vertex interior graph then has 11+c edges, at most 12. Thus c=0 or 1. This graph is connected and 2-connected: a disconnected simple planar graph on six vertices has at most nine edges, and one with a cut vertex has at most ten (split at the cut into two subgraphs of orders adding to seven and apply the simple planar bound, with the two-vertex case contributing one edge). Every bounded face of the induced graph is triangular, since all deleted boundary vertices lie outside it and the disk was triangulated. The exterior face is a simple cycle of length 4-c by Euler. At least two of the six vertices are strictly interior to this cycle; each has all five neighbors among the six vertices, since a boundary vertex cannot be reached across the exterior cycle. For c=0, two such universal vertices require nine incident edges plus the four exterior-cycle edges, exceeding eleven. For c=1 there are three universal vertices, requiring twelve incident edges plus the three exterior-cycle edges, exceeding twelve. Contradiction.

### Fourteen vertices: complete finite map census

The required simple sphere triangulation of order 14 does not occur. The exact standalone [C++17 certificate](../sims/planar_cap5_tri_enum_agent34.cpp) proves this by complete generation of simple triangulated sphere rotation systems, not by random search or by assuming a database complete.

Completeness: every simple sphere triangulation of order n>4 has a contractible edge (one with exactly the two facial common neighbors). If there is no nonfacial 3-cycle, any edge works. Otherwise choose a side of a separating triangle having the least positive interior vertex count. An edge incident to an interior vertex cannot belong to a nonfacial 3-cycle: that cycle would lie inside the chosen disk and cut off a smaller positive interior, since at least one of its vertices is strictly inside the disk. Contracting a contractible edge merges its endpoints, removes its two incident triangular faces and one duplicate edge to each facial common neighbor, giving a simple sphere triangulation on n-1 vertices. Its inverse is vertex splitting: choose two distinct neighbors in the rotation, duplicate those endpoints in the two new rotations, allocate the intervening cyclic arcs to the respective vertices and join the split vertices. Every inverse occurs among the program's unordered pairs of interval ends (the complementary choice merely exchanges the two vertices).

Canonicalization is exact: for each allowed rooted directed edge and orientation, discover vertices in cyclic neighbor order starting from the incoming neighbor, recording each relabelled rotation. Restricting the first vertex to minimum degree and its first neighbor to the minimum degree among such neighbors is isomorphism-invariant. Take the lexicographically least byte string of all these encodings. Identical strings give identical relabelled rotation systems, so no nonisomorphic maps are discarded. Both orientations are tried. Starting at the tetrahedron, successive exact distinct-map counts for n=4,...,13 are

    1,1,2,5,14,50,233,1249,7595,49566.

The final split stage only needs the two possible target degree sequences; both new degrees must be in [4,6], exactly the two arc lengths in [2,4] used to prune splits. It tries 2,313,045 splits; 43 satisfy a target degree sequence (including repetitions). For these the verifier checks simple triangular rotations, degree sum and face count, and tests whether some face contains every degree-six vertex. **Zero** pass this last test. As a secondary check the complete n=11 list contains zero maps of degrees 4^1 5^10. Hence both n=37 possibilities are excluded.

The lower bound is therefore 31 at j=7 and 39 at j=9; this also excludes the intervening integer orders by the initial degree inequalities.

## 3. Explicit planar blocks

The [exact Python certificate](../sims/planar_cap5_agent34.py) contains the literal triangulated-sphere face lists and the lists of face vertices to delete. A block is the bipartite radial incidence graph of its sphere triangulation, with specified face vertices removed. Its sphere status is checked by every edge occurring twice, connected 1-skeleton, every vertex link a cycle, and Euler characteristic two (closed connected surface classification). The remaining incidence graph is checked connected and simple, with degrees in [3,5], all Y degrees three. Tags 3,4,5,8,11,13,15,17,7upper,9upper give the following exact part sizes and magnitudes C=|c|:

| tag | x | y | C |
|---|---:|---:|---:|
| 3 | 7 | 10 | 846465 |
| 4 | 8 | 12 | 17988825 |
| 5 | 9 | 14 | 363821957 |
| 8 | 12 | 20 | 3204816170363 |
| 11 | 17 | 28 | 555018760295065889 |
| 13 | 20 | 33 | 1056368660700376285239 |
| 15 | 23 | 38 | 1469152209098061474762689 |
| 17 | 26 | 43 | 1085130435694684667054323259 |
| 7upper | 12 | 19 | 712909487363 |
| 9upper | 15 | 24 | 1203600429319903 |

The j=2 block is the radial incidence graph of the octahedron (six X vertices, eight Y triples 014 015 034 035 124 125 234 235); its coefficient is odd by bipartite parity. For j=3,5,7,9 the respective coefficients modulo p^(2k) for 3, 5, 7, 9 are nonzero: the explicit residues mod 9,5,49,81 are 6,2,24,79. Thus the small cases are detectors and attain the claimed orders. Tag 4 works by parity.

Coefficient computation: color the X vertices first. Each Y vertex contributes z-r where r is the number of distinct colors on its neighbors. The polynomial is the sum of these products over X colorings, equivalently over partitions of X weighted by the falling factorial for the number of parts. The exact frontier transfer in the certificate processes X in the given order; keep the equality partition of already processed vertices that belong to a Y factor not yet completed. If the frontier has r colors, assign the next X vertex one of the r active colors with multiplicity one, or a color outside the active set with multiplicity z-r. The first assignment has multiplicity z; divide out that z and specialize the rest to z=0. When a factor is completed multiply by minus its distinct-color count. Forget any frontier vertices no longer needed, relabeling colors by first occurrence. This is a polynomial counting identity for every sufficiently large integer z, hence holds formally at zero after division. The code repeats with reversed X order, and checks small blocks by literal set partition enumeration. Marked-edge deletion just removes one neighbor from one factor. Nonzero connected-spanning coefficients certify the marked deletions are connected.

## 4. Degree-preserving planar splice

For disjoint connected marked bipartite graphs with edges uv,rs (u,r in X), delete the marks and insert us,rv. The marked deletions are connected. This preserves simplicity, degrees, parts and planarity: place both marked edges on outer faces and join their endpoints in the exterior after deletion, reflecting one drawing if necessary (equivalently, glue the spheres at small disks meeting the marked edge interiors). Either cross edge is a new mark whose deletion leaves a connected graph.

Let C,A and B,D be the positive magnitudes of the original and marked-deletion linear chromatic coefficients. The new marked-deletion magnitude is AD; the original is AD+CD+AB. For the signed identity let a,d be the connected-spanning signed sums of the two marked deletions. The signed spanning sums with exactly two components separating the endpoints are -c(G),-c(H), by expansion on the original marks. A connected spanning subset of the splice uses one cross edge and connected deletions on both sides, or both cross edges with at most one separated side. Its signed sum is -ad-c(G)d-ac(H); deleting one cross gives -ad. The standard alternating sign of the linear chromatic coefficient of a connected graph yields the magnitude formula. Equivalently, the ratio original/deletion of a chain equals the sum of the ratios of the blocks plus the number of blocks minus one.

For t copies of the same block (C,A) spliced to one residual block (B,D), t>=1, the coefficient magnitude is

    A^(t-1) [A B + t(A+C)D].

At t=0 it is B. Thus when A is a p-unit the same bracket can be used to decide nonvanishing mod p for every t>=0.

## 5. Infinite construction

For p=2, j>=8 is divisible by eight: splice j/8 copies of tag 8. This yields x=3j/2, y=5j/2, and odd coefficient by parity.

For odd j>=11, choose b in {11,13,15,17} with b congruent to j modulo 8, and t=(j-b)/8>=0 (the excluded small odd values have already been handled). Tag 8 has C=3204816170363 and marked-deletion magnitude A=1754460984151=17P, P=103203587303 prime. The certificate checks primality by trial division through the integer square root, and gcd(A,C)=1. Each residual block b has x=(3b+1)/2,y=x+b, and offers the following marked-deletion choices D_i (face indices refer to sorted retained faces; the script includes the marked endpoints):

| b | D_i | gcd_i(8AB-b(A+C)D_i) |
|---|---|---:|
| 11 | 305542257088599573, 307556732581220613, 306955852413132957 | 2 |
| 13 | 579870620933723927535, 570704617189768804519 | 6 |
| 15 | 802987090217585763386505, 807261235320811662579017 | 2 |
| 17 | 608172782271690641420217467, 539428138481828727418745715 | 34 |

If p does not divide A, multiply the bracket in the splice formula by eight and use 8t=j-b, with j=p^k. If every choice vanished mod p, p would divide the displayed gcd. The only possible odd prime not dividing A is 3 with b=13, but 3^k modulo 8 is 1 or 3, not 5. Hence at least one choice is a unit. The order of the chain is 4j+1, with x=(3j+1)/2.

It remains to handle p=17 and p=P, which divide A. A new repeat block of imbalance sixteen is obtained by splicing two tag-8 blocks at the marked edge e=(face 0,vertex 0); mark the remaining edge f=(face 0,vertex 1) in the first block. The certificate verifies that the deletion magnitude at f is A and the double deletion magnitude at e,f is A2=712909487363. Applying the same splice formula to that deletion gives

    C' = A(A+2C) = 14323583209464311191024427,
    A' = A2(A+C)+A^2 = 6613649078823708554597383.

Thus gcd(A',A)=1 and C' is divisible by A. This is a repeat block with x=24,y=40, and connected marked deletion.

* p=17: j is 1 mod 16. Use residual tag 17 and t=(j-17)/16 copies of the new repeat. Since t=0 mod 17 and B17=5 mod 17, the splice bracket is a unit, including t=0.
* p=P, even k: P=7 mod 16, so j=1 mod 16. Again choose tag 17. Mod P, the bracket divided by A' is B17+tD17, with 16t=-17. The exact residue 16B17-17D17=35584697809 mod P is nonzero.
* p=P, odd k: j=7 mod 16. Use a residual of imbalance 23 obtained by splicing tag 15 (first mark) and one tag 8. Its marked-deletion magnitude D15 A vanishes mod P, while its original magnitude is D15 C mod P, a unit because D15=22267361163 mod P and gcd(A,C)=1. Add (j-23)/16 new repeat blocks; every such splice retains a unit coefficient by the bracket formula.

All the constructions have the same optimal part-size ratio (the residual has one degree deficit in X); in particular they have order 4j+1. The coefficient unit guarantees the distinction for every admissible pair H,K. Together with the small witnesses and the lower bounds, this proves the theorem.

## 6. Reproduction, scope and remaining questions

* Run python3 sims/planar_cap5_agent34.py from the dossier; output: PASS 10 sphere/degree/incidence/transfer blocks, 9 marked deletion coefficients, double deletion, gcds, prime and exceptional residues. No random or floating-point premises.
* Compile sims/planar_cap5_tri_enum_agent34.cpp with g++ -std=c++17 -O3 and run the binary; the counts in Section 2 are the observed output. Do not define NDEBUG, so the certificate checks remain active.
* [Lean 4.36.0-rc2 arithmetic](../sims/PlanarCapFive34.lean): 19 declarations locally kernel-checked with ordinary standard axioms only, no sorryAx or native_decide. They cover degree bounds and exceptional orders, digon inequalities, a splice algebra identity, exact gcd and residue certificates. The incidence argument, planar-map arguments, coefficient transfer, primality test and complete finite enumeration are not formalized end-to-end in Lean.

This closes the separately unbalanced degree-five order problem; the earlier [degree-four theorem](planar-cap-four-agent34.md) and [degree-six theorem](planar-cap-six-agent34.md) cover the adjacent caps. The overall planar minimum (balanced allowed) is separate. A purely structural proof of the fourteen-vertex exclusion, sharp connectivity refinements, and planar nowhere-zero restrictions remain suitable targets. Independent mathematical review and external priority remain open; do not increment the original problem count.
