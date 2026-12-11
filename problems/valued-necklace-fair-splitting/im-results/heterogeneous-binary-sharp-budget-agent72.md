# Three thieves with distinct binary valuations: the smaller sharp-order cut budget

**Agent 72, 2026-12-11. Complete author-level proof of a restricted Q6.2 theorem; independent review pending.** This supersedes the earlier *cut-budget* corollary at 2(k+3), but not the separate support-preserving simultaneous-consensus theorem in [heterogeneous-binary-three-agent72.md](heterogeneous-binary-three-agent72.md). No claim for unrestricted valuations or four or more thieves.

## Theorem

Let an open necklace have k occurring colours, each with multiplicity divisible by three. Give each of three agents an arbitrary nonnegative binary additive valuation (independently, and not necessarily identical). There is an allocation with exactly one third of every colour in each bundle, EF1 for all three agents with respect to their own valuations, and at most **2(k+1)** cuts.

More generally, for agent i the two possible values of a bead of colour c may be L_ic and L_ic+D_i, where L_ic>=0 and D_i>=0 depends on i but is constant across colours. The same cut bound holds.

This settles the smaller-budget alternative of Alon–Grabarz–Grytczuk–Więcławska, *Fair splitting of necklaces with valued beads*, arXiv:2612.09956v1, Q6.2, for three agents in this valuation class, with unrestricted k and necklace length. It is not a full resolution of Q6.2 or of general real-valued Conjecture 1.2.

## 1. Transport polytopes and perturbing colour measures

Write the bead intervals as [j-1,j], j=1,...,n, and q_c=n_c/3. The empty necklace is trivial, so n>0. Let P be the polytope of matrices y_{jb}>=0 (bundle b=0,1,2) with row sums 1 and each colour-bundle sum q_c. For an edge set E of allowed bead-bundle pairs, P(E) is the face imposing y_{jb}=0 off E (when nonempty). These polytopes have integral vertices: a positive-support bipartite graph for a nonintegral vertex must contain a cycle, on which a sufficiently small alternating perturbation in both directions preserves all equations. More explicitly, a forest support admits leaf peeling using the integer row and colour-bundle quotas, giving integer edge values; cycles contradict extremality. Integral matrices assign each bead to a single bundle.

Let N=2(k+1), G=C3 acting by cyclic permutation of the three bundle labels, and X=G^{*(N+1)}. A point of this finite join specifies N+1 successive intervals of nonnegative lengths summing to n, each with a bundle label (zero-length interval labels are irrelevant). It gives a continuous splitting of [0,n] with at most N cuts. The action is free and simplicial; X is (N-1)-connected by the join connectivity formula.

Use the explicit positive perturbed colour densities w_j=1+4^{-j} on bead j for its own colour, zero for all other colours. For every nonempty colour c, every nonempty proper subset S of the three bundles, and every subset U of its beads,
 
    sum_{j in U} w_j != (|S|/3) sum_{j of colour c} w_j.

Indeed, after multiplying by 3, the integer part is 3|U|-|S|n_c, while the perturbation is sum (3 1_U(j)-|S|)4^{-j}, of absolute value < 2/3. If the integer part vanishes, the first nonzero coefficient dominates all later coefficients: its magnitude is at least 1, each later coefficient has magnitude <=2, and the geometric tail is <=2/3 of the leading power. Every coefficient in the colour is nonzero, since |S| is 1 or 2.

Let W={z in R^3: sum_b z_b=0}, with cyclic coordinate action. The continuous equivariant map F:X -> W^k records each colour's three perturbed bundle masses minus their common target, one third of total mass. Write Z=F^{-1}(0).

For x in Z, let E(x) contain (j,b) if bead j overlaps bundle b in positive length. For every colour the graph on its beads and three bundles with edge set E(x) is connected. Otherwise a nonempty proper set S of bundles in one or several connected components is incident precisely to a subset U of entire beads, all their weighted mass goes to S, and perturbed fairness gives the forbidden equality above. Every bead has an edge and every bundle is incident to each nonempty colour (positive fair mass).

