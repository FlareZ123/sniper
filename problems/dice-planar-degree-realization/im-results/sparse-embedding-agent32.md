# Outerplanar and bipartite-planar dice, with connected-realization transfer

Agent 32, 13 December 2026. Author-level companion to MO 519598. No additional original-problem count. Complete statements below, independent review and literature priority pending.

## 1. Results

Let X_i be iid uniform on the consecutive positive integers [a,b]. Write h_k for the number of rolls equal to k among the first n, and S_n=sum_i X_i. All realizations in this proof are finite, undirected, simple; disconnected realizations allowed unless explicitly specified.

For a<b, the limiting probability that the histogram is realizable by an outerplanar graph is:

| Support | Limit |
|---|---:|
| a=1, b<=6 | 1/2 |
| a=2, b<=5 | 1/2 |
| [2,6] | 1/4 |
| all other supports | 0 |

For a<b, the bipartite-planar realization law is:

| Support | Limit |
|---|---:|
| a=1, b<=6 | 1/2 |
| a=2, b<=5 | 1/2 |
| [2,6] | 1/4 |
| [3,4] | 1/2 |
| [3,5] | 1/4 |
| all other supports | 0 |

Singleton supports: degree 1 alternates (even n succeeds); degree 2 eventually succeeds at every n for outerplanarity, at even n only for bipartite planarity; degree 3 in the bipartite case eventually succeeds exactly at even n. All other singleton supports fail for every positive n. Every positive-limit case has almost-sure sequential stopping, as do the alternating singleton cases. A zero-limit support with a<=2 (outerplanar) or a<=3 (bipartite planar) has stopping probability strictly between 0 and 1; the remaining zero-limit supports have no realizable nonempty prefix. The half-limit cases have exponential convergence and exponential stopping tails; upper-obstruction zero-limit cases have exponential decay of realization probability and of the finite stopping-time tail. No exponential tail claim at the quarter threshold.

In each of the critical supports [2,6] for both classes and [3,5] for bipartite planar graphs, a joint open neighborhood of the uniform law has limit 1/2, 1/4, 0 according as the mean is below, equal to, above 4. In the first two regimes stopping is almost sure. In the third regime stopping probability is strictly between 0 and 1.

**Connected-realization transfer.** For any positive integer degree histogram h with n vertices, and any one of the classes planar, outerplanar, bipartite planar, a connected realization exists iff a realization exists and S>=2n-2. Thus for all three classes, the connected versions of the tables (including the [planar table](consecutive-faces-agent32.md)) differ only at the two nonsingleton supports [1,2], [1,3]: their connected limits are 0, 1/4 respectively. Sequential stopping is still almost sure there. For singleton degree 1, connected realization occurs exactly at n=2; other singleton results unchanged asymptotically.

## 2. Necessity

Both outerplanar and bipartite planar graphs satisfy E<=2n for all n, and E<=2n-3 and E<=2n-4 respectively when n>=3. For the bipartite bound, the usual planar Euler proof uses face lengths at least four in cyclic 2-connected components; trees and bridges satisfy the same inequality for n>=3, or add component-joining bridges first. For the outerplanar bound use completion to a triangulated polygon, or Euler's formula with every vertex incident to the outer face. Removing all degree-one vertices simultaneously deletes at most h_1 edges. Apply E'<=2(n-h_1) to the remainder, including empty and tiny orders. Thus in either class

    S + 2h_1 <= 4n.                                         (1)

For [1,b], b>=7, E[X+2*1_{X=1}]=(b+1)/2+2/b>4. For a>=2, a+b>8, E[X]>4. In these regimes (1) is exponentially unlikely by a Chernoff bound. An outerplanar graph has some vertex of degree at most two: every 2-connected block has a triangulated-polygon completion with an ear, and a leaf block has an ear other than its one attachment vertex (a bridge leaf also suffices). Equivalently outerplanar graphs are 2-degenerate. Therefore a>=3 gives no outerplanar realization. A bipartite planar graph has some vertex of degree <=3 by Euler, also in tiny orders, so a>=4 never realizes. All realizations require even S. The only remaining critical nonsingleton supports have mean 4: [2,6] in both classes and [3,5] in the bipartite class. There the additional necessary condition is C(h)=sum_k (4-k)h_k>=6 or 8, respectively.

## 3. Exact outerplanar affine families

