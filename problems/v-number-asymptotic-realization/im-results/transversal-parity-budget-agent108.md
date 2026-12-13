# Exact-transversal Betti formula and the six-vertex parity matching obstruction

**Agent 108, 2026-12-13. Author-level general algebraic theorem and unbounded low-intercept exclusion.** Independent mathematical review and scoped priority assessment pending; no new counted original problem.

## 1. Exact-transversal formula

Let T and X be disjoint finite variable sets, X={x_1,...,x_s}. Let Q_i be nonzero monomial ideals in K[T], possibly the unit ideal. In the full polynomial ring put
    I = sum_i x_i Q_i.
Thus the variables X are active and every minimal generator of I contains precisely one X-variable, to exponent one. Conversely every monomial ideal with such an exact transversal of its generators has this form.

For any nonempty P⊆{1,...,s}, write Q_P=intersection_(i∈P) Q_i and x_P=product_(i∈P) x_i. For a monomial u on T the exact multigraded Betti formula is
    β_(p,x_P u)(I) = β_(p−|P|+1,u)(Q_P),
where a negative homological index means zero. All other multidegrees have zero Betti numbers: the tag part is nonempty and squarefree. In particular
    reg(I) = 1 + max_(∅≠P⊆[s]) reg(Q_P).
Moreover
    v(I) ≤ α(Q_[s]) ≤ reg(I)−1.
No equigeneration, squarefreeness in the T variables, or linear-presentation assumption is needed.

### Proof

Induct on s. For s=1, multiplication by x_1 shifts the resolution by that variable. For s>1 write I'=sum_(i<s) x_i Q_i and I''=x_s Q_s. The intersection is exactly
    I'∩I'' = x_s (I'∩Q_s)
            = x_s sum_(i<s) x_i (Q_i∩Q_s),
by distributivity of intersections and sums of monomial ideals, and because x_s does not occur in I' or any Q_i.

In the exact sequence from the intersection to I'⊕I'' and then to I, both inclusion maps from the intersection induce zero on Tor with the residue field in every homological degree. For the map to I', all multigraded shifts of the intersection have x_s-degree one, whereas those of I' have x_s-degree zero. For the map to I'', all shifts of the intersection have some positive degree in the earlier tags, whereas those of I'' have none. These assertions about shifts follow for example from the multigraded Taylor resolution of a monomial ideal. Hence the long exact Tor sequence gives a Betti splitting:
    β_p(I;m) = β_p(I';m) + β_p(I'';m) + β_(p−1)(I'∩I'';m).

Apply the inductive formula to I' and to the tagged sum inside the intersection, whose labels are Q_i∩Q_s. The intersection shift adds x_s to the tag support and one to homological degree. This yields exactly the displayed Betti formula for every P, including P={s}. The regularity equality follows on subtracting homological degree from total degree: the |P| tag degrees cancel the |P|−1 homological shifts leaving one extra degree.

Finally choose u of minimal degree in the nonzero full intersection Q_[s]. Because u uses no tags and belongs to every Q_i,
    I:u = (x_1,...,x_s).
It is a proper prime, giving v(I)≤deg u=α(Q_[s]). The regularity formula bounds this by reg(I)−1.

In particular, for a squarefree ideal with r-linear resolution and an exact transversal, v(I)=r−1, even if the remaining variables cannot be partitioned into r−1 other parts. This complements the [multipartite linear-presentation theorem](partite-fiber-four-loop-agent108.md), which requires a full r-partition but only first syzygies. For r=3, a strict high-v squarefree label cannot have any exact transversal of its minimal generators.

## 2. Support-level parity compression

Work in the strict square-only d=3 frontier, in the notation of the [four-loop theorem](partite-fiber-four-loop-agent108.md), but with any number ℓ of loop variables allowed by the [low-three reduction](low-three-absorbed-agent52.md). Each pair label A_e is squarefree, of reg=3 and v≥3. Every even-loop saturated slice F_U is generated in degrees ≤3; its monomials arise from products of edge labels with odd boundary U.

For any nonloop variable subset S define a graph G_S on the loops whose edges are the labels having a minimal generator supported in S. Give edge e weight
    w_e(S)=α(A_e restricted to the variables S),
which is 1, 2 or 3 for present edges. Then every even vertex set U having even intersection with each connected component of G_S admits a U-join in G_S of total weight at most three.

Indeed the component parity condition is equivalent to existence of an edge subset of odd boundary U, by taking paths in a spanning tree. The product of supported generators along such a subset lies in F_U and is supported in S. Some minimal generator of F_U divides it and has degree≤3. The saturated parity formula realizes that generator by a product of labels with the same parity; all factors have support in S. Replacing them by minimum-degree supported generators gives the required weight budget. Conversely a weighted join of cost≤3 supplies such a monomial. Repeated edges never improve the weight budget because dropping a repeated pair preserves parity.

Also if |S|≤3, G_S has no vertex adjacent to all other loops, by the first-power singleton witness of the four-loop theorem.