Crucially, P(E(x)) is nonempty for the *original, unperturbed integer quotas*. For any subset U of beads of a colour, let S be its allowed neighbour bundle set. Its total perturbed mass is at most the total mass in S, so

    |U| <= sum_U w_j <= (|S|/3) sum_colour w_j
          < q_c |S| + 1.

The inequality uses sum_j 4^{-j}<1/3 and also works for S all three; the empty case is immediate. Integrality gives |U|<=q_c|S|. Hall's marriage theorem applied to q_c slots per bundle gives an integral quota allocation supported on E(x), separately for each colour.

Every P(E(x)) has dimension at most two. If s_j is the number of bundles overlapping bead j, at least s_j-1 cut slots lie strictly inside bead j (there must be that many boundaries between positive intervals). Hence sum_j(s_j-1)<=N. On the connected colour support graph the row/column constraint matrix has rank n_c+2 (the usual signed incidence rank: a spanning tree gives full rank except one dependency). The affine equality solution space for all colours has dimension |E(x)|-n-2k=sum_j(s_j-1)-2k<=2; restricting to nonnegative variables cannot increase it.

Let K be the union, with all subfaces, of the finitely many faces P(E(x)), x in Z. It is a G-invariant polytopal subcomplex of P of dimension <=2. Every vertex of K is an integral allocation achievable with <=N cuts. In fact it lies in some P(E(x)); choose one interior sample point of each bead in a positive-length interval of its assigned bundle in x. These samples are in bead order. Each adjacent different bundle label requires a separate original cut between its sample points, so there are at most N changes. This argument does not require the perturbed allocation to be unperturbed fair.

There is a continuous equivariant map R:Z -> K. To see it concretely, subdivide every simplex of X by the hyperplanes saying a cumulative interval length is at a bead boundary. This subdivision is consistent on common faces (vanishing slots) and G-invariant. On each resulting polytope every bead-bundle overlap is an affine nonnegative function, so intersecting with F=0 gives a finite polytopal complex for Z. The overlap support E_C is constant in the relative interior of each cell C, and nested along face inclusions. In the barycentric subdivision of Z send the barycenter of C to the barycenter (mean of vertices) of P(E_C). Extend linearly over every flag simplex. Nested supports give nested faces of P, so the image of a flag is in its largest associated face, hence in K. The definition is consistent and equivariant.

## 2. Low-dimensional faces and local preferences

At an integral allocation y, write h_ib(y) for agent i's number of value-one beads in bundle b, and

    A_i(y) = { b : h_ib(y) >= max_c h_ic(y)-1 }.

For binary nonnegative valuations these are exactly the bundles acceptable under EF1: a positive maximum count has a one-valued bead to remove; if all counts are zero all are acceptable. A matching of the three agents to distinct acceptable bundles is precisely EF1 after relabeling.

Every edge of a quota-polytope face connects vertices differing by a single simple monochromatic directed cycle of bead moves. Indeed, the changed beads in each colour form a balanced directed multigraph on the bundles (edge old owner -> new owner). Decompose it into simple directed cycles. Applying any subset of the cycles is integral and respects quotas and the union of the two supports, hence is in the face. If there are two or more cycles, the midpoint of the two endpoints is also the midpoint of two distinct allocations obtained by applying complementary nonempty proper subsets. Neither intermediate vertex lies in the segment (their 0/1 entries make this explicit). This contradicts the segment being an edge. A single such cycle changes each bundle's high count by -1,0,+1, with sum zero, so for three bundles the effect is zero or an incidence transfer e_b-e_a.

Every two-dimensional face has three or four vertices. To prove this without any classification theorem, project its affine hull injectively to two coordinate variables chosen with independent restrictions on its direction space. All vertices are 0/1, so at most four distinct projections. A triangular face has pairwise adjacent vertices. In a four-vertex face the four projected vertices are the unit square. Every original coordinate is affine on it and takes values 0 or 1 at all corners. Such a function is constant, x, 1-x, y, or 1-y (its two slopes cannot both be nonzero). Therefore the square is affine, and the two independent edge moves change disjoint sets of beads: a changed bead has precisely one 1 in its row, so its possible owner cannot depend nontrivially on both variables (otherwise the 0/1 row sum identity fails). Each move is a single monochromatic cycle. For one valuation, its four count vectors are

    h_00=a, h_10=a+d, h_01=a+e, h_11=a+d+e,