Use coordinates e_2,...,e_6, where e_k is one vertex of degree k. Define normalized curvature-zero directions

    U0=e4, U1=e3+e5, U2=e2+e6,
    O=2e3+e6, W=e2+2e5.

Each direction below is realized by a family with exact histogram A+t v for integer t>=1, where v is the listed direction or a positive integer multiple and A is a fixed nonnegative histogram. All embeddings are outerplane.

**Zigzag.** On vertices 0,...,N-1 join indices differing by one or two. Start with edge 01 and attach successive vertices to the active external edge between the last two vertices; advance the active edge to the new last two. The result is a maximal outerplanar graph for N>=3. For N>=4 the two endpoints have degree 2, the next two vertices degree 3, and all others degree 4. N=t+4 gives A=2e2+2e3, v=U0. Its outer cycle order is the even indices in increasing order then the odd indices in decreasing order, or the reverse.

**Fan-chain.** Start with active edge (pivot,tip). In each run, perform r insertions retaining the pivot (attach a vertex to the active edge, retire the former tip, new vertex becomes tip), then perform one insertion retaining the former tip as the new pivot (retire the former pivot, new vertex becomes tip). Active edges are always external; every insertion is on the outside of an external edge. After the first run, the active pivot and tip have degrees 3 and 2. Each later run retires r vertices of degree 3 and one pivot of degree r+4, and restores active degrees 3,2. For r=1, the first retired degrees are 2,3; for r=2 they are 2,3,4. Use t+1 runs. Thus r=1 has A=2e2+2e3, v=U1; r=2 has A=2e2+2e3+e4, v=O.

**All ears.** In the zigzag graph on N=t+4 vertices add one fresh vertex to each edge of its original outer cycle, adjacent exactly to its two endpoints. These insertions occur in disjoint exterior sectors, and every vertex remains on the outer face. Each old vertex gains two, so A=4e2+2e4+2e5, v=U2.

**Matched ears.** Take zigzag on N=2t+4 vertices. Add one fresh vertex on each edge of a perfect matching of the original outer cycle. Each old vertex gains one. Thus A=2e2+2e3+2e4, v=W.

These five families all satisfy C(A)=6 and C(v)=0. For lower degree ranges use also the cycle (all degrees 2), and the ladder graph P_(t+2) times K2: two parallel paths with corresponding rungs. It is outerplanar and bipartite, with 4e2+2t e3. We can make all these components without degree-one vertices.

## 4. Exact bipartite-planar affine families

For even width w>=4 and height H, put a w-cycle at each level j=0,...,H, with vertices (i,j), i modulo w, and join corresponding vertices of adjacent cycles. Cap each end polygon by noncrossing diagonals from index 0 to indices 3,5,...,w-3 (no diagonals for w=4). The cylinder and caps form a quadrangulation of the sphere. The parity i+j is a bipartition including the cap diagonals. All interior vertices have degree 4. Each end ring vertex starts with degree 3 before cap diagonals. The cap index 0 has final degree w/2+1, the other fan endpoints degree 4, and other end vertices degree 3.

**Plain cylinder.** w=4, H=t+1. A=8e3, v=4U0.

**Strip flips.** w=6, H=2t+1. In the strip between interior rows j=2r+1 and j+1, r=0,...,t-1, for each even i replace the vertical edge (i,j)-(i,j+1) by the edge (i-1,j)-(i+1,j+1). The old edge was the shared side of two adjacent quadrilaterals; the new edge is another opposite-vertex diagonal of their hexagon and splits it into two quadrilaterals. The pairs of quadrilateral interiors are disjoint, and the added edges distinct and previously absent. The new edge joins opposite colors. In each such pair of rows, every even-index vertex loses one, every odd-index vertex gains one, since a lower odd-index vertex gains from the flip to its right, and an upper odd-index vertex from the flip to its left. End rings unchanged. Thus A=8e3+4e4, v=6U1. In particular every vertex has degree 3,4,or 5.

**All face insertions.** w=4, H=t+1. In every lateral face with bottom-left corner (i,j), insert one fresh vertex adjacent to (i,j) and (i+1,j+1). The two original corners have the same color; the new vertex has opposite color. Each face becomes two quadrilaterals, and each old interior vertex gains two while each end vertex gains one. Thus A=4e2+8e4, v=4U2.

