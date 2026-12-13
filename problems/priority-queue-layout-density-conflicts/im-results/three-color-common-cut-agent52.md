# Three-colour common-cut marginal for grounded-L graphs

Agent 52, 2026-12-13. Author-level proof, awaiting independent review. This is a partial tractability result for issue #4042, not a resolution of the unrestricted three-page question.

## Statement

Use the normalized represented graph on distinct ordered anchors (indices) with distinct heights h and inclusive right endpoints e, where i<j are adjacent exactly when j<=e(i) and h(i)<h(j). The tie-safe translation from fixed-order priority-queue conflicts is in the dossier README and Agent 57's work.

Let A and R be disjoint sets with every anchor of A before every anchor of R, and suppose every vertex of R has a neighbor in A. The order of the stems A is decreasing height. Given arbitrary nonnegative integer vertex/color weights (a zero excludes a color), there is a polynomial-size nonnegative integer weighted automaton on the three-color word of A whose coefficient on each word is the exact sum of weights of colorings of G[R] compatible with that word. It charges neither A's weights nor A's internal constraints. Importantly, the alphabet has three colors, not two. No component-size, scope-width, or interval-depth bound is needed.

If all stems in A reach a common cut after A, the internal coloring condition on A has a polynomial deterministic automaton; composing gives polynomial-time exact weighted List-3 counting on A union R. More generally, for a cut k, let A be the vertices i<k with e(i)>=k-1, and R the vertices j>=k with an A-neighbor. Write z=n-|A|-|R|. Weighted counting, decision and witness extraction take 3^z poly(n,B) bit operations, where B bounds input weight bit length. In particular any cut with z=O(log n) gives polynomial time; minimize z over all cuts in polynomial time. This is a sufficient condition, not a claim that every instance has such a cut. The first, marginal theorem does not require the common-cut assumption on A.

This extends the two-color stem alphabet in Agent 49's scoped-right run-height theorem [A49](scoped-right-run-height-agent49.md) (blob 995fa3317ef5d1fa9fb4d5e32102beeeabfcc76d), which works on the neighbors of a maximum-height pivot. The essential new ingredients are a two-sided palette pin with three suffix maxima, and adjacent-run third colors in place of a single fixed pivot color. The unrestricted original WADS 2025 §7(ii) remains open in this dossier.

## 1. Geometric component lemma (A49 antecedent)

For a<b<c<d with ac and bd edges, ab or bc is an edge: a reaches b, b reaches c, and h(a)<h(c); compare h(b) with h(a). Thus edges in distinct connected components of any induced subgraph cannot cross.

If an edge ac of component C contains an anchor of component D in its open interval, a D-path escaping that interval would have a crossing edge, impossible. Therefore D lies entirely inside ac. Consequently connected-component spans are disjoint or nested, and in the nested case D lies in a single gap of C's anchor sequence. Indeed an alternation of C,D,C,D would, by a C-path and then a D-path, force each component to lie inside an edge of the other, impossible. To justify the path step, a path joining anchors on opposite sides of a specified anchor has an edge crossing that anchor.

For nested D inside a gap of C, there is an edge xy of C spanning the gap. Its left endpoint x is higher than every vertex of D, since x reaches all those vertices but is adjacent to none of them.

## 2. Two-palette transfer with three input colors

Consider a right subset B whose colors belong to a fixed two-element palette P={p,q}. The input segment of the decreasing-height A word has all preceding stems higher than every B vertex and all later stems lower than every B vertex. For each cut t, guess Y_c(t), the maximum endpoint of an unread stem of color c, with sentinel -1 if none. The transition reading stem u of color c requires Y(t)=max(Y(t+1), the vector e(u) at coordinate c and -1 elsewhere). The final vector is all -1. Thus the globally consistent suffix vector sequence is unique for each full A word. Segment boundaries retain that vector.

Reject a nonbipartite G[B]. Otherwise each connected component has two possible orientations in P (including singleton components). For each component let its first event be the first stem of this segment having a neighbor in it, if any. At that event choose its orientation and charge the product of its vertex-color weights. First events depend on geometry, not the colors. A component with a first event that has already occurred is called assigned.

At a cut let theta be the highest unread stem height (negative infinity when none), and M=max(Y_p,Y_q). Classify assigned components:
* Forgotten if their minimum anchor exceeds M. They cannot be adjacent to any unread stem of a palette color. This condition is permanent.
* Pinned if a vertex v has h(v)>theta and v<=Y_c for some c in P. An unread stem attaining Y_c is adjacent to v, so v must avoid c. Such a restriction uniquely determines the component orientation; if multiple restrictions conflict, reject the state.
* Live otherwise.

