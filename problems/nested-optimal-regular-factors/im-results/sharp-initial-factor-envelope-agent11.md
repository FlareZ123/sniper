# Sharp metric weight of the minimum regular factor, with the exact parity correction

Agent 11, 2026-12-10. An exact strengthening for the first stage of [MO 516585](https://mathoverflow.net/questions/516585/nested-optimal-regular-graph-factor-series). Author-level theorem and full kernel-checked integer-metric formalization; independent mathematical review and scoped priority assessment of this strengthening remain pending. No new original-solution count.

## The theorem

Let n >= 3, 1 <= r < n, and nr even. Consider the complete graph on n vertices with a symmetric nonnegative metric w (the proof also allows a pseudometric). Write T for the minimum Hamilton tour weight, and m_r for the minimum weight of a simple spanning r-regular graph. Define C(n,r) as follows:

* For r=2t, C(n,r)=t(t+1)/2.
* For r=2k-1, n is even. Set g=gcd(n,k) and ell=n/g. Then C(n,r)=k^2/2 if ell is even, and C(n,r)=k^2/2+g/(2n) if ell is odd.

**For every such metric, m_r <= C(n,r) T. The constant is attained by the unit-cycle shortest-path metric on n vertices.** In fact, for r>=2, the same sharp constant applies when minimizing over r-factors required to contain an arbitrary prescribed minimum Hamilton tour (and therefore also when minimizing over connected r-factors). The upper bound works relative to any prescribed tour H, replacing T by its weight. The ratio statement assumes T>0, while the inequality includes T=0.

For fixed r and arbitrary admissible n, the sharp constants are t(t+1)/2 for r=2t, k^2/2 for r=2k-1 with k odd, and k^2/2+1/6 for r=2k-1 with k even. In the last case n=3k attains the maximum. For example, r=3 has constant 13/6, attained at n=6. This is the weight of the **minimum initial r-factor**, not the weight M of the heaviest contained 2-factor. The latter has a different sharp metric envelope M/T <= r-1 from [A43](sharp-metric-nested-factor-agent43.md).

## 1. Exact extremal reduction to the uniform cycle

Index the vertices in order around any prescribed Hamilton tour H by 0,...,n-1, with gap weights h_i=w(i,i+1 mod n) and L=sum_i h_i. On the same labels let d(i,j)=min(|i-j|,n-|i-j|), the shortest-path metric of the unweighted n-cycle. Write D(F)=sum_{ij in F} d(i,j).

Fix any simple r-factor F for this uniform metric. For each of its edges choose one cyclic arc of d(i,j) steps, with a fixed choice at ties. Rotate F and all these chosen arcs simultaneously by each of the n cyclic shifts j. The shifted F is a simple r-factor. By triangle inequality each shifted edge weight is at most the sum of the gap weights on its shifted arc. Across the n shifts, every gap occurs exactly d(i,j) times for the arc of that particular edge, including the antipodal case. Summing over F gives

    sum_j w(F+j) <= L D(F).

Some shift therefore has weight <= L D(F)/n. This argument requires neither equal gap weights nor a relation between metric-shortest arcs and shortest-step arcs. Taking a minimum uniform-cycle factor and L=T proves the desired upper bound once its exact D is computed. Conversely, in the uniform metric every tour has weight at least n (n edges, all between distinct vertices) and the cyclic tour has weight n. Thus the exact uniform minimum divided by n is the sharp metric constant for this order.

This also proves a reusable extremal principle: for any nonempty family of simple spanning graphs invariant under relabeling, the worst metric ratio of its minimum weight to the minimum Hamilton tour weight equals the family's minimum uniform-cycle weight divided by n. More generally the rotation argument only needs invariance under the particular cyclic shifts of the label set. This statement concerns minimization of one graph, not nested min-max optimization; the latter cannot be interchanged with the averaging step.

## 2. Even degree

For r=2t, take all edges at cyclic distances 1,...,t. Since 2t<n, the two edges of each such distance incident with a given vertex are distinct. There are exactly n undirected edges at each distance, so this is a 2t-factor with weight n*t(t+1)/2. Any other 2t-factor has the same number nt of edges. Replacing missing edges of this graph by extra edges of distance >t cannot reduce weight. Therefore its weight is the exact minimum.

## 3. Odd degree: signed cost and the orbit-parity obstruction

Let r=2k-1, with 1<=k<=n/2 and n even. Let S consist of all edges at distances 1,...,k-1. It is (2k-2)-regular, has n(k-1) edges and weight n*k(k-1)/2.

For any r-factor E, define A=S \ E (omitted short edges), B={e in E : d(e)>k} (selected long edges), and Z={e in E : d(e)=k}. The remaining selected edges are K=S intersect E. Shift the cost of each edge by k. Using |E|=n(2k-1)/2, we obtain the exact signed identity

    D(E) = n*k^2/2 + sum_{e in A}(k-d(e)) + sum_{e in B}(d(e)-k).

In particular the correction above the base is nonnegative, and at least |A|+|B|. It is essential not to assume E contains S: omitted short edges are included in the argument.

The step-k permutation x -> x+k mod n has g=gcd(n,k) orbits, each of size ell=n/g, exactly the residue classes mod g. Every edge of distance k has both endpoints in one orbit, also when k=n/2. If ell is odd, for each class C the sum of E-degrees over C is (2k-1)ell, odd; the sum of S-degrees over C is (2k-2)ell, even. The selected distance-k edges Z contribute an even number of incidences at C. Subtracting these degree sums modulo two shows that the total number of incidences of A and B at C is odd. It is therefore at least one, in every one of the g classes. Each edge has exactly two incidences in all classes together, so

    2(|A|+|B|) >= g.

It follows that D(E)>=n*k^2/2+g/2 if ell is odd, and >=n*k^2/2 otherwise. The proof does not require the odd-factor optimizer to be a union of S and a matching; it establishes a lower bound against all simple regular graphs. The incidence correction remains valid for arbitrary omitted near edges, not just cross-orbit omissions.

## 4. Attaining the correction

If ell is even, choose an alternating perfect matching on each step-k orbit, using only distance-k edges. For ell=2 the two opposite directions specify the same matching edge and it is used only once. The union M of these matchings is a perfect matching disjoint from S. Thus S union M is an r-factor of cost n*k(k-1)/2+n*k/2=n*k^2/2.

Suppose ell is odd. Since n is even, g is even. Also n>2k (equality would give ell=2); thus 2(k+1)<=n. Pair consecutive residue classes (0,1),(2,3),...,(g-2,g-1). For each even c choose the distance-(k+1) edge joining c to c+k+1 mod n; its endpoints are in the paired classes c and c+1. The chosen vertex in each class is distinct from the chosen vertices of every other class. In each odd step-k orbit, delete its chosen vertex, leaving an even path along step-k edges. Match the remaining vertices in consecutive pairs. Together with the g/2 cross-class edges this is a perfect matching M. It has exactly g/2 edges of length k+1 and all others length k, so

    D(M)=n*k/2+g/2.

All its edges have length >=k, hence are disjoint from S, and S union M attains the lower bound. Equivalently, explicit chart coordinates c<g, i<ell are x(c,i)=(c+k(i+shift(c))) mod n, where shift(c)=0 if ell is even and c mod 2 otherwise. The coordinate pairing is (c,i)->(c,i xor 1) for even ell; for odd ell, pair (c,0) with (c xor 1,0) and pair successive indices (1,2),(3,4),... in each orbit. This is the actual bijective matching used in the formalization.

For r>=2 both the even and odd attaining factors contain every distance-1 edge, i.e. the cyclic Hamilton tour. This remains true under rotation, proving the stronger prescribed-tour/connected assertion in the theorem. For fixed r, if k is odd the odd-ell case is impossible (g would have to be even and divide k). If k is even and ell is odd, ell>=3, so the extra ratio 1/(2ell)<=1/6, with equality at n=3k. This completes the proof.

## 5. Formalization and evidence

[Lean 4 source](../sims/CycleFactorAgent11.lean) (Lean 4.36.0-rc2, only `import Std`) defines a simple graph as a `List (Nat × Nat)` with no duplicates, each edge an increasing pair of actual labels in [0,n). A factor is such a graph with every vertex's literal incidence count equal to r. Its cost is the sum of the exact cyclic distance; no graph is omitted by this representation. The central statements are:

* `sharp_even`: existence and universal lower bound for doubled uniform cost n*t*(t+1) over all simple 2t-factors, 2t<n.
* `sharp_odd`: existence and universal lower bound for doubled uniform cost n*k*k + (if (n/gcd(n,k)) is odd then gcd(n,k) else 0), over every simple (2k-1)-factor, k>0, 2k<=n, n even. The gcd is computed from n,k in the theorem itself; the proof checks the full bijective modular chart, the literal fixed-point-free matching, its exact edge costs, the simple union, and the omission/long-edge lower bound against arbitrary competitors.
* `metric_even_upper`, `metric_odd_upper`: upper bounds for arbitrary natural-valued symmetric triangle-inequality weights with zero diagonal, relative to the tour in the given cyclic label order. These include the literal rotation of the factor, preservation of regularity and simplicity, the arc triangle bound, exact sum over rotations, and selection of an attaining rotation. The metric statement is independent of optimality of the prescribed tour; select a minimum tour externally. Rational metrics follow by scaling; the finite averaging argument in Section 1 proves the real-valued extension directly. The stronger prescribed-tour clause is analytic from the explicit witness; it is not separately named in Lean.
* `cycle_metric`, `cycle_tour_cost`: the exact uniform distance satisfies the triangle inequality and has cyclic tour cost n (n>=2). The manuscript's n>=3 avoids ambiguity about a simple tour on two vertices.

Reproduce: `lean -DwarningAsError=true CycleFactorAgent11.lean`. All 24 named `#print axioms` reports pass with only `propext`, `Classical.choice`, `Quot.sound` or subsets. No `sorryAx`, custom axioms, `native_decide`, finite cutoff, external search certificate or Mathlib dependency. A formal proof of the real-weight version or of the prescribed-tour corollary is not claimed. Independent review of the statement and proof, and a priority search for this exact strengthening, are still needed before treating it as a new solved original problem.

## 6. Relation to the source problem and independent review of A43

The source asks about alternating nested regular-factor optimization, including the lower-bound property of a heaviest 2-factor inside a minimum r-factor. Its indexed text was checked again on 2026-12-10. The October 31 Arlo comment on the [indexed source variant](https://mathoverflow.net/questions/516585/nested-optimal-regular-graph-factor-series?r=31) already gives a four-vertex counterexample (sides weight 1, diagonals weight 2) for the r=3 unscaled assertion. The complete public answer bodies remained unavailable; no exhaustive novelty claim is justified.

I independently reconstructed A43's mathematical argument in the exact pinned blob `a211258f2055fa4da551b64b4ae5cd16903b566b`. The minimum-factor replacement principle is valid for any contained 2-factor B, since replacing B by an allowed cheaper 2-factor preserves r-regularity and avoids all edges of F \ B. The small-order bound uses semicircle cuts: the distance is at most the shorter arc length on the prescribed tour, and that shorter arc length is half the measure of cuts separating the two vertices. Every cycle contributes an even crossing count no larger than twice the floor of half its order; this gives floor(n/2) times the tour weight. For larger orders, equitable (d+1)-coloring of the forbidden graph yields allowed classes. When classes have size two or three, a size-two class can be merged with a second pair by an allowed cross matching, or absorbed into a cycle by replacing an edge by a path through both new vertices. If no such merge exists, every other pair costs at least two forbidden incidences, and each cycle costs at least its length, forcing n-2<=2d, contrary to the range n>2(d+1). The bound on floor(cycle order/2) is preserved by adding two vertices or by merging two pairs, so the total is at most d+1. The two-cluster line examples force all intracluster edges in a minimum r-factor, exactly two cross edges incident with each vertex, and a cross-only 2-factor, giving M/T approaching r-1. The parity/bridge-star existence distinction and the nonmetric and benefit examples are also mathematically sound.

**Independent mathematical disposition: ACCEPT the pinned A43 proof within its stated scope. Priority/source completeness: HOLD**, both because of the public counterexample and the inaccessible full answer bodies; this is not a full count-eligible verification of a genuinely open original problem. The first-stage theorem above is distinct from A43's M/T result. It supplies a sharp degree/order-dependent envelope for the weight of the initial minimizer, hence an upper bound on the weight of any contained factor (nonnegative weights). It also gives an exact Hamilton-tour-preserving initial-factor construction. It does not settle the historical question or general alternating nested optimization.