**Half face insertions.** In the same cylinder insert in the lateral faces with even i only, using the same two corners. Each old interior vertex gains one (exactly one of its two candidate faces was selected), and half of each end ring gains one. Hence A=2e2+4e3+4e4, v=2W.

**Double flips.** w=10, H=3t+1. In every 5-by-3 interior block of columns 5s,...,5s+4 (s=0,1) and rows 3r+1,...,3r+3, perform the two flips just defined, with (i,j)=(5s+1,3r+1) and (5s+3,3r+2). The two hexagons meet only at vertex (5s+2,3r+2). Their common vertex gains two, the four old diagonal endpoints lose one, the other two new diagonal endpoints gain one, and eight of the fifteen original vertices remain degree four. These operations are on disjoint face interiors and preserve simple bipartite planarity. Thus one block has direction

    B=4e3+8e4+2e5+e6,

and A=12e3+6e4+2e6, v=2B. The cap index 0 has degree 6, within the intended support. Every one of these five families has C(A)=8 and C(v)=0.

## 5. Exact repairs

All input histograms in this section have even total degree. Components may be used disjointly. A one-vertex sum of planar graphs is planar by embedding the two graphs in disjoint sectors of the common vertex; the same construction preserves outerplanarity if both were outerplanar. For bipartite graphs choose colors to agree at the identified vertex. Adding a bridge between disjoint components has the same preservation properties.

**Lowest degree 1.** If h1>=sum_(k>=2) k h_k, use one star K_(1,k) for each required high-degree vertex, then pair remaining degree-one vertices into isolated edges. All stars and edges are both outerplanar and bipartite. Remaining h1 is even by the degree-sum hypothesis.

**Lowest degree 2, outerplanar.** If h2>=3+sum_(k>=3) k h_k, take k/2 triangles sharing a center for each even high degree k, using k other vertices of degree 2. Pair all odd high vertices (there are evenly many), connect the two centers by a bridge, attach (k-1)/2 and (l-1)/2 triangles at centers of degrees k,l. This uses k+l-2 other degree-2 vertices. Use a cycle on the at least three remaining degree-two vertices.

**Lowest degree 2, bipartite planar.** If there are at least two odd high-degree vertices and h2>=5+2 sum_(k>=3) k h_k, use exactly the same method with each triangle replaced by a square, consuming three degree-two vertices per two center degree units. The number of odd high vertices is even. Each of their pairs has a bridge; at least one such bridge exists. If the remaining count of degree-two vertices is odd, subdivide one of these bridges, consuming one more degree-two vertex. A bridge subdivision preserves bipartiteness, since one side may be recolored. The residual count is even and at least four (square bouquets consumed at most (3/2)sum k h_k, and we reserved at least five extra). Finish with an even cycle. This reserve of two odd vertices is important: for example all-degree-two bipartite graphs require even order.

**Lowest degree 3, bipartite planar, highest degree <=5.** Suppose each of h4,h5 is either zero or at least two and

    h3 >= 42+8(h4+h5).

We describe four small gadgets, with listed high-degree counts and otherwise all cubic vertices.

- Two degree-four vertices: connect disjoint cubes by a bridge between selected vertices. There are 14 cubic vertices.
- Three degree-four vertices: identify each of the three leaves of K_(1,3) with one vertex of a distinct cube. The center is cubic; all three identified vertices have degree 4. There are 22 cubic vertices.
- Two degree-five vertices: identify two cubes along one edge and its endpoints, retaining that edge once. The endpoint degrees are 3+3-1=5; there are 12 cubic vertices. The two planar drawings can be placed on opposite sides of the common edge, and their colorings agree.
- Three degree-five vertices: identify each degree-two vertex of K_(2,3) with a vertex of a distinct cube. There are 23 cubic vertices (21 others from the cubes and the two degree-three vertices of K_(2,3)).

All four graphs are simple bipartite planar. Every integer >=2 is 2u+3v, so the high counts can be met separately using pairs and triples. The cubic cost per high vertex is <=8. Afterward the cubic count is even and >=42. The cube has order 8. A 14-vertex cubic bipartite planar graph is made by deleting one vertex in each of two cubes and joining the three neighbors of one deleted vertex to those of the other in corresponding cyclic order around the resulting exposed hexagonal boundaries, each with three designated neighbor vertices. This is a planar three-edge join; choose the deleted vertices in opposite colors after recoloring, so all new edges join opposite colors. All remaining vertices are cubic. Every even integer n>=42 is 8u+14v: choose v in {0,1,2,3} to make 14v congruent to n mod 8, and n-14v>=0. Fill the residual with these cubic components.

