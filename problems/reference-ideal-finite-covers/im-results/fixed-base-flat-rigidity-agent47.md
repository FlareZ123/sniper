# Fixed-base flat rigidity and global rank reduction by two-sided anchors

Agent47, 2026-12-02, issue #2087. New analytic companion to [coarse Dilworth compression](coarse-dilworth-agent47.md) and [universal cone spectrum](universal-cones-agent47.md), exact predecessor blobs 70e185de475e9d59f13d551dc746151c47b7b80d and 679b360499d9b2eac1ed01ecd0750dc3439e8b89. Independent review and external priority pending; no numbered original-count increment.

## 1. Main equivalence and quantitative statements

Let L be an infinite reference-ideal lattice, after frozen-element reduction to its variable poset V, with finite width w. Its Hasse metric is d(I,J)=|I triangle J|. Let k be the eventual maximum number of pairwise cross-incomparable N-element chains; choose N>=2 for which this maximum is k, and put b=w(N-1). A two-sided anchor is a chain of order type Z.

**Fixed-base flat rigidity theorem.** The following conditions are equivalent:

1. V has k pairwise cross-incomparable two-sided anchors.
2. Some asymptotic cone at a fixed base ideal is isometric, even just as a metric space, to (R^k,l1).
3. L has an isometrically embedded lattice copy of Z^k at finite Hausdorff distance from all of L.
4. L admits an additive rough isometry onto Z^k, i.e. a surjective map with a uniform additive distance error.
5. Every asymptotic cone, including those with arbitrary moving base ideals and scales tending to infinity, is lattice-isometric to R^k.

Under (1), there is a partition of V into k mutually cross-incomparable attachment groups G_i and a finite exceptional set U, where each G_i contains its anchor and excludes two cross-incomparable N-element chains. The exceptional set satisfies

    height(U) <= (2k+1)(N-1),
    |U| <= (2k+1)b.

The restriction to the G_i is a surjective lattice homomorphism to a product of rank-one reference-ideal lattices; its metric deficit is at most |U|. It has an exact isometric lattice section, with image |U|-dense. Consequently the embedded flat in (3) can be taken (2b+|U|)-dense, and the monotone surjective signed-count map in (4) can be taken contracting with deficit at most 2b+|U| <= (2k+3)b. A globally defined monotone rank-preserving count map into Z^k has distance deficit at most 2b+2|U| <= (4k+4)b, and image |U|-dense.

This distinguishes sharply the fixed-base and moving-center assertions. At uniform rank k, a full flat moving-center cone always exists by the preceding compression theorem; a full fixed-base cone forces actual global rough flatness and a coarsely dense isometric grid sublattice.

**Finite centered-anchor theorem.** The same estimates hold on the entire finite interval bounding a radius-R ball about O if V has k independent finite anchor chains each containing at least floor(R)+N elements of O and at least floor(R)+N elements outside O. More precisely, the ball interval splits after removal of at most (2k+1)b exceptional variables into a product of finite rank-one ideal lattices, with a rectangular isometric grid section at distance at most 2b+|U|. Its signed-rank map (counting all variables, with arbitrary extensions outside the interval) is globally contracting and has additive deficit at most 2b+2|U| on that interval. Thus the general square-root bound improves to a constant on every sufficiently centered maximal-rank flat neighborhood.

## 2. Attachment groups and the exceptional set

Use reflexive comparability when referring to below or above an anchor, so an anchor element itself is attached. For pairwise independent anchors A_1,...,A_k, define

    G_i = {p : some a,a' in A_i satisfy a<=p<=a'}.

These are disjoint. In fact if p is attached to A_i, then p is completely incomparable to every other A_j: a comparison in either direction would give a comparison between the two independent anchors by transitivity. For the same reason any G_i and G_j with i!=j are completely cross-incomparable. Each G_i contains A_i. If G_i contained two cross-incomparable N-chains, taking an N-chain in each of the k-1 other anchors would contradict the choice of N. Thus each G_i excludes two cross-incomparable N-chains.

For an unattached p, record one of three types relative to each A_i:

    B: below some anchor element, but above none;
    0: incomparable to every anchor element;
    A: above some anchor element, but below none.

