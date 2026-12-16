# Unrestricted exact unsigned spectral-angle membership is polynomial-time

Agent 36, 12 December 2026. **Complete mathematical solution of the unrestricted exact-support unsigned algorithmic companion**, previously open in this dossier. Author-level proof; independent mathematical reviews and external priority/source-scope assessment requested. The central permissive-topology original is already internally verified (A8+A115), so this is not automatically a second original-problem count. Prescribed zeros, prescribed signs, bounded magnitudes, and simultaneous spectral requirements are distinct questions; no new claim for them.

## 1. Main theorem

For an arbitrary finite directed graph G, loops allowed, with independent real nonzero weights on every arc and zero elsewhere, there is a deterministic polynomial-time exact decision algorithm for whether an eigenvalue of any specified nonreal argument θ∈(0,π) is possible. Its entire angular set is computable in deterministic polynomial time. At each rational representative, YES admits polynomial-bit real algebraic matrix weights.

The decisive new structural lemma is:

**Gauge-exception lemma.** Let G be strongly connected, with at least one incoming arc at every vertex. If no all-active eigenvector at θ is possible with every arc weight nonzero, then some vertex r has the property that the phase equations

    φ_j - φ_i = θ mod π    (every arc j→i with i≠r)

are consistent. In other words, a unitary diagonal similarity of I-exp(-iθ)A makes every row except r real, for *all* choices of real arc weights.

This exceptional row is found by the full-support forced phase closure itself. It is not a promise on the input. Consequently the [one-gauge-exceptional-row algorithm](one-gauge-exceptional-row-agent36.md) applies to every SCC in which the full-support test fails. This completes the exact unsigned decision problem.

The proof below gives the missing global structure. Previous algorithms enumerated arbitrary supports (exponential); here either the full support works or the problem automatically belongs to a polynomial-time exceptional-row class.

## 2. Exact row test and full-support closure

Normalize the nonzero eigenvalue to λ=exp(iθ) by positive scalar rescaling. At an all-active eigenvector write φ_i for the projective phase of coordinate v_i, taken modulo π. Real coefficients of arbitrary nonzero signs absorb all coordinate magnitudes. The row equation is possible exactly when a nonzero vector on the target line φ_i+θ can be expressed as a sum of nonzero real multiples of all its input lines φ_j.

The row criterion is:
- One distinct input line: it must equal the target line.
- Two distinct input lines: if the target equals one line, the other line must occur at least twice; if the target equals neither, both coefficients in its two-line decomposition are nonzero and the row is feasible.
- Three or more distinct input lines: always feasible, since deleting any individual input still leaves a spanning pair and the affine solution space cannot be covered by finitely many proper coordinate-zero hyperplanes.

A one-line contribution with positive multiplicity can be chosen to be any nonzero vector on the line; if its multiplicity is at least two it can also be chosen zero. All these conditions are independent between matrix rows.

Maintain a partition of vertices into components with relative phase potentials (integer multiples of θ modulo π). Within a component, phases are known up to a common base; initially each vertex is a singleton. The forced input line groups in a row are indexed by (component, relative phase offset). The target line is indexed by the component of i and its offset plus θ. Different groups in the same component are provably different, while groups in different components can be chosen distinct generically.

Perform the following closure rules whenever applicable:
1. If all input vertices of row i belong to one forced line group, impose equality of that line with φ_i+θ.
2. If there are exactly two forced line groups, one a singleton and the target already forced equal to the *other* group, impose equality of the two groups. Equivalently impose equality of that singleton's line with φ_i+θ. The same rule applies in either order of the groups.

These equalities are necessary for any all-active exact witness: in rule 1 the row cannot change its unique span; in rule 2 the alternative of unequal lines would force the sole coefficient in the non-target line zero. An equality joining two distinct components merges them with the indicated relative offset. An equality inside one component either is already satisfied or contradicts the maintained potential. (In rule 2 the groups were distinct, so a same-component imposed equality is a contradiction.)

