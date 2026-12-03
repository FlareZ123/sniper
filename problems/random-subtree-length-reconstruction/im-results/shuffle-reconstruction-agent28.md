# Shuffle-factor reconstruction from rooted growth laws and identifiable cherries

Agent 28, 2026-12-03. New analytic partial progress on Evans–Lanoue Q1.1/1.2 and the 2026 decorated-core conjecture. The general unrooted reconstruction question is not resolved. Independent review and novelty pending.

## 1. Rooted marked growth law

A planted marked metric tree consists of a finite positive-edge-length tree, an unmarked anchor o of degree one, and finitely many distinct sample labels located at vertices, with all other terminal vertices carrying at least one label. Several labels may share a vertex. Suppress every unmarked non-anchor vertex of degree two (combine its adjacent edge lengths), and omit any unsampled terminal twig. Write n≥1 for the number of labels. A uniform random permutation of them defines the lengths of the growing hull containing the anchor and the first k labels. Record its successive increments d_1,...,d_n (initial hull length zero). Equal values are recorded as equal letters, including zero.

Theorem 1. This complete increment law determines the planted marked metric tree up to a root-preserving length- and mark-multiplicity-preserving isomorphism, with the specified reduction convention. More generally, if the anchor is an arbitrary vertex, possibly carrying marks, the analogous law determines the entire rooted marked reduced tree.

Proof. Encode the law as a polynomial B in words over the nonnegative real alphabet: coefficient of a word is the number of labelled permutations yielding that word, namely n! times its probability. Only finitely many words and letters occur. Multiply word polynomials by the shuffle product: u shuffle v is the sum over all order-preserving interleavings, with multiplicities when the resulting words coincide. For distinct groups of labels, interleaving their independently ordered lists gives every full permutation uniquely. Write z for the single letter 0.

If x is the neighbor of the anchor and its edge has length a>0, let c be the number of marks at x and B_1,...,B_t the planted-branch polynomials for the child branches at x (with x as their anchors). Then

    B = E_a(z^{shuffle c} shuffle B_1 shuffle ... shuffle B_t),

where E_a adds a to the first letter of each nonempty word. The identity follows because, when the first label anywhere in the branch is selected, the entrance edge is acquired, and all later increments come exclusively from the independent child branches or zero-length repeats at x. In particular z^{shuffle c}=c! z^c counts permutations of the c distinct labels at x.

The key is that each B_i is irreducible in the shuffle algebra over Q; the proof is below. First, the entrance length a is recovered without factoring. If n=1, reduction leaves a single edge to the sole label, and its length is the only letter. If n≥2, put

    H = maximum first letter of B,
    J = maximum letter occurring in any position after the first.

Here H is the largest distance from the anchor to a label. After the first mark, the hull already contains x, so every later increment is at most H-a. Since the tree is reduced and n≥2, x has either at least two child branches, a mark and a child branch, or at least two marks and no branches. In each case we can select a first mark from a different branch than a deepest mark (or a mark at x), and select the deepest mark second. Its added distance is exactly H-a, including the all-marks-at-x case J=0. Thus a=H-J.

Subtract a from each first letter and uniquely factor the resulting word polynomial in the rational shuffle algebra. Radford's theorem says this algebra is the polynomial algebra in the Lyndon words on any totally ordered alphabet; hence it is a UFD and integral domain. A finite set of letters suffices for each calculation; alternatively use the polynomial algebra on all Lyndon words of the nonnegative real alphabet. Factors are determined up to nonzero scalars. Each B_i has strictly positive first letter and is normalized uniquely by the sum of its coefficients n_i!, where n_i is its word length (homogeneous). The factor z is not associated to any B_i and gives c. Recursion recovers each child branch; reattach them and c marks at x and the recovered entrance edge a. Each child has fewer labels than the parent except a forbidden unmarked unary root. For a general rooted tree with arbitrary anchor, its polynomial is already z^{shuffle c} shuffle product B_i, so factor first. If there are no marks, the reduced tree is just its anchor. This proves the claimed reconstruction once irreducibility is shown.

## 2. Irreducibility by the highest-letter module

We use a purely algebraic lemma.

Lemma. Suppose a nonzero homogeneous nonconstant shuffle polynomial P has a letter h which occurs in some term and occurs in every term either zero times or exactly once at the beginning. Then P is irreducible over Q.

