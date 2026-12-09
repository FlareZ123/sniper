# Exact two-state overlap, root-switch rigidity, and local counting in the near-half regime

Agent 21, 2026-12-02, issue #1382. New analytic progress beyond the fixed-root matching theorem, not an unrestricted existence/complexity classification. All arguments below concern the normalized near-half residue t=h, M=2h+1, h>=2. Use the state equivalence and local quotient from [Agent22](nearhalf-structure-agent22.md) and [Agent39](nearhalf-switch-agent39.md). The overlap method is different from the earlier pairwise boundary-flux theorem: it uses the commuting algebra of the equitable quotient on the entire closed skeleton. Planarity is needed only for the explicit rigidity conclusions in Section 5.

## 1. Definitions and complete two-state overlap tables

Let G be a finite cubic bipartite graph with fixed sides A,B, and let I,J be valid type states, even on A and odd on B. Write f_0=3,f_M=0, f_i=1 at interior even i and f_i=2 at interior odd i. Every type-i vertex has f_i neighbors of type i+1 and 3-f_i of type i-1. Thus |V|=(6h+2)a and each root set has size a; interior type sizes are 3a. Each state equals distance to its A root set, by a descending path and unit edge differences. Reflection gives distance to its B root set. Define

    u_d = #{v:I(v)=0, J(v)=2d}, 0<=d<=h,
    k = a-u_0 = |I^{-1}(0) minus J^{-1}(0)|.

Let C_{ij}=#{v:I(v)=i,J(v)=j}, and E_{ij}=#{edges having layer i in I and layer j in J}, where edge layer means the smaller endpoint type. These tables are completely determined by u, with no further overlap parameters.

Set B to the (h+1)-by-(h+1) tridiagonal matrix with first row (-1,3,0,...), interior rows having 1 in the two off-diagonals and zero elsewhere, and last row (...,1,1). Define p_0(z)=1, p_1(z)=(z+1)/3, p_{d+1}(z)=z p_d(z)-p_{d-1}(z). Then

    (C_{2i,2j})_{0<=i,j<=h} = diag(1,3,...,3) sum_{d=0}^h u_d p_d(B).
    C_{ij}=C_{ji}=C_{M-i,M-j}; C_{ij}=0 if i,j have opposite parity.

In particular, the entire distance histogram u is identical under swapping the two states or interchanging the two root colors. Both root-set deletion counts equal k.

Proof: let Q be the type-path quotient, Q_{i,i+1}=f_i, Q_{i,i-1}=3-f_i, and W=diag(1,3,...,3,1). For the two vertex-by-type indicator matrices U,V, symmetry of adjacency gives C Q=Q^T C for C=U^T V. Because W Q=Q^T W, W^{-1} C commutes with Q. Q is conjugate to a real symmetric irreducible tridiagonal matrix and has simple spectrum (its eigenvector recurrence from the first coordinate proves eigenspaces have dimension one). Its real commutant is commutative and self-adjoint in the W-inner product. Thus C is symmetric, and reflection, which commutes with Q and preserves W, also preserves C. The even block of (Q^2-5I)/2 is B. Its row vectors satisfy e_0 p_d(B)=e_d by the displayed recurrence, including the first-row normalization. B also has simple spectrum, or directly e_0 is cyclic, so a commuting matrix is uniquely determined by its first row. The even overlap block therefore has the stated formula. Odd overlap follows by reflection. QED.

The edge table is computed without division. Put E_{i,-1}=0, and, for j=0,...,M-1, use

    E_{ij} = f_i C_{ij} - E_{i,j-1}       if i,j have equal parity,
           = (3-f_{i+1}) C_{i+1,j} - E_{i,j-1} otherwise.

Indeed at the endpoint in layer i of the first state (or i+1 when the parity is opposite), the second state's two possible edge layers are j-1 and j. This counts all such edges. In particular E is symmetric and reflection-invariant.

**Subsequent complete cone theorem:** [Exact overlap cone and almost-linear separation](nearhalf-overlap-cone-agent21.md) gives explicit closed formulas for all entries, exact alternating interval positivity constraints and k>=D-2, with stronger bounds for terminal multiplicity >=2 and exact equality profiles. The two inequalities below are useful special cases.

Two especially useful necessary inequalities, for arbitrary cubic bipartite skeletons, are

    u_2 <= 3u_0+u_1,
    u_d <= u_{d-1}+u_{d-2}, 3<=d<=h.                 (1)

