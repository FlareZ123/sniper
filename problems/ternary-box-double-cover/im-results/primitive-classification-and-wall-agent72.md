# Classification of primitive ternary all-pair skeletons and the unrestricted construction wall

Agent72, 15 December 2026. **Complete author-level proof of the all-pair skeleton construction wall; independent review and external priority pending.** Resolves the construction-specific question in White, [arXiv:2607.09014v1](https://arxiv.org/html/2607.09014v1), Remark 8.3 and the first proposed ingredient in Section 9, for every nonempty word-set skeleton in Section 8. It does NOT prove the unrestricted LMT conjecture for arbitrary proper-box exact double covers. There is no dimension cutoff or uncompleted search in the classification. The only finite case is a 27-word cut table in dimension three, with a direct exact checker below.

## 1. Main theorem

Write A_t=product_i([3] minus {t_i}). A distinct nonempty word-set T is a skeleton if the A_t cover every point either zero or twice. A coordinate is active if its word symbols are not all the same. Suppress constant coordinates initially. Pointed gluing of two active skeletons on disjoint coordinate blocks, at words a,b, takes the words (t,b) for t != a and (a,u) for u != b. Call an active skeleton primitive if it is not such a nontrivial gluing, up to coordinate and symbol permutations.

**Classification theorem.** Every primitive skeleton is, up to these permutations, one of:

* the one-coordinate three-word line;
* the caterpillar C_d with 2d words in dimension d>=3, as defined in [A116's construction](caterpillar-agent116.md);
* the dimension-four nine-word simplex Q={(a,b,a+b,a+2b): a,b in F_3}.

Every distinct skeleton is consequently a pointed gluing tree of these seeds, followed by constant-coordinate padding.

**Exact wall corollary.** Let S be the number of words, d the ambient dimension, H the set of holes, and p(H) its minimum proper-box partition number. If a gluing tree has q simplex vertices, then

    p(H) = 2^d - S + 1 + q.

In particular every proper-box partition of H has c>=p(H), and

    S+c >= 2^d+1

in all dimensions. The number q is independent of the chosen decomposition by this identity; uniqueness of the whole decomposition is not asserted. Thus the original construction wall is strict, and its exact excess is known. Also S<=2m+1 in active dimension m, with equality only at m=1 (line) or m=4 (simplex). For every other m>=2 the maximum S is 2m (the dimension-two caterpillar is two glued lines).

Dependencies, all proved in the linked manuscripts: A116's [singleton-class factorization](active-deficiency-agent116.md), [universal cut-completion rigidity and inactive-projection factorization](universal-cut-completion-agent116.md), A72's [odd-trifference and affine cut-fiber theorem](odd-trifference-rank-agent72.md), and [exact optimal gluing and padding identities](exact-gluing-and-d7-agent72.md). The argument below proves the remaining classification; it uses no minimum-variable-degree theorem and no bounded-deficiency certificate.

## 2. Local cuts and weights

Let V be any active skeleton, and partition its words into two nonempty sign classes X,Y. For z in [3]^dim(V), let G_z join distinct words t,u exactly when A_t intersect A_u intersect A_z is nonempty. The cited rigidity theorem gives connectivity; odd trifference gives bipartiteness, with normalized coloring

    chi_z(t)=e_t+B(t,z),  e_0=0, e_t=1+B(t,t0) (t != t0),

up to adding a common bit, where B is the direct-sum binary symplectic form, equal to Hamming distance modulo two on ternary words embedded as nonzero binary pairs. The allowed set Z(X,Y) consists exactly of the z whose graph coloring agrees with the prescribed cut. It is the entire nonzero-coordinate part of one affine translate of W^perp, W=span(t+t0). A monochromatic sign assignment has no allowed words.

For any port (word) t of V, let

    a_V(chi;t) = sum_{z allowed for chi} 2^(-h(t,z)),
    b_V(chi;t) = sum_{u:chi(u)!=chi(t)} 2^(-h(t,u)).

The private-trace/disjointness theorem of A116 gives a_V<=b_V: allowed traces on A_t are disjoint and lie in its intersection with the opposite class. The inequality is also true for monochromatic assignments, both sides zero. Call a nontrivial cut Kraft-valid if equality holds at some port. A116 proves this is equivalent to coverage of the entire cross-class support, hence equality at every port. This does not assume the outside trifference test. For a full extension K=(X with new symbol 0, Y with new symbol 1, Z with new symbol 2), the required conditions are Kraft-validity and trifference of all triples in Z. In particular if |Z|<=2, Kraft-validity suffices for extension. For a singleton cut the unique allowed word is the singleton port itself: its graph is a star and it already covers the cross support, so no additional allowed word has a private trace.

The local transition weights w_V(t,u)=2^(-h(t,u)) for u!=t sum to one for each t, by the partition of A_t into its pair intersections. Set w_V(t,t)=0.

## 3. Gluing trees: graph factorization and weighted cut propagation

Represent iterated pointed gluing by a tree of seed vertices, each equipped with its local word-set (ports). Each incident edge uses a distinct port. A surviving word corresponds to an unused port at some vertex. In its own block the word is that port; at every other vertex the word is the port for the first edge toward its own vertex. This follows by induction from pointed gluing, and every such tree can conversely be glued by peeling leaves. We refer to the unused ports as external leaves, including several at one vertex if present. Every component obtained by cutting an internal edge, with the boundary port restored, is a nonempty skeleton. In particular each side contains surviving external leaves.

### 3.1 Restriction graph factorization

First glue two factors V1,V2 at ports t1,t2. At z=(z1,z2), G_z inside the surviving ports of one factor is its local graph G_{z_i} with the glued port deleted: the other block merely has the intersection of two all-pair boxes, always nonempty. Cross edges are exactly the complete bipartite graph between the respective neighbor sets of t1,t2 in the two local graphs. Both neighbor sets are nonempty by connectivity. Their local colors are constant. Consequently a proper coloring of the glued graph extends uniquely to local proper colorings with opposite signs at the two glued ports; conversely such local colorings give the glued coloring. In the forward direction the complete bipartite cross edges force each neighbor set to be monochromatic, and the deleted port can only have its opposite color. This also handles a disconnected graph remaining after port deletion.

By leaf induction, for a prescribed sign cut of the surviving ports of an arbitrary tree, its allowed z are exactly the tuples of allowed local words over all assignments of signs to incident internal ports with opposite signs across each edge and the given signs on external leaves. These tuple sets are disjoint over sign assignments: for a fixed z the connected local graphs and the fixed external signs determine the extension uniquely by the preceding argument. This is a set-theoretic factorization, not an independence assumption about the global cover.

### 3.2 Weighted propagation lemma

Fix a prescribed cut of the global surviving words. Call a local sign assignment feasible at a vertex if external ports have their prescribed signs, and the sign of each internal port is one of the external-leaf signs appearing in the component on the far side of that port. Different incident components are disjoint, so these conditions specify independent choices of signs for this local feasibility definition.

**Lemma.** If the global cut is Kraft-valid, every feasible nonmonochromatic local cut at every vertex is Kraft-valid.

Proof. Root the tree at a surviving external leaf t. A rooted component C has an entrance port p at its root vertex v, with sign s on the component side. The other incident ports are either external leaves or child exits q. Define M_C(s) as the sum of product weights of all allowed local word tuples in the component, over consistent sign assignments with entrance sign s and prescribed external-leaf signs. The product at each vertex uses 2^(-h(entrance port,local word)). By graph factorization and disjointness,

    M_C(s) = sum_{chi:chi(p)=s} a_V(chi;p) product_child M_child(-chi(q)),

where the sum fixes the prescribed signs at other external ports. For each rooted component define P_C(c) as the probability of exiting through an external leaf of color c when, starting at its entrance, one chooses a different port by the local transition weights w_V, then descends if that port is a child exit. This is a probability distribution, and both colors present among the component's external leaves have positive probabilities, since all distinct-port weights are positive.

Induction from leaves gives

    M_C(s) <= P_C(-s).                                  (1)

Indeed replace a_V by b_V and every child M_child(-chi(q)) by P_child(chi(q)). These replacements are valid nonnegative inequalities. Sum over the independent child-exit signs. The child probabilities sum to one. The resulting sum is exactly the probability of exiting with color -s: expand b_V as the sum over the chosen exit port of w_V(p,q) times its indicator of opposite sign. This proves (1).

At the full root t, the product weights in M are precisely 2^(-h(t,z)), by the tree word representation. The transition probability of reaching a distinct external leaf u is 2^(-h(t,u)): off the unique path from t to u their blocks coincide, and on the path the distance is the sum of the local port distances. Hence (1) at the root is the global Kraft inequality. It is equality for every surviving t under the hypothesis.

Now suppose a feasible local nonmonochromatic assignment chi at v is not Kraft-valid. Then a_V(chi;p)<b_V(chi;p) at every entrance port p. Choose any port p of v. If it is external, root at that leaf t. If it is internal, by feasibility choose a leaf t in that far-side component with prescribed sign s=chi(p), and root at t, so p is the entrance to v. Every other child-exit sign of chi has positive child probability by feasibility. In the upper-bound sum proving (1), the term for this chi has strictly positive product of child probabilities and strictly smaller local mass a_V<b_V. Thus M_C(s)<P_C(-s) for the component rooted at v.

Propagate the strict inequality toward t. At its parent choose entrance sign s, the child-exit sign toward the deficient component equal to -s, and any signs with positive probabilities for other child components. The exit toward that child contributes a positive term to b_V; P_child(-s)>0 since the child inequality is strict. The product of child probabilities is positive, while one child M is strictly smaller. Consequently the parent's inequality is strict. Repeat along the root path with the same entrance sign s at every vertex. This forces strictness at the global root, contrary to its Kraft equality. The lemma follows.

### 3.3 Primitive extensions require mixed sides of every internal edge

Suppose a global cut has a full skeleton extension K by a new coordinate, and one side C of an internal edge has all surviving leaves of the same sign c. Restore the boundary port in the component skeleton C. For any global allowed z, graph factorization gives a proper coloring on C whose restored port must have sign -c (otherwise it is monochromatic). This is a singleton cut, so its unique allowed word is the restored port. Thus all words of the third class Z have the same block in C, namely that port. All surviving words of sign -c are outside C and have precisely the same block by the tree representation. Therefore the two-class projection of K omitting color c in the new coordinate is inactive on every coordinate of C. By A116's inactive-projection factorization, K is decomposable (or has a singleton class and is already decomposable). Hence in a primitive extension every internal edge has both signs on both sides. In particular at every vertex all internal port signs are independently variable in the local feasibility condition.

## 4. Local cut classification of the three seed types

The only facts needed for the propagation argument are the permitted cut cardinalities and, for an extension of a single seed, the resulting type.

### 4.1 Line and simplex

The line has only singleton cuts, whose allowed sets are the corresponding singleton. The simplex Q has 9 words, active dimension 4 and pair distances 3. It is primitive: any nontrivial gluing of active factors has S=S1+S2-2<=2(m1+m2)=8 by the size bound S_i<=2m_i+1. By the odd-trifference Gram rank, W has full dimension 8, so every allowed fiber has at most one word. If a cut is Kraft-valid, it has exactly one allowed word. For a port in either side, the cross weight is the opposite-side cardinality divided by eight. Its equality to a single dyadic power forces both side cardinalities to be powers of two. Their sum is nine, so the cut is singleton. In particular no primitive extension by a new coordinate can arise directly from Q.

### 4.2 Caterpillar cyclic port representation

For D>=3, label the special symbol * and the others +,- in every coordinate, with cyclic coordinate order 0,...,D-1. Let a_i, for 0<=i<D, have + before i, * at i, and - after i; let a_{i+D} be the word with + and - exchanged in a_i. These 2D ports give C_D, by relabeling A116's first coordinate 0 as special and all other coordinates' 2 as special. The two ports with special at coordinate i are antipodal in the cyclic list a_0,...,a_(2D-1). The shift w -> (w_1,...,w_(D-1),bar(w_0)), with bar exchanging + and - and fixing *, rotates this port cycle by one, so adjacent port pairs are equivalent.

Every C_D, D>=3, is primitive: its symbol class sizes in each coordinate are 2,D-1,D-1, all >=2. Any two-class projection is active on every remaining coordinate. To see the latter, in a different coordinate j the two ports special at j have opposite nonspecial values at i. If the class removed at i is special, both those ports remain, together with a nonspecial-at-j port from a third antipodal pair. If a nonspecial class is removed at i, at least one special-at-j port remains and both special-at-i ports remain, having nonspecial values at j. Thus j cannot be constant. Conversely every nontrivial pointed gluing necessarily has an inactive two-class projection: choose an active coordinate of one factor, and keep the two colors differing from its distinguished port at that coordinate; all those words come from that factor and share the other factor's port. This proves primitivity of C_D. The D=2 caterpillar has singleton classes and is two glued lines, and is not included as a primitive seed.

For C_D a non-singleton Kraft-valid cut cannot have only one allowed word z. Such a word would give a genuine extension (no triple in its third class), and its singleton-class factorization exhibits C_D as a pointed gluing of X union {z} and Y union {z} on disjoint active blocks, both nontrivial since both X,Y have at least two words. More explicitly the singleton-class proof of A116 says these projected skeletons have disjoint active coordinates relative to z and cover C_D's active coordinates; their gluing gives X union Y. This contradicts primitivity. Thus at least two allowed words are necessary.

### 4.3 Affine fibers for C_D, D>=4

Embed the symbols as nonzero binary vectors. Let v be the word vector special in every coordinate (in this calculation v is a binary vector, not a port). The difference a_i+a_(i+D) is v with its ith coordinate replaced by zero. Thus for any y in W^perp,

    B(y_i,v_i) = B(y,v) = K (all i),  and D*K=K in F_2.

If K=0, y_i is either zero or v_i. Orthogonality to each adjacent pair difference a_i+a_(i+1), i=0,...,D-2, forces the choice (zero or v_i) to be the same at neighboring positions: the two nonzero differences in coordinates i,i+1 are respectively -, +, each pairing 1 with the special vector. Hence y is 0 or v. If K=1 (only possible for odd D), y_i is one of the two nonspecial vectors; the same adjacent-pair orthogonality forces their signs to alternate, because B(y_i,-)+B(y_(i+1),+)=0. Thus W^perp is contained in the four-element set of zero, v and the two alternating nonspecial words, and every nonzero direction differs from zero in every coordinate. In particular two distinct allowed words in the same cut fiber differ in every coordinate. For even D the fiber has at most two words. For odd D it has at most three allowed words: the four possible direction vectors take all four binary values in each coordinate, so at least one affine candidate is zero there. These bounds require only containment in the listed set, not any assumption that every listed direction occurs.

Now any nontrivial cut crosses some adjacent port pair in the cyclic order. Rotate to a_0,a_1, which differ in exactly two coordinates. Their intersection is a binary cube of dimension D-2>=2. Under Kraft-validity the traces of all allowed words partition this cube, and there are at most three traces, possibly some empty. Every nonempty trace is a binary subcube. If no trace is the full cube, a partition by two traces must have two halves split on the same coordinate, sharing every free coordinate. At any such free coordinate the two allowed words would have the same missing symbol, impossible since they differ in every coordinate. A partition by three proper traces must have sizes 1/2,1/4,1/4 of the cube. Both quarter traces lie in the complement of the half, so share its fixed coordinate value. Their missing symbols at that coordinate must be equal, again impossible. Thus one allowed word covers the whole adjacent-pair intersection.

Such a word must agree with the pair's common coordinates and choose one of their two symbols at each differing coordinate. The two endpoints themselves give singleton cuts, which are excluded. The remaining midpoints are

    M=(+,-,-,...,-),    N=(*,*,-,...,-).

For D>=4 neither midpoint has a nonzero-coordinate translate by either alternating direction: coordinates 2 and 3 are both -, whereas an alternating direction has a - in one of them, making the corresponding translated coordinate zero. Translation by v is possible for M (it exchanges all +,-), but not for N (it makes the first two coordinates zero). Since at least two allowed words are required, the only possibility is Z={M,bar(M)}. The cut coloring formula of Section 2 shows the two classes each consist of D consecutive ports: for M and reference a_0, the opposite side is {a_1,...,a_D}. This also follows by substituting the distances h(M,a_0)=1, h(M,a_j)=j (1<=j<D), h(M,a_D)=D, h(M,a_(D+j))=D-j+1 (1<=j<D), and the corresponding port distances j+1,D-1,D-j+1. Therefore the only non-singleton Kraft-valid cuts have balanced sizes D,D and allowed words the two opposite nonspecial midpoints. Adding the new coordinate with the two old cut colors identified as +,-, and the new Z color as special, simply inserts a new special position between the two adjacent ports in the cyclic representation. In detail the old a_0 has - at the inserted coordinate, a_1,...,a_(D-1) have + there, and their antipodes have reversed signs; M and bar(M) are exactly the two inserted special ports. Thus any such full extension is C_(D+1).

### 4.4 The exceptional three-dimensional seed

For C_3 the binary intersection of adjacent ports has dimension one, so the preceding no-split argument does not apply. This is the single finite cut case. In the order of the original A116 representation, the six words are

    000, 011, 120, 112, 221, 202.

Normalize cut bits so that 000 has bit zero. Substitution of all 27 ternary words z into the parity coloring formula gives exactly the following 16 nonempty fibers. The integer weight column is the common value of 8*a(chi;000) and 8*b(chi;000), computed separately. Their equality shows each listed cut is Kraft-valid; any cut not listed has no allowed word, and no nontrivial cut without allowed words can be Kraft-valid.

| cut | allowed z | weight |
|---|---|---:|
|000001|202|2|
|000010|221|1|
|000100|112|1|
|000111|012,220|4|
|001000|120|2|
|001011|020,212|5|
|001101|002,121|5|
|001110|021,102|4|
|010000|011|2|
|010011|111,200|5|
|010101|010,222|5|
|010110|110,201|4|
|011001|022,101,210|6|
|011010|001,122|5|
|011100|100,211|5|
|011111|000|8|

Here the word ordering is the explicit listed six words, not the cyclic order. (The singletons in the table are simply their indicated ports.) The non-singleton cuts all have sizes 3,3. There are nine with two allowed words and one with three. Directly append cut bits to the original six words and symbol 2 to the allowed words. The nine eight-word extensions are coordinate/symbol permutations of C_4, and the nine-word extension is a permutation of Q. The [small independent exact checker](../sims/ternary_primitive_classification72.py) verifies the complete table by connected restriction graph BFS, independently compares the parity formula, checks exact Kraft at all six ports, trifference and row Kraft of each extension, and finds explicit isomorphisms by trying each root-to-zero normalization, the two residual symbol permutations per coordinate, and every coordinate permutation. The cases are finite (27 words and 16 fibers); no conjectural search step is involved. The same checker compares the predicted cut counts in dimensions 4 through 8 and for Q, but those extra checks are not dependencies of the general proof.

## 5. Primitive extensions of a multi-vertex tree have only line factors

Let the projection V of a prospective primitive extension have a gluing tree of the three seed types. If the tree has more than one vertex, every internal edge must have both cut signs on both sides, by Section 3.3. At a vertex of degree k>=1, write a for the number of external ports of one sign. Feasible local cut cardinalities then include every integer from a through a+k, since every internal port sign is free in the feasibility definition. Section 3.2 says all nonmonochromatic ones must be Kraft-valid.

For a C_D vertex the only possible cardinalities, including monochromatic, are 0,1,D,2D-1,2D (D>=3). For Q they are 0,1,8,9. Neither list contains three consecutive integers. The only pairs of consecutive integers are at the two extremes. Thus k>=2 is impossible for either type; if k=1, all external leaves at that vertex have the same sign, making that side of its sole incident edge monochromatic, also impossible. Therefore every vertex in a nontrivial tree admitting a primitive extension is a line.

## 6. Line trees: trifference forces a path and the caterpillar

The line tree is a tree of p internal vertices, each with three ports, so its unused ports are p+2 external leaves. At each internal edge signs on the two ports are opposite; external-leaf signs are fixed. A local line cut is allowed exactly when not monochromatic, and then its unique allowed word is its minority port. By graph factorization the global Z is in bijection with sign assignments satisfying these conditions at all vertices, the coordinate at a vertex being the minority direction.

Consider the graph of valid sign assignments, adjacent if they differ by reversing the two signs on one internal edge. Such an edge is flippable precisely when it is a majority port at both endpoints: flipping a minority makes its vertex monochromatic; flipping a majority leaves a nonmonochromatic vertex and changes the minority to the other old majority. This remains true in reverse.

**Connectivity and isometry.** Given two valid assignments, consider the forest of internal edges on which they differ. At a vertex with exactly one incident differing edge, that edge cannot currently be minority, since the target assignment would make all three signs equal. At a vertex with >=2 incident differing edges at most one is blocked as a minority. In any nonempty tree component the number of vertices of degree >=2 is strictly less than its edge count (there are at least two terminal vertices). Thus some differing edge is majority at both endpoints and flippable. Flip it and induct, obtaining a path of length exactly the number of differing edges. No shorter path is possible. The assignment graph is therefore connected and isometric in the hypercube on internal-edge orientations.

If the extension is a skeleton, all triples of distinct Z words are trifferent. A state cannot have two disjoint flippable edges: take it and the two single flips. At any vertex at most one of the flips changes the minority, so these three words never have three distinct symbols. Hence all flippable edges pairwise meet; in a tree they share a vertex, and at most two can be majority there. Thus the connected assignment graph has degree at most two and is a path, a cycle, or a singleton.

Consecutive distinct flips along a path must meet, since at the intermediate state the reverse previous flip and the next flip are both flippable. Three consecutive distinct flips cannot all meet at one vertex: after these three reversals all three signs at that vertex are inverted, so its initial and final minority are equal. At every other vertex at most one edge has been reversed, so at most two minority values occur over these states. Taking the initial state, the state after the first flip, and the state after the third gives three distinct Z words without a rainbow coordinate. Contradiction.

A cycle is impossible. By isometry it has even length 2q, any q consecutive flips are distinct, and the labels of its first q flips repeat in the same order in the next q: the two halves between antipodal states flip the same differing set, and distinctness in each q-window forces the matching position exactly q away. A length-four cycle would have two edges flippable at its start, meeting at one vertex; reversing both majority signs there makes it monochromatic, so the opposite state of the square is invalid. If q>=3, the cyclic list of its first q distinct tree-edge labels has successive edges meeting but no three consecutive edges all meeting at one vertex. This would give a closed trail of distinct edges in the underlying tree: orient each edge from its intersection with its predecessor to its different intersection with its successor. A tree has no such trail. This excludes every cycle.

For a primitive extension |Z|>=2, so the assignment graph is a nonempty path. By isometry its flip labels are all distinct. Consecutive labels meet and no three consecutive meet at one vertex, hence the labels themselves trace a simple path of edges in the underlying internal tree. Any terminal internal vertex outside that flip path has two external ports, and its minority direction never changes across the assignments. At least one of its two external directions is therefore unused by Z. Exactly one projected word V uses that direction (the corresponding external leaf). Hence in the full extension this coordinate has a singleton symbol class, contrary to primitivity. All terminal internal vertices lie on the flip path. In a finite tree every edge outside a path leads to a terminal vertex outside it, so the internal tree itself is that path, and every one of its p-1 edges is flipped exactly once.

Order its vertices w_1,...,w_p along the flip order. At an interior vertex w_i denote the left, right and external ports L,R,S. Its external sign c_i is fixed. Between the flip of the left edge and the flip of the right edge, both are flippable, hence both have sign -c_i there. Before either flip the signs of (L,R,S) are (c_i,-c_i,c_i), after the left flip (-c_i,-c_i,c_i), after both (-c_i,c_i,c_i). Opposite signs on an internal edge therefore force all interior c_i to equal a common sigma. At the two terminal vertices the two external signs must be opposite (their internal edge flips). Label the external port of sign sigma by S at both ends, and the other terminal ports by L at w_1 and R at w_p. At w_1 the minority goes S to L, at w_p it goes R to S. If p=2 with no interior vertex, choose sigma from the initial sign of the edge at w_2; the same description holds.

The surviving projected words at the two end leaves are L^p and R^p, both of sign -sigma. The other external leaves have sign sigma and words R^i S L^(p-1-i), i=0,...,p-1. The Z words are precisely L^i S R^(p-1-i), i=0,...,p-1, recording the minority along the flip path. Adding the new coordinate to distinguish the two old sign classes and Z yields exactly the caterpillar C_(p+1) of A116, with L=0,R=1,S=2 in the tail. This proves the line-tree assertion in arbitrary size.

## 7. Induction and exact hole count

Induct on active dimension m. The only nonempty distinct skeleton in dimension one is the line. Inactive coordinates are already removed. A decomposable skeleton is a gluing of two smaller active skeletons, and the induction decomposes each of those. For an active primitive T with m>=2, A116's singleton-class factorization excludes singleton symbol classes. Every coordinate has all three symbols (two nonempty classes cannot alone satisfy the exact slice counts, since their boxes intersect). Choose any coordinate and project two classes onto its other m-1 coordinates. This is a distinct skeleton V, since a repeated projected all-pair box would force every other projected box to triple-cover an intersection; both classes have at least two words. V is active by the universal inactive-projection factorization, otherwise T is decomposable. The third class is the full allowed set for its cut.

By induction V has a gluing tree of the listed seed types. For a single vertex, a line cannot be split into two classes each of size >=2; Q has no non-singleton Kraft-valid cut; C_D has exactly the possible primitive extensions described in Section 4, namely C_(D+1) or Q in the exceptional case. For a tree with multiple vertices Section 5 excludes all non-line factors, and Section 6 identifies the extension as a caterpillar. This completes the induction. In particular no previously unlisted primitive skeleton is possible in any dimension.

The line has p(H)=0 and S=3, so excess e=S+p(H)-2^m=1. The caterpillar has e=1 by A116's explicit optimal hole partition. The simplex has H=Q: every point of Q is avoided by every all-pair box since pair distances are 3 in dimension 4, and the total uncovered volume is 81-9*8=9. Its points have distance 3, so any proper box in H is a singleton. Thus p(H)=9 and e=2. Exact pointed gluing gives e-1 additive, and constant padding leaves e unchanged. Hence e=1+q where q is the number of simplex vertices. This establishes the exact wall and all stated consequences. If a multiset version permits a repeated all-pair word, that word must occur exactly twice with no other word (every two all-pair boxes intersect), and its complement has partition number 2^d-1 by the odd-test signature bound; it too has excess one. The empty skeleton, not a lift, has S=0,c=2^d.

## 8. Consequence for White's lift and remaining original problem

For any nonempty skeleton construction in White's notation, c>=2^d-S+1. When c<2^d (the useful lift regime), its normalized fixed point is S/(2^d-c)>=S/(S-1)>1. The theorem rules out every wall-breaker in the construction class of White's Section 8 and proves the full inequality suggested in his Section 9. Moreover S<=2m+1<=2d+1, with S=2d achieved by caterpillars for all d>=2 and exceeding this only at d=4 (or d=1). Thus no new all-pair skeleton can beat the caterpillar's asymptotic size per dimension. For a single fixed-step White lift the best possible normalized fixed-point excess in dimension d>=5 is exactly 1/(2d-1), attained by the caterpillar. This does not assert an unrestricted lower bound on f(d), or on more general mixed constructions.

This resolves a specifically stated open construction problem, not the LMT original general double-cover conjecture. The independent mathematical review and external priority assessment remain essential before promotion to a verified original-result count. The proof is analytic except for the explicit 27-word cut/isomorphism table, with all earlier foundational lemmas linked. Partial Lean scalar and finite checks in the linked files are not a full Lean formalization of this proof.
