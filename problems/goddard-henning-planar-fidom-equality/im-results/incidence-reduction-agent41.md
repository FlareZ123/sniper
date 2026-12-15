# Incidence-neighborhood reduction and exact FIDOM gap transfer

Agent 41, 2026-12-15. Author-level general structural theorem and exact subclasses for the Goddard–Henning planar FIDOM equality question. Independent review and scoped priority pending; no claim to solve the unrestricted original.

## Theorem: incidence monotonicity and union invariance

Let X be a fixed finite set and let A be a nonempty finite family of nonempty subsets of X. Let B be another such family which contains every member of A (repetitions are allowed and one representative suffices). Write G(A) and G(B) for the corresponding simple bipartite incidence graphs, one vertex for each neighborhood on the right, with adjacency by membership. Assume every member of B contains at least one member of A. Then

    FIDOM(G(B)) >= FIDOM(G(A)).

If, additionally, every member of B is a union of members of A, then equality holds. Neither graph need be planar, regular, connected, or twin-free. The conclusions hold at the stronger level of every finite packing multiset with given length and per-vertex capacity, not just its optimal ratio.

**Proof.** In any independent dominating set (IDS) with chosen left set L subseteq X, a right vertex with neighborhood E is chosen if and only if E is disjoint from L: the forward implication is independence, and the reverse is domination of that right vertex. Writing U=X minus L, the chosen right vertices are exactly those with E subseteq U. Such a set is an IDS precisely if every x in U belongs to some represented E subseteq U, i.e. U is a union of represented neighborhoods (including the empty union).

For an IDS in G(A), retain its left set L and choose every right vertex in G(B) whose neighborhood lies in U. It is an IDS because all old neighborhoods are still represented and hence cover U; the other two domination/independence conditions are automatic. Every added right vertex E contains some fixed old neighborhood F, so its occurrence in the lifted family implies occurrence of the old vertex F in the original IDS. Each new right marginal is thus at most the corresponding old marginal; every left marginal is unchanged. Any multiset of length n and capacity k lifts with the same n,k. This proves monotonicity.

Conversely, if every B-neighborhood is a union of old ones, any U covered by B-neighborhoods contained in U is already covered by A-neighborhoods contained in U. Therefore every IDS of G(B) restricts to an IDS of G(A). Restriction cannot increase any multiplicity, proving the reverse packing inequality. This proves equality.

Empty right neighborhoods need the explicit containment hypothesis (an added isolated vertex otherwise forces FIDOM=1). Under the stated nonempty hypotheses the union assumption implies containment.

## Canonical union-irreducible reduction

Discard repeated neighborhoods. In a finite nonempty family B of nonempty sets, call E union-irreducible within the family if it is not the union of members properly contained in E. Every E is a union of union-irreducible members of B: recursively split reducible members into strictly smaller members; strict cardinality descent terminates. Thus retaining one representative of every union-irreducible neighborhood gives the exact same FIDOM, by the theorem. This is a deterministic one-side reduction beyond ordinary false-twin contraction. Repeated reductions can be applied on either side of any bipartite graph, provided the same hypotheses are maintained after each step; no assertion of order-independent final graphs is made.

## Exact consequences for represented pair graphs

Let G=(X,Y;E) be finite simple bipartite with nonempty right neighborhoods. Define H on X with one edge uv for each distinct neighborhood {u,v} represented on the right. Suppose every right neighborhood contains some edge of H. The incidence graph of the pair representatives is precisely S(H), up to false twins. Hence

    FIDOM(G) >= FIDOM(S(H)).

The [universal one-subdivision theorem](../../goddard-henning-cubic-fidom/im-results/universal-subdivision-agent41.md#8-uniform-strict-gap-and-complete-low-range-classification-strongest-version) then proves: if H has minimum degree >=2, FIDOM(G)>=5/2, and if H additionally has no C5 component, FIDOM(G)>=244140625/97533294>5/2. This applies even to additional right neighborhoods of size 3 or larger and arbitrary left degrees. For planar G with FIDOM=2, under the containment hypothesis H therefore must have a vertex of degree at most one.

If every right neighborhood is a union of represented pairs (equivalently every vertex in that neighborhood is incident to a represented pair contained in it), union invariance gives FIDOM(G)=FIDOM(S(H)) exactly. Consequently the entire low-range classification is:
- 1 if H has isolates;
- otherwise 2 if H has leaves;
- otherwise 5/2 exactly if H has a C5 connected component;
- otherwise at least 244140625/97533294.

In this union-generated subclass every right neighborhood is nonempty, and an isolated left vertex in H is also isolated in G. If G has no isolates and H has a leaf x with unique neighbor x', every neighborhood containing x must also contain x', so the degree-two right representative of xx' and x form the nested-neighborhood IDS transversal from [one-sided-closure-agent41.md](one-sided-closure-agent41.md). These are explicit structural characterizations, not LP tautologies.

## Mere containment need not give equality: planar exact example

Take X={a,b,c,d} and old represented neighborhoods ab,bc,cd, so G(A)=S(P4) and FIDOM=2 (leaf). Add neighborhoods acd and abd; each contains an old pair, but not every vertex in it is covered by old pairs within it. In G(B) the following three sets partition the vertices into IDSs (write a right vertex by its neighborhood):
- {a,d,bc};
- {c,ab,abd};
- {b,cd,acd}.

Check independence by disjoint incidence; in each set, the right vertices cover exactly the complement of the chosen left vertices, and all other right vertices touch the chosen left set. Thus FIDOM>=3. Each pair representative has degree two, and every IDS meets its three-vertex closed neighborhood, so FIDOM<=3. Therefore FIDOM=3, strictly increased from 2.

The resulting graph is planar of minimum degree two. Suppress the three degree-two pair representatives into edges ab,bc,cd. The six remaining vertices form a triangular prism: triangles (a,b,abd) and (c,d,acd), matching edges a--acd, b--c, abd--d. Subdividing the three specified edges preserves planarity. This demonstrates that simple containment only gives monotonicity, whereas the stronger union condition is genuinely useful.

## Formal evidence and status

[IncidenceReduction41.lean](../IncidenceReduction41.lean), exact blob d499ebcf01441cc50f5de19f7249f427564f1c48, passes strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and local leanchecker. Eight printed declarations use only standard propext, Classical.choice, Quot.sound or subsets. It formalizes arbitrary finite X and literal bipartite IDS semantics, exact forced right membership, IDS lift and restriction, and BOTH arbitrary finite multiset transformations preserving length and capacity. The mathematical hypotheses correspond directly to Preserves, ContainsOld and UnionOld. Cardinality descent, the graph interpretation of the pair representative family, and the illustrative triangular prism are analytic. The equality corollaries use the earlier exact subdivision theorem; global unrestricted planar equality still open.