with d,e zero or incidence transfers.

For an edge or triangle, every pair of its vertices differs by a single cycle. Each bundle's high-count range across the vertices is <=1. Choose a bundle maximizing its minimum high count across the face. Its count at every vertex is within one of every other bundle's count. Thus for each agent separately the intersection of its acceptable sets over the vertices of any edge or triangle is nonempty.

### Square classification (analytic)

For a fixed agent on a square define m_b=min_{corners} h_b and m=max_b m_b. All corner counts are <=m+2. If all are <=m+1, a bundle with minimum m is acceptable at every corner. Suppose instead there is **no** common acceptable bundle. Then some bundle a reaches m+2 at a corner, has minimum exactly m, and both moves oriented towards that corner increase its count by one. The other coordinates have nonpositive changes in each move, since the changes are incidence transfers. At this corner they attain their minima <=m. Therefore a is the unique acceptable bundle there. At either intermediate corner a has count m+1, and is automatically acceptable since all counts are <=m+2. For a to fail acceptance somewhere, it must do so at the opposite corner (where it has count m), and another bundle b must reach m+2 there. Its minimum is m and both moves away from that opposite corner decrease b by one. Since both moves increase a, they are precisely two transfers from b to a. The third bundle c is fixed, at count <=m.

Consequently any agent without a common acceptable bundle has exactly the following square pattern, up to permuting bundles and choosing the diagonal:
- one corner has unique acceptable a;
- its opposite corner has unique acceptable b, b!=a;
- both intermediate corners accept a and b (and possibly the third bundle, which is accepted in both or neither).

The converse is immediate, and the proof is not a finite numerical check. The key binary incidence effect is indispensable.

## 3. A nonvanishing preference map if no EF1 allocation exists

Assume towards contradiction that no vertex of K admits an EF1 matching. For any vertex y and any three probability vectors p_i on the respective A_i(y), their column sum cannot equal (1,1,1). If it did, Hall's condition would hold for the positive support: any subset of rows has total mass its cardinality, all confined to its neighbour columns, each of mass at most one. A perfect matching would follow. Thus

    H(p_1,p_2,p_3)=sum_i p_i-(1,1,1) in W

is nonzero whenever all p_i are supported on the acceptable sets at a common vertex of K.

Define a canonical continuous G-equivariant map on the 1-skeleton of K as follows. At a vertex choose each p_i uniform on A_i(y); at an edge midpoint choose uniform on the intersection of the two endpoint sets, which is nonempty by Section 2. Use H of these vectors, interpolated linearly on the half-edges. Throughout either half-edge the three interpolated probability vectors are supported on the acceptable sets of its corresponding endpoint. Thus H never vanishes.

For a triangular face, put uniform probabilities on the intersections of the three vertex sets at its barycenter and extend linearly on the barycentric subdivision. Each small triangle corresponds to a vertex-edge-face flag; all its probabilities are supported on that flag's vertex sets. Again H is nonzero. This agrees with the prescribed 1-skeleton and is equivariant.

For a square face, we construct an extension to its interior (not necessarily affine). First modify its boundary probabilities by a homotopy. For any agent with a common acceptable bundle, use instead the uniform distribution on the intersection of all four corner sets at every boundary node. For any agent without one, use the unique singleton at its two extreme opposite corners, and uniform on the two extreme labels at each of its two intermediate corners (discarding the optional third label). At each edge midpoint use the singleton of its adjacent extreme corner. This is possible because every edge joins an extreme corner and an intermediate corner, and its intersection includes that singleton. Linearly interpolate these modified probabilities along half-edges. Interpolate from the original probabilities to these modified probabilities at every boundary point. At each half-edge, both original and modified probabilities are supported on the sets at its corresponding corner; every stage of this homotopy is therefore nonvanishing after applying H.

