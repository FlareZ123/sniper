# Arbitrary-rank marked parallel cactus fibers: exact inverse and sharp asymptotic constant

Agent 3, 2026-12-07; #4131. Author-level analytic companion, independent review and external priority pending. The already counted Gorovoy–Zmiaikou original is not recounted. This theorem concerns the marked parallel-entry subclass, not all rank-k geodetic graphs, and does not assert that a deck mate with nested entries is impossible.

## 1. Statements

A bearing card of a connected geodetic graph is its uniquely determined shortest-path spanning tree rooted at r. The p-marked deck D_p(G) is the multiset of these rooted trees with a second distinguished vertex p, with no cross-card vertex labels.

Let G be a finite connected simple subcubic odd cactus of rank k, with p off the cycles. Odd cacti are geodetic, because the block route is unique and the shorter arc between distinct vertices of an odd cycle is unique. Put H=T_p(G), rooted at p. The k edges omitted from H, called chords, join equal-depth endpoints; the LCA q of each chord's endpoints is the cycle entry from p. Assume the k entries are pairwise incomparable in H (parallel-entry class). The allowed mates throughout this theorem are in this same class, including the same marker condition. The deck determines n and k: the degrees at the roots give the graph degree multiset.

**Theorem A (exact restricted inverse).** The marked deck recovers H and the multiset of k individual chord orbits under Aut(H,p). Conversely these data determine the deck in the parallel-entry class. Number the occurrences of chord orbits 1,...,k, and let Q_i be the entry orbit for occurrence i. The labeled fiber consists exactly of the attainable symmetric matrices
\[
L_{ij}=\operatorname{depth}(\operatorname{lca}(q_i,q_j)),\quad i\ne j,\qquad
q_i\in Q_i\text{ pairwise incomparable}.
\]
The unlabeled fiber is their quotient by the permutations of labels of equal chord orbit (not merely of equal entry orbit). There are no additional constraints on chord positions within the selected entry subtrees. In particular a finite exact inverse algorithm needs only rooted-tree orbits and LCA matrices, not graph-isomorphism searches on completed graphs.

**Theorem B (exact fiber counting).** Color each distinct chord orbit c with a variable x_c. On H, mark the entry vertices at which each color is available (these form exactly its vertex orbit). The coefficient of the prescribed color multidegree in the following recursively defined polynomial F_p counts the entire unlabeled restricted fiber. At vertex v, group its children by rooted-subtree isomorphism type; for each group of multiplicity m use one representative child w and put
\[
F_v(\mathbf x)=\sum_{c:\,v\in Q_c}x_c+
\prod_{\text{child groups }(w,m)}
\left[\frac1{m!}\sum_{\pi\in S_m}
\prod_{C\text{ cycle of }\pi}F_w(\mathbf x^{|C|})\right].
\]
The sum at p is empty. Exponents are truncated to the target multidegree if desired. All coefficients are nonnegative integers. Since H is subcubic, m<=2 except possibly at p, where m<=3, so only the degree-one, degree-two and degree-three cycle-index polynomials are needed. This provides a polynomial-time exact algorithm for each fixed rank k, with polynomial bit complexity (configuration counts are at most n^k times a constant depending on k).

**Theorem C (sharp leading asymptotic).** For fixed k>=2, let F_k^par(n) be the largest size of a p-marked deck fiber restricted to subcubic odd cacti on n vertices with k incomparable entries. Then
\[
F_k^{\rm par}(n)=\frac{k!}{2^{k-1}}(\log_2 n)^{k-1}
+O_k((\log_2 n)^{k-2})\qquad (n\to\infty).
\]
The constant is sharp, with a construction on every sufficiently large order by rootward padding. The maximum for k=1 is one. The earlier exact rank-two theorem gives floor(log_2((n+1)/4)); the present asymptotic agrees with that theorem and extends to every fixed rank. We do not claim the same asymptotic outside the parallel-entry class.

## 2. Recover individual chords without cross-card labels

For a cycle of length 2h+1, the bearing tree omits the antipodal edge of the cycle projection of its root. With marker p off-cycle, the cycle entry q is nonroot, has two children in H, and the two omitted-edge endpoints have depth depth(q)+h. The cycle is active at r (its omitted edge differs from the one omitted in H) exactly when r is a proper descendant of q in H. This follows by deleting its cycle edges: all components at its nonentry vertices lie in the two forward cycle branches, and every root in the entry component has entry projection q.