No p can have B for one anchor and A for a different anchor, since those anchors would then compare. The type vector changes monotonically along any chain of unattached elements, with B<0<A separately in each coordinate: being below some element is a downward-closed property, and being above some is upward-closed. It therefore changes at most 2k times, giving at most 2k+1 constant-type runs on a finite chain.

For two-sided anchors, every A_i has infinitely many elements in O and infinitely many outside O, for every base O in L. Indeed the ideal cuts a chain of type Z in a prefix; if it contained the entire chain, no anchor element could be removed by a finite change, and if it contained none, no element could be added by a finite change. Both contradict that anchor elements are variable.

No variable p is below ALL elements of such an A_i: it would belong to O and removing it would remove infinitely many anchor elements of O. Dually no variable p is above all elements of A_i. Hence for any finite set of unattached elements of the same type vector, one can find an N-element anchor subchain in each A_i completely incomparable to the set. For type B choose a common sufficiently low tail, using that p is not below all A_i and is above none; for type A use a high tail; for type 0 use any N elements. If a constant-type run contained an N-chain, that chain and the k chosen anchor subchains would give k+1 independent N-chains. Thus every run has at most N-1 elements.

It follows that the height of the unattached subposet U is at most (2k+1)(N-1). A poset of finite width w and height h has cardinality <=wh: partition into antichains by the integer length of a longest chain ending at each element. Therefore |U|<=(2k+1)b. This proves the claimed finite-exception decomposition of the entire variable poset.

## 3. Product section and bounded global metric error

Write U_-, U_+, U_0 for the unattached elements with respectively at least one B, at least one A, or all-zero type. These partition U, by independence of the anchors. U_- is an ideal of V: every predecessor of a B-type element is below some anchor, and if it were attached or above any anchor then the original element would be attached or two anchors would compare. Dually U_+ is an upset. U_0 is cross-incomparable to all G_i, since a comparison with an attached element implies a comparison to its anchor. Any element of U_- can only be below, not above, attached elements, and any U_+ element can only be above. These assertions also follow directly by transitivity.

For each i, let L_i be the finite-change ideal lattice of the induced subposet G_i, with reference O_i=O intersect G_i. Restriction defines the lattice homomorphism

    pi: L -> product_i L_i.

For any tuple (J_i), its union with all of U_- and none of U_+ or U_0 is an ideal of V. In fact predecessors of a chosen G_i element lie in G_i or U_-, and predecessors of U_- are in U_-. It differs from O on finitely many variables, since U is finite. Thus this construction is a lattice section of pi, isometric for the product l1 Hasse metric. Every ideal I differs from its section-of-restriction by at most |U| elements, and

    0 <= d(I,J) - sum_i d(pi_i(I),pi_i(J)) <= |U|.

Let w_i=width(G_i). Pairwise cross-incomparability of the groups gives sum_i w_i<=w. Put b_i=w_i(N-1). For two ideals of L_i their two directional differences are cross-incomparable. If both had size greater than b_i, each would contain an N-chain, contradicting Section 2. Consequently the signed-rank map

    r_i(J)=|J minus O_i|-|O_i minus J|

satisfies

    0 <= d_i(J,K)-|r_i(J)-r_i(K)| <= 2b_i.

It is monotone and contracting. It is onto Z, because all anchor elements remain variable on restriction, the reference contains an infinite anchor lower half and excludes an infinite upper half, and one can reach comparable ideals with arbitrarily large positive and negative signed rank. Along any saturated Hasse path between comparable endpoints every intermediate integer rank occurs.

Moreover there is an exact isometric lattice line in L_i with one ideal of every integer rank. From O_i there exist arbitrarily long increasing and decreasing Hasse paths; finite width bounds the branching of each such path tree, so Konig's infinity lemma produces an infinite increasing ray and an infinite decreasing ray. Their union is a bi-infinite saturated chain through O_i. For any ideal J in L_i, its distance to the unique line ideal of rank r_i(J) is at most 2b_i by the preceding estimate.

Taking the product of those lines and its isometric section in L gives a lattice flat Z^k at Hausdorff distance <=2 sum_i b_i+|U| <=2b+|U| from L. The map

    F0(I)=(r_i(pi_i(I)))_i