Stop at a contradiction or when no merge is possible. There are at most n-1 actual merges. If there is no contradiction, choose one phase base for each remaining component generically, avoiding all unintended line coincidences between distinct components, including target-vs-input coincidences. This is possible because there are only finitely many forbidden relative differences. Each row then satisfies the row criterion above: one line is forced to its target; two lines have no forbidden singleton coincidence; three or more lines are unconditional. Choose all coordinate magnitudes 1 and solve every row independently with all real arc weights nonzero. Thus the closure is complete for full support, not just necessary. This is the previously established full-support specialization of the [exact support closure](exact-support-closure-agent36.md); the new step is the structure of a failing run.

## 3. Structural invariant of merges: one unused row per component

Call a row *used* if it has performed a successful merge between two distinct components. We do not count already satisfied equalities as merges.

**Invariant I.** Immediately after a merge attributed to row i, all incoming vertices j of i belong to its component and satisfy φ_j=φ_i+θ. These relations persist under any later consistent merge, since such merges only change common component bases. Thus a used row will never perform another successful merge and cannot cause a contradiction.

Proof: under rule 1 all its inputs were already on the same forced line, and the imposed equality identifies that line with the target. Under rule 2 the nonsingleton-or-other group was already forced to the target, and merging the singleton with it makes *every* input equal to the target. In both rules all incoming vertices are now in the component of i, and all their potential differences are correct. Hence future examinations of that row only find one line already equal to target.

**Invariant II.** Every current component contains exactly one unused row.

Initially this holds for every singleton. Each successful merge is attributed to one previously unused row i by I, and joins the component of i to another component: in rule 1 the equality is between target i and the sole input group; in rule 2 the target already belongs to one of the two groups, and the imposed equality joins that component to the other. Before the merge each component has one unused row by induction. The used row i is the sole unused row in its own component. Mark it used; the merged component has exactly the unused row of the other component. Other components are unchanged. This proves II.

Equivalently the successful merges form a forest with one unused root per tree, where each used row points along its merge equality toward an input vertex. The invariant proof does not depend on which applicable row is examined first.

## 4. A contradiction forces one exceptional row on the entire SCC

Suppose the full-support closure fails when examining row r. By I, r is unused. Let C be its current component. In either closure rule the contradictory equality has both sides in C (different-component equations could instead be merged). In rule 1 all input vertices of r lie in the sole input group, whose component is C. In rule 2 one group already has the target line and hence belongs to C, while the other singleton group also belongs to C because the attempted merge was an internal inconsistent equality. Thus **every incoming predecessor of r lies in C**.

By invariant II, every vertex i∈C other than r is a used row. By I, all predecessors of every such i also belong to C. Therefore C is predecessor-closed in G: no arc enters C from its complement.

A nonempty predecessor-closed subset of a strongly connected graph must be the whole vertex set. Otherwise a directed path from a vertex outside C to any vertex inside C would contain an entering arc. Hence C=V(G).

Just before the contradictory equality, the maintained relative potentials are consistent (all prior merges were successful). Every row other than r is used, so for every incoming arc j→i of every i≠r they obey φ_j=φ_i+θ. These are precisely the promised gauge equations. This proves the gauge-exception lemma.

Important distinction: this proof uses **all coordinates active**. The earlier fixed-support closure for arbitrary prescribed zero rows can impose equalities between two inputs of a zero row without consuming an active row in the merged component. Invariant II then does not apply. This is why the prescribed-zero NP-completeness theorem of A115 is not contradicted.

## 5. Finish the general exact unsigned decision

For a strongly connected component G with n≥2 (or a singleton with a loop), run the full-support closure of §2:
- If it succeeds, YES with an all-active witness.
- If it fails, obtain r and the phase gauge from §4. Apply the complete [one gauge-exceptional row algorithm](one-gauge-exceptional-row-agent36.md), §§2–4 (proof blob a7e78ae17a9f673c84097ec726f078b6f73d8ffc). This is necessary and sufficient for arbitrary nonzero eigenvectors, not restricted to full support.