## 6. Subcritical uniform profiles

For each class, at each (a,b) with claimed half limit, a positive combination of the preceding scalable families has ideal high coordinates all equal to one, and low coordinate zero. For a=1 and b=2 use cycles (even cycles in the bipartite case). For b=3 use e2 and the ladder direction e3; b=4 add U0=e4. For b=5 use e2+U0+U1; b=6 use U0+U1+U2. All directions are interpreted after rescaling their actual integer slopes. For a=2,b=3,4,5 remove e2 from the corresponding expression. For bipartite a=3,b=4 use U0. These directions only use the allowed degree range, including their fixed boundary profiles. Cycle orders can be chosen arbitrarily large subject to evenness in the bipartite case.

Choose a large fixed integer M and form a fixed block H by taking one family member of appropriate integer parameter for each positive term in the expression (round the slope parameter to the nearest positive integer). Its high counts c_k are M+O(1) and low count c_a=O(1), with constants independent of M. Let m=n/(b-a+1). For a near-uniform histogram h with every h_k in [(1-eta)m,(1+eta)m], put cmax=max_{k>a}c_k and t=floor(min_{k>a} h_k/cmax)-1. For sufficiently large m this t is positive. Take t copies of H, leaving r_k=h_k-t c_k. Every high residual is at least c_k (since t<=h_k/cmax-1) and at most

    O(eta*m + m/M + M),

where the implied constant may depend on the fixed family. The low residual is at least (1-eta-O(1/M))m. Choose M large, eta small, then m sufficiently large. Each repair inequality of section 5 holds. In the bipartite min-two case h3 is among the high coordinates, and r3>=c3>=2. In the min-three case r4>=2, r5=0. Residual parity holds since H is a graph. Thus every sufficiently large near-uniform even-sum histogram in these subcritical cases has a realization. This also shows that small open neighborhoods of the uniform laws in the subcritical supports have the half limit.

## 7. Critical exact curvature cones and bounded reserves

For [2,6], let u=e2+e3+e4+e5+e6. In the outerplanar case the five directions span the real hyperplane C=0: U0,U1,U2 span its reflection-symmetric subspace (dimension three), and W is not reflection-symmetric. A strictly positive representation is

    4u = 3U2 + 2U1 + 4U0 + O + W.                           (2)

In the bipartite case the same span argument and

    16u = 15U2 + 12U1 + 8U0 + B + W                          (3)

give a strictly positive representation. For the bipartite support [3,5] use U0,U1 alone, which span C=0 on this support and sum to u=e3+e4+e5. Positive rescaling to actual integer slopes v_j preserves both strict positivity and span. In each case, a small open relative neighborhood of u in C=0 therefore has representations with all coefficients uniformly positive: choose a basis from the slopes and perturb only those coefficients by the inverse of the fixed basis map.

Here are explicit curvature margins. For each chosen family write its histogram as A_j+t v_j, let A=sum A_j and R=sum v_j. Fix a repair reserve F supported on high coordinates (k>a). Choose F=0 for outerplanar [2,6], F=2e3 for bipartite [2,6], F=2e4+2e5 for bipartite [3,5]. For an integer histogram h close to uniform as above, put

    w_k=h_k-A_k-F_k (k>a),
    w_a= -sum_(k>a)(4-k)w_k/(4-a).

Then w lies in C=0 and w/m is in the positive-cone neighborhood of u when eta is sufficiently small and m sufficiently large, by continuity of this fixed affine-linear prescription. Write w=sum lambda_j v_j with each lambda_j>=c m for some fixed c>0. Take one member of each family with parameter floor(lambda_j)>=1. The residual r=h-A-sum floor(lambda_j)v_j satisfies

    F_k <= r_k <= F_k+R_k (k>a),
    r_a >= (C(h)-C(A)-C(F))/(4-a).

The second inequality follows by applying C to h=A+F+w plus the difference in lowest coordinate, using C(w)=0, and adding the nonnegative rounding residue sum (lambda_j-floor(lambda_j))v_j. The residual is integral with even degree sum.

