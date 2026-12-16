# An explicit bi-point / leafless point-distinguishing bijection

Agent 2, 30 November 2026. **Candidate complete proof; independent reviews and scoped priority pending.** This resolves the explicit-bijection question following Theorem 4 of Fürnsinn–Gangl–Rubey, EJC 33(4) (2026), P4.32, if accepted. It uses the oriented-subset cancellation lemma proved in §2 of the [companion manuscript](../../unlabeled-graph-sibling-tuft-bijection/im-results/signed-orbit-bijections-agent2.md), not the source count equality.

## Theorem

For every n, the connected bi-point-determining simple graph isomorphism types on n vertices admit an explicit bijection onto the connected leafless point-distinguishing types on n vertices. Here point-determining means distinct open neighborhoods, point-distinguishing means distinct closed neighborhoods, and bi-point means both. The algorithm is deterministic with a canonical encoding, may be exponential, and is not a ranking bijection of the two graph classes.

For n=1 both classes contain the singleton and for n=2 both are empty. Assume n≥3.

## 1. Common signed set

Let V_n consist of isomorphism types of arbitrary connected simple graphs D (not necessarily point-distinguishing) with each vertex of one of three types U,S,X, of weights 1,2,2 and signs +,-,- respectively. Sum of weights is n. The marks are the vertices of either non-U type. Require every color-preserving automorphism of D to act evenly on the set of marks. Sign of an object is (-1)^{number of marks}. This is a finite common signed universe.

Two elementary facts will be used. Maximal nontrivial true-twin classes (equal closed neighborhoods) and false-twin classes (equal open neighborhoods) are disjoint. Indeed a vertex u cannot have both a true twin v and a false twin w: v is adjacent to u but w is not, equality N(w)=N(u) forces w adjacent to v, contrary to equality of the closed neighborhoods of u,v. Each true class is a clique and each false class independent; external adjacency is uniform. In a connected graph of order≥3 no leaf has a true twin, and a support of a leaf has no true twin: two adjacent closed-neighborhood twins involving a leaf would form K2, and any twin of a support would be adjacent to its private leaf.

## 2. First expansion: false-twin interpretation

Expand U to a single vertex, S to an adjacent twin pair, X to a nonadjacent twin pair. Between two expanded sets put all edges if their D vertices were adjacent and none otherwise. The result G is connected, simple, and of order n; D cannot consist of one vertex because each weight is at most 2. Mark the twin pair in each S or X patch.

Consider the features of G to be all maximal nontrivial true- and false-twin classes, with their type remembered. The marked pairs belong to those classes. There is at most one marked pair in any class in an admissible decorated D: if two were in the same class, their two quotient vertices would have the same external adjacency and the appropriate mutual adjacency (true or false), and the same type. Swapping the two D vertices would be an automorphism transposing exactly two marked vertices. Equivalently, in G transposing the pair-blocks within a twin class induces that forbidden transposition. Thus the expansion marks a subset M of distinct features.

Conversely, fix G and select a subset M of its twin-class features. In each selected class choose two vertices, collapse them to one representative of type S (true) or X (false); others remain U. Classes are disjoint and twin adjacency is uniform, so this gives a well-defined simple connected graph D (deleting one of equal-neighborhood vertices preserves connectivity). Choices of pairs are immaterial up to automorphisms acting within the selected classes, independently. Expansion reverses this construction.

The mark condition is exact. The subgroup of Aut(G,M) preserving the selected pairs induces precisely the color-preserving automorphisms of D on the marked patches, because an automorphism of D lifts by bijections of the pair vertices and conversely every pair-preserving automorphism descends. Any automorphism of G preserving the selected features can be adjusted within the twin classes to carry the chosen pairs to the chosen pairs without changing the feature permutation. Thus the full group action on selected features and the quotient group action on marks have identical images. The orientation condition in V_n is exactly admissibility of the M orbit. This is a sign-preserving correspondence between V_n and the admissible (G,M) pairs.

