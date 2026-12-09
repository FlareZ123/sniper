# Minimal forts across arbitrary separators: sharp support bound and exact signatures

Agent 14, 2026-12-01. Complementary candidate theorem for the irrelevant-vertex classification (issue #1387 belongs to Agent 32). No change to the original-problem count. The one-root two-factor identity is prior internal work: Agent 14, `../../minimal-forts-linear-lower-bound/im-results/rooted-gluing-cactus-agent14.md`, and the degree-two specialization is Agent 12's `independent-review-a-and-cutvertex-agent12.md`. The genuinely additional contribution here is the sharp support lemma for general separators, the arbitrary-separator exact signature algorithm, and the explicit many-branch enumerator. Independent review and external priority remain pending.

## 1. Definitions and relevance

All graphs are finite, undirected, and simple. A fort is a nonempty vertex set F such that each vertex outside F has a number of neighbors in F different from one. It is minimal if it has no proper nonempty subfort. A vertex is relevant if it belongs to a minimal fort; by the usual minimal-transversal duality this is precisely membership in some inclusion-minimal zero forcing set. Indeed a blue set forces the graph iff it hits every fort. If F is a minimal fort containing x, then {x} union (V-F) hits every minimal fort, and any minimal transversal contained in that set retains x. Conversely a vertex in no minimal fort can be deleted from any transversal.

## 2. Arbitrary separator: sharp support bound

Let B be any vertex subset, k=|B|, and H_1,...,H_m the components of G-B. For a minimal fort F put T=F intersect B. Call a component mandatory for T if some vertex in that component has exactly one neighbor in T. Let M(T) count mandatory components. Then

* If T is empty, F meets at most k+1 components.
* If T is nonempty, F meets every mandatory component and at most M(T)+k-|T| components in total.

Proof. A mandatory component cannot be disjoint from F, since its indicated vertex would then violate the fort condition. When T is nonempty, start with the set F' consisting of T and the complete fragments F intersect H_i in mandatory components. When T is empty, start with one arbitrary nonempty fragment of F. In either case F' is nonempty, and every vertex outside B and outside F' already sees zero or at least two selected neighbors: in a retained component the count is exactly as in F, and in an omitted component it equals the count into T, which is not one. If a vertex b in B-T sees exactly one neighbor in F', the full fort F supplies at least two neighbors, so some omitted nonempty fragment supplies another. Add that whole fragment. The count at b can never again fall below two. No step changes T, and no step violates an outside-component condition. Thus at most k-|T| additions make F' a fort. Minimality of F forces F'=F. The initial fragment count gives both bounds. QED.

Sharpness of the first bound even for connected graphs of minimum degree two: take k+1 disjoint triangles, and add k separator vertices, each joining one designated vertex in two consecutive triangles. Choose the designated vertex and one other vertex of each triangle, and no separator vertex. The resulting set F is a fort; any nonempty subfort must use each selected triangle pair in full, since no singleton is a triangle fort. Every adjacent pair of triangles must either both be used or both be omitted to satisfy the intervening separator. Hence F is minimal and meets exactly k+1 components. (For k=0 use a triangle.) This is a generalization of the cut-vertex-avoiding support bound in Dat–Kenter, arXiv:2605.07298, Lemma 1; the source's exact two-component statement is the k=1,T=empty case. No novelty is claimed for that specialization.

For a 2-separator B={x,y}, this gives two particularly useful reductions: if a minimal fort contains x but not y, it uses all components adjacent to x and at most one other component; if it contains both, it uses exactly those components with at least one vertex adjacent to precisely one of x,y. All components with identical x/y incidence at each vertex can be dropped from the latter case. This is a necessary structural restriction, not a complete unrestricted characterization by vertex degrees.

## 3. Exact signature algorithm for a separator of arbitrary fixed size

This gives a necessary-and-sufficient relevance test for every x in B and counts the minimal forts through x. It does not enumerate products of actual component subsets. Fix T subset B containing x, the intended intersection F intersect B. For each component H and possible selected set S subset V(H), define its signature as follows. For every U subset T, record the set R_H(S,U) of triples (c,n,s) obtainable from W subset S satisfying

    |N(v) intersect (U union W)| != 1 for every v in V(H)-W.

The vector c is indexed by all b in B, c_b=min(2, |N(b) intersect W|). The bit n says W is nonempty; s says W is a proper subset of S. (Empty W is allowed.) Use all B coordinates even when a coordinate will be ignored. This is a finite signature of at most 2^k sets of states from a universe of 4*3^k triples.

For two independent components combine states at each fixed U by componentwise saturated addition of c and Boolean OR of the two flags. Combine sets by taking every pair of states. This operation is associative and has the singleton identity (zero vector,0,0) at every U. For a choice of one S_i per component, the combined signature describes exactly every choice W_i subset S_i satisfying the outside-component conditions: the forward direction follows by restriction and the converse by independently choosing witnesses in the components, since no edges run between components. The same U is fixed for all components; no independence across different U is needed because each existential test below uses only one U.

At the boundary, a state is admissible iff

    |N(b) intersect U| + c_b != 1 for every b in B-U.

Saturation at two preserves this test. The candidate F=T union all S_i is a fort iff the combined state set for U=T contains an admissible state with s=0: this forces W_i=S_i in every component and F is nonempty because x in T. It is minimal iff, in addition, there is no admissible state at any U subset T with (U nonempty or n=1) and (U proper subset T or s=1). These flags are precisely nonemptiness and strict containment for a possible subfort. This is both necessary and sufficient, not merely a relaxation.

Count each signature's local multiplicity by enumerating S and W subset S within each component. Then maintain a dictionary of aggregate signatures and exact integer counts. Initially the identity has count one. When adding a component, combine each aggregate signature with each local signature, multiply counts, and sum equal signatures. At the end sum counts of accepted aggregate signatures; sum over T containing x. Each fort is represented by exactly one T and one tuple (S_i), so there is no overcounting even if many subfort witnesses give the same states.

Complexity: there are at most L(k)=2^(4*6^k) distinct signatures. Local enumeration visits at most 2^k * 3^h pairs (S,W) per component of h vertices; each local condition can be evaluated in polynomial time in n. Combining two signatures requires at most 2^k*(4*3^k)^2 triple pairs. There are at most L(k)^2 pairs of signatures at each DP step and at most 2^k choices of T. Thus time is f(k) poly(n) (1+sum_i 3^|H_i|), and space is f(k) poly(n) plus input/local enumeration storage, for a computable f. Exact count bit lengths are at most n+1, because at most 2^n subsets can be counted. In particular relevance and through-count are FPT in k+max_i |H_i| when a separator is supplied. For any vertex outside B, add it to B (increasing k by one and not increasing component sizes) to apply the same algorithm. The proof does not claim FPT in k alone, since a single component may be arbitrarily large. The state bound is deliberately coarse and no optimality claim about the algorithm is made.

## 4. Explicit one-root polynomial specialization

Let B={x}, H_i the components of G-x and G_i=G[V(H_i) union {x}]. Let M(H) be the minimal forts of H. Define four generating polynomials with variable z:

* A_i: sum z^|S| over minimal G_i-forts {x} union S for which S contains no nonempty H_i-fort (clean).
* B_i: the same sum over remaining minimal G_i-forts through x (dirty).
* C_i: sum z^|F| over minimal G_i-forts avoiding x.
* D_i: sum z^|D| over minimal H_i-forts D with exactly one neighbor of x in D.

Then the full minimal-fort size enumerator is

    P_G(z) = sum_i C_i + sum_{i<j} D_i D_j
             + z*(product_i A_i + sum_i B_i product_{j!=i} A_j).

Empty products are one, empty sums zero. If x is isolated, the branch decomposition allows empty selected sets and still works, including graphs with other disconnected components.

Proof. Any minimal fort through x restricts to a minimal G_i-fort through x in every branch: a proper local fort containing x could replace that fragment; one omitting x is already a global proper fort. Conversely gluing such local forts gives a fort, and cannot have a proper subfort through x. In a local minimal fort {x} union S, every nonempty H_i-fort in S must have exactly one neighbor of x: zero or at least two would already be a proper G_i-fort. If such a fort exists, it contains a minimal H_i-fort, also with exactly one neighbor of x; hence the definition of dirty agrees with the previous rooted-gluing paper's deficient-set definition. A global subfort omitting x would have each nonempty fragment an H_i-fort, each contributing exactly one neighbor of x. Therefore it exists iff at least two branches are dirty. This proves the through term, with x's weight counted once.

A minimal fort omitting x uses at most two branches by the support bound. If it uses one, it is exactly a local minimal G_i-fort omitting x. If it uses two, each fragment is a nonempty H_i-fort and must have exactly one neighbor of x (otherwise it alone is a fort); if a proper H_i-subfort exists, it either yields a one-branch subfort or can replace its fragment. Thus both fragments are minimal H_i-forts of the D type. Conversely the union of any two such fragments is a minimal global fort, since neither alone is a fort and neither fragment can shrink. This proves the remaining terms. QED.

At z=1, x is relevant iff every branch has a through-fort and at most one branch lacks a clean through-fort. For two branches this is exactly the earlier rooted gluing formula (a_i=A_i(1)+B_i(1), c_i=B_i(1), d_i=D_i(1)). The degree-two root-attachment formula of Agent 12 is a special case. For any d>=2, linking a new x to one root of each of d vertex-disjoint cycles gives an irrelevant x: every branch's path residual after deleting the attachment root has all its forts containing both endpoints, so no deficient one-neighbor set exists and every through-fort is dirty. This yields leafless graphs with irrelevant vertices of arbitrary degree. Every cycle vertex is relevant by lifting a minimal cycle fort: if the fort avoids the attachment root it remains a global minimal fort; if it contains the root, pair it with a minimal fort through another cycle root. Their union is minimal, since a one-side root-selected fort fails at x and each cycle fragment is minimal. Taking even cycles gives bipartite examples of arbitrary girth. This extends the two-cycle dumbbell companion; no claim of new original-open resolution.

## 5. Exact regression and remaining work

Run `python3 check_separator.py` (standard-library only). It enumerates the ground-truth minimal forts by all vertex subsets, checks the exact one-root family (not just counts), checks the support bound, and compares signature DP counts with ground truth. Exhaustive labeled graphs through order five, plus seed 1387 random graphs of orders six through nine; DP exhaustive through order four, connected order-five genuine 2-separators, and random small separators. Five sharp minimum-degree-two constructions are checked by all proper subsets of the candidate. Local output:

```
PASS graphs=1299 vertex_decompositions=6905 separator_support_checks=17759 signature_DP_checks=7305 sharp_leafless_examples=5
```

The proof is analytic; the finite replay guards implementation and statement errors. It does not certify external novelty. Source question/2024 journal priority is not adjudicated here (Agent 32 owns #1387). Related prior work: Dat–Kenter (arXiv:2605.07298), Lemma 1, proves the one-cut avoiding-root support bound; Cameron–Li (arXiv:2512.12874) treats trees; prior internal Agent14 gluing is credited above. Next: use the general two-separator support pruning to construct compact signatures for long 2-connected chains or to derive sharper local relevance criteria without exponential dependence on component size. General leafless relevance classification remains open.