In the parallel class the active sets are disjoint. The unique card with root equal to p gives H. For any card rerooted at p, no p-distance is less than the graph distance. If any cycle is active, some p-distance increases strictly because the unique shortest p-path containing a now omitted tree edge is absent. Thus the original p-rooted tree type occurs after rerooting exactly in inactive cards.

Let d be the minimum entry depth, initially unknown. In every card no shortest p-path through depth d can be lost, since every edge removed from H has its deeper endpoint at depth >=d+1. A card first differs in level counts at depth d+1 exactly when it cuts an edge incident with an entry at depth d; at such depth no vertex can move closer, so the count decreases. The roots projecting to the two opposite vertices of any depth-d cycle give such cards. Hence d is determined by the smallest first changed depth, minus one.

Among the cards with first change d+1, choose a card minimizing root distance from p. If the activated cycle has half-length h, that distance is at least d+h with equality precisely at its opposite vertices. Hence the selected card is at a genuine opposite vertex of a shallowest cycle of minimum half-length. In this card only that cycle is active. Its entry q is the ancestor of the root at depth d along the intact p-to-root path.

At depth d the descendant-subtree multisets of H and the selected rerooted tree differ by replacement of one type X (two children at q) by one type Y (one child at q). All other subtrees at this depth are unchanged. Replacing the selected subtree at its known q by X gives H with its entry q distinguished up to isomorphism. Inside this subtree the single cycle can now be recovered by the marked opposite-card inverse in A93 [rank-two-connector-agent93.md](rank-two-connector-agent93.md), exact proof blob fd6450c234b28b25643126e740efc37f3d984cdb, §2; also restated in the previous [A3 rank-two theorem](marked-rank-two-fibers-agent3.md), blob 8ff5c891b7033572846aa65008f0c4bd61ffaa4b, §1. For clarity its elementary ingredient is as follows. In H_q the two branches at q have known rooted types B_1,B_2. In the opposite card q is a leaf with neighbor u; delete q, root the remaining tree W at u, and let r be the opposite root. Candidate completions delete a child edge rw, with u-to-r distance h-1, and restore the q edge to a vertex v in the detached subtree at distance h-1 from w. The two sides must have the prescribed rooted types. Distinct B_1,B_2 cannot be reversed between two candidate children because their detached orders would sum to |W| although they are disjoint and omit r. For a fixed orientation, equality of the pruned u-rooted side types cancels unchanged siblings down the u-to-r path and forces the detached child types equal, allowing an automorphism exchanging them fixing u,r. For a fixed child, candidate vertices v have the same unrooted tree orbit and distance from w. These two data determine the orbit under the stabilizer of w: root the tree at its center (subdivide a center edge if needed); individual orbits fix depths, distance fixes LCA depth, and independent same-type child permutations align the two vertices. Thus all candidates give the same graph with q fixed. Restoring this component in H recovers U=H+e for an individual chord e.

In the free abelian group of doubly marked tree types, let D denote D_p. For the parallel graph
\[
D(G)=D(H)+\sum_{i=1}^k(D(H+e_i)-D(H)).
\]
Indeed this holds root-by-root before forgetting labels: at most one cycle is active. Therefore D(G)-D(U)+D(H) is exactly the marked deck of the graph with e removed; it has k-1 incomparable entries and the same H. Iterate. The extracted chord orbit is independent of any reconstruction labels because H is the marker card of U. This recovers the multiset of chord orbits, with multiplicity. Conversely any such parallel placement has exactly the displayed signed deck. This proves the deck assertion of Theorem A.

## 3. Complete orbit classification and exact count

A rooted-tree vertex orbit is specified by its signature: the sequence of rooted-child-subtree types along the root path. This holds since equal-type children can be freely permuted, with independent automorphisms inside their subtrees. All vertices in Q_i have fixed depth and fixed signature.