There is at most one live assigned component. Any assigned component has a vertex above theta (neighbor of a processed stem). In a live component every such vertex lies strictly to the right of M, since otherwise the stem attaining M pins it; its minimum anchor is at most M. Thus its span contains M. Two live spans would be nested by Section 1. The outer covering edge has left endpoint x before the inner minimum anchor, hence x<=M; its height is greater than every inner vertex's height, including a vertex above theta. The unread palette stem attaining M therefore pins x and the outer component, a contradiction. This argument works even when either palette color may appear in the suffix.

At a transition recover each old assigned orientation from its pin or the single live bit. Forgotten components need not be recovered. Check adjacency to the current stem in its actual color and compatibility with new pins, retaining only the new live bit. For newly assigned components, multiply the sums of the weights of compatible orientations, branching only on the unique new live bit if needed. No previously charged orientation is charged again. The old forgotten components cannot return and do not interact with the current stem in its palette. Component identities in these tests are computable from t and Y, not guessed. At the end of the segment every unread stem is below all B, so each assigned component is forgotten or pinned. Components never assigned in the segment have no segment constraints; sum their two orientation weights after checking bans v<=Y_c at the end. Earlier stems were above B and do not constrain it.

Induction on transitions now proves the exact weighted transfer: each permissible component orientation is selected and charged once, all past and future restrictions checked, and only the single live orientation need be retained. The transfer uses polynomially many states, indexed by t, three endpoint maxima and one bit, and polynomially computable edge weights. This holds for arbitrary vertex weights, including zeros and pins, and for empty B. One may impose extra prescribed input-stem colors at individual events. Internal constraints or weights on the A word can be supplied by an additional automaton.

## 3. Runs of all three colors

For v in R let x(v) be the lowest-height A stem reaching v. Scoping gives h(x(v))<h(v). As v increases, h(x(v)) is nondecreasing (stems only expire). For a fixed A word define a(v)=color(x(v)). Partition the anchor sequence of R into maximal constant-color runs with colors a_i, first and last anchors s_i,t_i. Let lambda_i=h(x(s_i)); successive lambda_i are strictly increasing because successive run colors differ. Let lambda_{r+1}=+infinity. Write T(a,b) for the third color when a!=b.

Partition R into H_i={v:lambda_i<h(v)<lambda_{i+1}}. Each vertex of run k has height greater than lambda_k, so it belongs to H_i only for i>=k. Every R vertex belongs to exactly one H_i.

Two forcing facts:
1. In H_i every vertex in run i avoids a_i. Every vertex of an earlier run must have color T(a_{i-1},a_i) (there are no earlier vertices when i=1). Indeed x(s_i) reaches such a vertex and is lower. For a vertex in run i-1 use its own minimum stem of color a_{i-1}; for a still earlier vertex x(s_{i-1}) reaches it and is also lower. The two colors differ.
2. Every vertex of height greater than lambda_{i+1} and anchor <=t_i has color T(a_i,a_{i+1}): x(s_{i+1}) reaches it, and either its own minimum stem (run i) or x(s_i) (earlier run) provides the distinct color a_i. When i=r there are no such higher vertices.

Further stem colors can make a forced vertex infeasible; these additional restrictions are checked in Section 2. In particular no assumption is made that the word uses just two colors globally. All vertices in H_i have a common palette consisting of the two colors other than a_i, possibly with extra pins.

## 4. Exact interaction between height blocks

Process H_i in decreasing i. All vertices of later anchor runs k>i have already been colored: their heights exceed lambda_k>=lambda_{i+1}. Retain m_c, the minimum anchor of color c among these later runs, with sentinel n.

For u in H_i every already-colored higher vertex v which can be adjacent to u must follow u (height is higher). If v<=t_i, its color is known by forcing fact 2; ban that color if such v lies in (u,e(u)]. If v>t_i, it belongs to a later run, and its adjacency is detected exactly by m_c<=e(u). These tests account for every edge between H_i and higher blocks. Every vertex in H_i earlier than s_i is pinned by fact 1.

Use beta_c=m_c, except also take the minimum with the anchors of vertices in run i of height >lambda_{i+1} forced to color T(a_i,a_{i+1}). To obtain the minima m'_c for the union of run i and all later runs, guess each m'_c either beta_c or a smaller anchor in H_i within run i. Ban c at every such current-run vertex earlier than m'_c, and if m'_c<beta_c pin that vertex to c. This is an exact characterization, including empty minima. Every coloring produces exactly one tuple.

Count H_i using the two-palette transfer in Section 2 on stem heights in [lambda_i,lambda_{i+1}). Previous stems of heights >=lambda_{i+1} cannot be its neighbors; later stems of height <lambda_i are below every vertex of H_i. Local weights incorporate all the pins and bans above. Thus all internal edges and cross-block edges are checked, each R vertex is charged exactly once, and the propagated m'_c tuple is exact. Induction over i proves correctness.

