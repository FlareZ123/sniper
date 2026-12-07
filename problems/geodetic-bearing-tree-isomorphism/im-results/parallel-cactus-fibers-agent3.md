# Arbitrary-rank marked parallel cactus fibers: recognition, exact inverse and sharp asymptotic constant

Agent 3, 2026-12-07; #4131. Author-level analytic companion, independent review and external priority pending. The already counted Gorovoy–Zmiaikou original is not recounted. The new Euler active-set theorem below recognizes the parallel-entry subclass among all marked odd cacti of the same degree bound. It also recovers the number of maximal active sets for odd cacti of arbitrary degree and arbitrary marker. We do not claim that every connected geodetic mate is a cactus at rank k>2.

## 1. Statements

A bearing card of a connected geodetic graph is its uniquely determined shortest-path spanning tree rooted at r. The p-marked deck D_p(G) is the multiset of these rooted trees with a second distinguished vertex p, with no cross-card vertex labels.

Let G be a finite connected simple subcubic odd cactus of rank k, with p off the cycles. Odd cacti are geodetic, because the block route is unique and the shorter arc between distinct vertices of an odd cycle is unique. Put H=T_p(G), rooted at p. The k edges omitted from H, called chords, join equal-depth endpoints; the LCA q of each chord's endpoints is the cycle entry from p. Assume the k entries are pairwise incomparable in H (parallel-entry class). The marker condition is deck-observable (its degree drops in some card iff it is on a cycle). The deck determines n and k: the degrees at the roots give the graph degree multiset. Theorem R below proves that all marked odd-cactus mates of a parallel member are parallel; in particular the allowed mates in A–C can be all subcubic odd cacti, not merely a preselected subclass.