For an eligible chord, its equal-depth endpoints belong to different child branches of its entry, have H-degree <=2, and the entry is nonroot. It closes an odd cycle; incomparable entries give disjoint descendant subtrees, so all chords are compatible. Given an entry q in Q_i, transport the original chord by any rooted-tree automorphism sending its entry to q. Any two resulting placements at q are equivalent by an automorphism supported on its descendant subtree. Independent adjustments suffice at all incomparable q_i. Graph isomorphisms preserving p must preserve H=T_p, so there is no further equivalence beyond rooted-tree automorphisms and permutations of indistinguishable chord-orbit occurrences.

For labeled incomparable tuples in fixed individual vertex orbits, equality of pairwise LCA depths is necessary and sufficient for joint equivalence. Prove sufficiency by induction on H: partition the tuple labels into blocks in the same child subtree of p, as detected by L_ij>=1. Matching blocks occupy children of the same rooted type because every label's signature is fixed. Extend this matching to a type-preserving permutation of all children. Within each matched branch, subtract one from all depths and use induction (the individual suffix signatures agree). A single tuple vertex is handled by its individual orbit, and an entry at the recursive root can only occur alone. Hence the joint tuple orbits are exactly the LCA matrices. Apply the independent chord adjustments above and quotient equal colors to finish Theorem A.

The proof of Theorem B is direct orbit counting. At v either choose its single colored chord, excluding every descendant, or choose no chord at v and independently select configurations in child branches. For each group of m identical child types, choices are multisets of m configurations modulo their permutations; individual child configuration orbits are counted by F_w. The color-availability pattern agrees between same-type siblings because their global signatures agree. Burnside's lemma applied with the multidegree weight gives the stated cycle-index expression: a permutation fixes precisely assignments constant on its cycles, with a cycle of length ell contributing F_w(x^ell). The empty configuration has weight one. Products combine distinct child types. The recurrence counts exactly the rooted-tree orbit set from Theorem A. A bottom-up implementation truncates every exponent by the prescribed count. At fixed k the number of retained monomials, number of child classes, and cycle-index terms are all bounded in terms of k; integer coefficient lengths are O_k(log n), since they count at most the number of labeled placements of at most k entries with a bounded color alphabet. Rooted subtree types and signatures are computed in polynomial time. This proves the algorithmic assertion.

## 4. Upper bound with sharp constant: compress the orbit-signature trie

The naive bound on LCA matrices has exponent binom(k,2), and even using rooted hierarchies with independent LCA-depth ranges does not give the right leading constant. The following compression simultaneously preserves all ancestor-order constraints.

Fix H and the labeled individual entry orbits Q_1,...,Q_k. Build the prefix trie of their signatures. A trie node s is marked if either (i) at least two distinct continuation symbols occur among the signatures through s, or (ii) at least one such continuation child type occurs at least twice among the actual children of a vertex of signature s in H. The actual child-type multiplicities are the same at every vertex of signature s. Only proper prefixes matter.

For a root-to-entry-signature path, there are at most k-1 marked trie nodes of kind (i): at each such node a different signature branches away permanently. At any remaining marked node there is just one possible continuation symbol, and its actual child multiplicity is >=2. The size of an entry orbit is exactly the product of child-type multiplicities along its signature (each occurrence of a prefix has the same number of children of the next type). Since this orbit size is at most n, the path contains at most floor(log_2 n) marked nodes not of kind (i). Thus along every signature path the number of marked proper prefixes is bounded by
\[
M=\lfloor\log_2 n\rfloor+k-1.
\]
If q_i,q_j are incomparable, their LCA is a proper prefix of both signatures. Its trie node is marked: their next child types differ, or they are identical but occur in two different copies. Label this LCA by the ordinal of its marked trie node along the shared signature prefix, starting with 1. Along any chain of actual branching LCAs these integers strictly increase, because their signatures are strictly nested and all these prefixes are marked. For any fixed pair i,j, distinct possible common-prefix LCAs give distinct ordinal labels: the sequence of marked shared prefixes is fixed by the signatures. Thus the compressed ordinal label of a pair's LCA uniquely determines the actual LCA depth for that pair.