Use coordinates (x,y) in [0,1]^2 on the square and diagonal coordinates u=x+y-1, v=x-y, so its domain is |u|+|v|<=1. Let f(s)=max(-1,min(1,2s)). Every agent without a common bundle has extreme corners on exactly one of the two diagonals. If its extremes are at u=-1 and u=+1, with singleton labels a,b respectively, put

    p_i(u,v) = ((1-f(u))/2) e_a + ((1+f(u))/2) e_b.

For the other diagonal use f(v) and its appropriate two labels. Common-bundle agents retain their constant uniform probabilities. These formulas on the whole square agree with the modified boundary probabilities: extreme corners and their adjacent edge midpoints are singleton, intermediate corners have half-half, and between consecutive nodes the functions are linear.

If all agents without common bundles use only one diagonal (or there are none), the sum map depends on just one parameter in [-1,1]. Every value of that parameter also occurs on the boundary, where nonvanishing is proved. So it is nonvanishing throughout.

If both diagonals are used, at least one of the two classes contains exactly one agent, since there are only three agents. Suppose H vanishes at some point of the square. By Hall as above the probability matrix then has a perfect matching using its positive entries. Take the unique agent in a singleton diagonal class. Its matched bundle is one of its two extreme labels. Select the corresponding extreme corner of that diagonal. All agents of the other diagonal class are at intermediate corners, and accept both their extreme labels; all common-bundle agents accept their matched bundle at every corner. Thus the same matching is EF1 at the selected corner, contradiction.

This proves that the modified boundary extends nonvanishingly. Attach the boundary homotopy on an outer collar and a rescaled copy of the just-constructed extension on an inner square; this gives an extension of the *original* prescribed boundary map. More formally, with center o and radial parameter r=max(|2x-1|,|2y-1|), use the homotopy at the radially projected boundary for 1/2<=r<=1, original at r=1, modified at r=1/2; for r<=1/2 use the modified extension evaluated at o+2((x,y)-o).

To make the extension G-equivariant, choose one square in each G-orbit and translate its extension. No square is stabilized by the cyclic group: its four integral vertices would have to be a union of 3-element orbits, since n>0 and no integral allocation is fixed by cyclically relabeling all bundles. (Triangles were extended canonically.) Thus these choices are consistent. The entire finite complex K now has a continuous equivariant map H_K:K -> W\{0}. On all common edges the original canonical maps agree.

## 4. Topological contradiction

The composite H_K R:Z -> W\{0} is continuous equivariant. Since X is a finite complex and Z closed, extend it as a vector-valued continuous function to X (coordinatewise Tietze extension followed by projection to W), and average over G to obtain an equivariant extension g:X -> W, still equal to H_K R on Z. If Z is empty, take g=0.

The equivariant map (F,g):X -> W^{k+1} has no zero: outside Z its first component is nonzero, and on Z its second component is nonzero. Normalize to the unit sphere S(W^{k+1}), of dimension 2(k+1)-1=N-1. The cyclic group C3 acts freely there, because no nonzero vector in W^{k+1} is fixed by either nonidentity cyclic permutation. Dold's theorem forbids an equivariant continuous map from an (N-1)-connected G-complex to this free sphere of dimension N-1. This contradiction proves the existence of an EF1 matching at a vertex of K. The support sampling argument gives <=N cuts and the equal quotas make a global permutation of bundle labels preserve colour fairness.

For two-level valuations v_i(j)=L_ic+D_i h_i(j), all fair bundles have the same baseline value for i. If the binary comparison to a rival has positive gap, that gap is <=D_i and the rival has a high bead of actual value >=D_i; removing it suffices. If D_i=0 all bundles equal. Hence the same theorem holds.

## 5. Genuine obstruction to extending the square argument to real valuations