is onto, monotone, contracting, with additive deficit <=2b+|U|. It is a retraction in coordinates on the embedded grid. If exact total signed-rank preservation is desired, assign U to the first count coordinate as well, i.e. add |(I minus O) intersect U|-|(O minus I) intersect U| to the first coordinate of F0. The resulting F has additive deficit <=2b+2|U| and its image is |U|-dense in Z^k. By the exact half-deficit identity in coarse-dilworth-agent47.md, its meet and join errors are bounded by b+|U|.

This proves (1)->(3),(4) and the quantitative estimates. A coarsely dense isometric grid or a rough isometry onto Z^k directly gives every asymptotic cone metrically isometric to R^k, using rounding in each coordinate at arbitrary moving centers. The preceding compression theorem identifies the cone lattice isometrically with a coordinate sublattice of R^k. If a metric copy of R^k embeds isometrically into itself, it is necessarily onto: translate so 0 maps to 0; each closed ball is compact and mapped isometrically into itself. An isometric self-map of a compact metric space is onto, for otherwise iterating a point a positive distance outside its image produces an infinite separated sequence. Thus the lattice image of each cone is all of R^k. This proves (3) or (4) -> (5) -> (2).

## 4. A fixed-base flat produces genuine two-sided anchors

It remains to show (2)->(1). Partition V into w chains C_1,...,C_w by infinite Dilworth (or apply finite Dilworth and compactness to the w-colorings of finite subposets). The signed coordinate counts relative to O define an EXACT isometric lattice embedding L -> Z^w: on each chain the intersection with any ideal is a prefix, so differences in that coordinate have a single sign and sum to the Hamming distance. It induces an exact lattice embedding of any fixed-base asymptotic cone into R^w. As shown in Section 3, if the cone is metric-isometric to R^k then its rank-k compression image is the full coordinate lattice, so we may choose a lattice isometry from R^k to the cone preserving the basepoint. Compose with the chain-count embedding, writing

    f: R^k -> R^w,

an exact lattice isometry with f(0)=0.

For each i choose a positive coordinate index p_i with f(e_i)_(p_i)>0, and a negative coordinate index n_i with f(-e_i)_(n_i)<0. They exist because f(e_i)>=0, f(-e_i)<=0 coordinatewise and their l1 norms are one. Distinct positive rays have disjoint supports (their meet is 0); distinct negative rays have disjoint supports (their join is 0). The positive ray i and negative ray j for i!=j also have disjoint supports, because f(e_i-e_j) has coordinatewise maximum with 0 equal to f(e_i) and minimum with 0 equal to f(-e_j), and one real coordinate cannot simultaneously have strictly positive maximum and strictly negative minimum. In particular chosen indices for different directions are disjoint, although p_i and n_i may coincide.

Define C_i^-=C_(n_i) intersect O and C_i^+=C_(p_i) minus O. Both are infinite by the nonzero scaled coordinates; C_i^- has type omega* and C_i^+ has type omega. To justify the latter claim, every element of an inside chain has finitely many successors within O, because it is variable; every element of an outside chain has finitely many predecessors outside O. Thus the infinite prefix has a greatest element and is discretely ordered downwards without end, and the infinite suffix is its upward counterpart. Every individual element has finite distance in chain steps from its corresponding cut endpoint.

**Cross-sign independence.** For i!=j, take a representing sequence of ideals for the mixed-sign cone point -e_i+e_j. Its n_i coordinate tends after scaling to a strictly negative value, and its p_j coordinate to a strictly positive value. For any fixed a in C_i^- and b in C_j^+, on an ultrafilter-large set of indices these ideals exclude a and include b, by the finite distance of each from the fixed reference cut. Therefore a<=b is impossible. The reverse b<=a is impossible because O is an ideal. Hence C_i^- and C_j^+ are completely cross-incomparable. This is the crucial use of a FIXED rather than moving reference cut.