Form the reduced LCA hierarchy of the tuple: leaves are the k labeled entries and internal vertices are precisely the distinct pairwise LCAs, with nonbranching paths suppressed. It is a rooted hierarchy whose internal nodes have at least two children (at most three in the subcubic setting), and each is labeled by its compressed ordinal in [M], strictly increasing from ancestors to descendants. Different placements with the same such labeled hierarchy give identical LCA matrices by the previous paragraph. Hence we have an injection of labeled placement orbits into a universal set of compressed hierarchies. Unlabeled placement orbits are no more numerous.

For fixed k, there are finitely many hierarchy shapes with k distinctly labeled leaves. A hierarchy has at most k-1 internal nodes, with equality only if binary. All shapes with <=k-2 internal nodes have O_k(M^{k-2}) possible integer labelings. Binary hierarchies with a repeated integer label also have O_k(M^{k-2}) possible labelings: choose a pair of nodes with equal label and then choose at most k-2 independent labels. For binary hierarchies with all k-1 labels distinct, choose their set in binom(M,k-1) ways, then choose the ranked labeled binary hierarchy. The number of these ranked hierarchies is
\[
R_k=\prod_{j=2}^k\binom j2=\frac{k!(k-1)!}{2^{k-1}}.
\]
To see this, merge pairs of extant clusters from the leaves upwards; at a stage with j clusters choose an unordered pair, and this sequence is exactly the binary hierarchy with distinct internal ranks in descendant-before-ancestor order. Therefore
\[
F_k^{\rm par}(n)\le R_k\binom{M}{k-1}+O_k(M^{k-2})
=\frac{k!}{2^{k-1}}(\log_2 n)^{k-1}+O_k((\log_2 n)^{k-2}).
\]
This handles differing entry orbits, nonuniform tree depths, repeated colors, and ternary branching at the marker. In particular it does not assume that the pairwise feasible depth sets coincide.

## 5. Matching construction at every large order

For integer d>=k-1, take a complete binary rooted tree of depth d. At each of its 2^d terminal sites q attach two internally disjoint paths of length k, directed away from q. Its order is
\[
n_d=(2k+2)2^d-1.
\]
For each h=1,...,k define a chord color by joining the two arm vertices at distance h from q. Each is an eligible chord of odd cycle length 2h+1, and its individual orbit is independent of the selected site because the full binary skeleton acts transitively on the sites. The k colors are distinct (their half-lengths differ). Choose k distinct terminal sites, one per color, and add the corresponding chords. All entries are incomparable, the graph is a subcubic odd cactus, and its marker is off cycles since d>=1. Every such placement has the same deck by Theorem A.

Choose any ranked binary hierarchy on the k color labels and any k-1 distinct depths in {0,...,d-1}, in rank order. Realize it by embedding each internal branching node at its prescribed depth in the full binary tree. Starting at the earliest depth, choose any vertex there, send the two child clusters into its two child branches, continue down freely to each descendant's prescribed split depth, and extend singleton branches to distinct terminal sites. Depth increases strictly along hierarchy edges, so this always works. Different ranked hierarchies or chosen depths give different labeled LCA matrices, hence different marked graphs; the colors are intrinsically distinct. We have at least R_k binom(d,k-1) nonisomorphic members of one fiber. Given any sufficiently large n, take d=floor(log_2((n+1)/(2k+2))) and add a path of n-n_d edges from the old root to a new marker at its other endpoint (zero edges leaves p unchanged). The sites remain incomparable, signatures of all sites are shifted by the same prefix, and LCA depths are shifted by the padding length. Distinct matrices remain distinct, and the signed deck identity gives equality within the padded family. Maximum degree stays at most three. Since d=log_2 n-O_k(1), the lower bound matches §4 to the stated error. This completes Theorem C.

## 6. Status and next proof obligation

All proofs above are analytic, using the previously recorded opposite-card inverse as specified. The main new ingredients are the arbitrary-rank signed-deck recursion, the exact colored-antichain cycle-index recurrence, and the joint signature-trie ordinal compression yielding a sharp asymptotic constant. These are restricted-class results; they do not prove that the parallel-entry class is recognized among all marked odd cacti. In particular a nested-entry graph could in principle share a deck with one of these graphs; the upper bound applies only to the number of parallel mates. The next frontier is an observable criterion recognizing nested active-set intersections, or a more general hierarchy of interacting cycle components. Independent reconstruction and broader literature priority remain pending. No new original-problem count.