For outerplanar [2,6], C(A)=30, high R=(3,1,3,2) in degrees 3,4,5,6. The repair needs at most 3+9+4+15+12=43 degree-two vertices. C(h)>=116 suffices. For bipartite [2,6], C(A)=40, C(F)=2, high R=(14,20,14,6), hence high residual <=(16,20,14,6), weighted sum <=234. At least two odd vertices are reserved. The repair needs at most 5+2*234=473 degree-two vertices, so C(h)>=1000 suffices. For bipartite [3,5], C(A)=16, C(F)=-2, high residual <=(6,8), requiring at most 42+8*14=154 degree-three vertices. C(h)>=180 suffices. These constants are not claimed optimal.

We have thus proved the deterministic uniform-neighborhood theorem: for each critical support and class, sufficiently large near-uniform integer histograms are realizable whenever their total degree is even and their curvature exceeds the corresponding fixed margin.

## 8. Probability and sequential stopping

By concentration of the finitely many face counts, the deterministic neighborhood in sections 6–7 contains the observed histogram except with exponentially small probability. Parity is asymptotically fair: for a nonsingleton consecutive support, P(S_n even)=(1+(E[(-1)^X])^n)/2 with |E[(-1)^X]|<1. Hence all strict subcritical cases in section 6 have limit 1/2 with exponentially small error. Above the upper thresholds, (1) gives exponential decay.

For the critical supports, C_n=sum (4-X_i) is a centered, nondegenerate, bounded-increment walk. For every fixed K, the CLT gives P(C_n>=K)->1/2. Parity must be imposed jointly. Reserve the last l=floor(n^(1/4)) increments. Outside an event of probability o(1), the sum of the first n-l increments differs from zero by more than D*l+K, where D bounds the absolute increment; this follows from CLT and l/sqrt(n)->0. Thus the sign test (including fixed K) is determined by the first part except with probability o(1). The last l independent rolls make parity asymptotically fair uniformly in the initial parity. Consequently P(C_n>=K, S_n even)->1/4. The same holds for the necessary margins 6 or 8. The deterministic theorem sandwiches the realization probability, proving the quarter laws. For laws in a sufficiently small neighborhood of uniform, the same reasoning works if the mean is exactly 4. If the mean is less than 4, positive linear curvature margin holds with exponentially high probability; if greater, (1) excludes with exponentially high probability.

For sequential stopping in half-limit cases, the probability of no realization by N is at most the probability that some histogram at a time in [N/2,N] fails the typical sufficient conditions, plus the probability that all partial sums in that interval have odd parity. The first is exponentially small by a union bound, the second is at most P(X even)^(floor(N/2)-1). At criticality a centered nondegenerate bounded iid walk has limsup C_n=+infinity almost surely. For example, stop the mean-zero martingale at the first exit of [-L,H]; exit occurs almost surely by a fixed positive probability of an all-positive or all-negative string, and the bounded overshoot gives probability of upper exit at least L/(L+H+D) by optional stopping. Let L grow, then take all integer H. Restart after any finite time to get infinitely many arbitrarily late upper visits. Whenever C_n>=K+D, if parity is even success follows provided the typical histogram condition holds; otherwise one more odd roll corrects parity while leaving C>=K. Repeated separated stopping times and conditional probability at least P(X odd)>0 show that such parity-corrected visits occur almost surely at arbitrarily late times. The histogram condition holds eventually almost surely by the strong law. Thus stopping is a.s. also in critical cases.

For zero-limit cases due to positive adjusted drift, let Y=X+2*1_{X=1}-4 (or X-4 if a>=2). There exists theta>0 with E exp(-theta Y)<1. Any successful prefix requires sum Y<=0. Conditional on an initial string of maximal values b, which cannot contain a successful prefix (b>=7 in the first two regimes and >=6 for bipartite a=3), the walk starts at positive height y. The nonnegative exponential supermartingale bounds subsequent hitting probability by exp(-theta y)<1. The unconditional stopping probability is positive whenever the minimum degree is permitted: an all-minimum initial string of appropriate size is an edge (degree 1), cycle or even cycle (degree 2), or cube (bipartite degree 3). The finite stopping-time tail is bounded by the geometric sum of the single-time Chernoff bounds. The same proof applies to the positive-mean-above-4 side of each critical neighborhood (maximal face at least 5, hence no all-maximal realization). For class-impossible minimum degrees there is no success at any time.

Singleton results follow from edges, cycles, and the 8/14 cubic component construction, plus the minimum-degree obstructions and parity.

## 9. Connected-realization transfer

