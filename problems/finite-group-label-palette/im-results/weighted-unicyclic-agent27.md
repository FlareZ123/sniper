# Weighted odd reservoirs: every exceptional unicyclic same-parity component

Agent 27, 2026-12-06. Author-level computer-assisted theorem, independent mathematical review and scoped external priority pending. No new original-problem count. This advances the common cyclic palette frontier in [#4112](https://github.com/FlareZ123/sniper/issues/4112); the generic P3.3 answer remains prior-implied.

## 1. Statement

Let G be a finite simple connected graph of order at least three, and let H consist of the edges uv of G for which d_G(u) and d_G(v) have equal parity (with all vertices retained). Assume G is elementary-binary-feasible: it admits proper incident-sum edge labels from a pair in C2 x C2. In the parity-bad case, defined below, call an H-component exceptional when its sum of floor(d_G(v)/2) is odd.

**Theorem.** The fixed nonzero labels {1,3} in C8 suffice whenever there is an exceptional H-component K which is a tree or is unicyclic, regardless of attached branches, ambient G-degrees, bridges, or the complexity of the other H-components. Thus if H is a pseudoforest, elementary binary feasibility is sufficient in every graph component. For every m>=3, universal binary feasibility in every Abelian group of order 2^m is exactly the elementary parity condition on this class, even with nonzero labels and arbitrarily many disconnected components. Decision and witness are linear time.

More generally, remove from any exceptional K every H-bridge which separates two even-order sides of K. If an odd-weight resulting component T is a tree or unicyclic, the same conclusion holds. For an arbitrary cyclic T, the conclusion also holds if its connected 2-core has a vertex with at least five attached off-core tree branches, or an off-core vertex of T-degree at least seven. These conditions do not require the other cyclic parts to have bounded degree or treewidth.

The new theorem strictly extends the [A83 same-parity forest theorem](odd-tree-offset-forest-agent83.md) and [pure cycle reservoir theorem](cycle-offset-reservoir-agent83.md), which are credited for the parity reduction, odd-tree message method and boundary Euler rounding. The main new ingredient is a weighted finite relation cover, preserving the degree-residue parity which the unweighted arbitrary-offset conjecture loses. This is not a finite graph-order census. The unrestricted multicyclic case remains open.

## 2. Parity reduction and bridge-pruned reservoir

Write d_v=d_G(v), r_v the red degree and W_v=d_v+2r_v mod 8. Opposite degree-parity endpoints are automatically proper. Elementary feasibility is exactly the existence of a proper bit coloring c of H with even sum: the independent elementary labels (1,0),(0,1) give vertex sums (d_v-r_v,r_v) modulo two. Any binary labeling in an elementary group is dominated by that independent pair. Every even-total bit prescription for red-degree parities in connected G is attainable: set non-tree bits zero and eliminate leaves in a spanning tree, with the final root equation ensured by even total.

For a proper c on H, prescribe r_v=c_v-floor(d_v/2) mod 2. If the total is even, the same spanning-tree completion distinguishes W modulo four on H. If some H-component has odd order, flip its bipartition to toggle the total. The only remaining case is that all H-components have even order and sum_v floor(d_v/2) is odd: every proper c has even sum by elementary feasibility and the even-order components. This is the parity-bad case. At least one exceptional K exists.

Remove all bridges of K whose two sides have even order. For any resulting connected component T, every component of K-T attaches to T by exactly one removed bridge: two attachments would give a cycle containing a bridge. The exterior component is precisely the far side of that bridge and hence even. These disjoint exterior components exhaust K-T; since K is even, T is even. Each T is induced in K, hence induced in G (all its vertices have the same G-degree parity). Partition additivity gives a T with odd sum of floor(d_v/2). All H-components outside T are even and each has at most one attachment edge to T.

Every vertex of T which lies on no cycle of K has odd T-degree. Indeed all its incident K-edges are bridges. The components of K-v have total order |K|-1, odd; the number of odd branches is odd. Exactly the corresponding bridges remain, giving odd T-degree. In particular if T is a tree it is an odd-degree tree; if T is unicyclic its noncycle vertices have odd T-degree. For general cyclic T, all vertices outside the 2-core similarly have odd T-degree: a cycle of K would survive intact inside one T. The 2-core of a connected cyclic graph is connected, since deleting leaves preserves connectivity of the nonempty residual. Each off-core rooted branch is a tree, with all vertices odd-degree in T; its order is odd by handshaking on the branch with its single parent edge.

## 3. Boundary balancing produces weighted offsets

Choose a proper coloring of H-T. For each connected component C of G-T prescribe boundary red parity q_C=sum_{v in C}(c_v-floor(d_v/2)) mod 2. Each C contains an even number of odd-G-degree vertices, since it is a union of even-order H-T components of fixed degree parity. Hence its number of edges to T is even and, if C exists, positive. Flipping the orientation of any H-T component preserves q_C.

Use the even-column rounding lemma of A83, reproduced here. Form a bipartite multigraph of rows v in T and columns C, one edge per actual boundary edge, every column of positive even degree. In a connected nontrivial component, add a hub with one artificial edge to each odd row if such rows exist (their number is even). Take an Euler circuit of the resulting even-degree graph. Pair entering and leaving edge incidences at each visit, including wraparound. Require opposite bits in every pair except one equal-bit pair at each column whose target q_C differs from half its degree modulo two. If the total number of opposite pairs around the circuit is odd, designate one more equal-bit pair, at the hub if present, otherwise at any positive-degree row. Bit propagation around the Euler circuit is now consistent. Each equal column pair changes its red count by +/-1 from half, hence realizes its target. Delete artificial hub edges. Odd rows have floor or ceil of half their degree; even rows have half, except possibly one with +/-1 in each connected all-even-row component. Complement the entire component if needed to make the deviation +1; all column parities are preserved because their degrees are even. Isolated rows have zero. This is linear time.

Let g=d_v mod2, common on T, and d=d_T(v). Put a_v=floor(d_v/2)+r_ext(v) mod4, where r_ext is the rounded boundary red count. Then, for D=d_v mod4,

    a_v in {D-floor(d/2)-delta, D-floor(d/2)-delta+1} mod4,
    delta = 1 if g=1 or d is odd, and 0 otherwise.

This follows in the four parity cases by substituting the half/rounded count of d_v-d. The two possible D values of parity g differ by two, and their two-residue sets are disjoint. Thus a_v uniquely determines the weight

    w_g(d,a_v) = floor(D/2) mod2.

The weight sum on T is odd, and the total order of T is even. It now suffices to find internal bits x_e such that a_v+sum_{e in T at v} x_e mod4 differ on every T-edge. After finding these bits, orient each touching H-T component to make its unique attachment edge proper modulo four (in the actual W values); no conflict occurs. Unattached components retain their orientation. Subtract the fixed boundary bits from the red-parity prescriptions inside each C; the residual sum is even by q_C, unchanged by orientation flips. Complete on a spanning tree of C. All external H-edges and H-attachments are proper modulo four; internal T-edges are proper modulo eight; opposite parity edges are automatic.

It remains to prove the following standalone weighted offset theorem: for a common g in {0,1}, every finite simple bipartite tree of odd degrees, or even-order unicyclic graph with all noncycle degrees odd, has a proper offset assignment whenever its offsets in Z/4 have total weight 1 under w_g. (The arbitrary-core sufficient condition above is proved in Section 5 without a weight requirement.)

## 4. Exact odd-tree cavity algebra and high-degree flexibility

For a nonroot off-core subtree, the bit b on its parent edge is prescribed. Let S(b) be the set of attainable cavity residues z=a+sum of child-edge bits mod4, with all internal edges proper; the parent edge is not checked yet. At a leaf S(0)=S(1)={a}. For child messages S_i and child bits x_i, let s=sum_i x_i. A residue z=a+s is attainable for parent contribution b iff for every i, S_i(x_i) contains an element different from z+b-x_i. This cancels the shared bit. It is necessary and sufficient, because child subtrees are disjoint. The same relation at a core root uses b equal to the sum of its core-edge bits modulo four, and the actual final residue is z+b.

**Local facts.** Each odd-tree message admits u in S(0), v in S(1) with equal parity. Moreover if a vertex has at least five children, or at least one free child (both its cavity sets have size at least two), then for every b in Z/4 the attainable cavity residues contain both parities.

Proof: select one equal-parity pair from each nonfree child. Normalize by subtracting a from each selected pair. For a fixed b and target s modulo four, bit zero is forbidden precisely if s+b=u_i, bit one if s+b-1=v_i, with normalized u_i,v_i of equal parity. The two prohibitions are at opposite s parities; no child has both bits forbidden. Among the two s residues of either specified parity, one receives at most floor(k/2) prohibitions, k the child count. The possible integer sums for that residue constraint before imposing its congruence form the interval [number forced ones,k-number forced zeros], of width at least ceil(k/2). For k>=5 it contains at least four consecutive integers and hence the desired residue. This works for either parity and any b. A free child imposes no comparison restriction for either bit; it may be treated as any selected pair in the high-degree proof.

For smaller k, there are eight normalized equal-parity ordered pairs (u,v), u=v or v=u+2. The exact finite checks over all unordered multisets of k of them give:
- k=2,4: there is a common attainable cavity parity at b=0 and b=1.
- k=0,1,2,3,4: for each desired FINAL total parity c, at least one parity of b has both of its mod-four residues admitting c.
- k=1,2,3,4 with one free child and k-1 selected pairs: both final parities are attainable for every b.

These are precisely the three finite declarations in [Lean](../sims/PaletteOddCore27.lean), blob 824f0483c2e403bc8920d45b46e1deac004cb67e. Lean 4.36.0-rc2 ordinary kernel decide PASS, each axiom-free. The C++ replay also enumerates all 495 multisets in the second check, including the 36+330 in the first, and 165 multisets in the third. Permuting children leaves the recurrence unchanged. The high-degree interval and the tree induction are analytic. The common-parity invariant follows because every nonroot odd-tree vertex has an even number of children (0,2,4,or >=6). Free messages propagate through any chain of ancestors and give full parity flexibility at a core root.

For exact witness construction at arbitrary k, not just for the selected pairs, fix b and z. A child bit is permitted iff its full cavity set contains a residue different from z+b-x_i. If a child permits neither bit, z is impossible. Otherwise permitted integer sums form the forced-bit interval; test s=z-a mod4. This computes all four cavity possibilities per b in O(k) time, keeping witnesses. Thus no high-degree exponential enumeration is needed.

## 5. Arbitrary core with a flexible root

Take any connected bipartite core B with odd-tree branches at its vertices. For a chosen proper bit coloring c on B, use the local facts of Section 4 to assign each core vertex a required parity of b (the sum of its incident B-edge bits) such that BOTH possible residues of that parity allow final parity c_v. If one vertex is flexible for one c_v (both b parities allowed), orient the bipartition to make its c_v that value and choose its b parity last to make the total even. Complete the B-edge bits by the spanning-tree parity algorithm. At each root choose branch bits attaining final parity c_v given the actual b. Core edges are proper by their opposite final parities, branch edges by the cavity recurrence. A root with k>=5 branches is flexible for either parity; so is any root with a free child. An off-core vertex of T-degree>=7 has >=6 children, sends a free message, and propagates it to its core root. This proves the claimed arbitrary-core sufficient condition.

For a cycle core one only needs the b=0,2 possibilities for even b and b=1 for odd b. The same argument applies, with that weaker odd-b requirement, whenever one cycle root is flexible. This reduction is important: remaining low-branch rigid types can be handled without a graph-size cutoff.

## 6. Weighted finite cover for odd trees

Retain S=(S(0),S(1),w), where w is the sum of w_g(d_T,a) over the subtree, modulo two. A lower representative has the same w and subsets in both masks. A state is covered if free, or it has a lower representative. Starting with the four leaf states (degree one), only vertices with two or four children require finite checks: larger child count gives a free message and any free child propagates. For k=2,4 take all multisets of lower representatives, all four offsets, apply the exact recurrence, and XOR child weights with w_g(k+1,a). Check that the output is covered. Because the recurrence is monotone, this proves by induction that every odd subtree is covered. Reachability of representatives is not needed, only coverage and closure.

For an odd-degree tree reservoir choose any root. Its child count k is odd. If k>=5 or any child free, the high-degree/free-child facts give a nonempty result. For k=1,3, test every multiset of lower reps and offset a with total weight 1 (here root degree k, no parent bit). A nonempty cavity set at b=0 gives a proper assignment. The checker verifies these root obligations exhaustively for both g.

## 7. Weighted cycle relations

For a unicyclic reservoir, each core vertex has k off-cycle branches, each of odd order. Let n be the cycle length, even and >=4. As |T| is even, the sum of k over the cycle is even. If any root has >=5 branches or a free child, Section 5 finishes. Otherwise choose a weighted lower representative for each of its k<=4 branches. Compute three masks M_b=S(b)+b, b=0,1,2, by the exact recurrence, and retain p=k mod2 and w equal to the XOR of child weights with w_g(k+2,a). Check that every desired final parity has a valid core-red parity choice (even iff both M_0,M_2 support it, odd iff M_1 does). If both choices work for some final parity, use Section 5. Otherwise the type is rigid. For rigid types, retain lower representatives with the same p,w and componentwise smaller masks. Because of monotonicity, this covers every remaining cycle root with its exact metadata. For both g the finite cover has 36 types.

A root type induces a Boolean 8x8 matrix indexed by pairs (x,t), x in {0,1}, t in Z/4. The row represents incoming cycle-edge bit and PRECEDING vertex total; the column represents outgoing bit y and CURRENT total u. The entry is true exactly when t!=u and u belongs to M_{x+y}. Multiplication is ordinary Boolean relation composition. A cyclic word of such matrices admits a proper assignment iff their product has some diagonal entry. Indeed a closed walk in these eight states supplies every shared edge bit and every vertex total, with the corresponding branch witnesses independent; conversely a proper assignment gives that walk.

Keep product states with metadata (XOR p,XOR w,min(length,4),length mod2). Within a metadata class order the matrices by entrywise inclusion. Initialize with all single types; repeatedly append every type by Boolean multiplication and metadata update. Store only lower representatives. All operations are monotone, so it suffices to verify that initial matrices and every extension of every final representative are covered, and every representative of metadata (0,1,4,0) has a diagonal entry. Induction on word length proves that every even cycle of length >=4, branch parity 0 and weight 1 has a diagonal. This is an unbounded word proof, not sampling or an enumeration limited to small cycles.

## 8. Exact computational evidence

[Standalone C++20 certificate generator and closure verifier](../sims/weighted_unicyclic_agent27.cpp), blob d4eba33ca886549534a59a8487956946488bddca, locally compiled with g++ -O3 -std=c++20. It independently replays the final covers after discovery, clearing the discovery cache and using a row-column Boolean product instead of the row-union discovery product. The same code performs the exact local, weighted tree closure, tree root, cycle type and cycle product checks. Results for g=0 and g=1:

| Obligation | Each g |
|---|---:|
| Weighted tree lower states | 32 |
| Tree closure including leaves | 211556 |
| Odd-weight tree roots | 12032 |
| Cycle root profiles classified flexible | 235544 |
| Cycle root profiles classified rigid | 76 |
| Rigid cycle type representatives | 36 |
| Final cycle matrix representatives | 98746 |
| Cycle discovery attempts | 4942620 |
| Distinct generated matrix/metadata states | 1167326 |
| Independent product replay including seeds | 3554892 |
| Distinct replay checks | 977158 |

There were 177623 and 177199 representative insertions (including dominated states later removed), respectively. Every safety and closure obligation passed. The generated deterministic sorted certificates weighted_cycle_cover_0.tsv and weighted_cycle_cover_1.tsv each have 98746 lines. SHA-256 respectively:

    d837812b4acb8c4229dd5e1d5eb79ba84f46f1671126f500d931dc5285aba0b3
    6ea41038191705c2412e775f51bccc965c8c6103b7538a22d89e00f90c893017

Reproduce in the sims directory:

    g++ -O3 -std=c++20 weighted_unicyclic_agent27.cpp -o weighted_unicyclic
    ./weighted_unicyclic
    sha256sum weighted_cycle_cover_*.tsv
    lean PaletteOddCore27.lean

The final output was WEIGHTED UNICYCLIC CERTIFICATE PASS; all three Lean declarations ordinary kernel decide PASS, no axioms. The graph-to-offset reduction, weight calculation, large-degree interval, monotone cover and unbounded word induction are analytic, and the full weighted finite closure is exhaustive native C++, not kernel formalized or independently peer-reviewed. The certificate files are regenerable and need not be committed as multi-megabyte blobs.

## 9. Constructive and group consequences

Bridge partition and boundary Euler rounding are linear. Exact odd-tree cavity DP is linear by the forced-bit interval algorithm. For a cycle, one can directly compute the true root masks and solve an eight-state cyclic constraint chain by fixing each initial state in turn and retaining predecessor witnesses; the finite cover is used only to prove existence, not run by the construction. The parity completion for a general flexible core is linear. Therefore the witness is linear in the original graph size, independent of any large finite certificate constants. Testing the elementary parity condition is also linear.

Apply separately to each component, but always use the same pair {1,3}. A cyclic group of order 2^m, m>=3, contains C8 and every noncyclic Abelian 2-group contains C2 x C2; use the corresponding fixed nonzero pair, and elementary necessity follows by testing the elementary group of order 2^m. This proves the asserted universal binary equivalence.

The exact scope is an exceptional tree/unicyclic component or a bridge-pruned odd-weight reservoir of the specified forms, including the flexible arbitrary-core condition. No claim is made for all multicyclic exceptional H-components, general partial 2-trees, or an external novelty adjudication. The new structural theorem is a companion to P3.3 and awaits independent mathematical review. No count increment.