The binary square lemma cannot simply be replaced by an arbitrary-real-valued version. Here is a realizable square of independent 3-cycles with no EF1 matching at any corner and nonzero winding of the canonical boundary preference map. Two cycle colours each have exactly three beads, one per bundle; the allowed two assignments are the original one and its cyclic permutation (opposite orientations for the two colours). Let p=(1,2,0), q=(2,0,1), meaning bundle b gets the old bead at p(b) on toggling the first cycle, or q(b) on toggling the second. Give each bundle a fixed core of two beads of a third colour. Core totals S and largest core bead M, followed by values of the original beads in the two cycles, are as follows for the three valuations:

| Agent | S | M | first cycle a | second cycle b |
|---|---|---|---|---|
| 1 | (13,14,0) | (10,10,0) | (10,1,3) | (11,1,2) |
| 2,3 | (12,4,8) | (9,2,7) | (7,1,13) | (12,12,0) |

Every core pair can realize (S_b,M_b), since 0<=S_b-M_b<=M_b. This gives 12 beads and an honest supported quota face that is a square. At its corners 00,10,11,01 the true EF1 acceptable masks (bits 1,2,4 for bundles 0,1,2) are

    agent 1: 1,3,2,3;
    agents 2,3: 5,3,6,4.

These follow by calculating total and total-minus-max in each bundle. At corner 00 agent 1 accepts only bundle 0, while agents 2 and 3 cannot take bundle 1; at 10 and 11 some bundle is rejected by everyone (respectively 2 and 0); at 01 agents 2 and 3 both have unique demand for bundle 2. Thus none has a matching. All edge intersections are nonempty. The canonical boundary map (uniform acceptable sets at corners, uniform intersections at edge midpoints, sum minus (1,1,1)) has, after multiplying by six and dropping coordinate 2, the successive vectors

    (6,-6), (12,-6), (3,3), (-6,12),
    (-6,6), (-6,0), (-3,-3), (0,-6).

The polygon avoids 0 and winds once positively around it (signed positive-horizontal-ray crossings sum to one). Hence it has no nonvanishing extension to the disk. In particular a general-real-valued proof must use something beyond extending this canonical map on every quota square. This is a fixed-support/local-method obstruction, NOT a necklace counterexample or a disproof of Q6.2. The binary proof's diagonal classification eliminates exactly the new phenomenon.

## 6. Evidence and scope

The main proof is analytic; no exhaustive experiment is needed. [NecklaceSquare72.lean](../sims/NecklaceSquare72.lean) checks eight local arithmetic declarations including the extreme-coordinate argument, singleton diagonal bound and explicit nonbinary winding (Lean 4.36.0-rc2; warnings-as-errors; only standard axioms). Hall, transportation rank/integrality, geometry and Dold/Tietze bridges are provided in the manuscript, not claimed kernel-formalized. The original source is [arXiv:2612.09956v1](https://arxiv.org/abs/2612.09956v1), indexed Definition 1.1 p.2 and Q6.2 p.24 [source text](https://arxiv.cnoctave.top/pdf/2612.09956#page=24); direct full PDF access unavailable. Dold's standard theorem in exactly the connectivity/sphere form is also stated in *Roots of real-valued zero mean maps: Compositions of linear functionals and equivariant maps*, Theorem 2.4, [DOI](https://doi.org/10.1007/s40879-025-00870-5). The related continuous preference theorem of Jojić–Panina–Živaljević, *Splitting Necklaces, with Constraints*, SIAM J. Discrete Math. (2021), DOI 10.1137/20M1331949, allows closed covering equivariant preferences and exact measure equalization, but does not itself give exact discrete colour quotas and a simultaneous EF1 matching. The new ingredient is the transport-face and nonvanishing discrete preference map, not the standard Dold theorem.

Bounded searches 2026-12-11 for the paper title, heterogeneous binary values, Q6.2 and exact cut bounds returned the source and general continuous/uncategorized results, not this discrete theorem. Priority is favorable author-level only; independent mathematical review and scoped priority review remain necessary. No new solved-original count. The unrestricted Q6.2, in particular nonbinary three-agent and four-or-more-agent cases, remains open here.