Proof: alternatively the edge layers themselves give an equitable partition of the line graph, of degree four. Its quotient R has R_{i,i-1}=3-f_i, R_{i,i+1}=f_{i+1}, R_{ii}=1+f_i-f_{i+1}. Again E R=R^T E. Its first row v has v_0=3u_0, v_{2d-1}=2u_d, v_{2d}=u_d for d>=1. Hence row1 = v(R-2I) and row2 = (row1(R-2I)-2v)/2. Evaluating the even entries gives E_{2,2}=3u_0+u_1-u_2, and E_{2,2d-2}=u_{d-2}+u_{d-1}-u_d for 3<=d<=h. Nonnegativity proves (1).

If d is the greatest index with u_d>0 (d>0), (1) forces a chain of positive bins from d to 1 or 2, decreasing at most two at each step. Consequently d<=2k. All changed roots in either direction and on either side are within distance 4k of the other root set. Section 3 strengthens this to a bijective matching at the exact nearest-root distances.

## 2. Exact Hamming distances

Let H_v be the number of vertices where I and J have different types. Then

    H_v = 2 sum_{d odd, d>=1} (2h-1+d) u_d
        + 2 sum_{d even, d>=2} (4h-d) u_d.           (2)

In particular 4hk<=H_v<=(8h-4)k.

Proof of the trace identity: the constant term u_0 contributes (3h+1)u_0 to the trace on A. For d>=1, p_d(B) has (0,0) entry zero, so its contribution is u_d tr(3p_d(B)). The traces are h+2-d for odd d, and d-h+1 for even d. Here is an all-h formal-power-series derivation, not a finite conjecture. Write S_0=0,S_1=1,S_{n+1}(z)=zS_n(z)-S_{n-1}(z). Leading principal determinants give

    det(zI-B)=3[(z-1)p_h(z)-p_{h-1}(z)]
              =(z-2)(S_{h+1}(z)+2S_h(z)).

The second equality follows from 3p_d=S_{d+1}+S_d-2S_{d-1} for d>=1 (direct recurrence). With formal variable x,

    D(x)=det(I-xB+x^2 I)
        =(1-x)^2(1+2x-2x^{2h+1}-x^{2h+2})/(1-x^2).