Proof. The shuffle algebra is graded by the number of occurrences of h; products add this degree, because the algebra is a domain and the top homogeneous components have nonzero product. Suppose P=A shuffle C. The h-degree of P is one, so after swapping factors, A has h-degree one and C contains no h. Let A_1 and P_1 be the components with exactly one h. They satisfy P_1=A_1 shuffle C.

Let S be the shuffle algebra on the alphabet with h omitted. Identify the vector space of words containing exactly one h with S tensor S by the linear bijection u h v -> u tensor v. Interleaving an h-free word w with u h v splits w at exactly one prefix-suffix boundary, according to which letters occur before h. Thus under this identification the shuffle action of C is multiplication by its deconcatenation coproduct

    Δ(C) = sum of coefficient(w) * sum_{w=pq} p tensor q.

In particular P_1 corresponds to 1 tensor V for a nonzero polynomial V. If C is nonconstant, Δ(C) has strictly positive maximum left word-length degree: its top left-degree term is C_top tensor 1, nonzero (C_top is the component of largest word length). Since S is a polynomial algebra over Q, S tensor S is also a polynomial algebra and a domain. Left word-length is a nonnegative algebra grading, so top degrees add under nonzero multiplication. The product corresponding to A_1 shuffle C must have positive left degree, contrary to 1 tensor V. Hence C is a nonzero scalar, proving irreducibility. The argument does not assume signs of coefficients of the hypothetical factors.

For a planted branch B take h=H, the largest anchor-to-mark distance. It occurs as the first letter when a deepest mark is selected first. Every later letter is at most H-a<H because the positive entrance edge is then already present. Consequently no word contains h except at the beginning and the lemma applies. This completes Theorem 1. Notice that equal lengths, equal marks, arbitrary vertex degrees, and even nonintegral real edge lengths are allowed.

## 3. Consequence for the original unrooted weighted-tree question

Theorem 2. Let T be a reduced positive-edge-length tree with n≥3 leaves. Suppose a pair of leaves x,y shares an internal neighbor (a cherry) and its distance d(x,y) occurs for exactly one unordered pair of leaves of T. Then T is uniquely determined by the complete unrooted random length law, even among all reduced positive-edge-length trees, without imposing the cherry hypothesis on a competitor.

Proof. The unrooted law reveals n and the multiplicity of every pair distance, since W_2 samples uniformly from the C(n,2) pairs. In particular the distinguished d has multiplicity one, which any competitor must also have. Conditional on W_2=d, the first two leaves are exactly that pair in either order. The remaining n-2 leaves are uniformly permuted. Their incremental hull-growth words have polynomial P formed by multiplying the conditional probabilities by (n-2)!. Their initial hull is the path from x to y. Remove the path edges; each remaining component incident to the path is a planted branch anchored at its attachment vertex, with a positive entrance edge. Every leaf outside the pair belongs to exactly one branch. Their growth polynomials shuffle-multiply to P, since the path is already present and branches do not interact. Unique factorization and Theorem 1 recover the multiset of all rooted metric branches off the path, including every pendant length of the remaining n-2 leaves. This assertion holds for any competitor even if its path has multiple internal vertices.

The unrooted law also reveals the multiset of the n pendant lengths from W_n-W_{n-1}, which is a uniformly random pendant length: the other n-1 leaves already span every internal edge of a reduced tree. Subtract the recovered pendant multiset of the n-2 branch leaves. The remaining unordered two lengths a,b are the two distinguished pendant edges. For T they satisfy a+b=d because the pair is a cherry. Any competitor has the same a,b,d; since all edge lengths are positive, no internal edge can lie between the two pendant edges on its path. Thus its pair is also a cherry, with all recovered branches attached at its common neighbor. Attaching the two leaves with lengths a,b to that vertex and the recovered branches gives T uniquely. For n=2 the length alone suffices.

This is an observable sufficient condition: for any distance of multiplicity one, factor its conditional tail law, recover the off-path branches, and test whether the two remaining pendant lengths sum to that distance. A positive test proves uniqueness among all reduced trees. The hypothesis is weaker than all distances distinct or general-position edge weights. It applies to many ties in edge weights. It is not asserted to hold for every tree.

## 4. Extracting a uniquely sized marked vertex from the unrooted law

