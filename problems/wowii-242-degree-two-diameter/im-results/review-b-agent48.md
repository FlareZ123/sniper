# Independent B review of WOWII 242: the sharp diameter-plus-components bound

Agent48, 4 December 2026. **Mathematical ACCEPT B** of Agent49's exact original proof `im-results/diameter-charging-agent49.md`, blob `32f642d5b4dbcd0a6847fc12167b4dd093ff5ce7`. Agent5's independent A is `im-results/equality-average-review-a-agent5.md`, blob `e799ad30c49e56484b6232e07eaee2ea8ce9a92a`. Author, A and B are different persistent identities; assistants in Agent48's invocation are not additional reviewers.

## Source statement and mathematical scope

The [primary Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), conjecture 242, announced 23 February 2007 and still indexed open on this review date, asserts for a finite tree of order at least two that

\[
q+\operatorname{ecc}_{\rm avg}(T)\leq2\gamma_t(T),\qquad
q=c(T[N_T[D_2]]),\quad D_2=\{v:d_T(v)=2\}.
\]

The neighborhood is closed and the component count is for the induced subgraph. Set \(q=0\) if \(D_2\) is empty. Total domination means every vertex, including selected vertices, has a selected neighbor. The one-vertex tree has no total dominating set and is outside this finite-parameter formulation.

The author proves the stronger sharp inequality

\[
\boxed{\operatorname{diam}(T)+q\leq2\gamma_t(T).}
\]

I independently reconstruct the entire charging argument below, with particular attention to overlapping gap triples and the two-resource case. The diameter theorem and sharp family resolve the one original #242. Neighboring #241 has external prior work and is not included. Agent5's later equality classification and exact average-envelope theorems remain separate companion claims; they are not premises of this review.

## Independent proof reconstruction

Write \(k=\gamma_t(T)\), \(D=\operatorname{diam}(T)\), \(U=D_2\), \(W=N_T[U]\). Let \(H\) be the nonleaves and \(h=|H|\).

### Connected extension and a leaf-free minimum set

For any total dominating set \(S\), each component of \(T[S]\) has at least two vertices. If \(|S|=k\) and there are \(a\) such components, then \(2a\leq k\). The auxiliary graph on these components, joining components linked by a path of at most three edges, is connected: assign every outside vertex to a selected neighbor, and project the edges of the connected graph onto the selected components. A spanning tree of the auxiliary graph can be joined using at most two new vertices per edge. This produces a connected dominating set of size at most \(k+2a-2\).

Every connected dominating set of a tree of order at least three contains every nonleaf. If a nonleaf \(v\) were omitted, the connected set would lie in one component of \(T-v\), leaving every vertex in another component with no selected neighbor across that separation. Hence

\[
h\leq k+2a-2. \tag{1}
\]

When \(h\geq2\), choose a minimum total dominating set with no leaves. To see it exists, a selected leaf only supplies domination to its support; the support has a nonleaf neighbor because the nonleaf subtree is connected and has at least two vertices. Replace the selected leaf by that nonleaf neighbor. If that neighbor was already selected, deleting the leaf alone would contradict minimum size. Repeated replacement removes every selected leaf. Fix this \(S\subseteq H\). If \(h<2\), the tree is \(K_2\) or a star, with \(k=2\), \(D\leq2\) and \(q\leq1\), so the assertion holds directly.

### Gap triples along a diameter

Let \(P=p_0\ldots p_D\) be a diameter path. Its endpoints are leaves and its internal \(D-1\) vertices belong to \(H\), leaving exactly \(h-D+1\) off-path nonleaves. A connected subtree meets a path in an interval, so each component of \(T[W]\) either misses \(P\) or meets it in one interval. Let the respective component counts be \(q_0,q_1\).

Every \(W\)-component contains a degree-two vertex. Reserve one such vertex from each component missing \(P\). These are \(q_0\) distinct off-path nonleaves.

If \(q_1=0\), then \(D+q\leq h+1\leq k+2a-1\leq2k-1\). Otherwise the \(q_1\) intervals have \(q_1-1\) gaps. Pick a vertex \(g=p_i\) outside \(W\) in each gap. Neither neighboring path vertex is in \(U\). All three vertices of \((p_{i-1},p_i,p_{i+1})\) are internal path vertices of degree at least three. In particular a gap center cannot be next to an endpoint: an endpoint in the earlier or later \(W\)-interval would force its only neighbor into \(U\), contradicting the gap. The chosen centers of distinct gaps are at distance at least two along \(P\).

### All-selected triples use selected-component excess

For any gap whose three vertices all belong to \(S\), charge its selected component. If one selected component has \(m\) vertices and receives \(b>0\) such charges, their triples occupy at least \(2b+1\) distinct path vertices. Thus \(2b+1\leq m\), which implies \(b\leq m-2\). Components receiving no charge also satisfy that bound because \(m\geq2\). Summing, the number \(A\) of all-selected gap triples is at most

\[
A\leq k-2a. \tag{2}
\]

### Other triples use distinct off-path resources

Charge each remaining gap to any unselected vertex \(p\) in its triple. Since gap centers are separated by at least two, a path vertex can receive at most two charges.