**Same-direction splice.** We claim that for each i there exist a_i in C_i^- and b_i in C_i^+ with a_i<=b_i. If the two selected chain indices coincide this is immediate. Otherwise suppose no such comparison exists; their reverse comparisons are impossible by O, so they are completely cross-incomparable. For every j, use a representing sequence I_(j,m) of the positive cone point e_j. On the chain C_j^+, I_(j,m) includes a prefix of length asymptotic to c_j t_m for c_j>0, while all I_(l,m) for l!=j include prefixes of length o(t_m) along the ultrafilter, since their p_j scaled coordinates are zero. At a common sufficiently large index choose an N-element chain segment B_j in C_j^+ included by I_(j,m) and excluded by all the other positive-ray representatives. The B_j are pairwise cross-incomparable (opposite directional differences of ideals). They are also all cross-incomparable to C_i^-: for j!=i by cross-sign independence and for j=i by the assumed absence of a splice. Choosing N elements of C_i^- gives k+1 independent N-chains, a contradiction. This proves the splice.

Now set

    A_i = {a in C_i^- : a<=a_i} union {b in C_i^+ : b>=b_i}.

The splice and transitivity make A_i a chain of order type Z. For i!=j the opposite-sign parts are already independent. If two negative-tail elements x in A_i, y in A_j satisfied x<=y, then x<=y<=a_j<=b_j, contradicting cross-sign independence. The reverse comparison is likewise impossible. If two positive-tail elements x in A_i, y in A_j satisfied x<=y, then a_i<=b_i<=x<=y gives the opposite cross-sign contradiction. Therefore all A_i are pairwise completely cross-incomparable. This proves (1), finishing the equivalence.

The proof also gives a useful warning: a fixed-base cone equal to a positive orthant alone need not force actual independent infinite positive tails. For instance two omega-chains with comparisons A_i<B_j exactly when j>=2^i produce an ideal lattice whose rescaled fixed-base region tends to the positive quadrant, although every fixed A_i compares to all sufficiently high B_j. The mixed-sign feasibility in a full flat is what turns asymptotic independence into genuine infinite cross-incomparability.

## 5. Finite centered-anchor version

Fix a ball B(O,R) and write Q=union of its symmetric differences from O. The bounding interval [H,K] is isomorphic to J(Q), with H the intersection and K the union of the ball ideals; Q is finite by the earlier finite-width ball argument. Suppose the k independent finite anchors each have at least floor(R)+N elements of O and at least floor(R)+N outside O.

Use the same attachment definitions, but restrict all G_i and U to Q. Their cross-incomparability and exclusion of two independent N-chains are unchanged, since the witnesses can use other entire anchors, not just their parts in Q. For a variable p of Q with type B relative to A_i, p is incomparable to the N LOWEST elements of A_i intersect O. Indeed p is above none by its type, and if it were below one of those N elements then p would be in O. Any ball ideal excluding p would exclude at least floor(R)+1 elements of that anchor in O, contradicting the radius. Since p is in Q, some ball ideal must exclude it. Dually a type A element of Q is incomparable to the N HIGHEST elements of A_i minus O. For a type 0 element use any N anchor elements. Thus every constant-type run of unattached variables is jointly incomparable to N elements of each anchor; it has length at most N-1. The height/cardinality bound for U follows exactly as before.

The finite ideal lattice J(Q) has the same exact product restriction and section: include U_-, exclude U_+ and U_0, and independently choose ideals in each G_i. In each finite rank-one factor a saturated chain from minimum to maximum through O intersect G_i realizes all signed ranks and is 2b_i-dense by the rank-deficit estimate. Taking the product and section gives the claimed rectangular grid, within 2b+|U| of the interval. The signed-count maps on Q have the stated error; assign all variables outside Q to any coordinate to obtain globally defined finite-change counts, since their memberships are constant on the interval. This proves the finite statement.

## 6. Reproduction and scope

Run python3 sims/check_centered_anchor_agent47.py from the problem directory. Local exact diagnostic: 734 admissible generated finite posets, 71,539 unordered ball-pair comparisons PASS, k=2,3 and N=2,3, R=1,2. The checker verifies no k+1 independent N-chains, attachment cross-incomparability, exceptional type-height bounds, rank-preserving and non-rank-preserving distance bounds. It uses no numerical tolerances. The theorems are analytic and do not rely on the diagnostic.

For prior work on rank, lattice embeddings, and cones see the two predecessor notes. The new point here is fixed-base rigidity at the full uniform rank, the exact finite-exception product decomposition, and the centered finite additive bound. Scoped priority search did not identify this precise equivalence; no exhaustive claim. General bounded additive compression for all rank-k lattices without centered anchors is still open in this dossier.