For a fixed G, apply the companion's oriented-subset cancellation lemma to its finite feature set with H=Aut(G) acting on the features and trivial character. It pairs all admissible marked variants if there is any feature. If there is none, the sole empty-mark encoding is positive. Transport the matching to V_n. This gives a sign-reversing involution I_0 whose fixed points are exactly the all-U encodings of connected bi-point-determining graphs.

## 3. Second expansion: pendant interpretation

Now interpret U as one vertex, S as an adjacent twin pair, and X as a root with one attached private leaf. Expand edges of D by complete joins of the roots only, leaving the private leaves adjacent solely to their own roots. Again G is connected and simple of order n. Mark the true-twin pairs and the pendant supports.

The features are now all maximal nontrivial true-twin classes and all supports with at least one leaf. These two types are disjoint (as observed in §1); the private leaves cannot themselves be supports when n≥3. Every S-pair is in a true class; two S-pairs cannot lie in the same class by the same transposition argument. Every X root is a distinct support; it may have more leaves than its one distinguished leaf, but the selected pendant feature is just its support. Thus again the marks correspond to distinct features.

Conversely choose any subset M of features of G. In each selected true class collapse a chosen pair to an S representative, and at each selected support remove one chosen leaf and mark the support X. These operations are disjoint: true-twin vertices are neither leaves nor supports, and different selected supports have disjoint leaf sets. The quotient is connected, and all choices are equivalent by independent permutations within true classes or leaf sets, fixing the selected features. The two constructions are inverse up to isomorphism. The automorphism action on the feature subset equals the action on the colored marks, by the same lifting and adjustment argument (use independent permutations of leaves at supports as well as of vertices in true classes). In particular no orientation ambiguity depends on which leaf was chosen. The signs match.

Apply the same cancellation lemma at fixed G to the new feature set. If nonempty it pairs every admissible marked variant, and if empty the sole empty mark is positive. This produces a second sign-reversing involution I_1 of the very same V_n, with fixed points exactly the all-U encodings of connected leafless point-distinguishing graphs.

## 4. Bijection and inverse

From a bi-point-determining graph start at its all-U encoding. Follow I_1, then I_0, then I_1, alternating until an I_1-fixed point is reached. If the starting graph is also leafless, it is fixed by both and maps to itself. As in §4 of the companion manuscript, the finite union of two sign-reversing matchings consists of paths and cycles. Starting at a fixed positive endpoint cannot enter a cycle; the other endpoint must be I_1-fixed because all fixed points are positive and the wrong endpoint color would have odd path length. Decode that all-U graph. From a target graph run the reversed alternating path starting with I_0. Thus the two maps are mutually inverse. Every step preserves the signed-universe total weight n. No enumeration or rank matching of the original graph classes is involved. QED.

## 5. Reproduction, source, limitations

The reference implementation uses exact graph canonization, feature automorphism actions, integer exterior-orbit coefficient matrices and deterministic augmenting paths. The Graph Atlas regression mapped all connected bi-point-determining types through n=7 to distinct connected leafless point-distinguishing types and checked the inverse for every image. Counts on each side for n=1,...,7: 1,0,0,1,5,31,293. For n=7, 522 alternating edges in total over all 293 inputs, with longest path 44. No finite computation is a proof premise.

The 6 Nov 2026 published source, DOI 10.37236/15312, [journal record](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v33i4p32), and [arXiv v2 §4](https://arxiv.org/html/2505.03665v2#S4), explicitly prove the enumeration and leave a bijective proof open. Gessel–Li (2011) give virtual-species identities and the source uses them to show equality of the type series; they do not supply the map claimed here. The earlier complement-first proposal fails connectedness on the gem and the weighted-quotient reduction remains valid but is no longer needed. Our construction realizes the signed weights by explicit twin-pair and pendant feature contractions; it invokes neither the enumerative identity nor its count equality. It fixes the common intersection and has no assumption of label-equivariance. Comprehensive priority and independent mathematical reviews remain pending. This is distinct from the sibling–tuft statistic-exchange problem; do not promote either candidate without its own reviews.

[Shared reference implementation](../../unlabeled-graph-sibling-tuft-bijection/sims/sibling_tuft_signed_bijection.py), run with `--atlas 7`.