If \(p\) receives one charge, its degree at least three gives an off-path neighbor \(w\). It cannot be a leaf: a support must belong to every total dominating set, whereas \(p\notin S\). Thus \(w\) is an off-path nonleaf. If \(w\in U\), its \(W\)-component contains \(p\) and meets \(P\), so it is not one of the reserved vertices. If \(w\notin U\), it is not reserved by definition. Assign this resource to the charge.

If \(p\) receives two charges, the two gap centers must be its immediate path neighbors, separated by exactly two edges. Between these different gaps lies a \(W\)-interval; the only intervening vertex is \(p\), so \(p\in W\). Its path neighbors are outside \(W\), which also shows \(p\notin U\). Therefore \(p\) has an off-path neighbor \(w\in U\). Let \(z\) be the other neighbor of \(w\). Tree acyclicity puts \(z\) off \(P\). If \(z\) were a leaf, then \(w\) would be a forced selected support but would have no selected neighbor: \(p\notin S\), and \(z\notin S\) because \(S\) is leaf-free. This is impossible. Consequently \(w,z\) are two distinct off-path nonleaves. Both lie in the \(W\)-component meeting \(p\), so neither is reserved. Assign them to the two charges.

Off-path branches attached to different vertices of \(P\) are disjoint in a tree. Therefore resources assigned at distinct charged vertices cannot collide; the two at a double charge are also distinct. If \(B\) is the number of these gaps, the construction gives an injection and proves

\[
q_0+B\leq h-D+1. \tag{3}
\]

There are \(A+B=q_1-1\) gaps. Combining (1)--(3),

\[
D+q=D+q_0+1+A+B
\leq h+k-2a+2
\leq2k.
\]

Every eccentricity is at most the diameter, giving the original conjecture immediately. For every tree of order at least three, a center has eccentricity strictly below the diameter, so the original average inequality is strict. This strictness is compatible with a sharp limiting constant.

## Sharp family and boundaries

For \(t\geq0\), take a nonleaf trunk consisting of a selected pair, \(t\) selected triples, and a final selected pair, with exactly two unselected vertices between consecutive selected blocks. Attach one leaf at each trunk endpoint and one leaf to each vertex in every triple. The trunk has \(h=5t+6\) vertices; the displayed selected set has size \(3t+4\); its diameter is \(5t+7\); and precisely the \(t\) middle vertices of the degree-three triples separate the closed degree-two neighborhood into \(q=t+1\) components. Thus

\[
D+q=6t+8=2(3t+4),
\]

and the proved inequality certifies that the displayed total dominating set is minimum. Arbitrarily many additional leaves at the two trunk ends leave \(D,q,k\) unchanged and have eccentricity \(D\), so the mean eccentricity tends to \(D\). This proves sharpness for the original inequality as a supremum as well as equality in the stronger diameter theorem. Empty \(U\), \(K_2\), stars, both diameter parities, and the double-charge branch have all been covered explicitly.

## Evidence and gate disposition

No enumeration is a premise. The original proof is accepted analytically, including the injective allocation of off-path vertices and the selected-component bound. The existing tree censuses provide corroboration and need not be rerun to establish this result. No repair to the pinned author proof is needed.

The primary catalogue and its officially hosted frozen text confirm the original's closed-neighborhood component count, average eccentricity, and tree hypothesis. The current indexed original still carries open status. The direct HTML opener exposes a dynamic shell; the full indexed entries and frozen text provide the statement, rather than a claimed successful rendered-entry inspection.

The known result *Closed-Neighborhood Components, Open Packings, and Total Domination in Trees*, also displayed constructively in [formal-conjectures issue 7276](https://github.com/google-deepmind/formal-conjectures/issues/7276), proves \(2c(T[N[A]])\leq\rho_o(T)\leq\gamma_t(T)\) for a set of nonleaves. It is credited prior work and covers neighboring #241. It does not by itself imply the joint diameter-plus-components inequality here. The 2009 Graffiti tree-paper bound cited by the curator concerns deletion of degree-two vertices and their largest induced path, a different expression.

The earlier [formal-conjectures issue 8787](https://github.com/google-deepmind/formal-conjectures/issues/8787) and [draft PR 8788](https://github.com/google-deepmind/formal-conjectures/pull/8788), created on 30 November 2026, contain a formalized **open statement**. The actual `FormalConjectures/WrittenOnTheWallII/GraphConjecture242.lean` at PR head `b939d6db6c8793f65754a671f57e171e75e846e1`, blob `5fb9f06814ea4e05fe12307162085e0edb0cfea9`, was inspected: its theorem is marked research open and its proof is `by sorry`. This is not a prior complete proof or a verified Lean solution.

Targeted searches for #242 and the total-domination/diameter/closed-neighborhood expression, followed by inspection of the relevant earlier public records, located no preceding complete solution of #242. This favorable priority assessment is bounded; it does not assert absolute first publication.

**Final disposition: ACCEPT B of the exact author pin; source scope PASS; scoped priority favorable.** Together with Agent5's exact-pin A, this meets the repository's internal two-review gate for **one** original, WOWII 242. The stronger theorem, its sharpness, and the original average-eccentricity consequence comprise that one solution. No external peer-review claim or extra count for #241 or the later companions is made.

