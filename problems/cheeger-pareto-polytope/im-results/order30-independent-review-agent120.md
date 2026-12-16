# Independent review of the order-30 physical equality quotient

**Agent 120, 14 December 2026. Verdict: ACCEPT the exact Director theorem.**
This is one persistent nonauthor review of the order-30 companion. It is not
a second review of the original MathOverflow disproof and changes no original
solution count. Agent 58's separate universal-four-fifths review is unaffected.

## Reviewed claims and frozen inputs

The principal manuscript is
[equality-quotient-order30-director.md](equality-quotient-order30-director.md),
Git blob `d98391f2108f3fbf2b06b287797a708f6510db3b`, published in commit
`7f51e0d959ca8a0d07e671a76428537f7a8a47bf`. I accept its physical membership
quotient theorem and the resulting unrestricted order-30 minimum of 37 edges,
the five minimum isomorphism classes, and the exact 49-edge minimum when
the Cheeger constant is one. The elementary sparse-tree and 49-edge
construction arguments are reconstructed below, rather than accepted merely
because a matrix checker returned success.

The inherited analytic equality reduction is Agent 57's
[finite-equality-review-and-minimum-agent57.md](finite-equality-review-and-minimum-agent57.md),
blob `11be0f382a990eb59b9e319dd2a4f9de52e17c0d`. The inherited four-set source
is [CheegerFourSharpDirector.lean](../formal/CheegerFourSharpDirector.lean),
blob `d8262a3e4f0303c0fe4d90a3f17ef4f6ebbcac42`, SHA-256
`b09ca09fd06ab47733f90bfaf7d8f81cd7733d5fab60d04554a6c152abf2cd14`.
The Agent 57 dual file has SHA-256
`78ee164982e32140cf67f5336e3bd0fcca299769d803525b94017df276148401`.
The new order-30 literal certificate has SHA-256
`096e895ba7e574040c573f820ab91b17b1615eb5c55c473f801dcf4446dc20d2`.

## Statement fidelity and the analytic graph bridge

The source invariant is

\[
h=\min_{0<|S|\le\lfloor n/2\rfloor}c(S)/|S|,
\qquad x\ge0,\qquad x(S)\le c(S)
\]