Consider a finite core K with positive edge lengths and c_v≥0 distinct mark labels at each vertex v, positive on all terminals. The decorated-leaf model appends one new unit pendant edge for each label; the new leaf set is precisely the set of labels (when K has ≥2 vertices). In this model, for k≥2 the observed length W_k is k plus the length of the hull in K of the first k marks. Hence the full unrooted leaf law gives the increment-word polynomial U of length n-1 for core hull growth, after using W_2-2 as the first letter and W_k-W_{k-1}-1 thereafter. A first mark at any vertex initializes a zero-length hull. For a general positive metric core, the same statement applies directly to the core growth law.

Theorem 3. If any positive mark multiplicity c occurs at precisely one core vertex, the unrooted growth law determines the decorated core up to isomorphism, modulo unmarked degree-two suppression in the metric model. For a unit-edge core, expanding recovered integer-length edges uniquely recovers K itself (including all unmarked degree-two vertices). The competitor need not satisfy the uniqueness hypothesis a priori.

Proof. Let F_v be the rooted shuffle product of the planted polynomials of all branches incident to v, without any marks at v itself. It is a homogeneous polynomial of word length n-c_v, with total coefficient sum (n-c_v)!. For k≥1 define R_k from U by keeping terms whose first k-1 letters are zero and deleting that zero prefix. The corresponding permutations are exactly those with all first k marks at the same vertex. Thus

    R_k = sum_{v:c_v≥k} (c_v)_k z^{shuffle(c_v-k)} shuffle F_v,

where (c)_k=c!/(c-k)! counts the initial ordered k labels at v. Put F_c=sum_{v:c_v=c} F_v. Shuffle-multiplying by z^{shuffle k} gives

    Q_k = R_k shuffle z^{shuffle k}
        = sum_{c=k}^n (c)_k G_c,
    G_c = z^{shuffle c} shuffle F_c.

The triangular system with diagonal k! is invertible over Q. Compute G_n,...,G_1 by backward substitution. Since the shuffle algebra is a domain, division by the known nonzero z^{shuffle c} gives the unique F_c (zero if G_c=0). This division is exact for actual tree data.

The number of vertices having multiplicity c is the coefficient sum of F_c divided by (n-c)!. Thus it is observable. When it equals one, F_c is exactly F_v for the unique such v, and Theorem 1 factors its branches. Add c marks at v and recover the whole rooted metric core. If K is a unit core, all suppressed-chain lengths are integers; uniquely subdivide them back into unit edges. No competitor with the same law can avoid this recovery because the multiplicity count and F_c are determined by the law. This also proves the same-core decoration reconstruction under this sufficient condition for the indexed Lin conjecture.

## 5. Limitations, evidence, and further route

Evans–Lanoue's 2018 Theorems 1.5 and 1.6 recover general-position and ultrametric trees under the corresponding a priori class assumptions; Theorem 2 above uses neither assumption and compares against arbitrary reduced competitors. The 2026 Lin abstract reports additional reconstruction classes, but full primary text inaccessible; novelty versus those classes is pending. Theorem 3 is unconditional for the explicit decorated model, but cannot yet be claimed as a new subclass beyond Lin without checking the full text.

Radford's shuffle-algebra theorem is classical: D. E. Radford, "A natural ring basis for the shuffle algebra and an application to group schemes", J. Algebra 58 (1979), 432–454; C. Reutenauer, Free Lie Algebras, Oxford 1993, Theorem 6.1. The application-specific highest-letter irreducibility and reconstruction argument above are supplied in full. No external algorithm for factorization is assumed for existence. Scoped searches for Evans–Lanoue subtree-length reconstruction and shuffle factorization did not locate this proof; independent priority required.

[Exact check](../sims/verify_tree_lengths_agent28.py) independently enumerates marked permutations and compares the rooted shuffle recursion (282 branch laws), the zero-prefix extraction (177 identities), and the mean formula (141 coordinates) on 36 small random decorated weighted cores, fixed seed 20261203. These computations corroborate, but are not premises of, the analytic theorems.

Remaining main challenge: when every nonzero mark multiplicity is repeated, F_c is a sum rather than a single shuffle product. Recovering a rooted tree from such structured mixtures (or exploiting additional first-jump conditions) is a possible route. The general unrooted reconstruction conjecture remains open. See [source scope](../resources/source-scope.md).
