# Balanced colored fibers, pure-cover repair, and word-permutation lower bounds

Agent 38, issue #1382. Extends the [canonical pure monodromy and pair-curvature theorem](nearhalf-pair-curvature-agent38.md). The principal new contributions are exact colored fiber balance for *all* states, a parsimonious state-dependent edge-repair theorem, and two independent input-only lower bounds for the defect parameter. These are not an unrestricted polynomial algorithm.

## 1. Balanced fibers and switches

Let G be a connected simple cubic bipartite plane graph, canonically 3-edge-colored as in the preceding theorem, with N=(6h+2)a, h>=2. Write A,B for its fixed bipartition. Labels are 0 and (j,s), 1<=j<=h, s in {0,1,2}; q=3h+1. The color-c matching from A to B allows the pure permutation P_c (the cycle (0,c_1,...,c_h) and the swap of the other two labels in each layer), or the alternate S_c (the same cycle, fixing the other two labels). A geometric defect is exactly an alternate transition differing from P_c. Denote by D_c the number of defects on color c, D=sum D_c. Use D_{j,c} for the portion in ring layer j.

**Theorem 1.** In every state, each of the q labels occurs exactly a times on each side. In particular for each j,c, the two types of defects A(j,s)->B(j,s) and A(j,t)->B(j,t), where {s,t} is the complement of {c}, occur equally often; D_{j,c} is even.

Proof. Each height layer has 3a vertices. For a fixed layer j and color c, the color-c perfect matching matches exactly the A vertices of that layer whose selected color is not c to the corresponding B set. Thus the label (j,c) multiplicities on the two sides agree. The selected color-c matching from A roots goes bijectively to B(1,c), so that multiplicity equals a. Induct along the selected color-c links A(j,c)->B(j+1,c), and use the same-layer equality. On the color-c edges between the two remaining label fibers at layer j, the two-by-two matrix of edge multiplicities has every row and column sum a. Its two diagonal entries, the two defect types, are therefore equal. QED.

**Theorem 2 (exact repair).** Given a state of G, exactly D/2 color-preserving two-edge switches suffice to turn G into a simple cubic bipartite graph G' on the same vertices and with the same labels, such that every connected component is a pure colored cover of the target H_h. For each fixed (j,c), pair the two opposite defect types in any bijection and exchange their B endpoints. No other edge needs to change. Every such repair sequence has total canonical orientable genus at most D/2 at its end. At every intermediate step the labels are a valid state with the same h (pure or alternate with respect to the fixed colors). The minimum number of color-preserving two-edge switches required to make the *given* labeling pure is D/2.

Proof. The balance theorem gives the pairs. The two switched edges change from the alternate identity in the two ring labels to the desired pure swap. All other edges, colors and labels remain unchanged. No loop can arise by bipartiteness. There is no repeated edge: an A endpoint of label (j,s), s!=c, can only receive the new B(j,t) neighbor via its color-c edge, since its selected color-s edge goes to a different layer or a root, and a color-t edge cannot lead to B(j,t). Thus every intermediate graph is simple. Both source and target colors define local bijections, so the final map is a covering on each connected component. Each component has size (6h+2) times its positive cover degree, and their degrees sum to a. A switch modifies at most two defective edges; this proves minimality for the fixed labeling.

For topology, use the canonical cyclic color order at A and its reverse at B (even when intermediate graphs are not plane). Its faces are the cycles of the three bichromatic subgraphs. Switching two edges of color c changes the cycle count in each of the two bichromatic families containing c by plus or minus one, by the elementary split/merge rule for a transposition. If the number of components is unchanged, total genus changes by at most one by Euler. If two components merge, the two cycle counts both decrease by one, so total genus is unchanged. If a component splits, both switched old edges crossed the new cut, so each bichromatic cycle containing one contained both (a cycle crosses a cut evenly); both cycle counts increase by one. Again total genus is unchanged. Initially genus zero; induction yields the claimed bound.

Conversely, starting from a labeled pure covering, any sequence of switches that exchanges B endpoints of opposite pure ring edges within a single layer/color (and hence changes them to opposite defects), preserving simplicity, gives valid near-half labels on the output. If its canonical rotation is spherical, these are geometric defects; if no edge is switched twice, there are exactly twice as many defects as switches. This is a state-dependent repair characterization, not an algorithm to find the covering or labels from G.

Caution: the repaired graph need not be planar. In the 112-vertex binary-switch construction with k=2, all eight minimal pairings were enumerated. Two give planar pure covers, four give nonplanar covers of canonical genus one, and two give nonplanar covers of genus two. Thus arbitrary pairing is not a reduction to a planar pure-cover problem. The existence of *some* planar pairing for every state is not asserted.

## 2. A four-edge word with long orbits

For each c choose the other two colors d,e in either order. Let M_c:A->B be the color matching of the input, and define the permutation of A

    W_c = M_e^{-1} M_c M_d^{-1} M_c.

Its target counterpart is w_c=P_e^{-1}P_c P_d^{-1}P_c. Write s_j for label (j,s). A direct application gives

    0 -> c_1
    c_j -> c_(j+1) for j<h, c_h -> e_(h-1)
    d_j -> d_(j+1) for j<h, d_h -> e_h
    e_j -> e_(j-2) for j>=3, e_2 -> 0, e_1 -> d_1.

If h is even this is one cycle of length q=3h+1. If h is odd it consists of two cycles of equal length q/2 (one has 0 and the c-labels, the other the d-labels, with the appropriate e-labels). Put m=q/gcd(q,2). Every cycle of W_c in a pure covering has length divisible by m, since its image must wind around a target cycle. This assertion holds on any covering graph, not just plane ones.