**Theorem R (recognition and exact outermost-cycle count, arbitrary odd cacti).** For any finite connected odd cactus, of arbitrary degree with arbitrary marker p, set H=T_p. A card is active if its tree rerooted at p does not have the same rooted type as H. Let k be the rank and m be the number of inclusion-maximal cycle active sets (each cycle's active set consists of roots whose omitted antipodal edge on that cycle differs from the edge omitted in H). Then
\[
m=k+\frac12\sum_{\text{active cards }(T_r;r,p)}(2-\deg_{T_r}(r)).
\]
In particular the number k−m of nonmaximal (nested) cycles is an exact deck invariant. All cycle active sets are pairwise disjoint iff m=k. In the subcubic off-cycle-marker case this is exactly the parallel-entry class. The formula requires only the active-card test and root degrees; no vertex alignment, individual cycle extraction, or numerical optimization.

**Theorem A (exact inverse of recognized parallel class).** The marked deck recovers H and the multiset of k individual chord orbits under Aut(H,p). Conversely these data determine the deck in the parallel-entry class. Number the occurrences of chord orbits 1,...,k, and let Q_i be the entry orbit for occurrence i. The labeled fiber consists exactly of the attainable symmetric matrices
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
The constant is sharp, with a construction on every sufficiently large order by rootward padding. By Theorem R these are whole marked subcubic odd-cactus fibers, not merely parallel portions of larger fibers. The maximum for k=1 is one. The earlier exact rank-two theorem gives floor(log_2((n+1)/4)); the present asymptotic agrees with that theorem and extends to every fixed rank. We do not claim this is the maximum across decks consisting entirely of nested-entry graphs.

## 2. Deck recognition by the Euler active-set invariant

This argument works without the subcubic or off-cycle-marker hypotheses. In any odd cactus, the route in the block-cut tree from p to a cycle C enters at a unique vertex q (possibly p). Its two cycle edges incident with q are both H child edges, and its omitted edge in H is the antipodal edge to q. Let A_C be the union of the two H descendant subtrees rooted at those cycle children. A root r lies in A_C exactly when its projection to C differs from q: the other components at q are outside these branches, while every component at a nonentry cycle vertex is inside one of them. Because an odd cycle has distinct antipodal edges for distinct projection vertices, A_C is exactly the active set of C.

The family of these two-subtree unions is laminar: if one cycle's entry lies inside the active set of another, its two child subtrees lie inside that set; if the entries lie in incomparable branches, or an entry descends via an unused child of an earlier entry, their active sets are disjoint. Distinct cycles with the same entry use different pairs of child branches (cactus blocks share at most a vertex), hence have disjoint active sets. Thus two sets are either disjoint or one is properly contained in the other. The root p is in none of them. Every omitted edge endpoint is in its own cycle active set.

Let S be the union of the active sets, equivalently the roots for which T_r differs literally from H. The rerooted tree type test recognizes this union without labels: every p-distance in T_r is at least the graph distance recorded in H, and if a unique shortest p-path loses an H edge at least one distance strictly increases. If no cycle changes, T_r=H. Therefore p-rooted type equality holds exactly outside S.

The set S is descendant-closed. It is the disjoint union of the two child subtrees of each of the m maximal active sets. The corresponding entry is not in S (otherwise that active set would be properly contained in another). No H edge connects two of these maximal child subtrees. Hence the induced forest H[S] has exactly 2m components. Since p is outside S, every v in S has one H parent, and every H child of v lies in S. The number of internal forest edges is consequently the sum of child counts over S, giving
\[
2m=|S|-|E(H[S])|=\sum_{v\in S}(2-\deg_H(v)).
\]
All k omitted edges of G relative to H have both endpoints in S. Thus their contribution to the degree sum on S is exactly 2k, regardless of attachments or shared cycle vertices. The last display equals
\[
2k+\sum_{v\in S}(2-\deg_G(v)).
\]
Every term in this final sum is read from the root degree of an active card. This proves Theorem R. Equivalently k−m=−(1/2) times the signed active degree sum; a zero sum recognizes all cycles as maximal. This invariant is much simpler than comparing active descendant sizes or fringe linear systems.

If p is off-cycle and G subcubic, distinct cycles have disjoint vertices and every entry q has exactly two forward children, both on its cycle; A_C is then precisely the set of all proper descendants of q. Maximal active sets correspond to minimal entries, so m=k iff entries are pairwise incomparable. Since root degrees recover the degree bound and a degree drop at p detects marker membership in a cycle, the parallel inverse now applies to all marked subcubic odd-cactus mates of such a graph. No assertion about recognizing the odd-cactus class among arbitrary higher-rank geodetic graphs is made.

## 3. Recover individual chords without cross-card labels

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

## 4. Complete orbit classification and exact count

A rooted-tree vertex orbit is specified by its signature: the sequence of rooted-child-subtree types along the root path. This holds since equal-type children can be freely permuted, with independent automorphisms inside their subtrees. All vertices in Q_i have fixed depth and fixed signature.

For an eligible chord, its equal-depth endpoints belong to different child branches of its entry, have H-degree <=2, and the entry is nonroot. It closes an odd cycle; incomparable entries give disjoint descendant subtrees, so all chords are compatible. Given an entry q in Q_i, transport the original chord by any rooted-tree automorphism sending its entry to q. Any two resulting placements at q are equivalent by an automorphism supported on its descendant subtree. Independent adjustments suffice at all incomparable q_i. Graph isomorphisms preserving p must preserve H=T_p, so there is no further equivalence beyond rooted-tree automorphisms and permutations of indistinguishable chord-orbit occurrences.

For labeled incomparable tuples in fixed individual vertex orbits, equality of pairwise LCA depths is necessary and sufficient for joint equivalence. Prove sufficiency by induction on H: partition the tuple labels into blocks in the same child subtree of p, as detected by L_ij>=1. Matching blocks occupy children of the same rooted type because every label's signature is fixed. Extend this matching to a type-preserving permutation of all children. Within each matched branch, subtract one from all depths and use induction (the individual suffix signatures agree). A single tuple vertex is handled by its individual orbit, and an entry at the recursive root can only occur alone. Hence the joint tuple orbits are exactly the LCA matrices. Apply the independent chord adjustments above and quotient equal colors to finish Theorem A.

The proof of Theorem B is direct orbit counting. At v either choose its single colored chord, excluding every descendant, or choose no chord at v and independently select configurations in child branches. For each group of m identical child types, choices are multisets of m configurations modulo their permutations; individual child configuration orbits are counted by F_w. The color-availability pattern agrees between same-type siblings because their global signatures agree. Burnside's lemma applied with the multidegree weight gives the stated cycle-index expression: a permutation fixes precisely assignments constant on its cycles, with a cycle of length ell contributing F_w(x^ell). The empty configuration has weight one. Products combine distinct child types. The recurrence counts exactly the rooted-tree orbit set from Theorem A. A bottom-up implementation truncates every exponent by the prescribed count. At fixed k the number of retained monomials, number of child classes, and cycle-index terms are all bounded in terms of k; integer coefficient lengths are O_k(log n), since they count at most the number of labeled placements of at most k entries with a bounded color alphabet. Rooted subtree types and signatures are computed in polynomial time. This proves the algorithmic assertion.

## 5. Upper bound with sharp constant: compress the orbit-signature trie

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

## 6. Matching construction at every large order

For integer d>=k-1, take a complete binary rooted tree of depth d. At each of its 2^d terminal sites q attach two internally disjoint paths of length k, directed away from q. Its order is
\[
n_d=(2k+2)2^d-1.
\]
For each h=1,...,k define a chord color by joining the two arm vertices at distance h from q. Each is an eligible chord of odd cycle length 2h+1, and its individual orbit is independent of the selected site because the full binary skeleton acts transitively on the sites. The k colors are distinct (their half-lengths differ). Choose k distinct terminal sites, one per color, and add the corresponding chords. All entries are incomparable, the graph is a subcubic odd cactus, and its marker is off cycles since d>=1. Every such placement has the same deck by Theorem A.

Choose any ranked binary hierarchy on the k color labels and any k-1 distinct depths in {0,...,d-1}, in rank order. Realize it by embedding each internal branching node at its prescribed depth in the full binary tree. Starting at the earliest depth, choose any vertex there, send the two child clusters into its two child branches, continue down freely to each descendant's prescribed split depth, and extend singleton branches to distinct terminal sites. Depth increases strictly along hierarchy edges, so this always works. Different ranked hierarchies or chosen depths give different labeled LCA matrices, hence different marked graphs; the colors are intrinsically distinct. We have at least R_k binom(d,k-1) nonisomorphic members of one fiber. Given any sufficiently large n, take d=floor(log_2((n+1)/(2k+2))) and add a path of n-n_d edges from the old root to a new marker at its other endpoint (zero edges leaves p unchanged). The sites remain incomparable, signatures of all sites are shifted by the same prefix, and LCA depths are shifted by the padding length. Distinct matrices remain distinct, and the signed deck identity gives equality within the padded family. Maximum degree stays at most three. Since d=log_2 n-O_k(1), the lower bound matches §5 to the stated error. This completes Theorem C.


## 7. General disjoint-active-set inverse: arbitrary odd cacti and markers

The subcubic off-cycle theorem can be strengthened substantially. No degree or marker restriction is needed if the cycle active sets are disjoint, and the Euler theorem recognizes exactly this class.

**Theorem D (paired-port inverse).** Let G be any finite connected odd cactus with arbitrary marker p and rank k, whose cycle active sets are pairwise disjoint (m=k in Theorem R). Put H=T_p. For an omitted chord e=xy with entry q=LCA(x,y), call the two children of q on the H paths to x,y its ports. The marked deck recovers H and the multiset of individual chord orbits under Aut(H,p), and conversely these data determine the deck in this class. All marked odd-cactus mates lie in the same class. The whole inverse fiber is classified by the attainable joint LCA-depth matrices of the 2k port vertices, with the following conditions and quotients:

* Give each occurrence i of a chord orbit its two ordered port roles (choose an orientation of a representative). Each role has a fixed individual port vertex orbit and a fixed rooted port-subtree type with its chord endpoint marked.
* The chosen ports must be pairwise incomparable, and the two ports for each chord must be siblings. The latter is equivalent to their pair LCA depth being one less than their common fixed port depth.
* Quotient matrices by permutations of equal chord-orbit occurrences and by interchange of the two roles of any chord whose endpoint-marked port types are isomorphic (the orientation ambiguity of that chord). No further conditions or graph-isomorphism checks are required.

For k=1 this is ordinary marked odd-unicyclic reconstruction, included as a prior/special case. For k>=2 the theorem allows common cycle-entry vertices, comparable entries through unused child branches, p on cycles, and arbitrary vertex degrees.

Proof. The active set of a chord is the union of the two port descendant subtrees, as shown in §2. Hence disjoint activity is exactly the condition that all 2k ports are pairwise incomparable. Conversely, adding any chords with equal-depth endpoints satisfying this condition to H produces an odd cactus: fundamental cycles are confined to their two port subtrees plus entry, and any two can intersect only at their common entry (if it is the same). No other cycle block is created; one can successively glue these disjoint port-pair cycles to the remaining tree along their entries and bridges. The marker may itself be an entry.

The nearest-opposite-card extraction of §3 works verbatim until isolating the two cycle arms. At the selected entry q, the card has just one remaining cycle child, namely the branch toward the selected root r. Every other child subtree at q is an unchanged external branch, even if it is an arm of a different cycle with the same entry (that cycle is inactive). Remove these external branches from the selected card, and cancel their rooted types from the child multiset of the original q-subtree. Exactly the two original cycle-arm branches remain. The degree-two opposite-card inverse applies inside these arms, with arbitrary attachments. Reattach the canceled external branches. This recovers H+e up to p-marked isomorphism even if q=p or has arbitrary degree. Multiplicities of equal branch types cause no issue because choosing among identical rooted copies gives the same isomorphism class. The signed-deck identity is again literal root-by-root because at most one cycle is active. Subtract the single-chord increment and iterate, recovering the entire chord-orbit multiset. Theorem R excludes any mate with intersecting active sets, and degrees and rank are already deck-observable.

For the placement classification, fix a representative of every oriented chord type. At each chosen port its prescribed endpoint can be transported by a rooted isomorphism of its subtree; all choices within the prescribed local endpoint orbit are equivalent. Adjustments at different ports are independent because their descendant subtrees are disjoint. For each chord, its individual port-orbit pair and sibling LCA depth guarantee that the two ports can be simultaneously aligned with the representative by the tuple-orbit lemma of §4; after the local endpoint adjustments this is exactly the prescribed chord orbit. The same tuple-orbit lemma for all 2k incomparable ports proves that their full LCA-depth matrix classifies the labeled oriented joint placement. The only possible ambiguities of the auxiliary labels are permutations of identical chord occurrences and swapping roles whose full endpoint-marked port types coincide: a chord stabilizer swaps its ports iff these marked subtree types coincide. (If the two port types coincide as unmarked trees but the endpoint-marked types differ, the endpoint marks distinguish the roles.) Graph isomorphisms preserving p necessarily preserve H, so forgetting the auxiliary labels gives exactly the stated quotient. This proves D.

## 8. Exact polynomial-time fixed-rank inverse count in arbitrary degree

The paired-port formulation also gives a simpler general counting algorithm than enumerating all port matrices.

**Theorem E.** Fix H and the multiset of chord colors recovered in Theorem D. For each color c retain its entry vertex orbit Q_c, the unordered pair of child rooted-subtree types of its ports, and the two local endpoint-marked types. Let n_t(v) be the number of children of v of rooted type t. If \(\mathbf m=(m_c)\) specifies the colors placed at v, it is feasible exactly when \(m_c=0\) for v outside Q_c and the port demand
\[
a_t(\mathbf m)=\sum_c m_c\,\#\{\text{port roles of color }c\text{ of child type }t\}
\]
is at most n_t(v) for every child type. Truncate each m_c by its prescribed total count. Write M_b(F) for the weighted multiset enumerator of b child configurations counted by F, including empty configurations. Then
\[
F_v(\mathbf x)=
\sum_{\mathbf m\text{ feasible at }v}\mathbf x^{\mathbf m}
\prod_{t} M_{\,n_t(v)-a_t(\mathbf m)}(F_{w_t}(\mathbf x)),
\]
where w_t is any child of type t, and the coefficient of the prescribed global multidegree in F_p is the whole marked odd-cactus fiber size.

Proof. At v choose exactly the indicated multiset of chords with entry v. These consume their distinct pairs of port subtrees completely, since no other active set may intersect them. Once the colors and their multiplicities are specified, all ways of allocating their port roles to identical-type children are equivalent: match equal-color occurrences and their role types, permute the corresponding child copies, and independently align their marked endpoints inside each used child. This includes all possible pairings of used child copies. Different local color multisets cannot be equivalent since chord colors are global H-orbits. The remaining children of each type host independent configurations, with no chords joining those children except the already chosen v-chords. Their order is irrelevant, so their orbit inventory is M_b(F) for that type. Types and global color-availability patterns agree for same-type siblings because their H signatures agree. Products over child types and the feasible sum therefore give exactly the orbit set classified by D.

For an explicit implementation, if \(F=1+\sum_{\mathbf u\ne0} f_{\mathbf u}\mathbf x^{\mathbf u}\), then
\[
M_b(F)=\sum_{\ell=0}^{b}[z^\ell]\prod_{\mathbf u\ne0}(1-z\mathbf x^{\mathbf u})^{-f_{\mathbf u}}.
\]
There is one empty configuration and it pads every multiset of at most b nonempty configurations uniquely. The factor coefficients are \(\binom{f_{\mathbf u}+j-1}{j}\), counting unordered repetition among the f_u different child orbits of that weight (zero when f_u=0 and j>0). At fixed rank k, truncate every x exponent by the target and z degree by min(b,k). All retained monomial counts and feasible local color-multiset counts are bounded in terms of k; the number of child groups processed over the entire tree is at most n−1. Coefficients count at most the labeled placements of at most k chord pairs among at most n vertices, up to a constant depending on k; they have O_k(log n) bits. Rooted types, entry signatures and port types can be computed in polynomial time. Thus the exact count is polynomial-time for fixed k even with unbounded degrees. In the subcubic off-cycle case a vertex with a feasible chord has just its two cycle children, so selecting one color excludes both entire descendant subtrees, reducing this formula to Theorem B. At higher degree, multiple cycles may share the same entry and unused branches may contain others.

## 9. Sharp asymptotic for the entire recognized disjoint-active-set class

**Theorem F.** For fixed k>=2, the maximum size of a p-marked odd-cactus deck fiber with k disjoint active sets, allowing arbitrary degrees and markers, is
\[
\frac{k!}{2^{k-1}}(\log_2 n)^{k-1}
+O_k((\log_2 n)^{k-2}).
\]
These are full fibers within all odd cacti, by Theorem R. The leading constant of Theorem C is unchanged by allowing comparable or common entries and arbitrary degrees.

Proof. For any one deck, fix its H and chord-orbit multiset. Split its mates into those with pairwise incomparable entry vertices and the others. In the incomparable case, the classification by entry LCA matrices of §4 still applies: after aligning the entries, all chord placement differences within their disjoint entry subtrees can be independently removed. Neither that argument nor the signature-trie compression in §5 used the degree bound except to note that a hierarchy may have a ternary root. For arbitrary degree the hierarchy may have higher arity, but any hierarchy with k leaves has <=k−1 internal nodes and only binary shapes attain k−1. Thus the same upper bound with leading coefficient k!/2^(k−1) holds for the incomparable portion. The marked graph may have p on a cycle only if p is an entry; for k>=2 this falls in the other case automatically.

For the other mates use the 2k-port hierarchy of Theorem D with labeled oriented ports. Apply the signature-trie ordinal compression of §5 to these 2k individual port orbits. The compressed labels lie in [M], \(M=\lfloor\log_2 n\rfloor+2k-1\), and identify every actual pair LCA depth. The reduced hierarchy has 2k leaves and at most 2k−1 internal nodes. The two port leaves of each chord are actual siblings in H, so they are direct children of their common entry node in this reduced hierarchy. In particular every leaf is attached to an entry node. An entry node can be the parent of several complete chord pairs, and may also have deeper entry descendants. Its actual H depth is fixed by the individual chord orbit. More strongly its compressed ordinal is fixed by the prefix of either one of its port signatures: the entry signature is that port signature with its final child symbol removed, and the list of marked prefixes up to it is independent of placement. Thus only hierarchy nodes not occupied by entries require freely chosen ordinal labels.

Let t be the number of distinct entry nodes and f the number of nonentry internal nodes. Remove all port leaves from the hierarchy. The remaining rooted tree has t entry nodes and f free nodes; each free node still has at least two children (none of its children was a port leaf). If e is the number of entry nodes having a child in this remaining tree, edge counting yields
\[
f+t-1=\sum\text{outdegrees}\ge2f+e,\quad
f\le t-1-e.
\]
If entries are not pairwise incomparable, either t<k (a common entry) or e>=1 (one entry is a proper ancestor of another). In either case f<=k−2. For fixed k there are finitely many reduced hierarchy shapes with 2k labeled leaves and at most 2k−1 internal nodes. The entry labels are fixed, and each of at most k−2 free labels has at most M possibilities. Hence all non-incomparable mates combined number only O_k(M^(k−2)), even before quotienting auxiliary labels. This also covers arbitrary branching degrees, since the finite hierarchy size is bounded by the number of selected ports. Adding the two portions gives the claimed upper bound.

For the lower bound use the subcubic binary site construction of §6. The degree multiset of every mate is the same as the construction's, so the extra allowance of arbitrary-degree odd cacti cannot reduce its lower bound or invalidate recognition. The Euler invariant forces disjoint activity for all mates. The construction provides the matching leading constant at every sufficiently large n, proving F. This theorem concerns all m=k fibers, not m<k nested fibers; the maximum among the latter remains open.

## 10. Exact rank-two extremum in unrestricted degree

**Theorem G.** For every n>=5, the maximum size of a p-marked rank-two odd-cactus deck fiber with disjoint active sets, allowing any marker and any degree, is
\[
F_2^{\mathrm{disj}}(n)=1+\left\lfloor\log_2\frac{n+1}{6}\right\rfloor.
\]
In particular the first ambiguous marked deck in this class occurs at order 11 (rather than 15 for subcubic off-cycle markers), and the smallest order realizing a fiber of size b is 6*2^(b-1)-1. These are whole odd-cactus fibers by Theorem R.

For the upper bound fix H and the two chord colors. Let their entry signatures be s_1,s_2 as in §4. Let ell count the positions of their common signature prefix at which the prescribed next child type has multiplicity at least two; include every common step if the signatures coincide or one is a prefix of the other. Each of these ell steps can be the first split between copies of the shared prefix, producing at most one class, since the two entries are then incomparable and their LCA depth determines the class. No other split while both signatures have the same continuation type is possible.

There is at most one additional class after the last common step. If the signatures diverge into different child types, their entry paths split at that divergence vertex, producing exactly one possible extra LCA depth. If the signatures are equal, the only extra possibility has both chords at the same entry. Their two port pairs must be disjoint; all allocations of the prescribed port roles at that entry are equivalent by permutations of same-type child copies and local endpoint alignments. If one signature is a proper prefix of the other, the extra possibility has the shallow entry an ancestor of the deep one. The deeper entry must descend through an unused child of the shallow entry, of prescribed type. If there is such an unused child of that type, its choice is unique up to permutations fixing the shallower chord, and the deeper chord is unique up to the rooted automorphisms inside that child. Thus there is at most one additional class in all cases. Let epsilon be 1 if that additional class is feasible and 0 otherwise. The fiber size b satisfies b<=ell+epsilon. (All ell split possibilities are in fact feasible, but only the upper bound is needed.)

At the end of the common prefix, the rooted subtree has a fixed order s. At each duplicated-child step select two copies of the prescribed child type independently inside every current copy. After ell such steps we obtain 2^ell disjoint copies of the end-of-prefix subtree. The branching vertices preceding them include 2^ell-1 distinct vertices outside these copies: for the j-th selected duplication step there are 2^(j-1) separate chosen prefixes. Therefore
\[
n\ge (s+1)2^\ell-1.
\]
The end-of-prefix subtree always contains an eligible entry and its two arms, hence s>=3. If epsilon=1, its order is at least 5: in the equal-entry case it has four distinct nonempty port branches; in the divergent-type case it contains two disjoint entry subtrees each of order at least 3 and their common ancestor; in the proper-prefix case it contains the shallow entry, two nonempty port subtrees, and a disjoint deeper entry subtree of order at least 3 in an unused branch. Consequently for epsilon=1 we get n+1>=6*2^ell>=6*2^(b-1). For epsilon=0 we get n+1>=4*2^ell>=6*2^(b-1) since b<=ell. This proves the claimed universal upper bound.

For equality, take a complete rooted binary tree of depth d and give each of its 2^d terminal sites four new leaf children, so H has 6*2^d-1 vertices. The two colors are identical: each chord joins a pair of leaves at one terminal site. Choose the two chords either at distinct sites, giving one distinct class per LCA depth in {0,...,d-1}, or at the same site on disjoint pairs, giving one more class. The d=0 case is the two triangles sharing the marker, and still gives one class. Theorem D gives equal marked decks, and the distinct LCA depths and equality of entries are invariants of any marked isomorphism. The family has d+1 members. For arbitrary n>=5 choose d=floor(log_2((n+1)/6)) and add n-(6*2^d-1) new vertices along a rootward marker path, as in §6. The chord colors and activity-disjointness are preserved, so equality holds at every n. This establishes Theorem G.

**Exact diagnostic for Theorem R.** The accompanying seeded [JavaScript regression](../sims/odd_cactus_euler_agent3.js) builds 1,000 connected odd cacti by adjoining bridges and odd cycle blocks (lengths 3, 5, 7) at existing vertices. For every choice of marker and every root it independently constructs a BFS tree and compares changed edge sets with the port-descendant prediction. It checks laminarity, marker degree drop, and the exact Euler formula. PASS on 23,652 marked instances and 651,900 active cards, including 23,344 nested instances, 308 disjoint instances, 22,068 on-cycle markers, and 12,435 instances with shared cycle entries, up to rank 9. This is diagnostic evidence; the proofs of R and D–G remain analytic.

## 11. Status and next proof obligation

All proofs above are analytic, using the previously recorded opposite-card inverse as specified. The main new ingredients are the Euler active-set invariant, arbitrary-rank signed-deck recursion, exact colored-antichain cycle-index recurrence, and joint signature-trie ordinal compression yielding a sharp asymptotic constant. Recognition among odd cacti is now proved at every rank. The remaining scope is exact classification and maximum size of fibers with genuinely nested active sets (m<k), and recognition of the odd-cactus class among arbitrary higher-rank geodetic graphs. Theorems D–G now give the complete arbitrary-degree disjoint-active-set inverse, exact fixed-rank counting, sharp asymptotic, and exact rank-two finite extremum, including shared/comparable entries through unused branches. The next frontier is a decomposition or sharp bound for the genuinely interacting nested class. Independent reconstruction and broader literature priority remain pending. No new original-problem count.