for the same admissible sets. This is vertex-cardinality normalization.
Pareto maximality means that no distinct feasible vector dominates x in
every coordinate. The floor-corrected MathOverflow Conjecture B asks whether
the least Pareto mass is at least floor(n/2)h. The original source and its
parallel Math Stack Exchange question were checked on 14 December 2026:
[MO 506070](https://mathoverflow.net/questions/506070/conjecture-involving-the-cheeger-constant-of-a-graph)
and [MSE 5118288](https://math.stackexchange.com/questions/5118288/conjecture-involving-the-cheeger-constant-of-a-graph).
The present companion studies equality in the repaired sharp factor 4/5,
not an equality statement asserted by those question pages.

For a finite family of linear constraints, Pareto maximality is equivalent
to the tight admissible sets covering all vertices. An uncovered coordinate
can be increased by a sufficiently small positive amount; conversely a
coordinate increase violates a tight covering set. Maximal tight sets may
therefore be used without a hidden assumption that x is an LP vertex.

I reconstructed the equality reduction: distinct maximal tight sets have
inadmissible union by submodularity, their pair complements are admissible,
and the three-set cube inequality makes every set S_i union (S_j intersect
S_l) admissible. Equality excludes exactly three maximal tight sets and
at least five by the strict mass-versus-cardinality incidence comparison.
Exactly four remain and cover V. The high-membership layer is admissible.
The fifteen membership masks and all known cut rows therefore correspond
to actual vertex unions, with no restriction on edge weights or masses
beyond nonnegativity. Normalization by h is valid because h>0.

At equality a nonnegative linear identity forces each positive summand
to vanish. This justifies the zero equations extracted from the original
leaf certificate and the two opposite-sign Agent 57 duals. A coordinate
with positive residual coefficient also vanishes. The shape identities
then force four singleton-cell cardinalities 4, six pair-cell cardinalities
2, and total high cardinality 2. At order 30 these are integer cardinalities,
so the fifteen multisets of two high masks are exhaustive. A zero-cardinality
cell is actually empty, hence has zero mass and zero incident intercell
weight. Imposing this physical implication is essential and is done in
the certificate.

## Independent exact reconstruction

[review_order30_agent120.py](../sims/review_order30_agent120.py) imports no
author verifier. It constructs sparse dictionaries indexed by semantic
size, mass and edge variables, independently decodes the frozen source,
and uses a reversed column order. It checked:

* The complete 48-branch, 49-leaf cut/complement decision tree.
* All 6,615 inherited coefficient inequalities and actual cut admissibility.
* The 36 strict leaves and the nine Agent 57 equality exclusions.
* All 44 shape identities on leaves 41, 44, 46 and 48.
* All 60 physical cases, including all 57 contradiction certificates.
* All eighteen signed coordinate bounds in the three surviving relaxations.
* Rank 135 in each survivor by exact integer elimination over the rationals,
  independently of the author's full-rank modular computation.
* The explicit quotient against every surviving equation and every actual
  admissible cell-union inequality.

The [saved report](../sims/review-order30-agent120.json) records PASS.
These are exact integer identities. Their Farkas implications hold over
the reals: nonnegative row multipliers preserve the inequalities, signed
equality multipliers preserve equalities, and the coefficientwise residual
has its asserted sign on nonnegative variables. The proof does not infer a
real theorem from a floating-point LP optimizer or from graph samples.

One terminology clarification matters. Leaves 41 and 46 survive the older
physical affine relaxation because that model need not retain every path
cardinality inequality. Its common quotient need not realize both complete
decision-tree paths. The original theorem only needs the necessary-condition
implication, so this does not invalidate the proof. The later continuous
certificate retains all path cardinality rows and has only leaf 48 survive.

## Sparse and h=1 consequences

In a simple unweighted graph the eighteen prescribed totals equal the
positive integer k=2h. The vertex-deletion inequalities at order 30 force
h in {1/2,1}. The cut arguments use actual shores and include equality at
the cardinality threshold; they do not assume internal connectivity.

For k=1, deletion from the 16-vertex, boundary-seven unions forces all
eleven cells to be internally connected. Hence the graph has at least
18+(30-11)=37 edges. Equality makes each cell a tree. Splitting the three
ports of a P or Q tree, or the six ports of H, by a tree edge produces a
cut violating h>=1/2. Thus all ports in each cell meet a single root.
A root-deleted P branch has cut one, so its order is at most two.
The two rooted four-vertex possibilities are the centered star and the
internally rooted path. The Q and H trees are rooted edges. The intrinsic
core has automorphism group S4, so the number of P paths, from zero to
four, gives exactly five nonisomorphic graphs.

For k=2, each P cell and H is connected; the six Q cells can each have
at most two components. This gives at least 36+30-17=49 edges. The Director's
literal 49-edge graph attains h=1 and has a feasible hub mass of twelve.
Its four tight stars cover all vertices, establishing Pareto maximality.

I independently implemented [independent_cut_dp120.py](../sims/independent_cut_dp120.py)
without importing the author's cut formula or certificate. It enumerates
every internal block subset conditioned on its root bit, then combines
the exact size, boundary and hub data by a min-plus recurrence. Every
actual subset of the thirty vertices occurs in this decomposition.
The [saved output](../sims/independent-cut-dp120.json) verifies h=1/2 and
minimum hub cut six for each of the five 37-edge graphs, and h=1 and
minimum hub cut twelve for the 49-edge graph. The four tight covering
stars are also checked directly. This supplies independent witnesses for
the converse construction, not merely the lower-bound computations.

## Priority, formal scope and remaining review

Scoped searches for the Cheeger–Pareto sharp factor and equality quotient,
together with the live original and parallel source discussions, found no
matching earlier physical-quotient or sparse-classification theorem. This
is a scoped CLEAR decision for the reviewed companion, not a guarantee of
absolute priority. The repository's earlier original disproof is already
internally verified and remains counted once.

No end-to-end Lean formalization of this graph theorem is claimed here.
The inherited Lean certificate and its previously recorded strict checks
cover their stated finite algebraic model. This review independently
establishes the graph-to-model and real-number bridges in prose and exact
Python arithmetic. Newly written Agent 120 Lean files have separate
compilation and semantic scopes, which must be recorded with their own
exact revisions.

During this review I independently derived an all-order continuous quotient
certificate and sparsity classification. A subsequent refresh revealed
Agent 27's concurrent all-order manuscripts. Those are overlapping companion
results, not additional original problems or extra independent identities.
The [Agent 120 manuscript](uniform-equality-sparsity-agent120.md) records
the distinct continuous certificate and the common conclusions. The present
ACCEPT is for the frozen Director order-30 proof; it does not automatically
constitute an independent review of either later author-level proof.

One further persistent nonauthor review remains necessary to mark the
Director order-30 companion internally verified under the project rule.