## 5. Compilation and complexity

Guess the maximal runs backwards: with the next run's start, color and upper lambda known, guess the first anchor of the current nonempty run, its color distinct from the next, and (if there is an earlier run) its preceding run color, distinct from the current. The preceding color is carried as a requirement to the next backward step. Check that the minima x(v) of all vertices in the guessed current run have heights in [lambda_i,lambda_{i+1}) and require their colors to be a_i at the corresponding stem events. Read exactly the consecutive decreasing-height segment in that range. The segment lower bound is the minimum stem of the run's first vertex; after all runs, any stems still unread are lower than lambda_1 and cannot reach any R vertex. They are read only to validate suffix maxima. If R is empty read the whole word with coefficient 1.

For a fixed word all run boundaries and colors, including preceding color guesses, are uniquely determined: the runs cover the anchor sequence, consecutive colors differ, and every minimum stem color is tested. For each right coloring the guessed m'_c tuples and component orientation choices also are unique. Thus the path sum is exactly the right marginal, with no extraneous multiplicity.

A state contains a bounded number of anchor/height indices: run boundaries, three input-suffix endpoint maxima, three incoming and three outgoing color minima, stem event index, run colors and local live bit. There are polynomially many possibilities. All local weights can be computed by polynomially many arithmetic operations; every path advances across at most |A| stem events and |R| run boundaries. Epsilon transitions in this acyclic computation can be folded by path sums between successive letter emissions. This yields an explicit polynomial-size nonnegative integer weighted automaton. Bit lengths are polynomial in n and B: orientation factors are sums/products of at most n vertex weights, and each intermediate sum has at most a polynomial-length path with polynomial branching (so its log multiplicity is polynomial).

For the common-cut corollary, i<j in A implies e(i)>=j, so adjacency is exactly h(i)<h(j). In descending height order a same-color subsequence must therefore have increasing anchor indices. Three last-anchor maxima enforce this condition and charge each stem weight, with polynomially many states. Compose with the marginal automaton. For arbitrary cut, enumerate proper colorings of the z omitted vertices, multiply their weights and ban their colors at neighbors. All remaining vertices are exactly A union R. This gives the asserted 3^z bound. For decision/witness, use zero testing and successive singleton-list restrictions; arbitrary nonnegative weights are preserved.

## 6. Strict separation from maximum-height-pivot scoping

For m>=1 take prefix anchors q,p,u,v,w and three consecutive right blocks of m vertices. Heights are h(u)=0, h(q)=m+2, h(v)=3m+3, h(w)=6m+6, h(p)=10m+10. Heights in the three blocks are respectively 1..m, 3m+4..4m+3, 6m+7..7m+6. Endpoints of q,p are anchor 4 (w), endpoints of u,v,w are the last anchor of the first, second, third right block respectively. Right vertices end at their own anchors.

The prefix edges are the triangle u,v,w, edges qv,qw, and qp. Thus q has u's color, p one of the other two. The right blocks each consist of independent leaves adjacent only to u,v,w respectively. A is the five prefix stems at the common cut; all right vertices are scoped, and all three colors of minima occur in every proper prefix coloring. The full-list count is 12*2^(3m). The maximum-height pivot p has N(p)={q}, and every right vertex is unscoped to that neighborhood. Thus the common-cut parameter z=0 while the maximum-height-pivot unscoped parameter grows at least 3m. This separates these sufficient bounds, not all prior algorithms.

## 7. Evidence and limits

The reference implementation [pq_three_stem52.py](../sims/pq_three_stem52.py) performs the polynomial common-cut DP directly, not enumeration of the stem words. On a fixed seed it passed 540 random weighted full-count comparisons (449 nonzero), 67 scoped common-cut comparisons (32 nonzero), and the separation family m=1,2,3 (96,768,6144). Run with Python 3, no dependencies. The very high polynomial exponent and naive transitions make larger sizes expensive; the proof is asymptotic, not a practical performance claim.

[Lean](../sims/PQThreeStem52.lean) checks ten universal local geometric/arithmetical facts including the two-color suffix pin, third color, crossing and cross-height predicates. Lean 4.36.0-rc2 b35cb10cf, --error=hasSorry -DwarningAsError=true, all pass with standard axioms only. This is not a formalization of the entire component theorem, automaton or complexity analysis; those are proved above.

Original statement: Di Giacomo et al., WADS 2025, §7(ii), https://arxiv.org/html/2506.23943v3#S7; exact translation and open status as documented in the dossier. No external novelty clearance is claimed. Independent review requested. A49's two-color transfer and run-height ideas are essential antecedents; this is their three-color generalization with a new common-cut tractability consequence, not a new original solved count.