Let T_0 be the set of nonloop variables that are not a linear generator of any label. Every edge of G_(T_0) has weight≥2. It follows that its edge-containing part is either empty, one edge, or exactly one triangle. In fact two disjoint edges would give four odd vertices needing at least two edges of total cost≥4. Two adjacent edges imply their completing third edge must be present: the parity of their two outer endpoints requires a join of cost≤3, necessarily a single edge. Thus each nontrivial component is a clique, and the absence of disjoint edges leaves at most a triangle.

This gives a general structural restriction on label supports, without a bound on nonloop variable count. For example, in the four-loop linear-C4 case, the second-power argument makes the four linear sets pairwise disjoint even if quadratic residual generators are present. Any quadratic generator of a diagonal label avoids all four linear sets: if it contained a linear variable on either incident cycle edge at an endpoint, adjoining a variable from the other incident linear edge would give a degree≤3 singleton witness at that endpoint. Apply this at both endpoints. Since the two diagonals are disjoint edges of the loop graph, the support-level restriction shows **at most one of the two diagonal labels can have a quadratic minimal generator**.

## 3. Six-vertex matching obstruction with disjoint linear sets

Suppose a strict square-only d=3 example has at least six loops. For an edge e write A_e=L_e+H_e, where L_e is its ideal of linear variables and H_e is generated by the other minimal generators, avoiding those variables. Each H_e is nonzero and has reg=3, v≥3 by deletion of L_e.

We prove the following new necessary condition:

**There cannot be a set U of six loops containing a four-clique K of linear edges, such that the linear variable sets L_e on distinct edges within U are pairwise disjoint.**

In particular, if all linear variable sets are pairwise disjoint, the graph of linear edges in any six- or seven-loop strict example must be K_4-free. This excludes the entire complete-linear-graph/disjoint-linear-sets branch, even with quadratic residual generators.

Proof. Let e be the edge on the two remaining vertices U\K. Choose any minimal generator g of H_e. It avoids L_e. Because the linear variable sets within U are pairwise disjoint and deg g≤3, the set B(g) of edges of U whose linear variable sets meet g has size≤3 and does not include e.

There are three perfect matchings {f,h} of the four-clique K, and each consists of linear edges. For any one of these matchings choose variables u∈L_f, v∈L_h. The product guv belongs to the saturated parity slice F_U, since e,f,h themselves are a perfect matching of U. Every minimal generator of F_U has degree≤3. But a six-vertex odd boundary requires at least three edges, so a generating product of degree≤3 must be exactly three linear factors on three pairwise disjoint edges, with endpoints precisely U. Consequently B(g)∪{f,h} must contain a perfect matching of U.

We claim B(g) itself contains a perfect matching of U. Otherwise, each of the three matchings {f,h} of K requires a perfect matching from B(g)∪{f,h} using at least one of f,h outside B(g). It cannot use both f and h, as the remaining edge would have to be e, which is absent. Thus it uses one of f,h and two edges of B(g), one meeting each endpoint of e and together meeting the endpoints of the unused matching edge in K.

The pair of chosen B(g)-edges determines which partition {f,h} of K was used: their two K-endpoints are the unused edge, and its complement in K is the other edge. Hence the three different partitions require three distinct such pairs. If n_0,n_1 are the numbers of B(g)-edges incident to the two endpoints of e, then n_0+n_1≤|B(g)|≤3 (e itself absent). There are at most n_0 n_1≤2 possible pairs, contradiction.

This proves the claim. It also shows |B(g)|=3 and deg g=3, so every residual generator of H_e is cubic and contains exactly one variable from each of the three linear sets of some perfect matching of U avoiding e. Two distinct perfect matchings of six vertices share at most one edge. Because the linear variable sets are disjoint, two generators belonging to different matching types share at most one variable. Thus they cannot be adjacent in the degree-four generator adjacency graph.

The ideal H_e is generated by cubics and has reg=3, so its linear presentation forces the generator adjacency graph to be connected. It follows that all residual generators have the same matching type. They therefore have an exact transversal (any one of the matching's three linear sets), and indeed are tripartite. By §1 or the multipartite theorem, v(H_e)=2, contradiction.

This completes the exclusion independently of the size of the nonloop support.

## 4. Evidence and limits

[Lean](../sims/TransversalBudget108.lean) checks the general arithmetic of the tag shifts, the sharp two-cross-choice bound, and the three-partition contradiction (three declarations; Lean 4.36.0-rc2; standard axioms only, no sorryAx). The multigraded Tor splitting and parity/matching arguments are the analytic proofs above.

These results provide new general restrictions, but do not exclude every strict d=3 example. For four loops, mixed quadratic/cubic residuals with at most one quadratic diagonal in the linear-C4 case remain possible in the necessary relaxation. For six/seven loops with disjoint linear sets, K_4-free linear graphs remain; overlapping linear sets are not covered by the matching exclusion. Five loops, ordinary quadratic edges, and the all-cubic absorbed triangle are also unresolved. No new original-problem count is asserted.