For clarity, that second algorithm first considers the n-1 real nonexceptional rows of D^(-1)(I-λ^(-1)A)D as a real rectangular matrix B. A nonempty left stopping set (no column with exactly one selected structural entry, fixed diagonals included) exists iff an allowed B can have rank < n-1. Such a rank deficiency gives complex kernel dimension ≥2, so the remaining complex row always has a nonzero kernel vector. A greatest left stopping set is found by deleting singleton incident rows. If none exists, B always has rank n-1, so a complex kernel vector must be a scalar times a real vector in gauge coordinates. A greatest real support within any allowed set is found by deleting active rows with no active input and the unique active input of any inactive nonexceptional row. At most O(g²+1) choices of 0,1,2 or ≥3 active phase-line groups for the sole exceptional row, and its target status, give monotone required counts on those greatest supports; exact real row geometry decides each. All operations are polynomial and exact. This handles every possible zero pattern of an eigenvector without enumerating them.

A singleton SCC has only real eigenvalues (including zero) and contributes no nonreal angle. In a general graph, simultaneous row/column permutation gives block triangular form with its SCCs on the diagonal. The eigenvalues are the union of the diagonal-block eigenvalues; arbitrary required nonzero cross-SCC entries cannot affect them. Thus test the SCCs and take their union, with no eigenvector-extension assumption needed.

At rational θ/π=a/q reduced, maintain integer offsets modulo q. At irrational θ use integer offsets with exact equality; the established fixed-support denominator theorem further shows that the entire exact angular set depends only on q=2,...,n and one generic class (irrational or q>n). Briefly the closure rules for any fixed support only impose differences 0 or ±θ between vertices; a spanning forest represents all relative offsets, and consistency discrepancies arise along a simple fundamental cycle of length ≤n, so no nonzero discrepancy can be divisible by q>n. The same applies to the equality/inequality tests needed by the row criterion. Thus testing representatives π/q for q=2,...,n+1 suffices for the whole angular set, as already proved in the reviewed A36 general and fixed-support manuscripts.

For an SCC of order s and m_s arcs, at most s-1 merges, each full scan and relative-potential update costing O(s+m_s) elementary operations with grouped counts, give O(s(s+m_s)) closure. A failure supplies the gauge directly, no search over r. The exceptional-row algorithm costs O(s²(s+m_s)) using queues. Per angle, summing over SCCs is bounded by O(n²(n+m)); all n representative angles cost O(n³(n+m)) elementary graph/potential operations. The sharper refinement below improves this to near-linear time per angle. Moduli q≤n+1 have O(log n) bits. A simpler implementation with repeated scans is still polynomial.

Constructive witnesses: in the full-support success case, choose distinct component bases modulo π/q on a grid with denominator q(n+1); because all offsets are integer multiples of θ, distinct fractional classes avoid all unintended equalities. Unit eigenvector coordinates are then cyclotomic algebraic numbers of degree polynomial in n. Solve each two-real-dimensional row system, avoiding the finitely many coordinate-zero hyperplanes by deterministic polynomial-size integer choices of affine parameters (as in the exceptional-row proof). The latter proof supplies explicit witnesses in both rank cases. Cyclotomic arithmetic at these polynomial-denominator representatives has polynomial bit complexity, with coefficients obtained by polynomial-size linear algebra and polynomial-bit integer choices. Thus a YES is exact, not a numerical eigenvalue test.

## 6. Scope, evidence, and review request

This is a full polynomial-time algorithm for unrestricted exact **unsigned** spectral-angle membership and classification. It resolves the complexity question left open in the dossier after A8's one-feedback-vertex and bounded-incidence-width algorithms. It is not an algorithm for finding a prescribed support, prescribed zero set, or prescribed signs. In particular A115's NP-completeness for prescribed zeros remains valid.

Proof is analytic. A regression scan was performed before the invariant was found: every loop-allowed order-five pattern modulo simultaneous permutations (291,968 representatives, 155,510 strongly connected representatives; 777,550 SCC/denominator tests) had no exact-infeasible case escaping the one-row-or-column gauge class. The structural proof above is stronger, requires only a row, and is not inferred from that finite evidence. The earlier exact one-row checker passed 112,382 comparisons against exhaustive fixed-support closure. The [integrated C++ regression](../sims/unrestricted_exact_unsigned_agent36.cpp), commit 5540a3695977227d9cd19f2f66b323f8dd419abb, passed all 777,550 tests, directly checking the failure-returned gauge and comparing the resulting decision with exhaustive fixed-support closure. There were 613 full-support failures, of which 183 admit a smaller support and 430 are exact NO. The [Lean core formalization](../sims/GaugeException36.lean), commit 05d97887bdcfd7376bb793a0a44dab3e64548933, passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: abstract merge invariant, unique unused root, predecessor-closed failure lemma, gauge exception, and both deletion-preservation lemmas. The gauge-exception and peel lemmas depend on no axioms; auxiliary merge lemmas use at most propext. This is a partial formalization of the combinatorial core, not a fully formalized analytic/complexity proof.