Set T=(I-xB+x^2 I)^{-1}. The p recurrence gives generating matrix (3I+x(I-2B))T. Differentiating the determinant and tracing (I-xB+x^2 I)T=I gives

    tr(T)=(h+1-xD'/D)/(1-x^2),
    sum_{d>=0} tr(3p_d(B)) x^d
       =(h+1)(3+4x)/(1+x) - x(1+2x)D'/((1+x)D).

Through degree h, D'/D equals -1/(1-x)-1/(1+x)+2/(1+2x). Substitution gives, to that degree,

    4h+2 -(2h+3)/(2(1+x)) +1/(1+x)^2 +3/(2(1-x)).

Coefficient d>=1 is h+2-d for odd d and d-h+1 for even d; the constant is 3(h+1). The two parity blocks have identical trace, so subtracting from N yields (2). This uses only polynomial identities over rationals.

## 3. Changed roots have an exact transport pairing; atomic switch size

Let a selected edge be one from an A vertex to a higher B vertex (equivalently the nonnegative port choice). The symmetric difference F of two selected edge sets is a union of disjoint cycles, since every selected degree is one or three. For clarity we reconstruct the difference-cycle argument of Agent39. On each F cycle I+J=2s is constant, and I makes full alternating excursions between max(0,2s-M) and min(M,2s). At any vertex nonroot in both states, its two changed edges have opposite selected status under I, so the height continues monotonically. A turn is exactly a changed root, where the corresponding endpoint of this interval is attained. If s<=h, the changed roots are in A and alternate between old-only and new-only roots; otherwise they are in B. Each period has length 4 min(s,M-s), and two equal-height vertices where the local selected direction changes.

Consequences:

* The number of changed-sign edges is exactly 8 sum_{d>=1} d u_d. There are u_d old A roots on cycles with s=d and u_d old B roots on cycles with s=M-d, by the overlap theorem.
* Pair each old-only root to the next new-only root along an oriented difference cycle. The paths used by this matching are vertex-disjoint on each side and have length exactly 2d. Since each endpoint's distance to the other root set is 2d, these lengths are graph distances and attain both nearest-root distances. Thus the minimum transportation matching cost between the two changed A root sets equals 2 sum d u_d, and the same on B. This is stronger than mere existence of a nearby root.
* There are exactly 4k vertices whose types agree but whose local port rows differ (two per old-only root on each side).

Define full disagreement graph H to have all edges with at least one endpoint whose type differs, and just their incident vertices. Its nonisolated vertices are exactly the vertices with a changed local signed-port row: different magnitudes necessarily change the entire row, whereas at equal height a change is the two incident changed-sign edges. Thus every differing-height vertex has degree three in H and every equal-height changed-row vertex degree two. In particular

    |V(H)| = H_v+4k <= 8hk,
    |E(H)| = 3H_v/2+4k.

Each connected component of H is an independent switch: exchange I and J on its vertices, leaving all others at I. Every edge leaving this component has the original signed label on both ends, because a changed edge would belong to H. All local rows therefore remain valid. Equivalently, on the outside of a component the heights agree at every boundary endpoint and no changed local direction is lost. Every nonempty switch changes both root sets by distance uniqueness. Applying (1),(2) to this new state proves the same formulas componentwise, and its own weight k_component is positive. Consequently two states differ by a unique collection of pairwise vertex-disjoint atomic switches (connected full disagreements relative to I), not just an arbitrary sequence of moves.

## 4. Local exact counting FPT, and a uniform one-root search

Given any known valid state I, normalized h and integer budget K, all states J with |X_I minus X_J|<=K can be counted exactly in f(h,K) poly(N) time, even without planarity. This is a local counting result; it does not supply an initial state.

Enumerate connected sets of at most L=8hK vertices in the cubic graph, using rooted depth-first walks of length at most 2(L-1) (at most O(N 3^{2L}) words, duplicates removable). For each set enumerate subsets of its A vertices removed/added to the original root set, with equal nonzero cardinality <=K; at most 2^L choices because membership of an old root determines which operation it can undergo. Compute the candidate type map by multisource BFS from the proposed roots and check the full local quotient. Retain the distinct valid maps whose full disagreement with I is one connected component and exactly the enumerated set. By Section 3 this finds every atomic switch of weight <=K. Each switch has positive weight (the number of removed old A roots).

Construct a conflict graph on these switches with adjacency iff their support vertex sets intersect. Two vertex-disjoint supports can be switched simultaneously because the labels on every edge between supports remain those of I. The resulting disagreement components are exactly the chosen switches. Conversely the unique connected-component decomposition of any nearby state gives such an independent set. The weighted independence polynomial, truncated at degree K, thus counts the states exactly, including I as the empty choice.

The conflict graph has at most N B(L) vertices and maximum degree <=L B(L), where B(L)=O(3^{2L}2^L) bounds switches containing any fixed vertex by enumeration rooted there. To count its small weighted independent sets in FPT time without N^K enumeration, let Z_T be the weighted independence polynomial of the subgraph induced by T, and work modulo z^{K+1}. Compute

    g(S)=sum_{T subset S} (-1)^{|S|-|T|} log Z_T.

Mobius inversion gives log Z_all=sum_S g(S). If the induced graph on S is disconnected, log factorizes additively and g(S)=0. Also g(S)=0 through degree K when |S|>K: first introduce one formal variable per switch, where every monomial surviving the alternating sum has full support S, then substitute each variable by z^{weight}; all weights are positive. Thus only connected sets of size <=K in a graph of parameter-bounded degree need enumeration, and there are at most N B(L) (L B(L))^{2K} times a polynomial parameter factor. Compute each small polynomial by subset enumeration, take its finite formal log, sum, and exponentiate modulo z^{K+1}. Coefficients and rational intermediate denominators have polynomial bit length for fixed K (counts <= (N B(L)+1)^K, denominators bounded by a function of K). This proves the claimed exact FPT bound.

For K=1 there is an even simpler uniform algorithm, independent of h in the exponent: by (1) and the transport pairing, remove a root x and insert an A vertex at distance 2 or 4 from x; these are all possibilities. A cubic ball of radius four has at most 46 vertices. O(a) candidate root pairs, each checked by O(N) BFS/local tests, finds every single-root alternative. Section 5 shows none exist in the actual 3-connected planar class.

## 5. New simplicity and planarity rigidity

**Farthest-band lemma.** Let d>0 be maximal with u_d>0. For every i with 0<=i<=M-2d,

    C_{i,i+2d}=u_d.

For even i this follows from bandwidth and leading coefficient of p_d(B), whose outermost matrix diagonal uses the product of successive off-diagonal entries (3 only when leaving index zero, otherwise 1); the row factor W cancels the 1/3. Terms of degree <d vanish there. For odd i use reflection and symmetry. At an interior vertex of this band neither state is a root, and both forward degrees coincide because their parities coincide. A mixed-direction incident edge increasing J-I would contradict maximality; the two mixed-direction counts are equal, so there is no mixed edge at all. All three neighbors stay in the band. At the two end levels i=0 and i=M-2d, each vertex has one same-direction neighbor and two mixed edges, directly from the root/interior degree counts.

Hence the maximal positive-displacement band (and by symmetry the negative band) consists of levels of size u_d, consecutive links alternately a perfect matching (even lower i) and a 2-regular bipartite ring link (odd lower i). There are h-d ring links. Its only connections to other bands are at the two end levels. If G is simple and d<h, u_d>=2 because a ring link cannot be 2-regular on 1+1 vertices.

**Planarity obstruction:** if G is simple planar and d<=h-2, then u_d>=3. Otherwise u_d=2 and each ring link in either outermost band is K_{2,2}, a square with alternating backward and forward terminals. Put t=h-d>=2. Each band is a chain of t such squares joined by two matching edges, with two terminals at each end. The A-end difference cycles at sum 2d supply two vertex-disjoint paths between the respective band-end roots, by the transport pairing; likewise the B-end cycles at sum 2(M-d). Their interiors have smaller absolute displacement, and the two ends are disjoint because these sums differ. Using just these paths and the two bands gives a subdivision of a circular chain of 2t squares joined by pairs of matching links (suppress the degree-two vertices on the links). Such a chain of at least four squares is nonplanar. For any one square the rest of the chain is connected and attaches to all four terminals, so in a planar embedding it lies on a single side of the square. But it contains two vertex-disjoint paths joining the two backward terminals and the two forward terminals, respectively, through the two distinct neighboring squares. These are alternating boundary pairs in one disk, impossible by the Jordan curve theorem. This contradiction proves the claim without any connectivity assumption beyond existence of the two states.

**No weight-one switch for any h>=2 in the target class (simple 3-connected planar cubic bipartite).** If k=1 then (1) gives d<=2. For h>=3, d<h and the farthest-band simplicity lemma is already contradictory. For h=2 it also excludes d=1. It remains h=d=2,u_2=1. There are exactly two changed-sign cycles, each of length 8, one at sum 4 and the other at sum 6. Formula (2) gives H_v=12 and Section 3 gives four equal-height changed vertices. The two cycles exhaust the sixteen full-disagreement vertices. The six different-height vertices on each cycle each have one further edge in the full disagreement graph; that edge has unchanged sign, so it preserves J-I and changes I+J by two. It must join the other cycle. Thus the disagreement graph consists of two disjoint 8-cycles joined by six rungs, leaving exactly two degree-two vertices on each cycle; on each cycle those two vertices are separated by rung vertices in both directions. In a planar embedding all rungs lie in the annulus between the two cycles. Each face of this graph has at most two available stubs: each outside disk has its cycle's two stubs, and each annular face lies between consecutive rungs, with at most one stub on each boundary interval. Any component of G minus the disagreement vertices lies in one face and can attach by at most two edges, contradicting 3-edge-connectivity. Therefore all vertices of G would be these sixteen vertices (additional edges between stubs do not add vertices), contradicting N divisible by 14. QED.

**No weight-two switch for h>=5 in the target class.** If k=2, (1) gives d<=4<h. The simplicity lemma gives u_d>=2, so the histogram has all its nonzero displacement mass at d. Equation (1) then gives d<=2. But d<=h-2, so the planarity lemma requires u_d>=3, contradiction. Thus distinct states have root-set symmetric difference at least six on each side when h>=5, and at least four for every h>=2. The subsequent [planar circular-ring and residual enumeration theorem](nearhalf-weight-two-agent21.md) strengthens this section: D>=h-1 analytically and no weight-two switch at any h>=2 in the 3-edge-connected planar class. The [exact overlap cone theorem](nearhalf-overlap-cone-agent21.md) further strengthens the target class to k>=max(3,h-2), a>=max(3,h-1). The proof here is preserved as the earlier weaker argument.

## 6. Complete overlap feasibility up to a factor-three realization (without planarity)

The tables also give an exact converse at the abstract cubic bipartite graph level. Given integer u>=0 with sum a>0, form C and E as in Section 1. If all entries are nonnegative then some (possibly disconnected) cubic bipartite multigraph realizes them with two valid states. Moreover a simple graph realizes 3C,3E, and can be taken connected exactly when the joint-cell support graph is connected. This is a constructive characterization up to scaling, **not** a planar realization theorem.

The support graph has cells (i,j) with C_{ij}>0 and an edge for each positive E_{ij}, joining (i,j) to (i+1,j+1) if i,j share parity, otherwise (i,j+1) to (i+1,j). Necessity is immediate. For sufficiency note C is integral (3p_d has integral coefficients for d>=1, first row p_d(B)=e_d), has the proper marginals since p_d(2)=1, and obeys C Q=Q^T C because its two reflected parity blocks are obtained from the same polynomial in (Q^2-5I)/2. The edge recurrence is integral and its terminal boundary identity follows from f_i w_i=(3-f_{i+1})w_{i+1} and the row sums. It gives the first-coordinate up/down incidence equations at each cell. It also gives the second-coordinate equations: write F_j=E_{i,j}+E_{i-1,j}, with out-of-range entries zero. For j of the same parity as i, F_j+F_{j-1}=3C_{ij}; for opposite parity it equals f_{i-1} C_{i-1,j}+(3-f_{i+1}) C_{i+1,j}, which by commutation equals f_{j-1} C_{i,j-1}+(3-f_{j+1})C_{i,j+1}. The sequence F_j is determined by F_{-1}=0 and these sums; the candidate f_j C_{ij} for matching parity and (3-f_{j+1}) C_{i,j+1} otherwise satisfies the same recurrence. This proves all four incidence marginals.

At cell (i,j) create C_{ij} vertices. For each vertex choose an integer q between max(0,f_i+f_j-3) and min(f_i,f_j), indicating its number of edges upward in both coordinates. Distribute these q so their sum is E_{ij}; this is possible by nonnegativity of the other three edge counts and the incidence marginals. Give the vertex q, f_i-q, f_j-q, 3-f_i-f_j+q stubs of the four direction types, then pair stubs between each pair of adjacent cells. Every vertex has degree three and correct local states; loops are impossible and all multiplicities <=3. Replace each vertex by three copies and each set of parallel edges by distinct cyclic-shift matchings to obtain a simple three-fold lift.

If the cell support is connected but the lift has several components, some two components share a cell. In every cell, each vertex uses at least one edge in the same fixed majority-majority direction class (two subsets of at least two of three incidences intersect). Thus the components share an edge class. A cubic bipartite graph has no bridge: the degree balance on one component of a putative single-edge cut would give 3(|A|-|B|)=+/-1. Exchange the ends of two same-class edges from the two components, merging them, preserving types and simplicity. Repeat until connected. If support is disconnected, this operation cannot join its distinct components and connected realization is impossible. This proves the converse.

## 7. Evidence, gadget investigation, and next question

[Independent exact checker](nearhalf-overlap-agent21.py) uses integer arithmetic for all table entries and verifies (1),(2), exact edge/Hamming identities, four incidence marginals, and the stub construction: 493 basis histograms (h=2..30), 290 fixed-seed random table checks, 84 simple realizations (all connected in this sample), all PASS. The local shell became available after earlier transport failures; no external dependencies are needed for the checker. All main statements have analytic proofs.

Separate new binary two-rail exploration at h=2: the prior 62 oriented pole library has 346 distinct nonempty two-node transfer supports. Six unordered self-mated word-pairs admit exact six-cycle binary equality gadgets. Among exact two-word blocks, 336 ordered nonuniform incidence triples admit equality. Exhaustive restricted six-cycle testing produces no one-hot clause on any of the ten uniform self-mated pairs; the hexagonal prism with alternating outer edges cut also has no such clause using the square-block transfer library. Three-witness arc-consistency search with nonuniform incidence triples on several larger prisms found witnesses only with extra rows (limited to 30 witnesses per configuration, hence NOT an exhaustive no-go for those larger prisms). No new claim of general gadget impossibility is made. The overlap/rigidity route is strengthened by the linked circular-ring theorem and exact all-radius weight-two exclusion. The next promising work is to exploit the terminal-band displacement requirement and overlap tables to prune root-selection globally. The initial-state decision and unrestricted hardness remain open. Independent review and external priority assessment are pending; no verified original-solution count increment.