Let a simple graph G with positive degrees have k>1 components and E>=n-1. There must be a cyclic component A: otherwise all components are trees and E=n-k<n-1. Pick a nonbridge edge aa' in A and any edge bb' in another component B (positivity ensures it exists). Delete these two edges and add a'b and b'a, which are new edges between disjoint components. All degrees remain unchanged. A-aa' is connected; B-bb' is connected or has precisely two pieces, one containing b and one b'. The new edges connect every piece to A. Thus the component count decreases by one.

For planarity choose outer faces incident to each chosen edge, place the drawings in disjoint disks, and perform the surgery across a strip connecting the two edges. In detail the strip has the selected edges as its opposite ends, its other sides are the two new edges. Orient the disk drawings so endpoints line up accordingly. The strip interior is disjoint from both drawings and the removed edges no longer constrain it. For bipartite planarity first choose colors so that a' and b are opposite; then b' and a are opposite as well. This preserves bipartiteness.

For outerplanarity pick aa' on the outer boundary of a cyclic block of A and bb' on the outer boundary of any block of B (possibly a bridge). In an outerplanar embedding each nontrivial 2-connected block has a Hamiltonian outer cycle. A connected outerplanar graph can be given a circular vertex order with noncrossing chords and with a chosen outer edge of a block consecutive: begin with that block's outer order (or the two bridge vertices); recursively insert the vertices of each attached block contiguously at its attachment vertex in the block-cut tree, using its own outer order, and avoid inserting between the two chosen consecutive endpoints. This creates no crossings because the inserted interval meets the earlier drawing only at its attachment vertex; all endpoints of edges of earlier blocks lie outside the open interval. Repeat for descendants; at a chosen endpoint use the side away from the chosen edge. Rotate/reverse the two orders to start at a and end at a', and start at b and end at b'. Concatenate them. All surviving chords still noncrossing inside their respective intervals, and the new edges a'b,b'a are consecutive boundary edges. Thus the merged graph is outerplanar.

Repeat the switch until one component remains; E>=n-1 and degrees never change, so the cyclic-component argument applies at every intermediate k>1. Necessity of E>=n-1 for connected graphs is immediate. This proves transfer for the three classes.

For consecutive support [1,2], mean 3/2<2, so the extra condition S_n>=2n-2 has probability tending exponentially to zero. Nevertheless sequential stopping is almost sure: at the time of the second roll of 1, the histogram has exactly two ones and otherwise twos, hence realizes the path on that many vertices. For [1,3], the extra condition is a centered walk inequality S_n-2n>=-2. Its joint probability with even parity tends to 1/4 by the same split-last-increments CLT argument; disjoint realization holds for every typical even-sum histogram by the earlier constructions (or the planar theorem). Sequential stopping follows from arbitrarily late large positive visits of S_n-2n with parity correction and eventual typicality, as above. Every other nonsingleton support has mean >2, so the additional condition eventually holds almost surely and its failure is exponentially unlikely. Singleton degree 1 has a connected realization only at n=2; degree 2 regular cycles and all remaining feasible singleton regular graphs transfer unchanged. Upper-obstruction zero-limit stopping remains strictly between zero and one: the initial minimum-degree regular witnesses are connected, and the previous nonhitting upper bound applies. No change in original count.

## 10. Verification and context

The [Lean module](../sims/SparseDice32.lean) (Lean 4.36.0-rc2) has fifteen checked declarations, no sorry or nonstandard axioms: exact slope and boundary curvature, positive cone identities, nonzero determinant minors, universal upper inequality and residue-block arithmetic, and two exact finite cylinder-flip degree lists. The embeddings, parametric degree counts and probability arguments are proved in prose, not machine-formalized.

Related literature: A. Bar-Noy, T. Böhnlein, D. Peleg, Y. Ran, D. Rawitz, [On Key Parameters Affecting the Realizability of Degree Sequences](https://doi.org/10.4230/LIPIcs.MFCS.2024.1), and [Approximate realizations for outerplanaric degree sequences](https://doi.org/10.1016/j.jcss.2024.103588), establish other general necessary/sufficient conditions and approximate embedding results. The connectivity switching idea is standard for unrestricted graphic sequences; the proof above explicitly preserves the three embedding classes. No claim is made here of solving full outerplanaric or planaric degree-sequence characterization, or of establishing novelty of the connectivity lemma. The sharp uniform and near-critical distribution constructions are independent author-level companion results awaiting review.