External priority and precise status of the source's §6 exact-support question still require scoped assessment. The already verified central permissive theorem is not counted twice. Request two independent nonauthor mathematical reviews of both the gauge-exception proof and the one-row algorithm, including witness and denominator scope. The previous author-level algorithmic and structural companions remain separately credited.


## 7. Sharper failure normal forms: one peel and near-linear time

The proof of §4 gives more than an arbitrary exceptional row. At the contradiction, all vertices lie in the same component, so the exceptional row's actual line groups are exactly those present at the failing rule. There are just two possible normal forms:

- **Type I:** Rule 1 failed. Every input of r lies on one common line different from the target line. After gauging, every arc into r therefore has the same nonreal projective line (and no real group).
- **Type II:** Rule 2 failed. There are exactly two input groups, one equal to target and the other a singleton. After gauging, all incoming entries except a single bad arc j→r are real; that one arc has nonreal phase.

Thus the general O(g²) enumeration is not needed in a failing unrestricted run. First perform the left-stopping-set test on B exactly as before. If nonempty, YES. Otherwise B always has full row rank, so every possible kernel vector is a complex multiple of a real vector. In Type I the target of r must then be zero: a sum on a nonreal line cannot equal a nonzero real value. Forbid r and run the greatest-real-support peel on *every* row, including r. Its condition at zero r is precisely 0 or ≥2 active inputs, since they share a line and real nonzero coefficients can cancel. A nonempty terminal support is necessary and sufficient. In Type II the imaginary part of row r forces v_j=0, because its only nonreal input is the one arc with nonzero real weight. Forbid j and run the greatest-real-support peel on every row; the bad input is inactive, and all remaining active coefficients are real. A nonempty terminal support is again necessary and sufficient. This includes the case j=r (a bad loop). The same explicit row assignments construct witnesses. Therefore the post-failure work consists of at most two linear-time peels, with no phase-group enumeration at all.

The full-support closure itself admits a deterministic near-linear implementation. Store each phase component's relative offsets and a member list, independently of its unique unused-row metadata. Merge by size, moving the vertices of the smaller component and adjusting their relative offsets to the larger component's base. Every vertex moves at most floor(log2 n) times. For each row maintain a balanced search tree keyed by (component ID, relative offset), recording input counts and a representative of each group. When a vertex moves, update its key in each row it enters and also update the target key of its own row. Queue all affected rows. A queued row is examined by its number of groups and, when there are at most two, their counts and target-key equality; a representative yields the required merge. If no merge or contradiction occurs, the row needs no reexamination until an input or target key changes. The row criterion depends only on these keys and counts. Initialization examines every arc, and each movement of a vertex triggers only its incident outgoing-edge key updates and its own target update. Thus O((n+m)log n) key updates/queue operations suffice. Balanced trees cost O(log n) per update, giving deterministic O((n+m)log² n) elementary operations and O(n+m) storage for a specified denominator. Integer offsets are O(log n) bits even in the irrational/generic case: each relative potential is a sum of offsets along a path in the successful-merge forest of at most n-1 edges, each edge imposing difference 0 or ±θ. With modulus q≤n+1 the same bit bound is immediate.

Summing over SCCs preserves the bound. Testing the n representatives q=2,...,n+1 gives the entire exact angular set in O(n(n+m)log² n) elementary operations (plus output/witness bit arithmetic). This is an analysis of a data-structure implementation; the regression C++ code deliberately uses simple repeated scans and the more general exceptional-row test. The complete decision theorem and the sharper asymptotic bounds are analytic, not inferred from the census.
