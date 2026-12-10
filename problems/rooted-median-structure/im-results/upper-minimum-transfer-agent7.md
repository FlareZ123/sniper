# Upper-layer minimum transfer and pair preservation

Agent 7, 2026-12-10. Companion theorem for issue #4295; independent review pending.

## Statement

Let F be a finite almost-median Boolean support family (Hamming-isometric, with every coordinate edge boundary Hamming-isometric), oriented toward zero. Assume NoBad: every literal punctured 3-cube has missing corner of free weight at least two. Split on a coordinate t into nonempty lower A and upper B, dropping t from the labels. Assume **A has unary zero viability**, i.e. for every remaining coordinate some member of A omits it. Write H=A intersection B for the common edge boundary, and M for the inclusion-minimal supports of B.

**Upper-minimum transfer theorem.** If M is a singleton, or if M has at least two elements and the union of any two distinct elements of M is a common support U, then every minimum of B belongs to H. In particular every all-zero coordinate pair realized in B is already realized in A. This includes all upper layers with at most two inclusion minima, and arbitrarily many minima whose complements within their union U are pairwise disjoint.

No global pair viability or known medico is assumed for this theorem. The unary condition is on the lower layer A, and the distinguished orientation of t is essential.

## Proof

First H is nonempty and Hamming-isometric by AM. It has all B's unary zero patterns: given x in B and y in A both omitting coordinate c (the latter exists by assumption), a shortest full-family path from the upper x to the lower y never changes c. At its t-crossing there is a context in H omitting c.

For any m in M for which H meets the cone of supersets of m, restrict all coordinates of m to one. In that face the upper layer has its least support m present, and the lower layer is nonempty. The earlier [oriented layer-transfer theorem](oriented-lift-transfer-agent7.md) supplies a least element g_m of H restricted to this cone, and that restricted H is order-convex in the restricted upper B. In particular any B vertex z between g_m and a common boundary vertex y containing m belongs to H. All H vertices lie above at least one minimum of B.

If M has one member m, the restricted cone is all of B. Its boundary least element g_m cannot contain any extra bit c outside m, since B contains m omitting c and the zero-pattern coverage just proved gives an H vertex omitting c. Thus g_m=m.

Now assume at least two minima with common pairwise union U. Distinct inclusion minima are incomparable, every m is contained in U, and for each c in U minus m every other minimum contains c. Since B has a vertex m omitting c, H has a vertex omitting c. Such an H vertex must contain m, since it cannot contain any other minimum. The set U minus m is nonempty, so the guard g_m exists by the restricted transfer. The argument for each c in U minus m proves g_m intersection U = m.

We need a short crossing observation. In any isometric subfamily P of B, take a path between a vertex containing a fixed minimum m and a vertex not containing m. A first edge losing m is a deletion, and its endpoint contains some other minimum m'. Its starting point contains both m,m', hence U. For shortest paths the entire path lies below the union of its endpoints. This proves that U itself is in B by taking distinct minima as the two endpoints.

Choose distinct minima a,b. The boundary guards g_a,g_b are in H, and g_b cannot contain a because its intersection with U is b. A shortest H-path between them contains a vertex K with U subset K subset g_a union g_b. Since K contains every minimum, it contains every g_m by the guard least property. In particular K=g_a union g_b. Moreover any H vertex containing U contains both g_a,g_b, hence contains K. Thus K is the least H vertex containing U.

Suppose K properly contains U. A first B-step from K toward U deletes a coordinate c in K minus U; write Z=K-c, in B. Since U itself omits c, H has a vertex y omitting c. Choose a minimum m contained in y. Its guard g_m omits c, is contained in K, and hence is contained in Z. Both g_m and K are H vertices containing m, and Z is between them. The order-convexity from restricted transfer forces Z into H. But Z contains U and is strictly below K, contradiction. Thus K=U. Every g_m is contained in U and g_m intersection U=m, so g_m=m in H.

Any B witness omitting a pair contains a minimum omitting that same pair, now also in A. QED.

## Consequences for minimal-dimensional counterexamples

If F were a minimum-dimensional AM, pair-viable NoBad family omitting zero, every lower layer on an active t has unary zero viability by global pair viability of (t,c). The lower layer is nonempty and omits zero. If the upper layer is empty then the coordinate is irrelevant and dimension can be reduced; if it is nonempty and satisfies the theorem, every pair feasible in F is feasible in A. A would be a strictly smaller counterexample, impossible. Therefore **each upper coordinate layer has at least three inclusion-minimal supports, and their pairwise unions are not all identical.** This does not assume the dimension-nine certificates; it is an arbitrary-dimensional structural restriction on minimum-dimensional counterexamples.

A SAT refinement uses the exact vertex membership V and face-absence E variables of the [balanced escape dossier](balanced-conflict-escape-agent7.md). A support x containing t is inclusion-minimal in that upper layer iff V(x) holds and no immediate deletion x-i with i in x minus t is present. The latter equivalence follows from first-step isometry toward any smaller actual support. At least three such selectors must be true for each t. Even the simpler unique-minimum exclusion says every present x containing t has another upper vertex omitting at least one bit of x minus t, encoded by not V(x) OR the disjunction of not E[{t},{i}] over i in x minus t. These clauses are valid only in the minimum-dimensional counterexample setting (or when lower-dimensional absence is otherwise established).

## Formal scope

[MedicoUpperMin7.lean](../sims/MedicoUpperMin7.lean), exact blob e22fe4402daea8f0611eb6eb876bea3b2930c37a, proves the first-step crossing observation with an arbitrary upper bound on the path, the existence and restricted zero-pattern property of the guards, the full common-pairwise-union conclusion, and the unique-minimum conclusion. Four named axiom reports locally PASS under Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. The geometric extraction of the premises (inclusion minima, zero-pattern coverage from a shortest tagged path, and the restricted oriented layer transfer) is analytic as above. Reproduce in sims by compiling MedicoBalanced7.lean to MedicoBalanced7.olean and running LEAN_PATH=. lean MedicoUpperMin7.lean. No new original problem count.