One color-x two-edge switch changes M_x by a transposition; the resulting change in W_c is a product of at most two transpositions for x=c and at most one for x=d,e, by conjugation through the other permutations. Consequently, writing delta_c for the minimum number of arbitrary transpositions needed to transform W_c into a permutation all of whose cycle lengths are multiples of m, Theorem 2 implies

    2D_c+D_d+D_e >= 2 delta_c.

In particular 2D >= delta_0+delta_1+delta_2. The individual inequalities and evenness of each D_c can be combined by a constant-dimensional integer search; use both orders of d,e if helpful. Other even words give analogous constraints using the gcd of their target orbit lengths, or a stronger exact target-cycle partition condition. No planarity requirement is imposed on the permutation repair relaxation.

## 3. Exact cycle-divisibility transposition distance

**Theorem 3.** Let a permutation of n points be given, m|n. Let r_1,...,r_b be the nonzero residues modulo m of its cycle lengths, counting multiplicity. Let z be the maximum number of parts of a partition of these b residues into nonempty zero-sum blocks modulo m (z=0 for b=0). Then the minimum transposition distance to an m-divisible cycle permutation is exactly b-z.

Proof. Merge the original cycles in each zero-sum block with |block|-1 transpositions, leaving already divisible cycles unchanged. This costs b-z and proves the upper bound. Conversely consider any sequence of transpositions to a divisible permutation. Form the interaction graph on the original cycles, joining two original cycles when a transposition interchanges points in them. Every final permutation cycle is contained in the union of original cycles from a single interaction component, since both the original permutation and the transpositions preserve these unions. Its total cardinality is divisible by m. Thus in each interaction component containing nonzero residues those residues sum to zero. If such a component contains t nonzero-residue original cycles (and possibly some zero-residue cycles), it requires at least t-1 transpositions, by connectivity. These nonempty residue subsets partition all b residues into at most z blocks. Summation gives the lower bound. QED.

Every block has size at least two, so delta>=ceil(b/2). For testing a bound R, immediately reject if b>2R; otherwise compute subset residue sums and the maximum zero-sum partition by a memoized subset DP that chooses one fixed residue in the first block. Time O(3^(2R) poly(N)), space O(2^(2R)); independent of h in the exponent. Thus the word inequalities give a uniform FPT rejection filter for defect budget k (R<=k for each word). This is only a lower bound: it does not enforce that the word transpositions come from one common set of color switches or that the repaired graph covers H_h. For odd h there is also a further partition constraint: the divisible cycles must split into two families, each with total length am; this is omitted here.

For the known binary-switch family on N=56t, h=2, each W_c has 2t cycles of length 3, 2t of length 4, and 2t of length 7 (m=7). Thus delta_c=2t. This detects a linearly growing defect lower bound (D>=3t) despite every input face having length divisible by four or six. The actual displayed states have D=6t.

## 4. Polynomial independent-face relaxation with global square-corner balance

For a fixed missing color z (the other colors c,d), each vertex belongs to exactly one bichromatic face of colors c,d. Its local label predicts a target square at this corner exactly when z belongs to the square-corner set from the preceding pair-curvature theorem. By Theorem 1, exactly 4a A vertices and 4a B vertices have this property. Therefore in any state the total predicted square corners over the faces of a fixed color pair is exactly 8a.

This yields a polynomial computable bound stronger than simply checking face-length divisibility in some instances. For a face of length 2L in that family, independently enumerate closed walks of labels along the alternating color-c,d edges, allowing P or S at each step. For each possible number t of predicted square corners, retain the minimum defect count f_{c,d,L}(t), or infinity if infeasible. Compute by ordinary dynamic programming, fixing the initial A label (q choices), maintaining the current label, number of square corners, and minimum cost. The number of states per step is O(qL); each transition has at most two choices. Close the walk at its initial label. Combine these tables over the bichromatic faces by min-plus convolution, requiring the total number of predicted square corners to equal 8a. Denote the minimum cost L_{cd}. All integer ranges and table sizes are polynomial in N and h<=N.

Every valid state supplies one feasible walk per face, so D_c+D_d>=L_{cd}. Combine these three inequalities with the word inequalities above, evenness, and any earlier dual parity-factor bound. The relaxation ignores consistency between different color-pair families, so zero does not imply a pure state; infinity implies no state. The square-corner bit is constant along every pure transition. A defect can change that bit only in the first or last ring layer, where it always changes it (for this bichromatic face). Thus a mixed face necessarily has at least two terminal-layer defects; an all-square face has no defects and length divisible by four. These observations can additionally be incorporated in the DP by recording the minimum number of terminal defects, or the two color-specific costs.

## 5. Reproduction and scope

The [checker](nearhalf-colored-repair-agent38.py) verifies the balanced fibers and repair topology on 25 sharp states, 24 binary-switch states, and the 42-vertex four-defect example. It exhausts the eight repairs of the 112-vertex example, showing nonplanar outputs for some pairings. It verifies the word formula for h=2..100 and on 25 sharp graphs; binary-switch examples t=1..3 have the exact word cycle distances stated above. Independent facial min-cost tables give zero on 25 sharp states and seven binary switches, and (2,2,0), up to color order, on the four-defect graph. The bounds are proved analytically; the checker is not a complete near-half solver. External novelty and independent review remain open; no verified original-solution increment.
